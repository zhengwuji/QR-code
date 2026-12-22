package qrfix;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.net.wifi.WifiNetworkSuggestion;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.provider.CalendarContract;
import android.provider.ContactsContract;
import android.provider.Settings;
import android.util.Base64;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.CodingErrorAction;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Pure-offline smart analyzer for scanned QR/Barcode content:
 * - URL risk inspection: shorteners, raw IP, HTTP, punycode, executables,
 *   main-domain phishing heuristics (brand-in-subdomain / look-alike domain),
 *   user-defined domain blacklist
 * - URL tracking parameter cleaner (strips 30+ trackers)
 * - Internet-permission probe (pure offline build detection)
 * - China express carrier detection from tracking number patterns
 * - Structured cards: vCard / MECARD contacts, VEVENT calendar,
 *   SMSTO/sms/mailto/tel URIs
 * - Technical text detection: pretty JSON, Base64 text, URL-encoded text
 * - Alipay direct launch, Wi-Fi parser & suggestion connect, Geo launcher
 * - 2FA / TOTP (otpauth://) structured parser
 */
public final class SmartAnalyzer {

    private static final Set<String> SHORT_HOSTS = new HashSet<>(Arrays.asList(
            "t.cn", "dwz.cn", "url.cn", "suo.im", "bit.ly", "tinyurl.com", "goo.gl",
            "is.gd", "rb.gy", "shorturl.at", "b23.tv", "u.jd.com", "m.tb.cn", "v.douyin.com",
            "xhslink.com", "s.click.taobao.com", "ow.ly", "t.co", "buff.ly", "reurl.cc"
    ));

    private static final Set<String> TRACKER_PARAMS = new HashSet<>(Arrays.asList(
            "utm_source", "utm_medium", "utm_campaign", "utm_term", "utm_content", "utm_id",
            "spm", "spm_id_from", "from", "from_spmid", "isappinstalled", "scene", "subscene",
            "clicktime", "enterid", "fbclid", "gclid", "dclid", "msclkid", "yclid", "igshid",
            "mc_cid", "mc_eid", "vd_source", "share_source", "share_from", "share_medium",
            "share_plat", "share_session_id", "share_tag", "bbid", "ts", "si", "pp",
            "feature", "ref", "ref_src", "ref_url", "_hsenc", "_hsmi", "mkt_tok", "s_cid",
            "buvid", "mid", "p_id", "source_type", "apptime"
    ));

    private static final Pattern IP_HOST_RE = Pattern.compile("^(\\d{1,3}\\.){3}\\d{1,3}$");
    private static final Pattern TLD_LABEL_RE = Pattern.compile("^(com|cn|net|org|gov|edu|io|cc|co|info|biz|hk|tw|jp|uk|us|de|ru|top|xyz|me|tv)$");
    private static final Pattern URL_ENC_RE = Pattern.compile("%[0-9A-Fa-f]{2}");
    private static final Pattern BASE64_RE = Pattern.compile("^[A-Za-z0-9+/_-]+={0,2}$");

    private static final String[] MULTI_SUFFIXES = {
            "com.cn", "net.cn", "org.cn", "gov.cn", "edu.cn", "ac.cn",
            "com.hk", "com.tw", "com.mo", "co.uk", "org.uk", "ac.uk", "co.jp", "ne.jp", "or.jp",
            "co.kr", "com.au", "net.au", "org.au", "com.sg", "com.my", "com.br", "com.mx",
            "com.ru", "co.in", "com.tr", "com.vn", "com.ph", "co.id", "co.th"
    };

    /** brand token -> official root domains that legitimately carry it */
    private static final Map<String, String[]> BRAND_OFFICIAL = new HashMap<>();
    static {
        BRAND_OFFICIAL.put("alipay", new String[]{"alipay.com", "alipay.cn", "alipay.hk"});
        BRAND_OFFICIAL.put("taobao", new String[]{"taobao.com", "alibaba.com", "1688.com", "tmall.com", "tmall.hk"});
        BRAND_OFFICIAL.put("tmall", new String[]{"tmall.com", "tmall.hk", "taobao.com"});
        BRAND_OFFICIAL.put("weixin", new String[]{"qq.com", "weixin.qq.com", "wechat.com"});
        BRAND_OFFICIAL.put("wechat", new String[]{"wechat.com", "qq.com"});
        BRAND_OFFICIAL.put("qq", new String[]{"qq.com"});
        BRAND_OFFICIAL.put("tencent", new String[]{"qq.com", "tencent.com", "tencent.cn"});
        BRAND_OFFICIAL.put("jd", new String[]{"jd.com", "jd.hk", "jd.cn", "360buy.com"});
        BRAND_OFFICIAL.put("pinduoduo", new String[]{"pinduoduo.com", "yangkeduo.com"});
        BRAND_OFFICIAL.put("meituan", new String[]{"meituan.com", "meituan.net", "dianping.com"});
        BRAND_OFFICIAL.put("paypal", new String[]{"paypal.com", "paypal.me", "paypal.cn"});
        BRAND_OFFICIAL.put("apple", new String[]{"apple.com", "icloud.com", "itunes.com", "apple.cn"});
        BRAND_OFFICIAL.put("google", new String[]{"google.com", "google.cn", "gstatic.com", "googleusercontent.com"});
        BRAND_OFFICIAL.put("microsoft", new String[]{"microsoft.com", "live.com", "office.com", "microsoftonline.com"});
        BRAND_OFFICIAL.put("amazon", new String[]{"amazon.com", "amazon.cn", "amazonaws.com"});
        BRAND_OFFICIAL.put("ebay", new String[]{"ebay.com", "ebay.cn"});
        BRAND_OFFICIAL.put("netflix", new String[]{"netflix.com"});
        BRAND_OFFICIAL.put("12306", new String[]{"12306.cn"});
        BRAND_OFFICIAL.put("unionpay", new String[]{"unionpay.com", "95516.com", "unionpayintl.com"});
        BRAND_OFFICIAL.put("icbc", new String[]{"icbc.com.cn"});
        BRAND_OFFICIAL.put("ccb", new String[]{"ccb.com", "ccb.com.cn"});
        BRAND_OFFICIAL.put("abchina", new String[]{"abchina.com"});
        BRAND_OFFICIAL.put("boc", new String[]{"boc.cn", "bankofchina.com"});
        BRAND_OFFICIAL.put("cmbchina", new String[]{"cmbchina.com"});
        BRAND_OFFICIAL.put("douyin", new String[]{"douyin.com", "iesdouyin.com"});
        BRAND_OFFICIAL.put("tiktok", new String[]{"tiktok.com"});
        BRAND_OFFICIAL.put("weibo", new String[]{"weibo.com", "weibo.cn"});
        BRAND_OFFICIAL.put("bilibili", new String[]{"bilibili.com", "b23.tv"});
        BRAND_OFFICIAL.put("xiaohongshu", new String[]{"xiaohongshu.com", "xhslink.com"});
        BRAND_OFFICIAL.put("alibaba", new String[]{"alibaba.com", "1688.com", "taobao.com"});
        BRAND_OFFICIAL.put("aliyun", new String[]{"aliyun.com", "aliyuncs.com"});
        BRAND_OFFICIAL.put("baidu", new String[]{"baidu.com", "bdstatic.com"});
        BRAND_OFFICIAL.put("dhl", new String[]{"dhl.com", "dhl.de"});
        BRAND_OFFICIAL.put("sf-express", new String[]{"sf-express.com"});
        BRAND_OFFICIAL.put("ems", new String[]{"ems.com.cn", "ems.cn"});
        BRAND_OFFICIAL.put("gov", new String[]{"gov.cn"});
    }

    public static final class UrlReport {
        public final boolean isUrl;
        public final String originalUrl;
        public final String cleanedUrl;
        public final int strippedCount;
        public final List<String> warnings = new ArrayList<>();
        public final boolean isAlipay;
        public String host = "";
        public String mainDomain = "";
        public boolean blacklisted = false;
        public boolean phishingRisk = false;
        public String phishingDetail = "";

        public UrlReport(boolean isUrl, String orig, String cleaned, int stripped, boolean alipay) {
            this.isUrl = isUrl;
            this.originalUrl = orig;
            this.cleanedUrl = cleaned;
            this.strippedCount = stripped;
            this.isAlipay = alipay;
        }
    }

    public static UrlReport analyzeUrl(String raw) {
        return analyzeUrl(null, raw);
    }

    public static UrlReport analyzeUrl(Context ctx, String raw) {
        if (raw == null) return new UrlReport(false, "", "", 0, false);
        String s = raw.trim();
        String low = s.toLowerCase(Locale.US);
        if (low.startsWith("alipays://") || low.startsWith("alipay://")) {
            return new UrlReport(true, s, s, 0, true);
        }
        if (!low.startsWith("http://") && !low.startsWith("https://")) {
            return new UrlReport(false, s, s, 0, false);
        }
        Uri uri;
        try {
            uri = Uri.parse(s);
        } catch (Exception e) {
            return new UrlReport(false, s, s, 0, false);
        }
        String host = uri.getHost() == null ? "" : uri.getHost().toLowerCase(Locale.US);
        boolean alipay = host.contains("qr.alipay.com") || host.contains("render.alipay.com");

        // Clean tracking params
        int stripped = 0;
        String cleaned = s;
        String query = uri.getEncodedQuery();
        if (query != null && !query.isEmpty()) {
            String[] parts = query.split("&");
            StringBuilder kept = new StringBuilder();
            for (String p : parts) {
                if (p.isEmpty()) continue;
                int eq = p.indexOf('=');
                String key = (eq >= 0 ? p.substring(0, eq) : p).toLowerCase(Locale.US);
                if (TRACKER_PARAMS.contains(key) || key.startsWith("utm_") || key.startsWith("spm_")) {
                    stripped++;
                } else {
                    if (kept.length() > 0) kept.append('&');
                    kept.append(p);
                }
            }
            if (stripped > 0) {
                int qIdx = s.indexOf('?');
                int hIdx = s.indexOf('#');
                String base = qIdx >= 0 ? s.substring(0, qIdx) : s;
                String frag = hIdx >= 0 ? s.substring(hIdx) : "";
                cleaned = kept.length() > 0 ? (base + "?" + kept + frag) : (base + frag);
            }
        }

        UrlReport rep = new UrlReport(true, s, cleaned, stripped, alipay);
        rep.host = host;
        rep.mainDomain = extractMainDomain(host);
        if (low.startsWith("http://")) {
            rep.warnings.add("明文 HTTP 链接（未加密传输）");
        }
        if (SHORT_HOSTS.contains(host)) {
            rep.warnings.add("短链接（" + host + "），真实跳转地址隐藏，请谨慎访问");
        }
        if (IP_HOST_RE.matcher(host).matches()) {
            rep.warnings.add("纯 IP 地址链接，可能为内网服务或钓鱼站点");
        }
        if (host.contains("xn--")) {
            rep.warnings.add("含 Punycode 国际化域名（谨防同形字仿冒）");
        }
        String path = uri.getPath() == null ? "" : uri.getPath().toLowerCase(Locale.US);
        if (path.endsWith(".apk") || path.endsWith(".exe") || path.endsWith(".sh") || path.endsWith(".bat")) {
            rep.warnings.add("直接指向可执行/安装包下载文件，请核实来源");
        }
        applyDomainChecks(ctx, rep, host);
        return rep;
    }

    /** Extract the registrable/main domain, aware of two-level suffixes like com.cn / co.uk. */
    public static String extractMainDomain(String host) {
        if (host == null) return "";
        String h = host.trim().toLowerCase(Locale.US);
        int colon = h.indexOf(':');
        if (colon >= 0) h = h.substring(0, colon);
        while (h.startsWith(".")) h = h.substring(1);
        while (h.endsWith(".")) h = h.substring(0, h.length() - 1);
        if (h.isEmpty()) return "";
        String[] p = h.split("\\.");
        if (p.length <= 2) return h;
        String last2 = p[p.length - 2] + "." + p[p.length - 1];
        for (int i = 0; i < MULTI_SUFFIXES.length; i++) {
            if (last2.equals(MULTI_SUFFIXES[i])) {
                return p[p.length - 3] + "." + last2;
            }
        }
        return last2;
    }

    private static boolean isOfficialDomain(String main, String brand) {
        if (main == null || brand == null) return false;
        String[] roots = BRAND_OFFICIAL.get(brand);
        if (roots == null) return false;
        for (int i = 0; i < roots.length; i++) {
            String r = roots[i];
            if (main.equals(r) || main.endsWith("." + r)) return true;
        }
        return false;
    }

    private static String deLeet(String s) {
        if (s == null) return "";
        String n = s.toLowerCase(Locale.US);
        n = n.replace('0', 'o').replace('1', 'l').replace('5', 's').replace('3', 'e').replace('4', 'a');
        return n;
    }

    /** Blacklist entry matching: exact, dot-suffix, or single-label match. */
    public static boolean matchesBlacklist(String host, List<String> blacklist) {
        if (host == null || blacklist == null) return false;
        String h = host.trim().toLowerCase(Locale.US);
        if (h.isEmpty()) return false;
        for (int i = 0; i < blacklist.size(); i++) {
            String e = blacklist.get(i);
            if (e == null) continue;
            e = e.trim().toLowerCase(Locale.US);
            if (e.startsWith("*.")) e = e.substring(2);
            int sc = e.indexOf("://");
            if (sc >= 0) e = e.substring(sc + 3);
            int slash = e.indexOf('/');
            if (slash >= 0) e = e.substring(0, slash);
            while (e.startsWith(".")) e = e.substring(1);
            if (e.isEmpty()) continue;
            if (h.equals(e) || h.endsWith("." + e)) return true;
            if (e.indexOf('.') < 0) {
                String[] labels = h.split("\\.");
                for (int j = 0; j < labels.length; j++) {
                    if (labels[j].equals(e)) return true;
                }
            }
        }
        return false;
    }

    private static void applyDomainChecks(Context ctx, UrlReport rep, String host) {
        if (rep == null || host == null || host.isEmpty()) return;
        String main = rep.mainDomain == null ? "" : rep.mainDomain;
        String sub = host;
        if (!main.isEmpty() && host.endsWith(main)) {
            sub = host.substring(0, host.length() - main.length());
            while (sub.endsWith(".")) sub = sub.substring(0, sub.length() - 1);
        }
        List<String> reasons = new ArrayList<>();
        String subLower = sub.toLowerCase(Locale.US);
        String[] subLabels = subLower.isEmpty() ? new String[0] : subLower.split("[.\\-]");

        // 1) Brand token used as a subdomain label while main domain is not the brand
        for (Map.Entry<String, String[]> en : BRAND_OFFICIAL.entrySet()) {
            String brand = en.getKey();
            if (brand.length() < 2) continue;
            boolean inSub = false;
            for (int i = 0; i < subLabels.length; i++) {
                String l = subLabels[i];
                if (l.isEmpty()) continue;
                if (l.equals(brand) || (brand.length() >= 4 && (l.contains(brand)))) {
                    inSub = true;
                    break;
                }
            }
            if (inSub && !isOfficialDomain(main, brand)) {
                reasons.add("子域名出现品牌词「" + brand + "」，但主域名为 " + main);
                break;
            }
        }
        // 2) Embedded domain in subdomain: e.g. alipay.com.evil.com / paypal.com.xxx
        if (!sub.isEmpty() && sub.indexOf('.') >= 0) {
            String[] sl = sub.split("\\.");
            for (int i = 0; i < sl.length; i++) {
                if (TLD_LABEL_RE.matcher(sl[i]).matches() && i < sl.length - 1) {
                    reasons.add("主域名前嵌入了额外域名（" + sub + "." + main + "）");
                    break;
                }
            }
        }
        // 3) Look-alike / leet-speak main domain
        if (!main.isEmpty()) {
            String mainLabels[] = main.split("\\.");
            String base = mainLabels.length > 0 ? mainLabels[0] : main;
            String norm = deLeet(base);
            for (Map.Entry<String, String[]> en : BRAND_OFFICIAL.entrySet()) {
                String brand = en.getKey();
                if (brand.length() < 4) continue;
                boolean looks = norm.contains(brand) || base.contains(brand);
                if (looks && !isOfficialDomain(main, brand)) {
                    if (!base.equals(brand) || !norm.equals(brand)) {
                        reasons.add("主域名「" + main + "」疑似仿冒品牌「" + brand + "」");
                    } else {
                        reasons.add("主域名「" + main + "」与品牌「" + brand + "」官方域名不符");
                    }
                    break;
                }
            }
        }
        if (!reasons.isEmpty()) {
            rep.phishingRisk = true;
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < reasons.size(); i++) {
                if (i > 0) sb.append("；");
                sb.append(reasons.get(i));
            }
            rep.phishingDetail = sb.toString();
            rep.warnings.add(0, "疑似钓鱼/仿冒域名：" + rep.phishingDetail);
        }

        // 4) User-defined blacklist
        if (ctx != null) {
            try {
                List<String> bl = QrConfig.getDomainBlacklist(ctx);
                if (matchesBlacklist(host, bl)) {
                    rep.blacklisted = true;
                    rep.warnings.add(0, "命中用户域名黑名单：" + host);
                }
            } catch (Throwable ignored) {}
        }
    }

    /** True when this app package declares android.permission.INTERNET. */
    public static boolean hasInternetPermission(Context ctx) {
        if (ctx == null) return false;
        try {
            PackageManager pm = ctx.getPackageManager();
            PackageInfo pi = pm.getPackageInfo(ctx.getPackageName(), PackageManager.GET_PERMISSIONS);
            if (pi == null || pi.requestedPermissions == null) return false;
            for (int i = 0; i < pi.requestedPermissions.length; i++) {
                if ("android.permission.INTERNET".equals(pi.requestedPermissions[i])) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    // ---------------------------------------------------------------------
    // Express carrier detection (offline number-pattern guesses)
    // ---------------------------------------------------------------------
    public static final class ExpressInfo {
        public final String carrier;
        public final String trackingNumber;
        public final String note;
        public ExpressInfo(String carrier, String trackingNumber, String note) {
            this.carrier = carrier;
            this.trackingNumber = trackingNumber == null ? "" : trackingNumber;
            this.note = note == null ? "" : note;
        }
    }

    private static final String EXPRESS_NOTE = "号段规则推测，纯离线识别，未联网校验";

    public static ExpressInfo detectExpressCarrier(String raw) {
        if (raw == null) return null;
        String s = raw.trim().toUpperCase(Locale.US).replace(" ", "").replace("-", "");
        if (s.length() < 8 || s.length() > 24) return null;

        if (s.matches("^SF\\d{12,15}$")) return new ExpressInfo("顺丰速运", s, EXPRESS_NOTE);
        if (s.matches("^JD[A-Z]{0,4}\\d{8,16}$")) return new ExpressInfo("京东物流", s, EXPRESS_NOTE);
        if (s.matches("^YT\\d{10,15}$")) return new ExpressInfo("圆通速递", s, EXPRESS_NOTE);
        if (s.matches("^JT\\d{10,15}$")) return new ExpressInfo("极兔速递", s, EXPRESS_NOTE);
        if (s.matches("^DPK\\d{10,16}$")) return new ExpressInfo("德邦快递", s, EXPRESS_NOTE);
        if (s.matches("^CN\\d{10,16}$")) return new ExpressInfo("菜鸟裹裹", s, EXPRESS_NOTE);
        if (s.matches("^E[A-Z]\\d{9}[A-Z]{2}$")) return new ExpressInfo("EMS / 中国邮政", s, EXPRESS_NOTE);
        if (!s.matches("^\\d{10,20}$")) return null;

        int len = s.length();
        if (len == 13 && (s.startsWith("11") || s.startsWith("12"))) {
            return new ExpressInfo("EMS / 中国邮政", s, EXPRESS_NOTE);
        }
        if ((len == 13 || len == 14 || len == 15)
                && (s.startsWith("43") || s.startsWith("31"))) {
            return new ExpressInfo("韵达快递", s, EXPRESS_NOTE);
        }
        if ((len == 14 || len == 15) && s.startsWith("77")) {
            return new ExpressInfo("申通快递", s, EXPRESS_NOTE);
        }
        if ((len == 14 || len == 13 || len == 12)
                && (s.startsWith("73") || s.startsWith("75") || s.startsWith("78"))) {
            return new ExpressInfo("中通快递", s, EXPRESS_NOTE);
        }
        if (len == 13 && (s.startsWith("11") || s.startsWith("12"))) {
            return new ExpressInfo("EMS / 中国邮政", s, EXPRESS_NOTE);
        }
        return null;
    }

    // ---------------------------------------------------------------------
    // Structured URI: SMSTO / sms: / mailto: / tel:
    // ---------------------------------------------------------------------
    public static final class StructuredInfo {
        public String kind = "";      // sms | mailto | tel
        public String number = "";
        public String email = "";
        public String subject = "";
        public String body = "";
        public String raw = "";
    }

    public static StructuredInfo parseStructured(String raw) {
        if (raw == null) return null;
        String s = raw.trim();
        String low = s.toLowerCase(Locale.US);
        try {
            if (low.startsWith("smsto:")) {
                StructuredInfo info = new StructuredInfo();
                info.kind = "sms";
                info.raw = s;
                String rest = s.substring(6);
                int c = rest.indexOf(':');
                if (c >= 0) {
                    info.number = rest.substring(0, c).trim();
                    info.body = rest.substring(c + 1);
                } else {
                    info.number = rest.trim();
                }
                return info.number.isEmpty() && info.body.isEmpty() ? null : info;
            }
            if (low.startsWith("sms:")) {
                StructuredInfo info = new StructuredInfo();
                info.kind = "sms";
                info.raw = s;
                Uri uri = Uri.parse(s);
                String path = uri.getSchemeSpecificPart();
                if (path != null) {
                    int q = path.indexOf('?');
                    String numPart = q >= 0 ? path.substring(0, q) : path;
                    info.number = Uri.decode(numPart.replace(",", ";")).trim();
                }
                String b = uri.getQueryParameter("body");
                if (b != null) info.body = b;
                String sub = uri.getQueryParameter("subject");
                if (sub != null) info.subject = sub;
                if (info.number.isEmpty() && info.body.isEmpty()) return null;
                return info;
            }
            if (low.startsWith("mailto:")) {
                StructuredInfo info = new StructuredInfo();
                info.kind = "mailto";
                info.raw = s;
                String rest = s.substring(7);
                int q = rest.indexOf('?');
                String addr = q >= 0 ? rest.substring(0, q) : rest;
                info.email = Uri.decode(addr).trim();
                if (q >= 0) {
                    String query = rest.substring(q + 1);
                    String[] pairs = query.split("&");
                    for (int i = 0; i < pairs.length; i++) {
                        String pair = pairs[i];
                        int eq = pair.indexOf('=');
                        if (eq <= 0) continue;
                        String k = pair.substring(0, eq).toLowerCase(Locale.US);
                        String v;
                        try { v = URLDecoderDecode(pair.substring(eq + 1)); }
                        catch (Throwable t) { v = pair.substring(eq + 1); }
                        if (k.equals("subject")) info.subject = v;
                        else if (k.equals("body")) info.body = v;
                        else if (k.equals("cc") || k.equals("bcc")) {
                            if (info.email.isEmpty()) info.email = v;
                        }
                    }
                }
                return info;
            }
            if (low.startsWith("tel:")) {
                StructuredInfo info = new StructuredInfo();
                info.kind = "tel";
                info.raw = s;
                info.number = s.substring(4).trim();
                return info.number.isEmpty() ? null : info;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String URLDecoderDecode(String s) throws Exception {
        return java.net.URLDecoder.decode(s, "UTF-8");
    }

    public static void openSms(Context ctx, StructuredInfo info) {
        if (ctx == null || info == null) return;
        try {
            String num = info.number == null ? "" : info.number;
            Uri uri = Uri.parse("smsto:" + num);
            Intent it = new Intent(Intent.ACTION_SENDTO, uri);
            if (info.body != null && !info.body.isEmpty()) {
                it.putExtra("sms_body", info.body);
            }
            if (info.subject != null && !info.subject.isEmpty()) {
                it.putExtra("subject", info.subject);
            }
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "未找到可用的短信应用", Toast.LENGTH_SHORT).show();
        }
    }

    public static void openMail(Context ctx, StructuredInfo info) {
        if (ctx == null || info == null) return;
        try {
            Intent it = new Intent(Intent.ACTION_SENDTO);
            it.setData(Uri.parse("mailto:" + (info.email == null ? "" : info.email)));
            if (info.subject != null && !info.subject.isEmpty()) {
                it.putExtra(Intent.EXTRA_SUBJECT, info.subject);
            }
            if (info.body != null && !info.body.isEmpty()) {
                it.putExtra(Intent.EXTRA_TEXT, info.body);
            }
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "未找到可用的邮件应用", Toast.LENGTH_SHORT).show();
        }
    }

    public static void dialTel(Context ctx, String number) {
        if (ctx == null || number == null || number.trim().isEmpty()) return;
        try {
            Intent it = new Intent(Intent.ACTION_DIAL, Uri.parse("tel:" + Uri.encode(number.trim())));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "未找到可用的拨号应用", Toast.LENGTH_SHORT).show();
        }
    }

    // ---------------------------------------------------------------------
    // vCard / MECARD contact card
    // ---------------------------------------------------------------------
    public static final class ContactInfo {
        public String name = "";
        public String org = "";
        public String address = "";
        public final List<String> phones = new ArrayList<>();
        public final List<String> emails = new ArrayList<>();
        public String raw = "";
    }

    private static String unescapeVcard(String s) {
        if (s == null) return "";
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '\\' && i + 1 < s.length()) {
                char n = s.charAt(i + 1);
                if (n == 'n' || n == 'N') { out.append('\n'); i++; }
                else if (n == ',' || n == ';' || n == ':' || n == '\\') { out.append(n); i++; }
                else out.append(c);
            } else {
                out.append(c);
            }
        }
        return out.toString();
    }

    public static ContactInfo parseContact(String raw) {
        if (raw == null) return null;
        String s = raw.trim();
        String upper = s.toUpperCase(Locale.US);
        if (upper.startsWith("BEGIN:VCARD") || upper.contains("BEGIN:VCARD")) {
            return parseVcard(s);
        }
        if (upper.startsWith("MECARD:")) {
            return parseMecard(s.substring(7));
        }
        return null;
    }

    private static ContactInfo parseVcard(String s) {
        try {
            ContactInfo info = new ContactInfo();
            info.raw = s;
            // Unfold folded lines (RFC 2425: CRLF + space/tab)
            String unfolded = s.replaceAll("\\r?\\n[ \\t]", "");
            String[] lines = unfolded.split("\\r?\\n");
            String nField = "";
            for (int i = 0; i < lines.length; i++) {
                String line = lines[i].trim();
                if (line.isEmpty()) continue;
                String up = line.toUpperCase(Locale.US);
                if (up.startsWith("END:VCARD")) break;
                int colon = findUnescaped(line, ':');
                if (colon <= 0) continue;
                String left = line.substring(0, colon).toUpperCase(Locale.US);
                String value = line.substring(colon + 1).trim();
                String baseKey = left;
                int semi = baseKey.indexOf(';');
                if (semi >= 0) baseKey = baseKey.substring(0, semi);
                int dot = baseKey.indexOf('.');
                if (dot >= 0) baseKey = baseKey.substring(dot + 1);
                if (baseKey.equals("FN")) {
                    if (info.name.isEmpty()) info.name = unescapeVcard(value);
                } else if (baseKey.equals("N")) {
                    nField = unescapeVcard(value);
                } else if (baseKey.equals("TEL")) {
                    addIfAbsent(info.phones, unescapeVcard(value));
                } else if (baseKey.equals("EMAIL")) {
                    addIfAbsent(info.emails, unescapeVcard(value));
                } else if (baseKey.equals("ORG")) {
                    if (info.org.isEmpty()) info.org = unescapeVcard(value).replace(";", " ");
                } else if (baseKey.equals("ADR")) {
                    if (info.address.isEmpty()) {
                        String[] parts = value.split(";");
                        StringBuilder sb = new StringBuilder();
                        for (int k = 0; k < parts.length; k++) {
                            String p = unescapeVcard(parts[k]).trim();
                            if (p.isEmpty()) continue;
                            if (sb.length() > 0) sb.append(' ');
                            sb.append(p);
                        }
                        info.address = sb.toString();
                    }
                }
            }
            if (info.name.isEmpty() && !nField.isEmpty()) {
                String[] parts = nField.split(";");
                StringBuilder sb = new StringBuilder();
                if (parts.length > 1 && !parts[1].trim().isEmpty()) sb.append(parts[1].trim());
                for (int i = 0; i < parts.length && parts.length > 1; i++) {
                    if (i != 1 && !parts[i].trim().isEmpty()) {
                        if (sb.length() > 0) sb.append(' ');
                        sb.append(parts[i].trim());
                    }
                }
                info.name = sb.toString();
            }
            if (info.name.isEmpty() && info.phones.isEmpty() && info.emails.isEmpty()
                    && info.org.isEmpty() && info.address.isEmpty()) {
                return null;
            }
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static ContactInfo parseMecard(String body) {
        try {
            ContactInfo info = new ContactInfo();
            info.raw = "MECARD:" + body;
            List<String> tokens = splitUnescaped(body, ';');
            for (int i = 0; i < tokens.size(); i++) {
                String tok = tokens.get(i);
                if (tok.isEmpty()) continue;
                int colon = findUnescaped(tok, ':');
                if (colon <= 0) continue;
                String key = tok.substring(0, colon).trim().toUpperCase(Locale.US);
                String value = unescapeVcard(tok.substring(colon + 1).trim());
                if (key.equals("N")) {
                    if (info.name.isEmpty()) info.name = value;
                } else if (key.equals("TEL")) {
                    addIfAbsent(info.phones, value);
                } else if (key.equals("EMAIL")) {
                    addIfAbsent(info.emails, value);
                } else if (key.equals("ORG")) {
                    if (info.org.isEmpty()) info.org = value;
                } else if (key.equals("ADR")) {
                    if (info.address.isEmpty()) info.address = value;
                }
            }
            if (info.name.isEmpty() && info.phones.isEmpty() && info.emails.isEmpty()
                    && info.org.isEmpty() && info.address.isEmpty()) {
                return null;
            }
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int findUnescaped(String s, char target) {
        boolean esc = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (esc) { esc = false; continue; }
            if (c == '\\') { esc = true; continue; }
            if (c == target) return i;
        }
        return -1;
    }

    private static List<String> splitUnescaped(String s, char sep) {
        List<String> out = new ArrayList<>();
        StringBuilder cur = new StringBuilder();
        boolean esc = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (esc) { cur.append(c); esc = false; continue; }
            if (c == '\\') { cur.append(c); esc = true; continue; }
            if (c == sep) { out.add(cur.toString()); cur.setLength(0); }
            else cur.append(c);
        }
        if (cur.length() > 0) out.add(cur.toString());
        return out;
    }

    private static void addIfAbsent(List<String> list, String v) {
        if (v == null) return;
        String t = v.trim();
        if (t.isEmpty()) return;
        if (!list.contains(t)) list.add(t);
    }

    public static void insertContact(Context ctx, ContactInfo info) {
        if (ctx == null || info == null) return;
        try {
            Intent it = new Intent(Intent.ACTION_INSERT);
            it.setData(ContactsContract.Contacts.CONTENT_URI);
            if (!info.name.isEmpty()) it.putExtra(ContactsContract.Intents.Insert.NAME, info.name);
            if (!info.phones.isEmpty()) it.putExtra(ContactsContract.Intents.Insert.PHONE, info.phones.get(0));
            if (info.phones.size() > 1) it.putExtra(ContactsContract.Intents.Insert.SECONDARY_PHONE, info.phones.get(1));
            if (!info.emails.isEmpty()) it.putExtra(ContactsContract.Intents.Insert.EMAIL, info.emails.get(0));
            if (info.emails.size() > 1) it.putExtra(ContactsContract.Intents.Insert.SECONDARY_EMAIL, info.emails.get(1));
            if (!info.org.isEmpty()) it.putExtra(ContactsContract.Intents.Insert.COMPANY, info.org);
            if (!info.address.isEmpty()) it.putExtra(ContactsContract.Intents.Insert.POSTAL, info.address);
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "无法打开通讯录应用", Toast.LENGTH_SHORT).show();
        }
    }

    // ---------------------------------------------------------------------
    // iCalendar VEVENT card
    // ---------------------------------------------------------------------
    public static final class CalendarInfo {
        public String title = "";
        public String location = "";
        public String description = "";
        public long startMillis = 0L;
        public long endMillis = 0L;
        public boolean allDay = false;
        public String raw = "";
    }

    public static CalendarInfo parseCalendar(String raw) {
        if (raw == null) return null;
        try {
            String s = raw.trim();
            String upper = s.toUpperCase(Locale.US);
            if (!upper.startsWith("BEGIN:VCALENDAR") && !upper.contains("BEGIN:VEVENT")) return null;
            String unfolded = s.replaceAll("\\r?\\n[ \\t]", "");
            String[] lines = unfolded.split("\\r?\\n");
            CalendarInfo info = new CalendarInfo();
            info.raw = s;
            boolean inEvent = false;
            String title = "";
            String location = "";
            String desc = "";
            String dtStart = "";
            String dtEnd = "";
            for (int i = 0; i < lines.length; i++) {
                String line = lines[i].trim();
                if (line.isEmpty()) continue;
                String up = line.toUpperCase(Locale.US);
                if (up.equals("BEGIN:VEVENT")) { inEvent = true; continue; }
                if (up.equals("END:VEVENT")) { inEvent = false; continue; }
                if (!inEvent && upper.contains("BEGIN:VEVENT")) {
                    // parse properties regardless once we see VEVENT markers
                }
                int colon = line.indexOf(':');
                if (colon <= 0) continue;
                String left = line.substring(0, colon).toUpperCase(Locale.US);
                String value = line.substring(colon + 1).trim();
                String base = left;
                int semi = base.indexOf(';');
                if (semi >= 0) base = base.substring(0, semi);
                if (base.equals("SUMMARY")) {
                    if (title.isEmpty()) title = unescapeVcard(value);
                } else if (base.equals("LOCATION")) {
                    if (location.isEmpty()) location = unescapeVcard(value);
                } else if (base.equals("DESCRIPTION")) {
                    if (desc.isEmpty()) desc = unescapeVcard(value);
                } else if (base.equals("DTSTART")) {
                    if (dtStart.isEmpty()) dtStart = value;
                } else if (base.equals("DTEND")) {
                    if (dtEnd.isEmpty()) dtEnd = value;
                }
            }
            if (title.isEmpty() && dtStart.isEmpty()) return null;
            info.title = title.isEmpty() ? "日历事件" : title;
            info.location = location;
            info.description = desc;
            long start = parseIcsDate(dtStart);
            if (start <= 0L) start = System.currentTimeMillis() + 3600_000L;
            info.startMillis = start;
            boolean dateOnly = dtStart.matches("\\d{8}");
            info.allDay = dateOnly;
            long end = parseIcsDate(dtEnd);
            if (end <= start) {
                end = dateOnly ? start + 24 * 3600_000L : start + 3600_000L;
            }
            info.endMillis = end;
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static long parseIcsDate(String v) {
        if (v == null) return 0L;
        String s = v.trim();
        try {
            if (s.matches("\\d{8}")) {
                SimpleDateFormat f = new SimpleDateFormat("yyyyMMdd", Locale.US);
                f.setLenient(true);
                return f.parse(s).getTime();
            }
            if (s.matches("\\d{8}T\\d{6}Z")) {
                SimpleDateFormat f = new SimpleDateFormat("yyyyMMdd'T'HHmmss'Z'", Locale.US);
                f.setTimeZone(TimeZone.getTimeZone("UTC"));
                f.setLenient(true);
                return f.parse(s).getTime();
            }
            if (s.matches("\\d{8}T\\d{6}")) {
                SimpleDateFormat f = new SimpleDateFormat("yyyyMMdd'T'HHmmss", Locale.US);
                f.setLenient(true);
                return f.parse(s).getTime();
            }
            if (s.matches("\\d{8}T\\d{4}")) {
                SimpleDateFormat f = new SimpleDateFormat("yyyyMMdd'T'HHmm", Locale.US);
                f.setLenient(true);
                return f.parse(s).getTime();
            }
        } catch (Throwable ignored) {}
        return 0L;
    }

    public static String formatDateTime(long millis) {
        try {
            SimpleDateFormat f = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.US);
            return f.format(new Date(millis));
        } catch (Throwable e) {
            return String.valueOf(millis);
        }
    }

    public static void insertCalendar(Context ctx, CalendarInfo info) {
        if (ctx == null || info == null) return;
        try {
            Intent it = new Intent(Intent.ACTION_INSERT);
            it.setData(CalendarContract.Events.CONTENT_URI);
            it.putExtra(CalendarContract.Events.TITLE, info.title);
            if (!info.location.isEmpty()) {
                it.putExtra(CalendarContract.Events.EVENT_LOCATION, info.location);
            }
            if (!info.description.isEmpty()) {
                it.putExtra(CalendarContract.Events.DESCRIPTION, info.description);
            }
            it.putExtra(CalendarContract.EXTRA_EVENT_BEGIN_TIME, info.startMillis);
            long end = info.endMillis > info.startMillis ? info.endMillis : info.startMillis + 3600_000L;
            it.putExtra(CalendarContract.EXTRA_EVENT_END_TIME, end);
            it.putExtra(CalendarContract.EXTRA_EVENT_ALL_DAY, info.allDay);
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "无法打开日历应用", Toast.LENGTH_SHORT).show();
        }
    }

    // ---------------------------------------------------------------------
    // Technical text: JSON / Base64 / URL-encoded
    // ---------------------------------------------------------------------
    public static final class TechInfo {
        public boolean isJson = false;
        public String jsonPretty = "";
        public boolean isBase64 = false;
        public String base64Decoded = "";
        public boolean isUrlEncoded = false;
        public String urlDecoded = "";
        public boolean hasAny() { return isJson || isBase64 || isUrlEncoded; }
    }

    public static TechInfo analyzeTechText(String raw) {
        TechInfo info = new TechInfo();
        if (raw == null) return info;
        String s = raw.trim();
        if (s.length() < 4) return info;

        // JSON
        try {
            char first = s.charAt(0);
            char last = s.charAt(s.length() - 1);
            if (first == '{' && last == '}') {
                org.json.JSONObject obj = new org.json.JSONObject(s);
                info.jsonPretty = obj.toString(2);
                info.isJson = true;
            } else if (first == '[' && last == ']') {
                org.json.JSONArray arr = new org.json.JSONArray(s);
                info.jsonPretty = arr.toString(2);
                info.isJson = true;
            }
        } catch (Throwable ignored) {}

        // URL encoded
        if (URL_ENC_RE.matcher(s).find()) {
            try {
                String decoded = percentDecode(s);
                if (decoded != null && !decoded.equals(s)) {
                    info.urlDecoded = decoded;
                    info.isUrlEncoded = true;
                }
            } catch (Throwable ignored) {}
        }

        // Base64 (only when the string looks like base64 and decodes to printable UTF-8)
        String compact = s.replaceAll("\\s+", "");
        if (!info.isJson && compact.length() >= 8 && compact.length() <= 8192
                && BASE64_RE.matcher(compact).matches()) {
            String padded = compact;
            int mod = padded.length() % 4;
            if (mod == 1) {
                // invalid base64 length
            } else {
                if (mod != 0) {
                    StringBuilder sb = new StringBuilder(padded);
                    while (sb.length() % 4 != 0) sb.append('=');
                    padded = sb.toString();
                }
                String decoded = tryDecodePrintableBase64(padded);
                if (decoded != null && looksLikeReadableText(decoded)) {
                    info.base64Decoded = decoded;
                    info.isBase64 = true;
                }
            }
        }
        return info;
    }

    private static String tryDecodePrintableBase64(String padded) {
        byte[] bytes = null;
        try {
            bytes = Base64.decode(padded, Base64.DEFAULT);
        } catch (Throwable t1) {
            try {
                String urlSafe = padded.replace('-', '+').replace('_', '/');
                bytes = Base64.decode(urlSafe, Base64.DEFAULT);
            } catch (Throwable t2) {
                return null;
            }
        }
        if (bytes == null || bytes.length == 0) return null;
        try {
            CharsetDecoder dec = Charset.forName("UTF-8").newDecoder();
            dec.onMalformedInput(CodingErrorAction.REPORT);
            dec.onUnmappableCharacter(CodingErrorAction.REPORT);
            CharBuffer cb = dec.decode(ByteBuffer.wrap(bytes));
            return cb.toString();
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean looksLikeReadableText(String text) {
        if (text == null || text.isEmpty()) return false;
        int len = text.length();
        int printable = 0;
        int alnum = 0;
        for (int i = 0; i < len; i++) {
            char c = text.charAt(i);
            if (c == '\n' || c == '\r' || c == '\t' || (c >= 0x20 && c != 0x7F)) {
                printable++;
            }
            if (Character.isLetterOrDigit(c)) alnum++;
        }
        if (printable < len) return false;
        if ((double) printable / (double) len < 0.98d) return false;
        return alnum >= Math.max(1, len / 3);
    }

    /** Percent-decode manually preserving '+' characters. */
    public static String percentDecode(String s) throws Exception {
        if (s == null) return null;
        byte[] bytes = s.getBytes("UTF-8");
        ByteArrayOutputStream out = new ByteArrayOutputStream(bytes.length);
        for (int i = 0; i < bytes.length; i++) {
            byte b = bytes[i];
            if (b == '%' && i + 2 < bytes.length) {
                int hi = hexVal(bytes[i + 1]);
                int lo = hexVal(bytes[i + 2]);
                if (hi >= 0 && lo >= 0) {
                    out.write((hi << 4) | lo);
                    i += 2;
                    continue;
                }
            }
            out.write(b);
        }
        return new String(out.toByteArray(), "UTF-8");
    }

    private static int hexVal(byte b) {
        if (b >= '0' && b <= '9') return b - '0';
        if (b >= 'a' && b <= 'f') return b - 'a' + 10;
        if (b >= 'A' && b <= 'F') return b - 'A' + 10;
        return -1;
    }

    // ---------------------------------------------------------------------
    // Wi-Fi / TOTP / Geo (unchanged public API)
    // ---------------------------------------------------------------------
    public static final class WifiInfoParsed {
        public String ssid = "";
        public String password = "";
        public String type = "WPA";
        public boolean hidden = false;
    }

    public static WifiInfoParsed parseWifi(String raw) {
        if (raw == null || !raw.trim().toUpperCase(Locale.US).startsWith("WIFI:")) return null;
        String body = raw.trim().substring(5);
        WifiInfoParsed info = new WifiInfoParsed();
        StringBuilder cur = new StringBuilder();
        List<String> tokens = new ArrayList<>();
        boolean esc = false;
        for (int i = 0; i < body.length(); i++) {
            char c = body.charAt(i);
            if (esc) {
                cur.append(c);
                esc = false;
            } else if (c == '\\') {
                esc = true;
            } else if (c == ';') {
                tokens.add(cur.toString());
                cur.setLength(0);
            } else {
                cur.append(c);
            }
        }
        if (cur.length() > 0) tokens.add(cur.toString());
        for (String tok : tokens) {
            if (tok.startsWith("S:")) info.ssid = tok.substring(2);
            else if (tok.startsWith("P:")) info.password = tok.substring(2);
            else if (tok.startsWith("T:")) info.type = tok.substring(2).toUpperCase(Locale.US);
            else if (tok.startsWith("H:")) info.hidden = "true".equalsIgnoreCase(tok.substring(2));
        }
        return info.ssid.isEmpty() ? null : info;
    }

    public static void connectWifiSmart(Context ctx, WifiInfoParsed wifi) {
        if (ctx == null || wifi == null) return;
        if (!wifi.password.isEmpty()) {
            copyText(ctx, "Wi-Fi密码", wifi.password);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            try {
                WifiNetworkSuggestion.Builder b = new WifiNetworkSuggestion.Builder()
                        .setSsid(wifi.ssid)
                        .setIsHiddenSsid(wifi.hidden);
                if (!wifi.password.isEmpty() && !"NOPASS".equals(wifi.type)) {
                    b.setWpa2Passphrase(wifi.password);
                }
                List<WifiNetworkSuggestion> list = new ArrayList<>();
                list.add(b.build());
                WifiManager wm = (WifiManager) ctx.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
                if (wm != null) {
                    wm.addNetworkSuggestions(list);
                }
                Toast.makeText(ctx, "已添加 Wi-Fi「" + wifi.ssid + "」建议" +
                        (wifi.password.isEmpty() ? "" : "（密码已复制）"), Toast.LENGTH_LONG).show();
                Intent panel = new Intent(Settings.Panel.ACTION_INTERNET_CONNECTIVITY);
                panel.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                ctx.startActivity(panel);
                return;
            } catch (Throwable ignored) {}
        }
        try {
            Intent it = new Intent(Settings.ACTION_WIFI_SETTINGS);
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
            Toast.makeText(ctx, "密码已复制，请在 Wi-Fi 设置中连接 " + wifi.ssid, Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {}
    }

    public static final class OtpInfo {
        public String type = "TOTP";
        public String issuer = "";
        public String account = "";
        public String secret = "";
        public String digits = "6";
        public String period = "30";
        public String algorithm = "SHA1";
    }

    public static OtpInfo parseOtp(String raw) {
        if (raw == null || !raw.trim().toLowerCase(Locale.US).startsWith("otpauth://")) return null;
        try {
            Uri uri = Uri.parse(raw.trim());
            OtpInfo info = new OtpInfo();
            info.type = uri.getHost() == null ? "TOTP" : uri.getHost().toUpperCase(Locale.US);
            if (!"TOTP".equals(info.type)) return null;
            String label = uri.getPath() == null ? "" : uri.getPath();
            if (label.startsWith("/")) label = label.substring(1);
            try { label = java.net.URLDecoder.decode(label, "UTF-8"); } catch (Exception ignored) {}
            int colon = label.indexOf(':');
            if (colon >= 0) {
                info.issuer = label.substring(0, colon).trim();
                info.account = label.substring(colon + 1).trim();
            } else {
                info.account = label.trim();
            }
            String qIssuer = uri.getQueryParameter("issuer");
            if (qIssuer != null && !qIssuer.isEmpty()) info.issuer = qIssuer;
            String secret = uri.getQueryParameter("secret");
            if (secret == null || secret.isEmpty()) return null;
            info.secret = secret;
            String d = uri.getQueryParameter("digits");
            if (d != null && !d.isEmpty()) info.digits = d;
            String p = uri.getQueryParameter("period");
            if (p != null && !p.isEmpty()) info.period = p;
            String a = uri.getQueryParameter("algorithm");
            if (a != null && !a.isEmpty()) info.algorithm = a.toUpperCase(Locale.US);
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static final class GeoInfo {
        public final String lat;
        public final String lng;
        public final String query;
        public GeoInfo(String lat, String lng, String query) {
            this.lat = lat; this.lng = lng; this.query = query;
        }
    }

    public static GeoInfo parseGeo(String raw) {
        if (raw == null || !raw.trim().toLowerCase(Locale.US).startsWith("geo:")) return null;
        try {
            String body = raw.trim().substring(4);
            String query = "";
            int qIdx = body.indexOf('?');
            if (qIdx >= 0) {
                String qs = body.substring(qIdx + 1);
                body = body.substring(0, qIdx);
                if (qs.startsWith("q=")) query = java.net.URLDecoder.decode(qs.substring(2), "UTF-8");
            }
            String[] coords = body.split(",");
            if (coords.length >= 2) {
                return new GeoInfo(coords[0].trim(), coords[1].trim(), query);
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static void openAlipay(Context ctx, String url) {
        if (ctx == null || url == null) return;
        try {
            String scheme = url.toLowerCase(Locale.US).startsWith("alipay")
                    ? url
                    : "alipays://platformapi/startapp?saId=10000007&qrcode=" + Uri.encode(url);
            Intent it = new Intent(Intent.ACTION_VIEW, Uri.parse(scheme));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "未检测到支付宝客户端，尝试使用浏览器打开", Toast.LENGTH_SHORT).show();
            openUrl(ctx, url);
        }
    }

    public static void openGeoMap(Context ctx, GeoInfo geo) {
        if (ctx == null || geo == null) return;
        try {
            String label = geo.query.isEmpty() ? (geo.lat + "," + geo.lng) : geo.query;
            Uri uri = Uri.parse("geo:" + geo.lat + "," + geo.lng + "?q=" + geo.lat + "," + geo.lng + "(" + Uri.encode(label) + ")");
            Intent it = new Intent(Intent.ACTION_VIEW, uri);
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(Intent.createChooser(it, "选择地图应用"));
        } catch (Throwable e) {
            Toast.makeText(ctx, "未找到可用的地图应用", Toast.LENGTH_SHORT).show();
        }
    }

    public static void openUrl(Context ctx, String url) {
        if (ctx == null || url == null) return;
        try {
            Intent it = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable e) {
            Toast.makeText(ctx, "无法打开链接", Toast.LENGTH_SHORT).show();
        }
    }

    public static void copyText(Context ctx, String label, String text) {
        if (ctx == null || text == null) return;
        try {
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText(label, text));
            }
        } catch (Throwable ignored) {}
    }
}
