package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;

/**
 * Full-featured History Manager:
 * - Real-time keyword search (raw content + custom note + format)
 * - Type filter chips: 全部 / 收藏⭐ / 网址 / Wi-Fi / 2FA / 条码 / 文本
 * - Pin starred favorites to top + edit custom note
 * - Export CSV (UTF-8 BOM) / Backup JSON / Import JSON via SAF
 */
public class HistoryProActivity extends Activity {
    private static final int REQ_IMPORT_JSON = 7101;
    private static final String[] FILTERS = {"全部", "收藏", "网址", "Wi-Fi", "2FA", "条码", "文本"};

    private List<HostBridge.HistoryItem> allItems = new ArrayList<>();
    private Map<String, Boolean> favs;
    private Map<String, String> notes;
    private String currentFilter = "全部";
    private String currentQuery = "";

    private LinearLayout listContainer;
    private TextView tvSummary;
    private final List<TextView> chipViews = new ArrayList<>();
    private boolean night;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try { getWindow().setStatusBarColor(0xFF1CAB70); } catch (Throwable ignored) {}
        night = QrConfig.isNightMode(this);
        try { getWindow().setStatusBarColor(0xFF1CAB70); } catch (Throwable ignored) {}

        int bgMain = night ? 0xFF121417 : 0xFFF3F5F8;
        int bgCard = night ? 0xFF1E2228 : 0xFFFFFFFF;
        int textMain = night ? 0xFFEEEEEE : 0xFF1A202C;
        int textSub = night ? 0xFF94A3B8 : 0xFF64748B;

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(bgMain);

        // Top Bar
        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setBackgroundColor(0xFF1CAB70);
        int topPad = QrConfig.dp(this, 12);
        topBar.setPadding(topPad, QrConfig.dp(this, 14), topPad, QrConfig.dp(this, 14));

        TextView btnBack = new TextView(this);
        btnBack.setText("←");
        btnBack.setTextSize(22f);
        btnBack.setTextColor(Color.WHITE);
        btnBack.setPadding(QrConfig.dp(this, 6), 0, QrConfig.dp(this, 14), 0);
        btnBack.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { finish(); }
        });

        TextView tvTitle = new TextView(this);
        tvTitle.setText("高级历史管理");
        tvTitle.setTextSize(19f);
        tvTitle.setTypeface(null, Typeface.BOLD);
        tvTitle.setTextColor(Color.WHITE);
        tvTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView btnCsv = makeTopBtn("CSV");
        btnCsv.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { CsvExporter.export(HistoryProActivity.this); }
        });
        TextView btnBackup = makeTopBtn("备份");
        btnBackup.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { CsvExporter.exportJson(HistoryProActivity.this); }
        });
        TextView btnImport = makeTopBtn("导入");
        btnImport.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { startJsonImportPicker(); }
        });

        topBar.addView(btnBack);
        topBar.addView(tvTitle);
        topBar.addView(btnCsv);
        topBar.addView(btnBackup);
        topBar.addView(btnImport);
        root.addView(topBar);

        // Secondary action strip: stats / dedupe / encrypted backup / 2FA manager
        HorizontalScrollView actionHsv = new HorizontalScrollView(this);
        actionHsv.setHorizontalScrollBarEnabled(false);
        LinearLayout actionRow = new LinearLayout(this);
        actionRow.setOrientation(LinearLayout.HORIZONTAL);
        actionRow.setPadding(QrConfig.dp(this, 12), QrConfig.dp(this, 8), QrConfig.dp(this, 12), 0);
        actionRow.addView(makeStripBtn("📊 统计分析", 0xFF0EA5E9, new View.OnClickListener() {
            @Override public void onClick(View v) { showStatsDialog(); }
        }));
        actionRow.addView(makeStripBtn("🧹 一键去重", 0xFFF59E0B, new View.OnClickListener() {
            @Override public void onClick(View v) { confirmDedupe(); }
        }));
        actionRow.addView(makeStripBtn("🔐 加密备份", 0xFF7B4DFF, new View.OnClickListener() {
            @Override public void onClick(View v) { showEncryptedBackupDialog(); }
        }));
        actionRow.addView(makeStripBtn("🔑 2FA 验证器", 0xFF1CAB70, new View.OnClickListener() {
            @Override public void onClick(View v) {
                try { TotpDialogHelper.show(HistoryProActivity.this); } catch (Throwable ignored) {}
            }
        }));
        actionHsv.addView(actionRow);
        root.addView(actionHsv);

        // Search box
        EditText etSearch = new EditText(this);
        etSearch.setHint("搜索内容、域名或自定义备注...");
        etSearch.setTextColor(textMain);
        etSearch.setHintTextColor(textSub);
        etSearch.setTextSize(14f);
        etSearch.setSingleLine(true);
        GradientDrawable searchBg = new GradientDrawable();
        searchBg.setCornerRadius(QrConfig.dp(this, 10));
        searchBg.setColor(bgCard);
        searchBg.setStroke(QrConfig.dp(this, 1), night ? 0xFF333B46 : 0xFFDCE3EC);
        etSearch.setBackground(searchBg);
        int sp = QrConfig.dp(this, 12);
        etSearch.setPadding(sp, QrConfig.dp(this, 10), sp, QrConfig.dp(this, 10));
        LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sLp.setMargins(QrConfig.dp(this, 14), QrConfig.dp(this, 12), QrConfig.dp(this, 14), QrConfig.dp(this, 8));
        etSearch.setLayoutParams(sLp);
        etSearch.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            @Override public void onTextChanged(CharSequence s, int a, int b, int c) {
                currentQuery = s == null ? "" : s.toString().trim().toLowerCase();
                renderList();
            }
            @Override public void afterTextChanged(Editable s) {}
        });
        root.addView(etSearch);

        // Filter chips row
        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout chipRow = new LinearLayout(this);
        chipRow.setOrientation(LinearLayout.HORIZONTAL);
        chipRow.setPadding(QrConfig.dp(this, 12), 0, QrConfig.dp(this, 12), QrConfig.dp(this, 6));
        for (final String f : FILTERS) {
            TextView chip = new TextView(this);
            chip.setText(f);
            chip.setTextSize(12.5f);
            chip.setPadding(QrConfig.dp(this, 12), QrConfig.dp(this, 6), QrConfig.dp(this, 12), QrConfig.dp(this, 6));
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.setMargins(QrConfig.dp(this, 4), 0, QrConfig.dp(this, 4), 0);
            chip.setLayoutParams(clp);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    currentFilter = f;
                    updateChipStyles();
                    renderList();
                }
            });
            chipViews.add(chip);
            chipRow.addView(chip);
        }
        hsv.addView(chipRow);
        root.addView(hsv);
        updateChipStyles();

        tvSummary = new TextView(this);
        tvSummary.setTextSize(12f);
        tvSummary.setTextColor(textSub);
        tvSummary.setPadding(QrConfig.dp(this, 16), QrConfig.dp(this, 2), QrConfig.dp(this, 16), QrConfig.dp(this, 6));
        root.addView(tvSummary);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        listContainer = new LinearLayout(this);
        listContainer.setOrientation(LinearLayout.VERTICAL);
        listContainer.setPadding(QrConfig.dp(this, 14), 0, QrConfig.dp(this, 14), QrConfig.dp(this, 24));
        scroll.addView(listContainer);
        root.addView(scroll);

        setContentView(root);
        tvSummary.setText("正在验证身份...");
        if (QrConfig.isHistoryLockEnabled(this)) {
            BiometricLockHelper.requireAuthIfNeeded(this, "解锁历史记录", new Runnable() {
                @Override public void run() { startAfterUnlock(); }
            }, new Runnable() {
                @Override public void run() { finish(); }
            });
        } else {
            startAfterUnlock();
        }
    }

    private void startAfterUnlock() {
        reloadData();
        if (getIntent() != null && getIntent().getBooleanExtra("auto_import", false)) {
            startJsonImportPicker();
        }
    }

    private TextView makeStripBtn(String label, int color, View.OnClickListener l) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(12f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        int hp = QrConfig.dp(this, 11);
        int vp = QrConfig.dp(this, 5);
        tv.setPadding(hp, vp, hp, vp);
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 14));
        gd.setColor(color);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = QrConfig.dp(this, 8);
        tv.setLayoutParams(lp);
        tv.setOnClickListener(l);
        return tv;
    }

    private static String classify(HostBridge.HistoryItem it) {
        String low = it.raw == null ? "" : it.raw.trim().toLowerCase(Locale.ROOT);
        if (low.startsWith("wifi:") || "WIFI".equals(it.contentFormat)) return "Wi-Fi";
        if (low.startsWith("otpauth://")) return "2FA";
        if (low.startsWith("http://") || low.startsWith("https://")) return "URL";
        if (SmartAnalyzer.detectExpressCarrier(it.raw) != null) return "快递";
        if (low.startsWith("begin:vcard") || low.startsWith("mecard:")) return "名片";
        if (!"QR_CODE".equalsIgnoreCase(it.barcodeFormat)) return "条码";
        return "文本";
    }

    private static String extractHost(String raw) {
        try {
            String s = raw.trim();
            int p = s.indexOf("://");
            if (p < 0) return "";
            s = s.substring(p + 3);
            int e = s.length();
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c == '/' || c == '?' || c == '#' || c == ':') { e = i; break; }
            }
            s = s.substring(0, e).toLowerCase(Locale.ROOT);
            if (s.startsWith("www.")) s = s.substring(4);
            return s;
        } catch (Throwable t) {
            return "";
        }
    }

    private void showStatsDialog() {
        try {
            List<HostBridge.HistoryItem> data = allItems == null ? new ArrayList<HostBridge.HistoryItem>() : allItems;
            Map<String, Boolean> f = favs == null ? QrConfig.loadFavorites(this) : favs;
            Map<String, Integer> typeCounts = new HashMap<>();
            Map<String, Integer> domainCounts = new HashMap<>();
            int favCount = 0;
            for (HostBridge.HistoryItem it : data) {
                if (Boolean.TRUE.equals(f.get(it.key()))) favCount++;
                String t = classify(it);
                Integer c = typeCounts.get(t);
                typeCounts.put(t, c == null ? 1 : c + 1);
                String h = extractHost(it.raw);
                if (!h.isEmpty()) {
                    Integer dc = domainCounts.get(h);
                    domainCounts.put(h, dc == null ? 1 : dc + 1);
                }
            }
            List<Map.Entry<String, Integer>> doms = new ArrayList<>(domainCounts.entrySet());
            Collections.sort(doms, new Comparator<Map.Entry<String, Integer>>() {
                @Override public int compare(Map.Entry<String, Integer> a, Map.Entry<String, Integer> b) {
                    int c = b.getValue().compareTo(a.getValue());
                    return c != 0 ? c : a.getKey().compareTo(b.getKey());
                }
            });
            StringBuilder sb = new StringBuilder();
            sb.append("总条数：").append(data.size()).append("\n");
            sb.append("收藏数：").append(favCount).append("\n\n");
            sb.append("【类型分布】\n");
            String[] order = {"URL", "Wi-Fi", "2FA", "快递", "名片", "条码", "文本"};
            Set<String> printed = new HashSet<>();
            for (String k : order) {
                Integer v = typeCounts.get(k);
                if (v != null) {
                    sb.append(k).append("：").append(v).append("\n");
                    printed.add(k);
                }
            }
            for (Map.Entry<String, Integer> e : typeCounts.entrySet()) {
                if (!printed.contains(e.getKey())) {
                    sb.append(e.getKey()).append("：").append(e.getValue()).append("\n");
                }
            }
            sb.append("\n【Top 5 高频域名】\n");
            if (doms.isEmpty()) {
                sb.append("暂无 URL 域名记录\n");
            } else {
                int lim = Math.min(5, doms.size());
                for (int i = 0; i < lim; i++) {
                    sb.append(i + 1).append(". ").append(doms.get(i).getKey())
                      .append("  ×").append(doms.get(i).getValue()).append("\n");
                }
            }
            new AlertDialog.Builder(this)
                    .setTitle("历史记录统计分析")
                    .setMessage(sb.toString())
                    .setPositiveButton("关闭", null)
                    .show();
        } catch (Throwable t) {
            Toast.makeText(this, "统计失败：" + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void confirmDedupe() {
        try {
            final Map<String, List<HostBridge.HistoryItem>> groups = new HashMap<>();
            List<HostBridge.HistoryItem> data = allItems == null ? new ArrayList<HostBridge.HistoryItem>() : allItems;
            Map<String, Boolean> f = favs == null ? QrConfig.loadFavorites(this) : favs;
            for (HostBridge.HistoryItem it : data) {
                String raw = it.raw == null ? "" : it.raw.trim();
                List<HostBridge.HistoryItem> g = groups.get(raw);
                if (g == null) { g = new ArrayList<>(); groups.put(raw, g); }
                g.add(it);
            }
            final List<Object> toDelete = new ArrayList<>();
            final Map<String, Boolean> fRef = f;
            for (List<HostBridge.HistoryItem> g : groups.values()) {
                if (g.size() <= 1) continue;
                Collections.sort(g, new Comparator<HostBridge.HistoryItem>() {
                    @Override public int compare(HostBridge.HistoryItem a, HostBridge.HistoryItem b) {
                        boolean fa = Boolean.TRUE.equals(fRef.get(a.key()));
                        boolean fb = Boolean.TRUE.equals(fRef.get(b.key()));
                        if (fa != fb) return fa ? -1 : 1;
                        return Long.compare(b.timestamp, a.timestamp);
                    }
                });
                HostBridge.HistoryItem newest = g.get(0);
                for (HostBridge.HistoryItem it : g) {
                    boolean isFav = Boolean.TRUE.equals(fRef.get(it.key()));
                    if (it == newest) continue;
                    if (isFav) continue;
                    if (Object.class.isInstance(it.rawEntity) && it.rawEntity != null) {
                        toDelete.add(it.rawEntity);
                    }
                }
            }
            if (toDelete.isEmpty()) {
                Toast.makeText(this, "没有重复记录需要清理", Toast.LENGTH_SHORT).show();
                return;
            }
            new AlertDialog.Builder(this)
                    .setTitle("一键去重")
                    .setMessage("将按原始内容精确去重，保留最新一条及所有已收藏条目。\n预计清理 " + toDelete.size() + " 条重复记录，是否继续？")
                    .setPositiveButton("清理", new DialogInterface.OnClickListener() {
                        @Override public void onClick(DialogInterface d, int w) {
                            new Thread(new Runnable() {
                                @Override public void run() {
                                    try {
                                        HostBridge.deleteHistoryEntities(HistoryProActivity.this, toDelete);
                                    } catch (Throwable ignored) {}
                                    runOnUiThread(new Runnable() {
                                        @Override public void run() {
                                            Toast.makeText(HistoryProActivity.this, "已清理 " + toDelete.size() + " 条重复记录", Toast.LENGTH_SHORT).show();
                                            reloadData();
                                        }
                                    });
                                }
                            }).start();
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
        } catch (Throwable t) {
            Toast.makeText(this, "去重失败：" + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void showEncryptedBackupDialog() {
        try {
            final EditText etPw = new EditText(this);
            etPw.setHint("输入备份口令（至少 4 位）");
            etPw.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
            int p = QrConfig.dp(this, 16);
            etPw.setPadding(p, p, p, p);
            new AlertDialog.Builder(this)
                    .setTitle("🔐 加密备份导出")
                    .setMessage("使用 PBKDF2-HmacSHA256(100,000 次) + AES-256-GCM 加密整份历史备份。")
                    .setView(etPw)
                    .setPositiveButton("加密导出", new DialogInterface.OnClickListener() {
                        @Override public void onClick(DialogInterface d, int w) {
                            String pw = etPw.getText().toString();
                            if (pw.length() < 4) {
                                Toast.makeText(HistoryProActivity.this, "口令至少 4 位", Toast.LENGTH_SHORT).show();
                                return;
                            }
                            Toast.makeText(HistoryProActivity.this, "正在加密备份...", Toast.LENGTH_SHORT).show();
                            CsvExporter.exportJsonEncrypted(HistoryProActivity.this, pw);
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
        } catch (Throwable t) {
            Toast.makeText(this, "无法打开加密备份弹窗", Toast.LENGTH_SHORT).show();
        }
    }

    /** Prompt password if backup encrypted, then import on background thread. */
    private void importBackupUri(final Uri uri, final String presetPassword) {
        try {
            final String content = CsvExporter.readUriText(this, uri);
            if (CsvExporter.looksEncrypted(content) && (presetPassword == null || presetPassword.length() == 0)) {
                final EditText etPw = new EditText(this);
                etPw.setHint("输入备份口令");
                etPw.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
                int p = QrConfig.dp(this, 16);
                etPw.setPadding(p, p, p, p);
                new AlertDialog.Builder(this)
                        .setTitle("加密备份恢复")
                        .setMessage("检测到加密备份文件，请输入导出时设置的口令。")
                        .setView(etPw)
                        .setPositiveButton("解密导入", new DialogInterface.OnClickListener() {
                            @Override public void onClick(DialogInterface d, int w) {
                                doImport(content, etPw.getText().toString());
                            }
                        })
                        .setNegativeButton("取消", null)
                        .show();
            } else {
                doImport(content, presetPassword);
            }
        } catch (final Throwable e) {
            Toast.makeText(this, "读取文件失败：" + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private void doImport(final String content, final String password) {
        new Thread(new Runnable() {
            @Override public void run() {
                try {
                    final int n = CsvExporter.importJsonFromText(HistoryProActivity.this, content, password);
                    runOnUiThread(new Runnable() {
                        @Override public void run() {
                            Toast.makeText(HistoryProActivity.this, "成功导入 " + n + " 条新记录（收藏与备注已合并）", Toast.LENGTH_LONG).show();
                            reloadData();
                        }
                    });
                } catch (final Throwable e) {
                    runOnUiThread(new Runnable() {
                        @Override public void run() {
                            String msg = e.getMessage();
                            if (msg == null || msg.isEmpty()) msg = "文件格式不正确";
                            Toast.makeText(HistoryProActivity.this, "导入失败：" + msg, Toast.LENGTH_LONG).show();
                        }
                    });
                }
            }
        }).start();
    }

    private TextView makeTopBtn(String label) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(12.5f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        int hp = QrConfig.dp(this, 9);
        int vp = QrConfig.dp(this, 5);
        tv.setPadding(hp, vp, hp, vp);
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 6));
        gd.setColor(0x33FFFFFF);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = QrConfig.dp(this, 6);
        tv.setLayoutParams(lp);
        return tv;
    }

    private void updateChipStyles() {
        for (TextView tv : chipViews) {
            boolean active = currentFilter.equals(tv.getText().toString());
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(this, 14));
            if (active) {
                gd.setColor(0xFF1CAB70);
                tv.setTextColor(Color.WHITE);
                tv.setTypeface(null, Typeface.BOLD);
            } else {
                gd.setColor(night ? 0xFF242A32 : 0xFFE6EBF1);
                tv.setTextColor(night ? 0xFFCBD5E1 : 0xFF475569);
                tv.setTypeface(null, Typeface.NORMAL);
            }
            tv.setBackground(gd);
        }
    }

    private void reloadData() {
        tvSummary.setText("正在加载历史记录...");
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<HostBridge.HistoryItem> loaded = HostBridge.loadAllHistory(HistoryProActivity.this);
                final Map<String, Boolean> f = QrConfig.loadFavorites(HistoryProActivity.this);
                final Map<String, String> n = QrConfig.loadNotes(HistoryProActivity.this);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        allItems = loaded;
                        favs = f;
                        notes = n;
                        renderList();
                    }
                });
            }
        }).start();
    }

    private boolean matchesFilter(HostBridge.HistoryItem it) {
        String key = it.key();
        String raw = it.raw == null ? "" : it.raw;
        String low = raw.trim().toLowerCase();
        String note = notes != null && notes.containsKey(key) ? notes.get(key) : "";
        if (!currentQuery.isEmpty()) {
            boolean hit = low.contains(currentQuery)
                    || (note != null && note.toLowerCase().contains(currentQuery))
                    || it.barcodeFormat.toLowerCase().contains(currentQuery);
            if (!hit) return false;
        }
        if ("全部".equals(currentFilter)) return true;
        if ("收藏".equals(currentFilter)) return favs != null && Boolean.TRUE.equals(favs.get(key));
        if ("网址".equals(currentFilter)) return low.startsWith("http://") || low.startsWith("https://") || "URI".equals(it.contentFormat);
        if ("Wi-Fi".equals(currentFilter)) return low.startsWith("wifi:") || "WIFI".equals(it.contentFormat);
        if ("2FA".equals(currentFilter)) return low.startsWith("otpauth://");
        if ("条码".equals(currentFilter)) return !"QR_CODE".equalsIgnoreCase(it.barcodeFormat);
        if ("文本".equals(currentFilter)) {
            return !low.startsWith("http://") && !low.startsWith("https://")
                    && !low.startsWith("wifi:") && !low.startsWith("otpauth://");
        }
        return true;
    }

    private void renderList() {
        listContainer.removeAllViews();
        List<HostBridge.HistoryItem> filtered = new ArrayList<>();
        for (HostBridge.HistoryItem it : allItems) {
            if (matchesFilter(it)) filtered.add(it);
        }
        // Sort: starred favorites pinned first, then newest timestamp first
        Collections.sort(filtered, new Comparator<HostBridge.HistoryItem>() {
            @Override
            public int compare(HostBridge.HistoryItem a, HostBridge.HistoryItem b) {
                boolean fa = favs != null && Boolean.TRUE.equals(favs.get(a.key()));
                boolean fb = favs != null && Boolean.TRUE.equals(favs.get(b.key()));
                if (fa != fb) return fa ? -1 : 1;
                return Long.compare(b.timestamp, a.timestamp);
            }
        });

        tvSummary.setText("共 " + allItems.size() + " 条历史，当前显示 " + filtered.size() + " 条（收藏项自动置顶）");
        if (filtered.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("没有匹配的历史记录");
            empty.setGravity(Gravity.CENTER);
            empty.setTextColor(night ? 0xFF94A3B8 : 0xFF64748B);
            empty.setPadding(0, QrConfig.dp(this, 60), 0, 0);
            listContainer.addView(empty);
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.getDefault());
        int cardBgColor = night ? 0xFF1E2228 : 0xFFFFFFFF;
        int borderColor = night ? 0xFF2D333B : 0xFFE2E8F0;
        int txtMain = night ? 0xFFEEEEEE : 0xFF1E293B;
        int txtSub = night ? 0xFF94A3B8 : 0xFF64748B;

        for (final HostBridge.HistoryItem it : filtered) {
            final String key = it.key();
            final boolean isFav = favs != null && Boolean.TRUE.equals(favs.get(key));
            final String note = (notes != null && notes.containsKey(key)) ? notes.get(key) : "";

            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            int p = QrConfig.dp(this, 12);
            card.setPadding(p, p, p, p);
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(this, 12));
            gd.setColor(cardBgColor);
            gd.setStroke(QrConfig.dp(this, 1), isFav ? 0xFFF59E0B : borderColor);
            card.setBackground(gd);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = QrConfig.dp(this, 10);
            card.setLayoutParams(lp);

            // Header row: format badge + time + star button
            LinearLayout hRow = new LinearLayout(this);
            hRow.setOrientation(LinearLayout.HORIZONTAL);
            hRow.setGravity(Gravity.CENTER_VERTICAL);

            TextView tvMeta = new TextView(this);
            String dt = it.timestamp > 0 ? sdf.format(new Date(it.timestamp)) : "";
            tvMeta.setText((isFav ? "⭐ " : "") + it.barcodeFormat + " · " + dt);
            tvMeta.setTextSize(11.5f);
            tvMeta.setTextColor(isFav ? 0xFFF59E0B : 0xFF1CAB70);
            tvMeta.setTypeface(null, Typeface.BOLD);
            tvMeta.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView btnStar = new TextView(this);
            btnStar.setText(isFav ? "取消收藏" : "☆ 收藏");
            btnStar.setTextSize(11.5f);
            btnStar.setTextColor(isFav ? 0xFFF59E0B : txtSub);
            btnStar.setPadding(QrConfig.dp(this, 8), QrConfig.dp(this, 3), QrConfig.dp(this, 8), QrConfig.dp(this, 3));
            btnStar.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    boolean next = QrConfig.toggleFavorite(HistoryProActivity.this, key);
                    if (next) favs.put(key, Boolean.TRUE); else favs.remove(key);
                    renderList();
                }
            });

            TextView btnNote = new TextView(this);
            btnNote.setText("✎ 备注");
            btnNote.setTextSize(11.5f);
            btnNote.setTextColor(0xFF3B82F6);
            btnNote.setPadding(QrConfig.dp(this, 8), QrConfig.dp(this, 3), QrConfig.dp(this, 4), QrConfig.dp(this, 3));
            btnNote.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showEditNoteDialog(key, note);
                }
            });

            hRow.addView(tvMeta);
            hRow.addView(btnStar);
            hRow.addView(btnNote);
            card.addView(hRow);

            TextView tvContent = new TextView(this);
            tvContent.setText(it.raw);
            tvContent.setTextSize(14f);
            tvContent.setTextColor(txtMain);
            tvContent.setMaxLines(3);
            tvContent.setPadding(0, QrConfig.dp(this, 6), 0, QrConfig.dp(this, 4));
            card.addView(tvContent);

            if (note != null && !note.isEmpty()) {
                TextView tvNote = new TextView(this);
                tvNote.setText("备注：" + note);
                tvNote.setTextSize(12f);
                tvNote.setTextColor(0xFF3B82F6);
                tvNote.setPadding(0, 0, 0, QrConfig.dp(this, 4));
                card.addView(tvNote);
            }

            // Bottom quick action row
            LinearLayout bRow = new LinearLayout(this);
            bRow.setOrientation(LinearLayout.HORIZONTAL);
            bRow.setPadding(0, QrConfig.dp(this, 4), 0, 0);

            bRow.addView(makeSmallAction("查看详情", 0xFF1CAB70, new View.OnClickListener() {
                @Override public void onClick(View v) { HostBridge.openHistoryInScanResult(HistoryProActivity.this, it.rawEntity); }
            }));
            bRow.addView(makeSmallAction("复制", 0xFF3B82F6, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    SmartAnalyzer.copyText(HistoryProActivity.this, "历史内容", it.raw);
                    Toast.makeText(HistoryProActivity.this, "已复制", Toast.LENGTH_SHORT).show();
                }
            }));
            bRow.addView(makeSmallAction("美化生码", 0xFF7B4DFF, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    Intent studio = new Intent(HistoryProActivity.this, QrStudioActivity.class);
                    studio.putExtra("qr_text", it.raw);
                    startActivity(studio);
                }
            }));
            bRow.addView(makeSmallAction("删除", 0xFFEF4444, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    List<Object> one = new ArrayList<>();
                    one.add(it.rawEntity);
                    HostBridge.deleteHistoryEntities(HistoryProActivity.this, one);
                    allItems.remove(it);
                    renderList();
                    Toast.makeText(HistoryProActivity.this, "已删除", Toast.LENGTH_SHORT).show();
                }
            }));
            card.addView(bRow);

            listContainer.addView(card);
        }
    }

    private TextView makeSmallAction(String label, int color, View.OnClickListener l) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(12f);
        tv.setTextColor(color);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setPadding(0, QrConfig.dp(this, 4), QrConfig.dp(this, 16), QrConfig.dp(this, 2));
        tv.setOnClickListener(l);
        return tv;
    }

    private void showEditNoteDialog(final String key, String existing) {
        final EditText et = new EditText(this);
        et.setText(existing == null ? "" : existing);
        et.setHint("输入自定义备注（如：公司WiFi、快递单号）");
        int p = QrConfig.dp(this, 16);
        et.setPadding(p, p, p, p);
        new AlertDialog.Builder(this)
                .setTitle("编辑备注")
                .setView(et)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String val = et.getText().toString().trim();
                        QrConfig.setNote(HistoryProActivity.this, key, val);
                        if (val.isEmpty()) notes.remove(key); else notes.put(key, val);
                        renderList();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void startJsonImportPicker() {
        try {
            Intent it = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            it.addCategory(Intent.CATEGORY_OPENABLE);
            it.setType("*/*");
            startActivityForResult(it, REQ_IMPORT_JSON);
        } catch (Throwable e) {
            Toast.makeText(this, "无法打开文件选择器", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (BiometricLockHelper.handleActivityResult(this, requestCode, resultCode, data)) return;
        if (requestCode == REQ_IMPORT_JSON && resultCode == RESULT_OK && data != null && data.getData() != null) {
            importBackupUri(data.getData(), null);
        }
    }
}
