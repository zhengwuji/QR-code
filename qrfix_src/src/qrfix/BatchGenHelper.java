package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.InputType;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Batch QR generation + ZIP export.
 * Each non-empty line is either "标签|内容" or a plain "内容".
 * Generates high-resolution PNGs on a worker thread and packages them as
 * cache/exports/qr_batch_export.zip, then hands off to the system share sheet.
 * Max 100 items per batch (OOM guard).
 */
public final class BatchGenHelper {

    public static final int MAX_BATCH = 100;

    private BatchGenHelper() {}

    public static void showDialog(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final boolean night = QrConfig.isNightMode(act);
        final int txt = night ? 0xFFE5E7EB : 0xFF334155;

        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(QrConfig.dp(act, 16), QrConfig.dp(act, 8),
                QrConfig.dp(act, 16), QrConfig.dp(act, 8));

        TextView tip = new TextView(act);
        tip.setText("每行一条，支持「标签|内容」或纯内容。\n例：官网|https://example.com\n单批最多 " + MAX_BATCH + " 条。");
        tip.setTextSize(12.5f);
        tip.setTextColor(txt);
        tip.setPadding(0, 0, 0, QrConfig.dp(act, 6));
        root.addView(tip);

        final EditText et = new EditText(act);
        et.setHint("标签1|https://example.com\n标签2|文本内容\nhttps://example.org");
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        et.setMinLines(6);
        et.setGravity(android.view.Gravity.TOP);
        et.setTextSize(13.5f);
        root.addView(et, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, QrConfig.dp(act, 170)));

        ScrollView scroll = new ScrollView(act);
        scroll.addView(root);

        final AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle("批量生成二维码并导出 ZIP")
                .setView(scroll)
                .setPositiveButton("生成 ZIP", null)
                .setNegativeButton("取消", null)
                .create();
        dlg.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override public void onShow(DialogInterface d) {
                Button b = dlg.getButton(AlertDialog.BUTTON_POSITIVE);
                if (b == null) return;
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        String text = et.getText().toString();
                        if (text == null || text.trim().isEmpty()) {
                            Toast.makeText(act, "请输入至少一条内容", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        dlg.dismiss();
                        startExport(act, text);
                    }
                });
            }
        });
        dlg.show();
    }

    /** Parse input lines into {label, content} pairs, enforcing the batch limit. */
    public static ArrayList<String[]> parseLines(String text) {
        ArrayList<String[]> out = new ArrayList<String[]>();
        if (text == null) return out;
        String[] lines = text.split("\\r?\\n");
        for (int i = 0; i < lines.length && out.size() < MAX_BATCH; i++) {
            String line = lines[i] == null ? "" : lines[i].trim();
            if (line.isEmpty()) continue;
            String label = "";
            String content = line;
            int sep = line.indexOf('|');
            if (sep > 0) {
                label = line.substring(0, sep).trim();
                content = line.substring(sep + 1).trim();
            }
            if (content.isEmpty()) continue;
            out.add(new String[]{label, content});
        }
        return out;
    }

    public static String safeFileName(String label, int index) {
        String s = label == null ? "" : label;
        s = s.replaceAll("[^A-Za-z0-9_\\-]", "_");
        s = s.replaceAll("_+", "_");
        while (s.startsWith("_")) s = s.substring(1);
        while (s.endsWith("_")) s = s.substring(0, s.length() - 1);
        if (s.length() > 32) s = s.substring(0, 32);
        if (s.isEmpty()) s = "qr";
        return String.format(Locale.US, "%03d_%s.png", index, s);
    }

    /** Render a 720x800 QR PNG bitmap (QR at top, optional label at bottom). */
    public static Bitmap renderItemBitmap(String content, String label) throws Exception {
        int W = 720, H = 800;
        boolean[][] m = HostBridge.encodeMatrix(content, "l", 0, 0, true, 2);
        int mw = m.length;
        int mh = m[0].length;
        Bitmap bmp = Bitmap.createBitmap(W, H, Bitmap.Config.ARGB_8888);
        Canvas cv = new Canvas(bmp);
        cv.drawColor(Color.WHITE);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(0xFF111827);
        int avail = 640;
        int cell = avail / Math.max(mw, mh);
        if (cell < 1) cell = 1;
        int qw = cell * mw;
        int qh = cell * mh;
        int ox = (W - qw) / 2;
        int oy = 40 + (640 - qh) / 2;
        for (int x = 0; x < mw; x++) {
            for (int y = 0; y < mh; y++) {
                if (m[x][y]) {
                    cv.drawRect(ox + x * cell, oy + y * cell,
                            ox + (x + 1) * cell, oy + (y + 1) * cell, p);
                }
            }
        }
        if (label != null && !label.trim().isEmpty()) {
            p.setColor(0xFF1F2937);
            p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextAlign(Paint.Align.CENTER);
            float size = 32f;
            String text = label.trim();
            if (text.length() > 22) {
                size = 24f;
                text = text.substring(0, 22) + "…";
            }
            p.setTextSize(size);
            cv.drawText(text, W / 2f, 752, p);
        }
        return bmp;
    }

    public static void startExport(final Activity act, final String text) {
        if (act == null) return;
        final ArrayList<String[]> items = parseLines(text);
        if (items.isEmpty()) {
            Toast.makeText(act, "没有可生成的有效内容", Toast.LENGTH_SHORT).show();
            return;
        }
        final int total = items.size();
        Toast.makeText(act, "开始生成 " + total + " 张二维码…", Toast.LENGTH_SHORT).show();
        new Thread(new Runnable() {
            @Override public void run() {
                final File zipFile;
                try {
                    File dir = new File(act.getCacheDir(), "exports");
                    if (!dir.exists() && !dir.mkdirs()) {
                        throw new IllegalStateException("无法创建导出目录");
                    }
                    zipFile = new File(dir, "qr_batch_export.zip");
                    ZipOutputStream zos = new ZipOutputStream(
                            new BufferedOutputStream(new FileOutputStream(zipFile)));
                    int ok = 0;
                    try {
                        for (int i = 0; i < items.size(); i++) {
                            String label = items.get(i)[0];
                            String content = items.get(i)[1];
                            Bitmap bmp = null;
                            try {
                                bmp = renderItemBitmap(content, label);
                                String name = safeFileName(label, i + 1);
                                if (i > 0 && name.equals(safeFileName(
                                        items.get(i - 1)[0], i))) {
                                    // Defensive: filenames always carry the index prefix.
                                    name = String.format(Locale.US, "%03d_extra.png", i + 1);
                                }
                                zos.putNextEntry(new ZipEntry(name));
                                if (!bmp.compress(Bitmap.CompressFormat.PNG, 100, zos)) {
                                    throw new IllegalStateException("PNG 压缩失败");
                                }
                                zos.closeEntry();
                                ok++;
                            } catch (Throwable itemErr) {
                                // Skip a broken item, keep going for the rest.
                                try { zos.closeEntry(); } catch (Throwable ignored) {}
                            } finally {
                                if (bmp != null) {
                                    try { bmp.recycle(); } catch (Throwable ignored) {}
                                }
                            }
                        }
                    } finally {
                        try { zos.close(); } catch (Throwable ignored) {}
                    }
                    if (ok == 0) {
                        zipFile.delete();
                        throw new IllegalStateException("所有条目生成失败");
                    }
                    final int okCount = ok;
                    act.runOnUiThread(new Runnable() {
                        @Override public void run() {
                            try {
                                Toast.makeText(act, "已生成 " + okCount + " 张二维码 ZIP",
                                        Toast.LENGTH_SHORT).show();
                                CsvExporter.shareFile(act, zipFile, "application/zip",
                                        "分享批量二维码 ZIP（" + okCount + " 张）");
                            } catch (Throwable e) {
                                Toast.makeText(act, "分享失败：" + e.getMessage(),
                                        Toast.LENGTH_LONG).show();
                            }
                        }
                    });
                } catch (final Throwable e) {
                    act.runOnUiThread(new Runnable() {
                        @Override public void run() {
                            try {
                                Toast.makeText(act, "批量生成失败：" + e.getMessage(),
                                        Toast.LENGTH_LONG).show();
                            } catch (Throwable ignored) {}
                        }
                    });
                }
            }
        }, "qrfix-batchgen").start();
    }
}
