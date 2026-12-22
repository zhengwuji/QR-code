package qrfix;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONArray;
import org.json.JSONObject;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/**
 * Unified preferences & metadata store for all enhanced features.
 * Stores toggles, retention policy, favorites, custom notes, and continuous-scan session.
 */
public final class QrConfig {
    private static final String PREF_NAME = "qr_custom_prefs";
    private static final String KEY_CONTINUOUS = "pref_continuous_scan";
    private static final String KEY_CONT_DEDUP = "pref_continuous_dedup";
    private static final String KEY_INCOGNITO = "pref_incognito_mode";
    private static final String KEY_RETENTION_DAYS = "pref_retention_days";
    private static final String KEY_FAVORITES_JSON = "pref_history_favorites_v2";
    private static final String KEY_NOTES_JSON = "pref_history_notes_v2";
    private static final String KEY_DOMAIN_BLACKLIST = "pref_domain_blacklist_v1";
    private static final String KEY_HISTORY_LOCK = "pref_history_lock";
    private static final String KEY_QUICK_POPUP = "pref_quick_popup";
    private static final String KEY_1D_FRAME = "pref_1d_frame";
    private static final String KEY_LOW_LIGHT = "pref_low_light_hint";
    private static final String KEY_VIBRATE = "pref_vibrate_hint";
    private static final String KEY_BEEP = "pref_beep_hint";
    private static final String KEY_LOCAL_2FA = "pref_local_2fa_entries_v1";

    /** Local saved TOTP entry (separate from favorites/notes). */
    public static final class Local2fa {
        public String issuer = "";
        public String account = "";
        public String secret = "";
        public String digits = "6";
        public String period = "30";
        public String algorithm = "SHA1";
        public String raw = "";
        public long addedAt = 0L;

        public Local2fa() {}

        public Local2fa(String issuer, String account, String secret, String digits,
                        String period, String algorithm, String raw, long addedAt) {
            this.issuer = issuer == null ? "" : issuer;
            this.account = account == null ? "" : account;
            this.secret = secret == null ? "" : secret;
            this.digits = digits == null || digits.isEmpty() ? "6" : digits;
            this.period = period == null || period.isEmpty() ? "30" : period;
            this.algorithm = algorithm == null || algorithm.isEmpty() ? "SHA1" : algorithm;
            this.raw = raw == null ? "" : raw;
            this.addedAt = addedAt;
        }

        public String displayName() {
            String i = issuer == null ? "" : issuer.trim();
            String a = account == null ? "" : account.trim();
            if (!i.isEmpty() && !a.isEmpty()) return i + " · " + a;
            if (!i.isEmpty()) return i;
            if (!a.isEmpty()) return a;
            return "2FA 条目";
        }
    }

    public static final class SessionScan {
        public final long time;
        public final String format;
        public final String raw;
        public SessionScan(long time, String format, String raw) {
            this.time = time;
            this.format = format == null ? "QR_CODE" : format;
            this.raw = raw == null ? "" : raw;
        }
    }

    private static final List<SessionScan> SESSION_SCANS = new ArrayList<>();
    private static long lastScanTime = 0L;
    private static String lastScanRaw = null;

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
    }

    public static boolean isContinuous(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_CONTINUOUS, false);
    }

    public static void setContinuous(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_CONTINUOUS, enabled).apply();
        if (!enabled) {
            lastScanRaw = null;
        }
    }

    public static boolean isContinuousDedup(Context ctx) {
        return ctx == null || prefs(ctx).getBoolean(KEY_CONT_DEDUP, true);
    }

    public static void setContinuousDedup(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_CONT_DEDUP, enabled).apply();
    }

    public static boolean isIncognito(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_INCOGNITO, false);
    }

    public static void setIncognito(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_INCOGNITO, enabled).apply();
    }

    /** 0 = keep all, 7 = 7 days, 30 = 30 days */
    public static int getRetentionDays(Context ctx) {
        return ctx == null ? 0 : prefs(ctx).getInt(KEY_RETENTION_DAYS, 0);
    }

    public static void setRetentionDays(Context ctx, int days) {
        if (ctx != null) prefs(ctx).edit().putInt(KEY_RETENTION_DAYS, days).apply();
    }

    public static synchronized boolean shouldProcessContinuous(Context ctx, String raw) {
        long now = System.currentTimeMillis();
        if (now - lastScanTime < 1400L) {
            return false;
        }
        if (isContinuousDedup(ctx) && raw != null && !raw.isEmpty()) {
            for (SessionScan s : SESSION_SCANS) {
                if (raw.equals(s.raw)) {
                    return false;
                }
            }
        }
        lastScanTime = now;
        lastScanRaw = raw;
        return true;
    }

    public static synchronized void recordSessionScan(String format, String raw) {
        SESSION_SCANS.add(0, new SessionScan(System.currentTimeMillis(), format, raw));
    }

    public static synchronized List<SessionScan> getSessionScans() {
        return new ArrayList<>(SESSION_SCANS);
    }

    public static synchronized int getSessionCount() {
        return SESSION_SCANS.size();
    }

    public static synchronized void clearSessionScans() {
        SESSION_SCANS.clear();
        lastScanRaw = null;
    }

    public static String itemKey(long timestamp, String raw) {
        return timestamp + "|" + (raw == null ? "" : raw);
    }

    public static Map<String, Boolean> loadFavorites(Context ctx) {
        Map<String, Boolean> map = new HashMap<>();
        if (ctx == null) return map;
        try {
            String s = prefs(ctx).getString(KEY_FAVORITES_JSON, "{}");
            JSONObject obj = new JSONObject(s);
            Iterator<String> it = obj.keys();
            while (it.hasNext()) {
                String k = it.next();
                if (obj.optBoolean(k, false)) map.put(k, Boolean.TRUE);
            }
        } catch (Exception ignored) {}
        return map;
    }

    public static void saveFavorites(Context ctx, Map<String, Boolean> map) {
        if (ctx == null) return;
        try {
            JSONObject obj = new JSONObject();
            for (Map.Entry<String, Boolean> e : map.entrySet()) {
                if (Boolean.TRUE.equals(e.getValue())) obj.put(e.getKey(), true);
            }
            prefs(ctx).edit().putString(KEY_FAVORITES_JSON, obj.toString()).apply();
        } catch (Exception ignored) {}
    }

    public static boolean isFavorite(Context ctx, String key) {
        return Boolean.TRUE.equals(loadFavorites(ctx).get(key));
    }

    public static boolean toggleFavorite(Context ctx, String key) {
        Map<String, Boolean> m = loadFavorites(ctx);
        boolean next = !Boolean.TRUE.equals(m.get(key));
        if (next) m.put(key, Boolean.TRUE); else m.remove(key);
        saveFavorites(ctx, m);
        return next;
    }

    public static Map<String, String> loadNotes(Context ctx) {
        Map<String, String> map = new HashMap<>();
        if (ctx == null) return map;
        try {
            String s = prefs(ctx).getString(KEY_NOTES_JSON, "{}");
            JSONObject obj = new JSONObject(s);
            Iterator<String> it = obj.keys();
            while (it.hasNext()) {
                String k = it.next();
                String v = obj.optString(k, "");
                if (!v.isEmpty()) map.put(k, v);
            }
        } catch (Exception ignored) {}
        return map;
    }

    public static void saveNotes(Context ctx, Map<String, String> map) {
        if (ctx == null) return;
        try {
            JSONObject obj = new JSONObject();
            for (Map.Entry<String, String> e : map.entrySet()) {
                if (e.getValue() != null && !e.getValue().trim().isEmpty()) {
                    obj.put(e.getKey(), e.getValue().trim());
                }
            }
            prefs(ctx).edit().putString(KEY_NOTES_JSON, obj.toString()).apply();
        } catch (Exception ignored) {}
    }

    public static String getNote(Context ctx, String key) {
        String v = loadNotes(ctx).get(key);
        return v == null ? "" : v;
    }

    public static void setNote(Context ctx, String key, String note) {
        Map<String, String> m = loadNotes(ctx);
        if (note == null || note.trim().isEmpty()) m.remove(key);
        else m.put(key, note.trim());
        saveNotes(ctx, m);
    }

    /** User-defined domain blacklist (hosts / domain suffixes), lower-cased. */
    public static List<String> getDomainBlacklist(Context ctx) {
        List<String> out = new ArrayList<>();
        if (ctx == null) return out;
        try {
            String s = prefs(ctx).getString(KEY_DOMAIN_BLACKLIST, "[]");
            JSONArray arr = new JSONArray(s);
            for (int i = 0; i < arr.length(); i++) {
                String d = arr.optString(i, "").trim().toLowerCase();
                if (!d.isEmpty() && !out.contains(d)) out.add(d);
            }
        } catch (Exception ignored) {}
        return out;
    }

    public static void setDomainBlacklist(Context ctx, List<String> domains) {
        if (ctx == null) return;
        try {
            JSONArray arr = new JSONArray();
            if (domains != null) {
                for (String raw : domains) {
                    if (raw == null) continue;
                    String d = raw.trim().toLowerCase();
                    int sc = d.indexOf("://");
                    if (sc >= 0) d = d.substring(sc + 3);
                    int slash = d.indexOf('/');
                    if (slash >= 0) d = d.substring(0, slash);
                    if (!d.isEmpty()) arr.put(d);
                }
            }
            prefs(ctx).edit().putString(KEY_DOMAIN_BLACKLIST, arr.toString()).apply();
        } catch (Exception ignored) {}
    }

    public static boolean isHistoryLockEnabled(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_HISTORY_LOCK, false);
    }

    public static void setHistoryLockEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_HISTORY_LOCK, enabled).apply();
    }

    public static boolean isQuickPopupEnabled(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_QUICK_POPUP, false);
    }

    public static void setQuickPopupEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_QUICK_POPUP, enabled).apply();
    }

    public static boolean is1dFrameEnabled(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_1D_FRAME, false);
    }

    public static void set1dFrameEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_1D_FRAME, enabled).apply();
    }

    public static boolean isLowLightHintEnabled(Context ctx) {
        return ctx == null || prefs(ctx).getBoolean(KEY_LOW_LIGHT, true);
    }

    public static void setLowLightHintEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_LOW_LIGHT, enabled).apply();
    }

    public static boolean isVibrateEnabled(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_VIBRATE, true);
    }

    public static void setVibrateEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_VIBRATE, enabled).apply();
    }

    public static boolean isBeepHintEnabled(Context ctx) {
        return ctx != null && prefs(ctx).getBoolean(KEY_BEEP, false);
    }

    public static void setBeepHintEnabled(Context ctx, boolean enabled) {
        if (ctx != null) prefs(ctx).edit().putBoolean(KEY_BEEP, enabled).apply();
    }

    public static List<Local2fa> loadLocal2fa(Context ctx) {
        List<Local2fa> out = new ArrayList<>();
        if (ctx == null) return out;
        try {
            String s = prefs(ctx).getString(KEY_LOCAL_2FA, "[]");
            JSONArray arr = new JSONArray(s);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                String secret = o.optString("secret", "");
                if (secret.isEmpty()) continue;
                out.add(new Local2fa(
                        o.optString("issuer", ""),
                        o.optString("account", ""),
                        secret,
                        o.optString("digits", "6"),
                        o.optString("period", "30"),
                        o.optString("algorithm", "SHA1"),
                        o.optString("raw", ""),
                        o.optLong("addedAt", 0L)));
            }
        } catch (Exception ignored) {}
        return out;
    }

    public static void saveLocal2fa(Context ctx, List<Local2fa> list) {
        if (ctx == null) return;
        try {
            JSONArray arr = new JSONArray();
            if (list != null) {
                for (Local2fa e : list) {
                    if (e == null || e.secret == null || e.secret.isEmpty()) continue;
                    JSONObject o = new JSONObject();
                    o.put("issuer", e.issuer == null ? "" : e.issuer);
                    o.put("account", e.account == null ? "" : e.account);
                    o.put("secret", e.secret);
                    o.put("digits", e.digits == null || e.digits.isEmpty() ? "6" : e.digits);
                    o.put("period", e.period == null || e.period.isEmpty() ? "30" : e.period);
                    o.put("algorithm", e.algorithm == null || e.algorithm.isEmpty() ? "SHA1" : e.algorithm);
                    o.put("raw", e.raw == null ? "" : e.raw);
                    o.put("addedAt", e.addedAt);
                    arr.put(o);
                }
            }
            prefs(ctx).edit().putString(KEY_LOCAL_2FA, arr.toString()).apply();
        } catch (Exception ignored) {}
    }

    /** Adds entry if same secret+account is not already saved. Returns true when added. */
    public static synchronized boolean addLocal2fa(Context ctx, Local2fa entry) {
        if (ctx == null || entry == null || entry.secret == null || entry.secret.isEmpty()) return false;
        List<Local2fa> list = loadLocal2fa(ctx);
        for (Local2fa e : list) {
            if (entry.secret.equalsIgnoreCase(e.secret)
                    && (entry.account == null ? "" : entry.account).equals(e.account == null ? "" : e.account)) {
                return false;
            }
        }
        if (entry.addedAt <= 0L) entry.addedAt = System.currentTimeMillis();
        list.add(entry);
        saveLocal2fa(ctx, list);
        return true;
    }

    public static synchronized boolean removeLocal2faAt(Context ctx, int index) {
        if (ctx == null) return false;
        List<Local2fa> list = loadLocal2fa(ctx);
        if (index < 0 || index >= list.size()) return false;
        list.remove(index);
        saveLocal2fa(ctx, list);
        return true;
    }

    public static boolean isNightMode(Context ctx) {
        if (ctx == null) return false;
        int ui = ctx.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK;
        return ui == android.content.res.Configuration.UI_MODE_NIGHT_YES;
    }

    public static int dp(Context ctx, float dp) {
        float d = ctx.getResources().getDisplayMetrics().density;
        return Math.round(dp * d);
    }
}
