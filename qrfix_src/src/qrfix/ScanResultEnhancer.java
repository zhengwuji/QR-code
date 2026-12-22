package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.util.List;

/**
 * Injects an intelligent offline analysis & quick-action card into ScanResultActivity:
 * - URL security warnings (short links, raw IP, HTTP, punycode, apk/exe)
 * - Main-domain phishing heuristics + user-defined domain blacklist (red alert)
 * - Pure-offline build hint (INTERNET permission probe) + highlighted clean-link copy
 * - URL tracker cleaner (strips utm_*, spm, fbclid, etc.)
 * - Alipay direct open (qr.alipay.com / alipays://)
 * - Wi-Fi smart connect (Android 10+ WifiNetworkSuggestion + panel + password copy)
 * - 2FA / TOTP (otpauth://): live code, countdown, copy code, save to local 2FA list
 * - China express carrier detection (offline pattern guess) + copy number
 * - vCard / MECARD contact card + insert into contacts
 * - VEVENT calendar card + insert into calendar
 * - SMSTO/sms/mailto/tel structured card + quick launch
 * - Technical text: JSON pretty / Base64 decode / URL decode viewer
 * - Geo location smart map launcher
 * - Quick button to open QrStudioActivity (Beautify / HD Export)
 */
public final class ScanResultEnhancer {

    public static void enhance(final Activity act) {
        if (act == null) return;
        try {
            final String raw = HostBridge.extractScanResultRaw(act);
            if (raw == null || raw.trim().isEmpty()) return;
            try { ScanOverlayManager.vibrateFeedback(act); } catch (Throwable ignored) {}
            try { ScanOverlayManager.playBeepIfEnabled(act); } catch (Throwable ignored) {}

            int bottomAdId = act.getResources().getIdentifier("view_bottom_ad", "id", act.getPackageName());
            View anchor = bottomAdId != 0 ? act.findViewById(bottomAdId) : null;
            if (anchor == null) return;

            // Reuse view_bottom_ad container (which was visibility=gone for removed ads!)
            if (!(anchor instanceof ViewGroup)) return;
            ViewGroup container = (ViewGroup) anchor;
            if (container.findViewWithTag("qrfix_smart_card") != null) return;

            // Hide old ad children inside view_bottom_ad
            for (int i = 0; i < container.getChildCount(); i++) {
                container.getChildAt(i).setVisibility(View.GONE);
            }

            final boolean night = QrConfig.isNightMode(act);
            final LinearLayout card = new LinearLayout(act);
            card.setTag("qrfix_smart_card");
            card.setOrientation(LinearLayout.VERTICAL);
            int pad = QrConfig.dp(act, 14);
            card.setPadding(pad, pad, pad, pad);

            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(QrConfig.dp(act, 14));
            bg.setColor(night ? 0xFF1E2228 : 0xFFFFFFFF);
            bg.setStroke(QrConfig.dp(act, 1), night ? 0xFF333B46 : 0xFFE2E8F0);
            card.setBackground(bg);

            ViewGroup.MarginLayoutParams cardLp = new ViewGroup.MarginLayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            int hm = QrConfig.dp(act, 16);
            int vm = QrConfig.dp(act, 12);
            cardLp.setMargins(hm, vm, hm, 0);
            card.setLayoutParams(cardLp);

            int textPrimary = night ? 0xFFEEEEEE : 0xFF1A202C;
            int textSecondary = night ? 0xFFA0AEC0 : 0xFF5A6578;
            boolean hasSpecial = false;
            boolean hasStrongType = false;

            // -------------------------------------------------------------
            // 1. 2FA / TOTP with live code + countdown
            // -------------------------------------------------------------
            final SmartAnalyzer.OtpInfo otp = SmartAnalyzer.parseOtp(raw);
            final boolean[] hasOtp = {false};
            if (otp != null) {
                hasSpecial = true;
                hasStrongType = true;
                hasOtp[0] = true;
                addHeader(act, card, "🔐 2FA / " + otp.type + " 身份验证器密钥", 0xFF7B4DFF);
                addInfoLine(act, card, "发行方：" + (otp.issuer.isEmpty() ? "未指定" : otp.issuer), textPrimary);
                addInfoLine(act, card, "账  号：" + (otp.account.isEmpty() ? "未指定" : otp.account), textPrimary);
                addInfoLine(act, card, "参  数：" + otp.algorithm + " · " + otp.digits + "位 · " + otp.period + "秒", textSecondary);

                final int otpDigits = TotpHelper.parseDigits(otp.digits, 6);
                final long otpPeriod = TotpHelper.parsePeriod(otp.period, 30L);
                final TextView tvCode = new TextView(act);
                tvCode.setTextSize(28f);
                tvCode.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
                tvCode.setTextColor(0xFF7B4DFF);
                tvCode.setGravity(Gravity.CENTER);
                tvCode.setPadding(0, QrConfig.dp(act, 6), 0, 0);
                card.addView(tvCode);

                final TextView tvCountdown = new TextView(act);
                tvCountdown.setTextSize(12f);
                tvCountdown.setTextColor(textSecondary);
                tvCountdown.setGravity(Gravity.CENTER);
                tvCountdown.setPadding(0, 0, 0, QrConfig.dp(act, 4));
                card.addView(tvCountdown);

                final Handler otpHandler = new Handler(Looper.getMainLooper());
                final Runnable otpTick = new Runnable() {
                    @Override public void run() {
                        String code = TotpHelper.currentCode(otp.secret, otp.algorithm, otpDigits, otpPeriod);
                        if (code.isEmpty()) {
                            tvCode.setText("无效密钥");
                        } else {
                            tvCode.setText(TotpHelper.formatCode(code));
                        }
                        int rem = TotpHelper.remainingSeconds(otpPeriod);
                        tvCountdown.setText("动态验证码 · 剩余 " + rem + " 秒自动刷新（纯本地计算）");
                        otpHandler.postDelayed(this, 1000L);
                    }
                };
                card.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                    @Override public void onViewAttachedToWindow(View v) {
                        otpHandler.removeCallbacks(otpTick);
                        otpHandler.post(otpTick);
                    }
                    @Override public void onViewDetachedFromWindow(View v) {
                        otpHandler.removeCallbacks(otpTick);
                    }
                });
                otpHandler.post(otpTick);

                final TextView tvSecret = addInfoLine(act, card, "密  钥：••••••••••••（点击下方显示）", 0xFFD97706);
                final boolean[] revealed = {false};

                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "显示/隐藏密钥", 0xFF475569, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        revealed[0] = !revealed[0];
                        tvSecret.setText(revealed[0] ? ("密  钥：" + otp.secret) : "密  钥：••••••••••••（已隐藏）");
                    }
                }));
                row.addView(makeActionBtn(act, "复制 Secret", 0xFF7B4DFF, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.copyText(act, "2FA Secret", otp.secret);
                        Toast.makeText(act, "已复制 2FA 密钥", Toast.LENGTH_SHORT).show();
                    }
                }));
                card.addView(row);

                LinearLayout row2 = makeBtnRow(act);
                row2.addView(makeActionBtn(act, "复制动态码", 0xFF1CAB70, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        String c = TotpHelper.currentCode(otp.secret, otp.algorithm, otpDigits, otpPeriod);
                        if (c.isEmpty()) {
                            Toast.makeText(act, "密钥无效，无法计算动态码", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        SmartAnalyzer.copyText(act, "2FA动态码", c);
                        Toast.makeText(act, "已复制动态码 " + TotpHelper.formatCode(c), Toast.LENGTH_SHORT).show();
                    }
                }));
                row2.addView(makeActionBtn(act, "保存到本地2FA列表", 0xFF7C3AED, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        QrConfig.Local2fa entry = new QrConfig.Local2fa(
                                otp.issuer, otp.account, otp.secret, otp.digits,
                                otp.period, otp.algorithm, raw, System.currentTimeMillis());
                        if (QrConfig.addLocal2fa(act, entry)) {
                            Toast.makeText(act, "已保存到本地 2FA 列表（可在工具箱/历史页打开 2FA 验证器）",
                                    Toast.LENGTH_LONG).show();
                        } else {
                            Toast.makeText(act, "该 2FA 条目已存在", Toast.LENGTH_SHORT).show();
                        }
                    }
                }));
                card.addView(row2);
            }

            // -------------------------------------------------------------
            // 2. Wi-Fi
            // -------------------------------------------------------------
            final SmartAnalyzer.WifiInfoParsed wifi = SmartAnalyzer.parseWifi(raw);
            if (wifi != null) {
                hasSpecial = true;
                hasStrongType = true;
                addHeader(act, card, "📶 Wi-Fi 快捷连接", 0xFF1CAB70);
                addInfoLine(act, card, "网络名：" + wifi.ssid + " (" + wifi.type + ")", textPrimary);
                if (!wifi.password.isEmpty()) {
                    addInfoLine(act, card, "密  码：" + wifi.password, textSecondary);
                }
                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "一键连接 Wi-Fi", 0xFF1CAB70, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.connectWifiSmart(act, wifi);
                    }
                }));
                if (!wifi.password.isEmpty()) {
                    row.addView(makeActionBtn(act, "复制密码", 0xFF3B82F6, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "Wi-Fi密码", wifi.password);
                            Toast.makeText(act, "已复制 Wi-Fi 密码", Toast.LENGTH_SHORT).show();
                        }
                    }));
                }
                card.addView(row);
            }

            // -------------------------------------------------------------
            // 3. Contact: vCard / MECARD
            // -------------------------------------------------------------
            final SmartAnalyzer.ContactInfo contact = SmartAnalyzer.parseContact(raw);
            if (contact != null) {
                hasSpecial = true;
                hasStrongType = true;
                addHeader(act, card, "👤 名片联系人", 0xFF0EA5E9);
                if (!contact.name.isEmpty()) addInfoLine(act, card, "姓  名：" + contact.name, textPrimary);
                if (!contact.org.isEmpty()) addInfoLine(act, card, "公  司：" + contact.org, textPrimary);
                if (!contact.phones.isEmpty()) {
                    addInfoLine(act, card, "电  话：" + joinList(contact.phones, " / "), textPrimary);
                }
                if (!contact.emails.isEmpty()) {
                    addInfoLine(act, card, "邮  箱：" + joinList(contact.emails, " / "), textSecondary);
                }
                if (!contact.address.isEmpty()) addInfoLine(act, card, "地  址：" + contact.address, textSecondary);
                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "存入通讯录", 0xFF0EA5E9, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.insertContact(act, contact);
                    }
                }));
                if (!contact.phones.isEmpty()) {
                    row.addView(makeActionBtn(act, "复制电话", 0xFF3B82F6, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "名片电话", contact.phones.get(0));
                            Toast.makeText(act, "已复制电话号码", Toast.LENGTH_SHORT).show();
                        }
                    }));
                }
                card.addView(row);
            }

            // -------------------------------------------------------------
            // 4. Calendar: VEVENT
            // -------------------------------------------------------------
            final SmartAnalyzer.CalendarInfo cal = SmartAnalyzer.parseCalendar(raw);
            if (cal != null) {
                hasSpecial = true;
                hasStrongType = true;
                addHeader(act, card, "📅 日历日程", 0xFF3B82F6);
                addInfoLine(act, card, "标  题：" + cal.title, textPrimary);
                String range = SmartAnalyzer.formatDateTime(cal.startMillis) + " - "
                        + SmartAnalyzer.formatDateTime(cal.endMillis);
                addInfoLine(act, card, "时  间：" + range + (cal.allDay ? "（全天）" : ""), textPrimary);
                if (!cal.location.isEmpty()) addInfoLine(act, card, "地  点：" + cal.location, textSecondary);
                if (!cal.description.isEmpty()) {
                    String d = cal.description;
                    if (d.length() > 300) d = d.substring(0, 300) + "…";
                    addInfoLine(act, card, "描  述：" + d, textSecondary);
                }
                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "加入系统日历", 0xFF3B82F6, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.insertCalendar(act, cal);
                    }
                }));
                card.addView(row);
            }

            // -------------------------------------------------------------
            // 5. Structured URI: SMSTO / sms: / mailto: / tel:
            // -------------------------------------------------------------
            final SmartAnalyzer.StructuredInfo struct = SmartAnalyzer.parseStructured(raw);
            if (struct != null) {
                hasSpecial = true;
                hasStrongType = true;
                if ("sms".equals(struct.kind)) {
                    addHeader(act, card, "💬 短信内容", 0xFF16A34A);
                    if (!struct.number.isEmpty()) addInfoLine(act, card, "号  码：" + struct.number, textPrimary);
                    if (!struct.body.isEmpty()) addInfoLine(act, card, "内  容：" + struct.body, textSecondary);
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "打开短信应用", 0xFF16A34A, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.openSms(act, struct);
                        }
                    }));
                    if (!struct.body.isEmpty()) {
                        row.addView(makeActionBtn(act, "复制内容", 0xFF3B82F6, new View.OnClickListener() {
                            @Override public void onClick(View v) {
                                SmartAnalyzer.copyText(act, "短信内容", struct.body);
                                Toast.makeText(act, "已复制短信内容", Toast.LENGTH_SHORT).show();
                            }
                        }));
                    }
                    card.addView(row);
                } else if ("mailto".equals(struct.kind)) {
                    addHeader(act, card, "✉️ 邮件", 0xFF2563EB);
                    addInfoLine(act, card, "收件人：" + (struct.email.isEmpty() ? "未指定" : struct.email), textPrimary);
                    if (!struct.subject.isEmpty()) addInfoLine(act, card, "主  题：" + struct.subject, textPrimary);
                    if (!struct.body.isEmpty()) addInfoLine(act, card, "正  文：" + struct.body, textSecondary);
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "写邮件", 0xFF2563EB, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.openMail(act, struct);
                        }
                    }));
                    if (!struct.email.isEmpty()) {
                        row.addView(makeActionBtn(act, "复制邮箱", 0xFF3B82F6, new View.OnClickListener() {
                            @Override public void onClick(View v) {
                                SmartAnalyzer.copyText(act, "邮箱地址", struct.email);
                                Toast.makeText(act, "已复制邮箱地址", Toast.LENGTH_SHORT).show();
                            }
                        }));
                    }
                    card.addView(row);
                } else if ("tel".equals(struct.kind)) {
                    addHeader(act, card, "📞 电话号码", 0xFFEA580C);
                    addInfoLine(act, card, "号  码：" + struct.number, textPrimary);
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "拨打电话", 0xFFEA580C, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.dialTel(act, struct.number);
                        }
                    }));
                    row.addView(makeActionBtn(act, "复制号码", 0xFF3B82F6, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "电话号码", struct.number);
                            Toast.makeText(act, "已复制电话号码", Toast.LENGTH_SHORT).show();
                        }
                    }));
                    card.addView(row);
                }
            }

            // -------------------------------------------------------------
            // 6. Express tracking number (offline carrier detection)
            // -------------------------------------------------------------
            final SmartAnalyzer.ExpressInfo express = SmartAnalyzer.detectExpressCarrier(raw);
            if (express != null && !hasStrongType) {
                hasSpecial = true;
                hasStrongType = true;
                addHeader(act, card, "📦 快递单号识别（离线规则推测）", 0xFF0EA5E9);
                addInfoLine(act, card, "承运商：" + express.carrier, textPrimary);
                addInfoLine(act, card, "单  号：" + express.trackingNumber, textPrimary);
                addInfoLine(act, card, "说  明：" + express.note, textSecondary);
                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "复制单号", 0xFF0EA5E9, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.copyText(act, "快递单号", express.trackingNumber);
                        Toast.makeText(act, "已复制快递单号", Toast.LENGTH_SHORT).show();
                    }
                }));
                card.addView(row);
            }

            // -------------------------------------------------------------
            // 7. Geo location
            // -------------------------------------------------------------
            final SmartAnalyzer.GeoInfo geo = SmartAnalyzer.parseGeo(raw);
            if (geo != null) {
                hasSpecial = true;
                hasStrongType = true;
                addHeader(act, card, "📍 地理位置直达", 0xFF2563EB);
                addInfoLine(act, card, "坐标：" + geo.lat + ", " + geo.lng
                        + (geo.query.isEmpty() ? "" : (" (" + geo.query + ")")), textPrimary);
                LinearLayout row = makeBtnRow(act);
                row.addView(makeActionBtn(act, "在地图中打开", 0xFF2563EB, new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.openGeoMap(act, geo);
                    }
                }));
                card.addView(row);
            }

            // -------------------------------------------------------------
            // 8. URL Safety / Phishing / Blacklist / Tracker cleaner
            // -------------------------------------------------------------
            final SmartAnalyzer.UrlReport urlRep = SmartAnalyzer.analyzeUrl(act, raw);
            if (urlRep.isUrl) {
                hasSpecial = true;
                hasStrongType = true;
                if (urlRep.isAlipay) {
                    addHeader(act, card, "💳 支付宝二维码直达", 0xFF1677FF);
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "打开支付宝处理", 0xFF1677FF, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.openAlipay(act, urlRep.originalUrl);
                        }
                    }));
                    card.addView(row);
                }

                boolean risky = urlRep.blacklisted || urlRep.phishingRisk;
                int riskColor = night ? 0xFFFCA5A5 : 0xFFDC2626;
                if (urlRep.blacklisted) {
                    addHeader(act, card, "⛔ 命中用户域名黑名单", 0xFFDC2626);
                    addInfoLine(act, card, "该域名在你的自定义黑名单中，请勿输入账号密码或支付信息！", riskColor);
                }
                if (urlRep.phishingRisk) {
                    addHeader(act, card, "🎣 疑似钓鱼 / 仿冒域名", 0xFFEA580C);
                    addInfoLine(act, card, urlRep.phishingDetail, night ? 0xFFFDBA74 : 0xFFC2410C);
                }
                if (!urlRep.host.isEmpty()) {
                    addInfoLine(act, card, "主机：" + urlRep.host + "  ·  主域名：" + urlRep.mainDomain,
                            risky ? riskColor : textSecondary);
                }

                List<String> warns = urlRep.warnings;
                int shown = 0;
                for (int i = 0; i < warns.size(); i++) {
                    String w = warns.get(i);
                    if (w == null) continue;
                    if ((urlRep.blacklisted && w.startsWith("命中用户域名黑名单"))
                            || (urlRep.phishingRisk && w.startsWith("疑似钓鱼/仿冒域名"))) {
                        continue; // already shown in the prominent banners above
                    }
                    if (shown == 0) {
                        addHeader(act, card, "⚠️ 离线安全检测提醒", 0xFFEA580C);
                    }
                    addInfoLine(act, card, "• " + w, night ? 0xFFFDBA74 : 0xFFC2410C);
                    shown++;
                }
                if (shown == 0 && !risky && !urlRep.isAlipay) {
                    addHeader(act, card, "🛡️ 离线安全检测：HTTPS 正常链接", 0xFF1CAB70);
                }

                final boolean offlineOnly = !SmartAnalyzer.hasInternetPermission(act);
                if (offlineOnly) {
                    addInfoLine(act, card, "📴 纯离线版：点击将由系统浏览器打开，本应用不发起任何网络请求。",
                            textSecondary);
                }

                if (urlRep.strippedCount > 0) {
                    addInfoLine(act, card, "✨ 已识别 " + urlRep.strippedCount + " 个追踪参数，净化后：\n"
                            + urlRep.cleanedUrl, textSecondary);
                }
                if (offlineOnly) {
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "复制干净链接", 0xFF1CAB70, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "干净链接", urlRep.cleanedUrl);
                            Toast.makeText(act, "已复制干净链接", Toast.LENGTH_SHORT).show();
                        }
                    }));
                    row.addView(makeActionBtn(act, urlRep.strippedCount > 0 ? "浏览器打开净化链接" : "浏览器打开",
                            0xFF3B82F6, new View.OnClickListener() {
                                @Override public void onClick(View v) {
                                    SmartAnalyzer.openUrl(act, urlRep.cleanedUrl);
                                }
                            }));
                    card.addView(row);
                } else if (urlRep.strippedCount > 0) {
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "打开净化链接", 0xFF1CAB70, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.openUrl(act, urlRep.cleanedUrl);
                        }
                    }));
                    row.addView(makeActionBtn(act, "复制净化链接", 0xFF3B82F6, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "净化链接", urlRep.cleanedUrl);
                            Toast.makeText(act, "已复制净化后的干净链接", Toast.LENGTH_SHORT).show();
                        }
                    }));
                    card.addView(row);
                } else if (risky) {
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "复制原链接（勿访问）", 0xFF64748B, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            SmartAnalyzer.copyText(act, "原始链接", urlRep.originalUrl);
                            Toast.makeText(act, "已复制原始链接", Toast.LENGTH_SHORT).show();
                        }
                    }));
                    card.addView(row);
                }
            }

            // -------------------------------------------------------------
            // 9. Technical text: JSON / Base64 / URL-encoded
            // -------------------------------------------------------------
            if (!hasStrongType) {
                final SmartAnalyzer.TechInfo tech = SmartAnalyzer.analyzeTechText(raw);
                if (express != null && tech.isBase64) {
                    // Avoid accidental Base64 classification on tracking-number-like strings.
                    tech.isBase64 = false;
                    tech.base64Decoded = "";
                }
                if (tech.hasAny()) {
                    hasSpecial = true;
                    addHeader(act, card, "🧩 技术文本智能识别", 0xFF0891B2);
                    if (tech.isJson) addInfoLine(act, card, "• 检测到 JSON（可格式化查看）", textPrimary);
                    if (tech.isBase64) {
                        String preview = tech.base64Decoded.replace("\n", " ");
                        if (preview.length() > 80) preview = preview.substring(0, 80) + "…";
                        addInfoLine(act, card, "• 检测到 Base64 编码文本：" + preview, textSecondary);
                    }
                    if (tech.isUrlEncoded) {
                        String preview = tech.urlDecoded.replace("\n", " ");
                        if (preview.length() > 80) preview = preview.substring(0, 80) + "…";
                        addInfoLine(act, card, "• 检测到 URL 编码文本：" + preview, textSecondary);
                    }
                    LinearLayout row = makeBtnRow(act);
                    row.addView(makeActionBtn(act, "格式化 / 解码查看", 0xFF0891B2, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            showTechDialog(act, tech);
                        }
                    }));
                    card.addView(row);
                }
            }

            // -------------------------------------------------------------
            // 10. Always provide Beautify/Studio + copy original
            // -------------------------------------------------------------
            if (!hasSpecial) {
                addHeader(act, card, "✨ 快捷工具", 0xFF1CAB70);
            }
            LinearLayout utilRow = makeBtnRow(act);
            utilRow.addView(makeActionBtn(act, "美化 / 导出高清码", 0xFF0F766E, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    Intent it = new Intent(act, QrStudioActivity.class);
                    it.putExtra("qr_text", raw);
                    act.startActivity(it);
                }
            }));
            utilRow.addView(makeActionBtn(act, "复制原文", 0xFF475569, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    SmartAnalyzer.copyText(act, "扫码内容", raw);
                    Toast.makeText(act, "已复制到剪贴板", Toast.LENGTH_SHORT).show();
                }
            }));
            card.addView(utilRow);

            container.setVisibility(View.VISIBLE);
            container.addView(card);
        } catch (Throwable ignored) {}
    }

    private static String joinList(List<String> list, String sep) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append(sep);
            sb.append(list.get(i));
        }
        return sb.toString();
    }

    private static void showTechDialog(final Activity act, final SmartAnalyzer.TechInfo tech) {
        StringBuilder sb = new StringBuilder();
        if (tech.isJson) {
            sb.append("【JSON 格式化】\n").append(tech.jsonPretty).append("\n\n");
        }
        if (tech.isBase64) {
            sb.append("【Base64 解码】\n").append(tech.base64Decoded).append("\n\n");
        }
        if (tech.isUrlEncoded) {
            sb.append("【URL 解码】\n").append(tech.urlDecoded);
        }
        final String result = sb.toString().trim();
        if (result.isEmpty()) {
            Toast.makeText(act, "没有可展示的解码结果", Toast.LENGTH_SHORT).show();
            return;
        }
        boolean night = QrConfig.isNightMode(act);
        TextView tv = new TextView(act);
        tv.setText(result);
        tv.setTextSize(13f);
        tv.setTypeface(Typeface.MONOSPACE);
        tv.setTextColor(night ? 0xFFE5E7EB : 0xFF111827);
        tv.setTextIsSelectable(true);
        int p = QrConfig.dp(act, 16);
        tv.setPadding(p, p, p, p);
        ScrollView sv = new ScrollView(act);
        sv.addView(tv);
        new AlertDialog.Builder(act)
                .setTitle("格式化 / 解码结果")
                .setView(sv)
                .setPositiveButton("复制结果", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        SmartAnalyzer.copyText(act, "解码结果", result);
                        Toast.makeText(act, "已复制解码结果", Toast.LENGTH_SHORT).show();
                    }
                })
                .setNegativeButton("关闭", null)
                .show();
    }

    private static void addHeader(Activity act, LinearLayout parent, String title, int color) {
        TextView tv = new TextView(act);
        tv.setText(title);
        tv.setTextSize(14f);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setTextColor(color);
        tv.setPadding(0, QrConfig.dp(act, 4), 0, QrConfig.dp(act, 4));
        parent.addView(tv);
    }

    private static TextView addInfoLine(Activity act, LinearLayout parent, String text, int color) {
        TextView tv = new TextView(act);
        tv.setText(text);
        tv.setTextSize(12.5f);
        tv.setTextColor(color);
        tv.setPadding(0, QrConfig.dp(act, 2), 0, QrConfig.dp(act, 2));
        parent.addView(tv);
        return tv;
    }

    private static LinearLayout makeBtnRow(Activity act) {
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(0, QrConfig.dp(act, 8), 0, QrConfig.dp(act, 2));
        return row;
    }

    private static TextView makeActionBtn(Activity act, String label, int bgColor, View.OnClickListener listener) {
        TextView btn = new TextView(act);
        btn.setText(label);
        btn.setTextSize(13f);
        btn.setTextColor(Color.WHITE);
        btn.setTypeface(null, Typeface.BOLD);
        btn.setGravity(Gravity.CENTER);
        int hp = QrConfig.dp(act, 12);
        int vp = QrConfig.dp(act, 8);
        btn.setPadding(hp, vp, hp, vp);
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(act, 8));
        gd.setColor(bgColor);
        btn.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        int m = QrConfig.dp(act, 4);
        lp.setMargins(m, 0, m, 0);
        btn.setLayoutParams(lp);
        btn.setOnClickListener(listener);
        return btn;
    }
}
