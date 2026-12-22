package qrfix;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Clean reflective bridge to host app classes (Room DB, ZXing Writer/Reader,
 * FileProvider, ScanAlbumActivity, ScanResultActivity, CreateResultActivity, MainActivity).
 * Keeps zero compile-time coupling while running at full speed with cached reflection.
 */
public final class HostBridge {
    public static final String AUTHORITY = "qrcodereader.barcodescanner.scan.qrscanner.fileprovider";

    public static final class HistoryItem {
        public final Object rawEntity;
        public long id;
        public long timestamp;
        public String barcodeFormat;
        public String contentFormat;
        public String raw;
        public String display;
        public String extra;

        public HistoryItem(Object entity, long id, long ts, String bf, String cf, String raw, String disp, String extra) {
            this.rawEntity = entity;
            this.id = id;
            this.timestamp = ts;
            this.barcodeFormat = bf == null ? "QR_CODE" : bf;
            this.contentFormat = cf == null ? "TEXT" : cf;
            this.raw = raw == null ? "" : raw;
            this.display = disp == null ? "" : disp;
            this.extra = extra == null ? "" : extra;
        }

        public String key() {
            return QrConfig.itemKey(timestamp, raw);
        }
    }

    public static Uri getFileProviderUri(Context ctx, File file) throws Exception {
        Class<?> fp = Class.forName("androidx.core.content.c");
        Method m = fp.getMethod("h", Context.class, String.class, File.class);
        return (Uri) m.invoke(null, ctx, AUTHORITY, file);
    }

    public static String uriToLocalPath(Context ctx, Uri uri) {
        if (ctx == null || uri == null) return null;
        try {
            if ("file".equalsIgnoreCase(uri.getScheme())) {
                return uri.getPath();
            }
            Class<?> bfp = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.base.BaseFileProvider");
            Method m = bfp.getMethod("l", Context.class, Uri.class);
            Object res = m.invoke(null, ctx, uri);
            if (res instanceof String && !((String) res).isEmpty()) {
                return (String) res;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static void launchScanAlbum(Context ctx, Uri uri) {
        if (ctx == null || uri == null) return;
        try {
            String path = uriToLocalPath(ctx, uri);
            Uri target = (path != null && !path.isEmpty()) ? Uri.fromFile(new File(path)) : uri;
            Class<?> cls = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.page.scan.ScanAlbumActivity");
            Method m = cls.getMethod("k0", Context.class, Uri.class);
            m.invoke(null, ctx, target);
        } catch (Throwable ignored) {}
    }

    public static void launchCreateResult(Context ctx, String text) {
        if (ctx == null || text == null || text.trim().isEmpty()) return;
        try {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("text/plain");
            it.setClassName(ctx.getPackageName(),
                    "qrcodereader.barcodescanner.scan.qrscanner.page.create.CreateResultActivity");
            it.putExtra(Intent.EXTRA_TEXT, text);
            if (!(ctx instanceof Activity)) {
                it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            }
            ctx.startActivity(it);
        } catch (Throwable ignored) {}
    }

    public static void openHistoryInScanResult(Activity act, Object heEntity) {
        if (act == null || heEntity == null) return;
        try {
            Class<?> sra = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.page.scan.result.ScanResultActivity");
            Class<?> hes = Class.forName("he.s");
            Method m = sra.getMethod("X0", Activity.class, hes);
            m.invoke(null, act, heEntity);
        } catch (Throwable ignored) {}
    }

    public static void openRawInScanResult(Activity act, String raw, String formatName) {
        if (act == null || raw == null) return;
        try {
            Object entity = buildHistoryEntity(formatName, guessParsedFormatName(raw), raw, raw, "", System.currentTimeMillis());
            if (entity != null) {
                openHistoryInScanResult(act, entity);
            }
        } catch (Throwable ignored) {}
    }

    public static void switchMainTab(Activity mainActivity, int tabIndex) {
        if (mainActivity == null) return;
        try {
            Method m = mainActivity.getClass().getMethod("M0", int.class);
            m.invoke(mainActivity, tabIndex);
        } catch (Throwable ignored) {}
    }

    /** Get all scan history items safely via ScanHistoryRepository (and fallback to DAO on bg thread). */
    @SuppressWarnings("unchecked")
    public static List<HistoryItem> loadAllHistory(Context ctx) {
        List<HistoryItem> out = new ArrayList<>();
        if (ctx == null) return out;
        try {
            Class<?> repoCls = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.data.history.b");
            Method g = repoCls.getMethod("g", Context.class);
            Object repo = g.invoke(null, ctx.getApplicationContext());
            List<?> rawList = null;
            // Try direct DAO query first if not on main thread, for freshest DB snapshot
            if (android.os.Looper.myLooper() != android.os.Looper.getMainLooper()) {
                try {
                    Field fDao = repoCls.getDeclaredField("b");
                    fDao.setAccessible(true);
                    Object dao = fDao.get(null);
                    if (dao != null) {
                        Method mb = dao.getClass().getMethod("b");
                        rawList = (List<?>) mb.invoke(dao);
                    }
                } catch (Throwable ignored) {}
            }
            if (rawList == null || rawList.isEmpty()) {
                Method mh = repoCls.getMethod("h");
                rawList = (List<?>) mh.invoke(repo);
            }
            if (rawList != null) {
                Class<?> hes = Class.forName("he.s");
                Method mId = hes.getMethod("d");
                Method mTs = hes.getMethod("h");
                Method mBf = hes.getMethod("a");
                Method mCf = hes.getMethod("f");
                Method mRaw = hes.getMethod("g");
                Method mDisp = hes.getMethod("b");
                Method mExtra = hes.getMethod("e");
                for (Object item : rawList) {
                    if (item == null) continue;
                    long id = ((Long) mId.invoke(item)).longValue();
                    long ts = ((Long) mTs.invoke(item)).longValue();
                    Object bfObj = mBf.invoke(item);
                    Object cfObj = mCf.invoke(item);
                    String bf = bfObj instanceof Enum ? ((Enum<?>) bfObj).name() : "QR_CODE";
                    String cf = cfObj instanceof Enum ? ((Enum<?>) cfObj).name() : "TEXT";
                    String raw = (String) mRaw.invoke(item);
                    String disp = (String) mDisp.invoke(item);
                    String extra = (String) mExtra.invoke(item);
                    out.add(new HistoryItem(item, id, ts, bf, cf, raw, disp, extra));
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    public static Object resolveK5Format(String name) {
        try {
            Class<?> cls = Class.forName("k5.e");
            Object[] vals = cls.getEnumConstants();
            if (vals != null) {
                String target = name == null ? "QR_CODE" : name.toUpperCase();
                for (Object v : vals) {
                    if (((Enum<?>) v).name().equalsIgnoreCase(target)) return v;
                }
                // Default to QR_CODE (field l)
                try {
                    return cls.getField("l").get(null);
                } catch (Throwable ignored) {}
                return vals[0];
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static Object resolveParsedFormat(String name) {
        try {
            Class<?> cls = Class.forName("address.ParsedFormat");
            Object[] vals = cls.getEnumConstants();
            if (vals != null) {
                String target = name == null ? "TEXT" : name.toUpperCase();
                for (Object v : vals) {
                    if (((Enum<?>) v).name().equalsIgnoreCase(target)) return v;
                }
                try {
                    return cls.getField("n").get(null); // TEXT
                } catch (Throwable ignored) {}
                return vals[0];
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static String guessParsedFormatName(String raw) {
        if (raw == null) return "TEXT";
        String low = raw.trim().toLowerCase();
        if (low.startsWith("http://") || low.startsWith("https://")) return "URI";
        if (low.startsWith("wifi:")) return "WIFI";
        if (low.startsWith("geo:")) return "GEO";
        if (low.startsWith("tel:")) return "TEL";
        if (low.startsWith("mailto:")) return "EMAIL_ADDRESS";
        if (low.startsWith("smsto:") || low.startsWith("sms:")) return "SMS";
        if (low.startsWith("begin:vcard") || low.startsWith("mecard:")) return "ADDRESSBOOK";
        if (low.startsWith("begin:vevent")) return "CALENDAR";
        return "TEXT";
    }

    public static Object buildHistoryEntity(String k5Name, String parsedFormatName, String raw, String display, String extra, long ts) {
        try {
            Class<?> hes = Class.forName("he.s");
            Class<?> k5e = Class.forName("k5.e");
            Class<?> pf = Class.forName("address.ParsedFormat");
            Constructor<?> ctor = hes.getConstructor(k5e, pf, String.class, String.class, String.class);
            Object k5Obj = resolveK5Format(k5Name);
            Object pfObj = resolveParsedFormat(parsedFormatName);
            Object entity = ctor.newInstance(k5Obj, pfObj, raw == null ? "" : raw,
                    display == null ? (raw == null ? "" : raw) : display,
                    extra == null ? "" : extra);
            if (ts > 0L) {
                Method setTs = hes.getMethod("n", long.class);
                setTs.invoke(entity, ts);
            }
            return entity;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void insertHistory(Context ctx, String k5Name, String raw, String display, String extra, long ts) {
        if (ctx == null || raw == null || raw.isEmpty()) return;
        try {
            Object entity = buildHistoryEntity(k5Name, guessParsedFormatName(raw), raw, display, extra, ts);
            if (entity == null) return;
            Class<?> repoCls = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.data.history.b");
            Object repo = repoCls.getMethod("g", Context.class).invoke(null, ctx.getApplicationContext());
            Class<?> hes = Class.forName("he.s");
            repoCls.getMethod("c", hes).invoke(repo, entity);
        } catch (Throwable ignored) {}
    }

    public static void deleteHistoryEntities(Context ctx, List<Object> entities) {
        if (ctx == null || entities == null || entities.isEmpty()) return;
        try {
            Class<?> repoCls = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.data.history.b");
            Object repo = repoCls.getMethod("g", Context.class).invoke(null, ctx.getApplicationContext());
            repoCls.getMethod("f", List.class).invoke(repo, entities);
        } catch (Throwable ignored) {}
    }

    /** Apply retention policy: delete history items older than retentionDays (if > 0). */
    public static int pruneOldHistory(Context ctx, int days) {
        if (ctx == null || days <= 0) return 0;
        long cutoff = System.currentTimeMillis() - days * 86400_000L;
        List<HistoryItem> all = loadAllHistory(ctx);
        List<Object> toDel = new ArrayList<>();
        Map<String, Boolean> favs = QrConfig.loadFavorites(ctx);
        for (HistoryItem it : all) {
            // Never auto-delete starred favorites!
            if (it.timestamp > 0 && it.timestamp < cutoff && !Boolean.TRUE.equals(favs.get(it.key()))) {
                toDel.add(it.rawEntity);
            }
        }
        if (!toDel.isEmpty()) {
            deleteHistoryEntities(ctx, toDel);
        }
        return toDel.size();
    }

    /** Extract raw string from a ScanResultPayload instance. */
    public static String getPayloadRaw(Object payload) {
        if (payload == null) return "";
        try {
            Object r = payload.getClass().getMethod("f").invoke(payload);
            return r instanceof String ? (String) r : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    public static String getPayloadFormatName(Object payload) {
        if (payload == null) return "QR_CODE";
        try {
            Object r = payload.getClass().getMethod("b").invoke(payload);
            return r instanceof Enum ? ((Enum<?>) r).name() : "QR_CODE";
        } catch (Throwable ignored) {
            return "QR_CODE";
        }
    }

    /** Encode using host's built-in ZXing MultiFormatWriter -> returns BitMatrix wrapper info. */
    public static boolean[][] encodeMatrix(String content, String formatFieldName, int width, int height, boolean highEcc, int margin) throws Exception {
        Class<?> writerCls = Class.forName("result3.MultiFormatWriter");
        Class<?> fmtCls = Class.forName("result3.BarcodeFormat");
        Class<?> hintCls = Class.forName("result3.EncodeHintType");
        Object fmt = fmtCls.getField(formatFieldName).get(null);
        Map<Object, Object> hints = new HashMap<>();
        hints.put(hintCls.getField("b").get(null), "UTF-8"); // CHARACTER_SET
        hints.put(hintCls.getField("f").get(null), Integer.valueOf(margin)); // MARGIN
        if (highEcc && "l".equals(formatFieldName)) {
            Class<?> eccCls = Class.forName("qa.g");
            hints.put(hintCls.getField("a").get(null), eccCls.getField("e").get(null)); // ERROR_CORRECTION = H
        }
        Object writer = writerCls.getConstructor().newInstance();
        Method encode = writerCls.getMethod("a", String.class, fmtCls, int.class, int.class, Map.class);
        Object matrix = encode.invoke(writer, content, fmt, width, height, hints);
        Method mW = matrix.getClass().getMethod("m");
        Method mH = matrix.getClass().getMethod("i");
        Method mGet = matrix.getClass().getMethod("e", int.class, int.class);
        int mw = ((Integer) mW.invoke(matrix)).intValue();
        int mh = ((Integer) mH.invoke(matrix)).intValue();
        boolean[][] bits = new boolean[mh][mw];
        for (int y = 0; y < mh; y++) {
            for (int x = 0; x < mw; x++) {
                bits[y][x] = ((Boolean) mGet.invoke(matrix, x, y)).booleanValue();
            }
        }
        return bits;
    }

    /** Extract current raw text from ScanResultActivity's private field c (ScanResultPayload). */
    public static String extractScanResultRaw(Activity scanResultActivity) {
        if (scanResultActivity == null) return "";
        try {
            Field f = scanResultActivity.getClass().getDeclaredField("c");
            f.setAccessible(true);
            Object payload = f.get(scanResultActivity);
            return getPayloadRaw(payload);
        } catch (Throwable ignored) {
            return "";
        }
    }

    /** Extract current content text from CreateResultActivity's static field p (CreateResultModel). */
    public static String extractCreateResultRaw(Activity createResultActivity) {
        if (createResultActivity == null) return "";
        try {
            Field f = createResultActivity.getClass().getDeclaredField("p");
            f.setAccessible(true);
            Object model = f.get(null);
            if (model != null) {
                Object s = model.getClass().getMethod("e").invoke(model);
                if (s instanceof String && !((String) s).isEmpty()) return (String) s;
                Object s2 = model.getClass().getMethod("f").invoke(model);
                if (s2 instanceof String && !((String) s2).isEmpty()) return (String) s2;
            }
        } catch (Throwable ignored) {}
        return "";
    }
}
