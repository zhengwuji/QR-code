package qrfix;

import android.app.Activity;
import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Multi-image concurrent batch QR/Barcode scanner.
 * Supports:
 * - Launching from Gallery multi-select (ClipData)
 * - Launching from System ACTION_SEND_MULTIPLE (image/*)
 * - Launching directly from Scan/Settings toolbox to pick multiple photos
 * Uses EnhancedDecoder (MLKit + ZXing + Inverted QR + Long-Screenshot Slicer)!
 */
public class BatchScanActivity extends Activity {
    private static final int REQ_PICK_MULTI = 7201;
    private static final String EXTRA_URIS = "batch_uris";

    private static final class BatchItem {
        final int index;
        final Uri uri;
        EnhancedDecoder.DecodedResult result;
        BatchItem(int index, Uri uri, EnhancedDecoder.DecodedResult result) {
            this.index = index; this.uri = uri; this.result = result;
        }
    }

    private LinearLayout listContainer;
    private TextView tvStatus;
    private final List<BatchItem> results = new ArrayList<>();
    private boolean night;

    public static void launchWithUris(Context ctx, ArrayList<Uri> uris) {
        Intent it = new Intent(ctx, BatchScanActivity.class);
        it.putParcelableArrayListExtra(EXTRA_URIS, uris);
        if (!(ctx instanceof Activity)) it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        ctx.startActivity(it);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try { getWindow().setStatusBarColor(0xFF1CAB70); } catch (Throwable ignored) {}
        night = QrConfig.isNightMode(this);
        try { getWindow().setStatusBarColor(0xFF1CAB70); } catch (Throwable ignored) {}

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(night ? 0xFF121417 : 0xFFF3F5F8);

        // Top bar
        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setBackgroundColor(0xFF1CAB70);
        int pad = QrConfig.dp(this, 12);
        topBar.setPadding(pad, QrConfig.dp(this, 14), pad, QrConfig.dp(this, 14));

        TextView btnBack = new TextView(this);
        btnBack.setText("←");
        btnBack.setTextSize(22f);
        btnBack.setTextColor(Color.WHITE);
        btnBack.setPadding(QrConfig.dp(this, 6), 0, QrConfig.dp(this, 14), 0);
        btnBack.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { finish(); }
        });

        TextView tvTitle = new TextView(this);
        tvTitle.setText("相册批量识图（支持长图/反色）");
        tvTitle.setTextSize(17.5f);
        tvTitle.setTypeface(null, Typeface.BOLD);
        tvTitle.setTextColor(Color.WHITE);
        tvTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView btnPick = makeTopBtn("选图");
        btnPick.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openMultiPicker(); }
        });
        topBar.addView(btnBack);
        topBar.addView(tvTitle);
        topBar.addView(btnPick);
        root.addView(topBar);

        // Action row
        LinearLayout actionRow = new LinearLayout(this);
        actionRow.setOrientation(LinearLayout.HORIZONTAL);
        actionRow.setPadding(QrConfig.dp(this, 14), QrConfig.dp(this, 10), QrConfig.dp(this, 14), QrConfig.dp(this, 4));
        actionRow.addView(makeActionBtn("复制全部成功项", 0xFF1CAB70, new View.OnClickListener() {
            @Override public void onClick(View v) { copyAll(); }
        }));
        actionRow.addView(makeActionBtn("全部写入历史", 0xFF3B82F6, new View.OnClickListener() {
            @Override public void onClick(View v) { saveAllToHistory(); }
        }));
        actionRow.addView(makeActionBtn("导出CSV", 0xFF7B4DFF, new View.OnClickListener() {
            @Override public void onClick(View v) { exportBatchCsv(); }
        }));
        root.addView(actionRow);

        tvStatus = new TextView(this);
        tvStatus.setText("点击右上角「选图」选择多张图片，支持长截图切片与反色二维码自动增强识别");
        tvStatus.setTextSize(12.5f);
        tvStatus.setTextColor(night ? 0xFF94A3B8 : 0xFF475569);
        tvStatus.setPadding(QrConfig.dp(this, 16), QrConfig.dp(this, 6), QrConfig.dp(this, 16), QrConfig.dp(this, 8));
        root.addView(tvStatus);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        listContainer = new LinearLayout(this);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        listContainer.setPadding(QrConfig.dp(this, 14), 0, QrConfig.dp(this, 14), QrConfig.dp(this, 24));
        scroll.addView(listContainer);
        root.addView(scroll);

        setContentView(root);

        ArrayList<Uri> initial = getIntent() != null ? getIntent().<Uri>getParcelableArrayListExtra(EXTRA_URIS) : null;
        if ((initial == null || initial.isEmpty()) && getIntent() != null) {
            String csv = getIntent().getStringExtra("batch_paths");
            if (csv != null && !csv.trim().isEmpty()) {
                initial = new ArrayList<>();
                for (String p : csv.split(",")) {
                    String s = p.trim();
                    if (!s.isEmpty()) initial.add(Uri.fromFile(new File(s)));
                }
            }
        }
        if (initial != null && !initial.isEmpty()) {
            processUris(initial);
        } else {
            openMultiPicker();
        }
    }

    private TextView makeTopBtn(String s) {
        TextView tv = new TextView(this);
        tv.setText(s);
        tv.setTextSize(13f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setPadding(QrConfig.dp(this, 12), QrConfig.dp(this, 6), QrConfig.dp(this, 12), QrConfig.dp(this, 6));
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 6));
        gd.setColor(0x33FFFFFF);
        tv.setBackground(gd);
        return tv;
    }

    private TextView makeActionBtn(String label, int color, View.OnClickListener l) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(12.5f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(QrConfig.dp(this, 8), QrConfig.dp(this, 9), QrConfig.dp(this, 8), QrConfig.dp(this, 9));
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 8));
        gd.setColor(color);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.setMargins(QrConfig.dp(this, 4), 0, QrConfig.dp(this, 4), 0);
        tv.setLayoutParams(lp);
        tv.setOnClickListener(l);
        return tv;
    }

    private void openMultiPicker() {
        try {
            Intent it = new Intent(Intent.ACTION_GET_CONTENT);
            it.setType("image/*");
            it.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
            startActivityForResult(Intent.createChooser(it, "选择要批量识图的图片"), REQ_PICK_MULTI);
        } catch (Throwable e) {
            Toast.makeText(this, "无法打开相册选择器", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PICK_MULTI && resultCode == RESULT_OK && data != null) {
            ArrayList<Uri> uris = new ArrayList<>();
            ClipData clip = data.getClipData();
            if (clip != null) {
                for (int i = 0; i < clip.getItemCount(); i++) {
                    Uri u = clip.getItemAt(i).getUri();
                    if (u != null) uris.add(u);
                }
            } else if (data.getData() != null) {
                uris.add(data.getData());
            }
            if (!uris.isEmpty()) processUris(uris);
        }
    }

    private void processUris(final List<Uri> uris) {
        results.clear();
        listContainer.removeAllViews();
        final int total = uris.size();
        tvStatus.setText("正在并发识别 " + total + " 张图片...");

        final BatchItem[] arr = new BatchItem[total];
        final int[] doneCount = {0};
        final int[] okCount = {0};
        ExecutorService pool = Executors.newFixedThreadPool(Math.min(4, Math.max(1, total)));
        for (int i = 0; i < total; i++) {
            final int idx = i;
            final Uri uri = uris.get(i);
            pool.execute(new Runnable() {
                @Override
                public void run() {
                    EnhancedDecoder.DecodedResult r = EnhancedDecoder.decodeUri(BatchScanActivity.this, uri);
                    arr[idx] = new BatchItem(idx + 1, uri, r);
                    synchronized (doneCount) {
                        doneCount[0]++;
                        if (r != null) okCount[0]++;
                        final int d = doneCount[0];
                        final int ok = okCount[0];
                        runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                tvStatus.setText("进度：" + d + " / " + total + "（成功识别 " + ok + " 项）");
                                if (d == total) {
                                    results.clear();
                                    for (BatchItem bi : arr) {
                                        if (bi != null) results.add(bi);
                                    }
                                    renderResults();
                                }
                            }
                        });
                    }
                }
            });
        }
        pool.shutdown();
    }

    private void renderResults() {
        listContainer.removeAllViews();
        int cardBg = night ? 0xFF1E2228 : 0xFFFFFFFF;
        int txtMain = night ? 0xFFEEEEEE : 0xFF1E293B;
        int txtSub = night ? 0xFF94A3B8 : 0xFF64748B;

        for (final BatchItem bi : results) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            int p = QrConfig.dp(this, 12);
            card.setPadding(p, p, p, p);
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(this, 10));
            gd.setColor(cardBg);
            gd.setStroke(QrConfig.dp(this, 1), bi.result != null ? 0xFF1CAB70 : 0xFFEF4444);
            card.setBackground(gd);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = QrConfig.dp(this, 10);
            card.setLayoutParams(lp);

            TextView head = new TextView(this);
            if (bi.result != null) {
                head.setText("#" + bi.index + "  [" + bi.result.format + "]  引擎: " + bi.result.method);
                head.setTextColor(0xFF1CAB70);
            } else {
                head.setText("#" + bi.index + "  未识别到二维码或条码");
                head.setTextColor(0xFFEF4444);
            }
            head.setTextSize(12f);
            head.setTypeface(null, Typeface.BOLD);
            card.addView(head);

            TextView body = new TextView(this);
            body.setText(bi.result != null ? bi.result.text : (bi.uri.getLastPathSegment() + ""));
            body.setTextSize(14f);
            body.setTextColor(bi.result != null ? txtMain : txtSub);
            body.setPadding(0, QrConfig.dp(this, 6), 0, QrConfig.dp(this, 4));
            card.addView(body);

            if (bi.result != null) {
                LinearLayout row = new LinearLayout(this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                TextView btnCopy = new TextView(this);
                btnCopy.setText("复制内容");
                btnCopy.setTextSize(12.5f);
                btnCopy.setTextColor(0xFF3B82F6);
                btnCopy.setTypeface(null, Typeface.BOLD);
                btnCopy.setPadding(0, QrConfig.dp(this, 4), QrConfig.dp(this, 18), 0);
                btnCopy.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        SmartAnalyzer.copyText(BatchScanActivity.this, "识别内容", bi.result.text);
                        Toast.makeText(BatchScanActivity.this, "已复制", Toast.LENGTH_SHORT).show();
                    }
                });
                TextView btnOpen = new TextView(this);
                btnOpen.setText("智能详情页");
                btnOpen.setTextSize(12.5f);
                btnOpen.setTextColor(0xFF1CAB70);
                btnOpen.setTypeface(null, Typeface.BOLD);
                btnOpen.setPadding(0, QrConfig.dp(this, 4), 0, 0);
                btnOpen.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        HostBridge.openRawInScanResult(BatchScanActivity.this, bi.result.text, bi.result.format);
                    }
                });
                row.addView(btnCopy);
                row.addView(btnOpen);
                card.addView(row);
            }
            listContainer.addView(card);
        }
    }

    private void copyAll() {
        StringBuilder sb = new StringBuilder();
        int n = 0;
        for (BatchItem bi : results) {
            if (bi.result != null) {
                sb.append(bi.result.text).append('\n');
                n++;
            }
        }
        if (n == 0) {
            Toast.makeText(this, "没有可复制的识别结果", Toast.LENGTH_SHORT).show();
            return;
        }
        SmartAnalyzer.copyText(this, "批量识图结果", sb.toString().trim());
        Toast.makeText(this, "已复制 " + n + " 条识别结果", Toast.LENGTH_SHORT).show();
    }

    private void saveAllToHistory() {
        if (QrConfig.isIncognito(this)) {
            Toast.makeText(this, "当前处于无痕模式，未写入历史记录", Toast.LENGTH_SHORT).show();
            return;
        }
        int n = 0;
        for (BatchItem bi : results) {
            if (bi.result != null) {
                HostBridge.insertHistory(this, bi.result.format, bi.result.text, bi.result.text, "", System.currentTimeMillis());
                n++;
            }
        }
        Toast.makeText(this, n > 0 ? ("已保存 " + n + " 条记录到历史") : "没有可保存的识别结果", Toast.LENGTH_SHORT).show();
    }

    private void exportBatchCsv() {
        try {
            StringBuilder sb = new StringBuilder("Index,Format,Method,Content\n");
            int n = 0;
            for (BatchItem bi : results) {
                if (bi.result != null) {
                    sb.append(bi.index).append(',')
                      .append(bi.result.format).append(',')
                      .append(bi.result.method).append(",\"")
                      .append(bi.result.text.replace("\"", "\"\"")).append("\"\n");
                    n++;
                }
            }
            if (n == 0) {
                Toast.makeText(this, "没有可导出的识别结果", Toast.LENGTH_SHORT).show();
                return;
            }
            File dir = new File(getCacheDir(), "exports");
            dir.mkdirs();
            File f = new File(dir, "batch_scan_export.csv");
            FileOutputStream fos = new FileOutputStream(f);
            fos.write(new byte[]{(byte) 0xEF, (byte) 0xBB, (byte) 0xBF});
            fos.write(sb.toString().getBytes("UTF-8"));
            fos.close();
            CsvExporter.shareFile(this, f, "text/csv", "导出批量识图 CSV");
        } catch (Throwable e) {
            Toast.makeText(this, "导出失败", Toast.LENGTH_SHORT).show();
        }
    }
}
