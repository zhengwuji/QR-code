package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.widget.Toast;
import java.util.ArrayList;

/**
 * Clean replacement for broken handwritten MainActivity.handleCustomIntent
 * and multi-select gallery result dispatcher.
 */
public final class MainIntentHandler {

    /** Called from MainActivity.onResume & MainActivity.onNewIntent. */
    public static void handleIntent(Activity mainActivity, Intent intent) {
        if (mainActivity == null || intent == null) return;
        try {
            // Auto-prune old history once if retention policy is enabled
            int retention = QrConfig.getRetentionDays(mainActivity);
            if (retention > 0) {
                final Activity actRef = mainActivity;
                final int days = retention;
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        HostBridge.pruneOldHistory(actRef, days);
                    }
                }).start();
            }

            String action = intent.getAction();
            // 1. Multi-image share -> BatchScanActivity
            if (Intent.ACTION_SEND_MULTIPLE.equals(action)) {
                ArrayList<Uri> uris = intent.getParcelableArrayListExtra(Intent.EXTRA_STREAM);
                intent.setAction(null);
                if (uris != null && !uris.isEmpty()) {
                    if (uris.size() == 1) {
                        HostBridge.launchScanAlbum(mainActivity, uris.get(0));
                    } else {
                        BatchScanActivity.launchWithUris(mainActivity, uris);
                    }
                    return;
                }
            }

            // 2. Single-image share -> quick popup decode (if enabled) or ScanAlbumActivity
            if (Intent.ACTION_SEND.equals(action)) {
                Uri uri = intent.getParcelableExtra(Intent.EXTRA_STREAM);
                if (uri == null) uri = intent.getData();
                if (uri == null && intent.getClipData() != null && intent.getClipData().getItemCount() > 0) {
                    uri = intent.getClipData().getItemAt(0).getUri();
                }
                intent.setAction(null);
                if (uri != null) {
                    if (QrConfig.isQuickPopupEnabled(mainActivity)) {
                        tryQuickDecodeImage(mainActivity, uri);
                        return;
                    }
                    HostBridge.launchScanAlbum(mainActivity, uri);
                    return;
                }
                // Text share -> quick result popup when enabled
                String sharedText = intent.getStringExtra(Intent.EXTRA_TEXT);
                if (sharedText == null && intent.getClipData() != null && intent.getClipData().getItemCount() > 0) {
                    ClipData.Item item = intent.getClipData().getItemAt(0);
                    if (item != null && item.getText() != null) sharedText = item.getText().toString();
                }
                if (sharedText != null && !sharedText.trim().isEmpty()
                        && QrConfig.isQuickPopupEnabled(mainActivity)) {
                    String txt = sharedText.trim();
                    try {
                        HostBridge.insertHistory(mainActivity, "QR_CODE", txt, txt, "", System.currentTimeMillis());
                    } catch (Throwable ignored) {}
                    showQuickResultDialog(mainActivity, txt, "QR_CODE", "分享文本");
                    return;
                }
            }

            // 3. Desktop shortcut / Quick Settings Tile tab switch (1=Scan, 2=History, 3=Settings, 4=Create)
            String tabStr = intent.getStringExtra("qr_tab");
            if (tabStr != null && !tabStr.isEmpty()) {
                intent.removeExtra("qr_tab");
                int tab = -1;
                if ("1".equals(tabStr)) tab = 1;
                else if ("2".equals(tabStr)) tab = 2;
                else if ("3".equals(tabStr)) tab = 3;
                else if ("4".equals(tabStr)) tab = 4;
                if (tab > 0) {
                    HostBridge.switchMainTab(mainActivity, tab);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void tryQuickDecodeImage(final Activity act, final Uri uri) {
        try {
            new Thread(new Runnable() {
                @Override
                public void run() {
                    final EnhancedDecoder.DecodedResult res;
                    try {
                        res = EnhancedDecoder.decodeUri(act, uri);
                    } catch (Throwable t) {
                        act.runOnUiThread(new Runnable() {
                            @Override public void run() {
                                try { HostBridge.launchScanAlbum(act, uri); } catch (Throwable ignored) {}
                            }
                        });
                        return;
                    }
                    if (res == null || res.text == null) {
                        act.runOnUiThread(new Runnable() {
                            @Override public void run() {
                                try { HostBridge.launchScanAlbum(act, uri); } catch (Throwable ignored) {}
                            }
                        });
                        return;
                    }
                    final String fmt = res.format == null || res.format.isEmpty() ? "QR_CODE" : res.format;
                    try {
                        HostBridge.insertHistory(act, fmt, res.text, res.text, "", System.currentTimeMillis());
                    } catch (Throwable ignored) {}
                    act.runOnUiThread(new Runnable() {
                        @Override public void run() {
                            try { showQuickResultDialog(act, res.text, fmt, res.method); } catch (Throwable ignored) {}
                        }
                    });
                }
            }).start();
        } catch (Throwable t) {
            try { HostBridge.launchScanAlbum(act, uri); } catch (Throwable ignored) {}
        }
    }

    private static void showQuickResultDialog(final Activity act, final String raw,
                                              final String formatName, final String method) {
        if (act == null || act.isFinishing()) return;
        try { ScanOverlayManager.vibrateFeedback(act); } catch (Throwable ignored) {}
        String msg = raw;
        if (msg.length() > 1200) msg = msg.substring(0, 1200) + "…";
        StringBuilder body = new StringBuilder();
        body.append(msg).append("\n\n");
        body.append("格式：").append(formatName == null ? "QR_CODE" : formatName);
        if (method != null && !method.isEmpty()) body.append("\n来源：").append(method);
        new AlertDialog.Builder(act)
                .setTitle("⚡ 极速识别结果")
                .setMessage(body.toString())
                .setPositiveButton("复制", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) {
                        try {
                            SmartAnalyzer.copyText(act, "极速结果", raw);
                            Toast.makeText(act, "已复制", Toast.LENGTH_SHORT).show();
                        } catch (Throwable ignored) {}
                    }
                })
                .setNeutralButton("查看详情", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int w) {
                        try { HostBridge.openRawInScanResult(act, raw, formatName); } catch (Throwable ignored) {}
                    }
                })
                .setNegativeButton("关闭", null)
                .show();
    }

    /**
     * Called from MainActivity.onActivityResult when gallery returns (reqCode == 0x65).
     * Returns true if multiple images were picked and routed to BatchScanActivity.
     */
    public static boolean handleGalleryMultiResult(Activity mainActivity, Intent data) {
        if (mainActivity == null || data == null) return false;
        try {
            ClipData clip = data.getClipData();
            if (clip != null && clip.getItemCount() > 1) {
                ArrayList<Uri> uris = new ArrayList<>();
                for (int i = 0; i < clip.getItemCount(); i++) {
                    Uri u = clip.getItemAt(i).getUri();
                    if (u != null) uris.add(u);
                }
                if (uris.size() > 1) {
                    BatchScanActivity.launchWithUris(mainActivity, uris);
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }
}
