package qrfix;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

/**
 * Fixed & upgraded continuous scan helper.
 * Replaces old handwritten smali (which had NoSuchMethodError on ScanResultPayload).
 * Supports deduplication, incognito mode, session tracking, and live UI badge updates.
 */
public final class ContinuousScanHelper {

    public static boolean isContinuousEnabled(Context ctx) {
        return QrConfig.isContinuous(ctx);
    }

    public static void setContinuousEnabled(Context ctx, boolean enabled) {
        QrConfig.setContinuous(ctx, enabled);
        ScanOverlayManager.refreshStatusBar();
    }

    /** Legacy 0-arg compatibility shim. */
    public static boolean shouldProcessScan() {
        return QrConfig.shouldProcessContinuous(null, null);
    }

    /** Enhanced check with dedup support. */
    public static boolean shouldProcessPayload(Context ctx, Object payload) {
        String raw = HostBridge.getPayloadRaw(payload);
        return QrConfig.shouldProcessContinuous(ctx, raw);
    }

    /** Called by ve/V.k3 when continuous scan captures a barcode. */
    public static void savePayloadToHistory(Context ctx, Object payload) {
        if (ctx == null || payload == null) return;
        String raw = HostBridge.getPayloadRaw(payload);
        String fmt = HostBridge.getPayloadFormatName(payload);
        if (raw.isEmpty()) return;
        QrConfig.recordSessionScan(fmt, raw);
        boolean incog = QrConfig.isIncognito(ctx);
        if (!incog) {
            HostBridge.insertHistory(ctx, fmt, raw, raw, "", System.currentTimeMillis());
        }
        int cnt = QrConfig.getSessionCount();
        final Context appCtx = ctx.getApplicationContext();
        final String preview = raw.length() > 36 ? raw.substring(0, 36) + "…" : raw;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                ScanOverlayManager.refreshStatusBar();
                Toast.makeText(appCtx,
                        (incog ? "[无痕 #" : "[已连扫 #") + cnt + "] " + preview,
                        Toast.LENGTH_SHORT).show();
            }
        });
    }

    /** Helper for ScanResultActivity history save gate (returns true if incognito -> skip DB save). */
    public static boolean shouldSkipHistorySave(Context ctx) {
        return QrConfig.isIncognito(ctx);
    }
}
