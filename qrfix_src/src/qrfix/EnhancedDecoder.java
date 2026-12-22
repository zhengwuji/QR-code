package qrfix;

import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Enhanced multi-stage image barcode/QR decoder:
 * 1) Primary host MLKit decoder (fast & accurate)
 * 2) ZXing MultiFormatReader (HybridBinarizer + GlobalHistogramBinarizer)
 * 3) Inverted QR decoding (InvertedLuminanceSource for white-on-black / dark poster QR codes!)
 * 4) Long-screenshot automatic overlapping slice decoding (for tall chat screenshots!)
 */
public final class EnhancedDecoder {

    public static final class DecodedResult {
        public final String text;
        public final String format;
        public final String method;
        public DecodedResult(String text, String format, String method) {
            this.text = text;
            this.format = format == null ? "QR_CODE" : format;
            this.method = method;
        }
    }

    public static DecodedResult decodeUri(Context ctx, Uri uri) {
        if (ctx == null || uri == null) return null;
        // Stage 1: Try host's MLKit decoder first
        DecodedResult ml = tryHostMlKit(ctx, uri);
        if (ml != null) return ml;

        // Stage 2-4: Load bitmap safely and run ZXing normal + inverted + long-screenshot slices
        Bitmap bmp = loadBitmapSafely(ctx, uri, 2048);
        if (bmp == null) return null;
        try {
            DecodedResult direct = decodeBitmapEnhanced(bmp);
            if (direct != null) return direct;

            // Stage 4: Long screenshot slicer (tall or ultra-wide images)
            int w = bmp.getWidth();
            int h = bmp.getHeight();
            if (h > (int) (w * 1.75f) && w > 100) {
                int sliceH = Math.min(h, Math.max(w, (int) (w * 1.25f)));
                int step = Math.max(120, (int) (sliceH * 0.72f));
                for (int y = 0; y < h; y += step) {
                    int actualH = Math.min(sliceH, h - y);
                    if (actualH < 80) break;
                    Bitmap slice = Bitmap.createBitmap(bmp, 0, y, w, actualH);
                    try {
                        DecodedResult r = decodeBitmapEnhanced(slice);
                        if (r != null) {
                            return new DecodedResult(r.text, r.format, r.method + "+长图切片");
                        }
                    } finally {
                        if (slice != bmp) slice.recycle();
                    }
                    if (y + sliceH >= h) break;
                }
            } else if (w > (int) (h * 1.75f) && h > 100) {
                int sliceW = Math.min(w, Math.max(h, (int) (h * 1.25f)));
                int step = Math.max(120, (int) (sliceW * 0.72f));
                for (int x = 0; x < w; x += step) {
                    int actualW = Math.min(sliceW, w - x);
                    if (actualW < 80) break;
                    Bitmap slice = Bitmap.createBitmap(bmp, x, 0, actualW, h);
                    try {
                        DecodedResult r = decodeBitmapEnhanced(slice);
                        if (r != null) {
                            return new DecodedResult(r.text, r.format, r.method + "+宽图切片");
                        }
                    } finally {
                        if (slice != bmp) slice.recycle();
                    }
                    if (x + sliceW >= w) break;
                }
            }
        } finally {
            if (!bmp.isRecycled()) bmp.recycle();
        }
        return null;
    }

    /** Called by ScanAlbumActivity fallback when native single-pass decode fails! */
    public static Object decodeFallbackPayload(Context ctx, Uri uri) {
        DecodedResult r = decodeUriFallbackOnly(ctx, uri);
        if (r == null) return null;
        try {
            Class<?> srp = Class.forName("scan4.ScanResultPayload");
            Class<?> k5e = Class.forName("k5.e");
            // public ScanResultPayload(long, k5.e, String raw, boolean, String, String, String)
            Constructor<?> ctor = srp.getConstructor(long.class, k5e, String.class, boolean.class, String.class, String.class, String.class);
            Object fmt = HostBridge.resolveK5Format(r.format);
            return ctor.newInstance(System.currentTimeMillis(), fmt, r.text, Boolean.FALSE, "", "", r.text);
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static DecodedResult decodeUriFallbackOnly(Context ctx, Uri uri) {
        if (ctx == null || uri == null) return null;
        Bitmap bmp = loadBitmapSafely(ctx, uri, 2400);
        if (bmp == null) return null;
        try {
            DecodedResult direct = decodeBitmapEnhanced(bmp);
            if (direct != null) return direct;
            int w = bmp.getWidth();
            int h = bmp.getHeight();
            if (h > (int) (w * 1.6f) && w > 80) {
                int sliceH = Math.min(h, Math.max(w, (int) (w * 1.25f)));
                int step = Math.max(100, (int) (sliceH * 0.70f));
                for (int y = 0; y < h; y += step) {
                    int actualH = Math.min(sliceH, h - y);
                    if (actualH < 80) break;
                    Bitmap slice = Bitmap.createBitmap(bmp, 0, y, w, actualH);
                    try {
                        DecodedResult r = decodeBitmapEnhanced(slice);
                        if (r != null) return new DecodedResult(r.text, r.format, r.method + "+长图切片");
                    } finally {
                        if (slice != bmp) slice.recycle();
                    }
                    if (y + sliceH >= h) break;
                }
            }
        } finally {
            if (!bmp.isRecycled()) bmp.recycle();
        }
        return null;
    }

    private static DecodedResult tryHostMlKit(Context ctx, Uri uri) {
        try {
            Class<?> helper = Class.forName("qrcodereader.barcodescanner.scan.qrscanner.page.scan.a");
            Method mg = helper.getMethod("g", Context.class, Uri.class, String.class);
            Object res = mg.invoke(null, ctx, uri, "batch");
            if (res != null) {
                Method ma = res.getClass().getMethod("a");
                List<?> list = (List<?>) ma.invoke(res);
                if (list != null && !list.isEmpty()) {
                    Object payload = list.get(0);
                    String raw = HostBridge.getPayloadRaw(payload);
                    String fmt = HostBridge.getPayloadFormatName(payload);
                    if (!raw.isEmpty()) {
                        return new DecodedResult(raw, fmt, "MLKit");
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    public static DecodedResult decodeBitmapEnhanced(Bitmap bmp) {
        if (bmp == null || bmp.isRecycled()) return null;
        int w = bmp.getWidth();
        int h = bmp.getHeight();
        // Scale down only if gigantic (> 1600px on both sides) to keep ZXing fast & OOM-safe
        Bitmap target = bmp;
        boolean needRecycle = false;
        if (Math.max(w, h) > 1600 && Math.min(w, h) > 900) {
            float scale = 1400f / Math.max(w, h);
            target = Bitmap.createScaledBitmap(bmp, Math.max(1, Math.round(w * scale)), Math.max(1, Math.round(h * scale)), true);
            needRecycle = (target != bmp);
        }
        try {
            int tw = target.getWidth();
            int th = target.getHeight();
            int[] pixels = new int[tw * th];
            target.getPixels(pixels, 0, tw, 0, 0, tw, th);

            Class<?> rgbCls = Class.forName("result3.RGBLuminanceSource");
            Class<?> lumCls = Class.forName("result3.LuminanceSource");
            Class<?> invCls = Class.forName("result3.InvertedLuminanceSource");
            Class<?> hybCls = Class.forName("bit.HybridBinarizer");
            Class<?> glbCls = Class.forName("bit.GlobalHistogramBinarizer");
            Class<?> binCls = Class.forName("result3.Binarizer");
            Class<?> bbCls = Class.forName("result3.BinaryBitmap");
            Class<?> readerCls = Class.forName("result3.MultiFormatReader");

            Object source = rgbCls.getConstructor(int.class, int.class, int[].class).newInstance(tw, th, pixels);
            Object reader = readerCls.getConstructor().newInstance();
            Method decodeMethod = readerCls.getMethod("a", bbCls, Map.class);
            Map<Object, Object> hints = buildDecodeHints();

            // 1) Normal + HybridBinarizer
            DecodedResult r = tryZxingDecode(reader, decodeMethod, bbCls, hybCls, binCls, lumCls, source, hints, "ZXing");
            if (r != null) return r;

            // 2) Normal + GlobalHistogramBinarizer
            r = tryZxingDecode(reader, decodeMethod, bbCls, glbCls, binCls, lumCls, source, hints, "ZXing-Global");
            if (r != null) return r;

            // 3) Inverted QR (white-on-black / dark background poster!)
            Object invSource = invCls.getConstructor(lumCls).newInstance(source);
            r = tryZxingDecode(reader, decodeMethod, bbCls, hybCls, binCls, lumCls, invSource, hints, "反色增强");
            if (r != null) return r;

            r = tryZxingDecode(reader, decodeMethod, bbCls, glbCls, binCls, lumCls, invSource, hints, "反色增强");
            return r;
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (needRecycle && !target.isRecycled()) target.recycle();
        }
    }

    private static DecodedResult tryZxingDecode(Object reader, Method decodeMethod,
                                                Class<?> bbCls, Class<?> binarizerImpl,
                                                Class<?> binBase, Class<?> lumBase,
                                                Object source, Map<Object, Object> hints, String tag) {
        try {
            Object binarizer = binarizerImpl.getConstructor(lumBase).newInstance(source);
            Object bb = bbCls.getConstructor(binBase).newInstance(binarizer);
            Object res = decodeMethod.invoke(reader, bb, hints);
            if (res != null) {
                String text = (String) res.getClass().getMethod("f").invoke(res);
                Object fmtObj = res.getClass().getMethod("b").invoke(res);
                String fmt = fmtObj instanceof Enum ? ((Enum<?>) fmtObj).name() : "QR_CODE";
                if (text != null && !text.isEmpty()) {
                    return new DecodedResult(text, fmt, tag);
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static Map<Object, Object> buildDecodeHints() {
        Map<Object, Object> hints = new HashMap<>();
        try {
            Class<?> dh = Class.forName("result3.DecodeHintType");
            Object[] vals = dh.getEnumConstants();
            if (vals != null) {
                for (Object v : vals) {
                    String n = ((Enum<?>) v).name();
                    if ("TRY_HARDER".equals(n) || "ALSO_INVERTED".equals(n)) {
                        hints.put(v, Boolean.TRUE);
                    } else if ("CHARACTER_SET".equals(n)) {
                        hints.put(v, "UTF-8");
                    }
                }
            }
        } catch (Throwable ignored) {}
        return hints;
    }

    public static Bitmap loadBitmapSafely(Context ctx, Uri uri, int maxSide) {
        InputStream in1 = null;
        InputStream in2 = null;
        try {
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inJustDecodeBounds = true;
            in1 = openUriStream(ctx, uri);
            if (in1 == null) return null;
            BitmapFactory.decodeStream(in1, null, opts);
            in1.close();
            in1 = null;

            int w = opts.outWidth;
            int h = opts.outHeight;
            if (w <= 0 || h <= 0) return null;
            // For tall long-screenshots, sample based on WIDTH (don't crush QR width to unreadable pixels!)
            int sample = 1;
            int refDim = (h > w * 2) ? w : Math.max(w, h);
            int limit = (h > w * 2) ? 1200 : maxSide;
            while (refDim / sample > limit) {
                sample *= 2;
            }
            BitmapFactory.Options opts2 = new BitmapFactory.Options();
            opts2.inSampleSize = sample;
            opts2.inPreferredConfig = Bitmap.Config.ARGB_8888;
            in2 = openUriStream(ctx, uri);
            if (in2 == null) return null;
            return BitmapFactory.decodeStream(in2, null, opts2);
        } catch (Throwable ignored) {
            return null;
        } finally {
            try { if (in1 != null) in1.close(); } catch (Throwable ignored) {}
            try { if (in2 != null) in2.close(); } catch (Throwable ignored) {}
        }
    }

    private static InputStream openUriStream(Context ctx, Uri uri) throws Exception {
        if ("file".equalsIgnoreCase(uri.getScheme())) {
            String p = uri.getPath();
            if (p != null) return new FileInputStream(new File(p));
        }
        ContentResolver cr = ctx.getContentResolver();
        return cr.openInputStream(uri);
    }
}
