package qrfix;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * QR Beautify & Barcode & Wi-Fi Poster Studio:
 * - Mode 0: QR Beautify (Color themes, Square / Round Dot modules, H-level 30% ECC,
 *           Optional Center Logo [None / App Icon / Gallery Image], HD 1024px PNG export & share)
 * - Mode 1: 1D/2D Barcode family:
 *           Code 128 (e), EAN-13 (h), Code 39 (c), EAN-8 (g), UPC-A (o), ITF (i),
 *           PDF417 (k), DataMatrix (f), Aztec (a)
 *           with per-format input validation & auto check digit (EAN-8 / EAN-13 / UPC-A)
 * - Mode 2: Wi-Fi Guest Poster (1080x1400 rendered card, save to gallery & share)
 *           + Batch generate ZIP (up to 100 entries, delegated to BatchGenHelper)
 */
public class QrStudioActivity extends Activity {
    private static final int REQ_PICK_LOGO = 7301;

    private static final String[] COLOR_NAMES = {"经典黑", "商务蓝", "翡翠绿", "宝石红", "优雅紫", "琥珀棕"};
    private static final int[] COLOR_VALS = {0xFF111827, 0xFF1D4ED8, 0xFF0F8A5F, 0xFFBE123C, 0xFF6D28D9, 0xFF92400E};

    private static final String[] BARCODE_NAMES = {
            "Code 128", "EAN-13", "Code 39", "EAN-8", "UPC-A",
            "ITF", "PDF417", "DataMatrix", "Aztec"
    };
    // Verified result3.BarcodeFormat field mapping:
    // a=AZTEC, b=CODABAR, c=CODE_39, d=CODE_93, e=CODE_128, f=DATA_MATRIX,
    // g=EAN_8, h=EAN_13, i=ITF, k=PDF_417, l=QR_CODE, o=UPC_A, p=UPC_E
    private static final String[] BARCODE_FIELDS = {"e", "h", "c", "g", "o", "i", "k", "f", "a"};
    private static final String[] BARCODE_SAMPLES = {
            "HELLO-QR-128", "690123456789", "QR-2026-CODE39", "6901234", "01234567890",
            "12345678", "PDF417-QR-STUDIO", "DATAMATRIX-2026", "AZTEC-QR-2026"
    };
    private static final String[] BARCODE_HINTS = {
            "Code 128：任意 ASCII 字符（1-80 字符）",
            "EAN-13：输入 12 位数字自动补校验位，或输入 13 位数字校验",
            "Code 39：大写字母 / 数字 / - . 空格 $ / + %（自动转大写）",
            "EAN-8：输入 7 位数字自动补校验位，或输入 8 位数字校验",
            "UPC-A：输入 11 位数字自动补校验位，或输入 12 位数字校验",
            "ITF：纯数字且位数为偶数（2-40 位），如 12345678",
            "PDF417：任意文本，建议 1-800 字符",
            "DataMatrix：任意文本，建议 1-800 字符",
            "Aztec：任意文本，建议 1-800 字符"
    };

    private int mode = 0; // 0 = QR Beautify, 1 = Barcode family, 2 = Wi-Fi poster / batch
    private int fgColor = COLOR_VALS[0];
    private boolean dotStyle = false;
    private int logoMode = 0; // 0=none, 1=app icon, 2=custom bitmap
    private Bitmap customLogo = null;
    private int barcodeIdx = 0;

    private EditText etInput;
    private ImageView ivPreview;
    private TextView tvHint;
    private LinearLayout previewWrap;
    private LinearLayout qrOptionsBox;
    private LinearLayout barcodeOptionsBox;
    private LinearLayout wifiBox;
    private final TextView[] barcodeChips = new TextView[BARCODE_NAMES.length];

    private TextView tabQr, tabBar, tabWifi;
    private Bitmap currentBitmap;
    private boolean night;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try { getWindow().setStatusBarColor(0xFF1CAB70); } catch (Throwable ignored) {}
        night = QrConfig.isNightMode(this);

        int bgMain = night ? 0xFF121417 : 0xFFF3F5F8;
        int cardBg = night ? 0xFF1E2228 : 0xFFFFFFFF;
        int txtMain = night ? 0xFFEEEEEE : 0xFF1E293B;
        int txtSub = night ? 0xFF94A3B8 : 0xFF64748B;

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(bgMain);

        // Top Bar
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
        tvTitle.setText("二维码美化 & 条码工作室");
        tvTitle.setTextSize(18f);
        tvTitle.setTypeface(null, Typeface.BOLD);
        tvTitle.setTextColor(Color.WHITE);
        topBar.addView(btnBack);
        topBar.addView(tvTitle);
        root.addView(topBar);

        // Mode tabs (3 tabs)
        LinearLayout tabs = new LinearLayout(this);
        tabs.setOrientation(LinearLayout.HORIZONTAL);
        tabs.setBackgroundColor(cardBg);
        tabQr = makeTab("二维码美化", true);
        tabBar = makeTab("多码制条码", false);
        tabWifi = makeTab("Wi-Fi 海报", false);
        tabQr.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { setMode(0); }
        });
        tabBar.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { setMode(1); }
        });
        tabWifi.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { setMode(2); }
        });
        tabs.addView(tabQr);
        tabs.addView(tabBar);
        tabs.addView(tabWifi);
        root.addView(tabs);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(QrConfig.dp(this, 16), QrConfig.dp(this, 14), QrConfig.dp(this, 16), QrConfig.dp(this, 24));

        // Input box
        etInput = new EditText(this);
        etInput.setHint("输入文本、网址或条码数字...");
        etInput.setTextColor(txtMain);
        etInput.setHintTextColor(txtSub);
        etInput.setTextSize(14.5f);
        etInput.setMinLines(2);
        etInput.setMaxLines(4);
        GradientDrawable inBg = new GradientDrawable();
        inBg.setCornerRadius(QrConfig.dp(this, 10));
        inBg.setColor(cardBg);
        inBg.setStroke(QrConfig.dp(this, 1), night ? 0xFF333B46 : 0xFFDCE3EC);
        etInput.setBackground(inBg);
        int ip = QrConfig.dp(this, 12);
        etInput.setPadding(ip, ip, ip, ip);
        String initText = getIntent() != null ? getIntent().getStringExtra("qr_text") : null;
        if (initText != null && !initText.isEmpty()) {
            etInput.setText(initText);
        } else {
            etInput.setText("https://github.com/zhengwuji/QR-code");
        }
        etInput.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            @Override public void onTextChanged(CharSequence s, int a, int b, int c) { regenerate(); }
            @Override public void afterTextChanged(Editable s) {}
        });
        content.addView(etInput);

        // Preview frame (explicitly white background + forceDarkAllowed=false so QR is ALWAYS scannable!)
        previewWrap = new LinearLayout(this);
        previewWrap.setGravity(Gravity.CENTER);
        previewWrap.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable pBg = new GradientDrawable();
        pBg.setCornerRadius(QrConfig.dp(this, 14));
        pBg.setColor(Color.WHITE);
        pBg.setStroke(QrConfig.dp(this, 1), 0xFFE2E8F0);
        previewWrap.setBackground(pBg);
        if (Build.VERSION.SDK_INT >= 29) previewWrap.setForceDarkAllowed(false);
        previewWrap.setPadding(QrConfig.dp(this, 14), QrConfig.dp(this, 14), QrConfig.dp(this, 14), QrConfig.dp(this, 14));
        LinearLayout.LayoutParams pwLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        pwLp.topMargin = QrConfig.dp(this, 12);
        previewWrap.setLayoutParams(pwLp);

        ivPreview = new ImageView(this);
        if (Build.VERSION.SDK_INT >= 29) ivPreview.setForceDarkAllowed(false);
        ivPreview.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int sz = QrConfig.dp(this, 230);
        ivPreview.setLayoutParams(new LinearLayout.LayoutParams(sz, sz));
        previewWrap.addView(ivPreview);

        tvHint = new TextView(this);
        tvHint.setTextSize(11.5f);
        tvHint.setTextColor(0xFF64748B);
        tvHint.setGravity(Gravity.CENTER);
        tvHint.setPadding(QrConfig.dp(this, 6), QrConfig.dp(this, 6), QrConfig.dp(this, 6), 0);
        previewWrap.addView(tvHint);
        content.addView(previewWrap);

        // QR Beautify Options
        qrOptionsBox = new LinearLayout(this);
        qrOptionsBox.setOrientation(LinearLayout.VERTICAL);
        qrOptionsBox.setPadding(0, QrConfig.dp(this, 12), 0, 0);

        addLabel(qrOptionsBox, "配色主题", txtMain);
        LinearLayout colorRow = new LinearLayout(this);
        colorRow.setOrientation(LinearLayout.HORIZONTAL);
        for (int i = 0; i < COLOR_NAMES.length; i++) {
            final int col = COLOR_VALS[i];
            TextView cb = makeChip(COLOR_NAMES[i], col, Color.WHITE);
            cb.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { fgColor = col; regenerate(); }
            });
            colorRow.addView(cb);
        }
        qrOptionsBox.addView(colorRow);

        addLabel(qrOptionsBox, "码点样式 & 中心 Logo（自动 H 级 30% 高容错）", txtMain);
        LinearLayout styleRow = new LinearLayout(this);
        styleRow.setOrientation(LinearLayout.HORIZONTAL);
        styleRow.addView(makeToggleChip("经典方格", new View.OnClickListener() {
            @Override public void onClick(View v) { dotStyle = false; regenerate(); }
        }));
        styleRow.addView(makeToggleChip("圆点风格", new View.OnClickListener() {
            @Override public void onClick(View v) { dotStyle = true; regenerate(); }
        }));
        styleRow.addView(makeToggleChip("无 Logo", new View.OnClickListener() {
            @Override public void onClick(View v) { logoMode = 0; regenerate(); }
        }));
        styleRow.addView(makeToggleChip("应用图标", new View.OnClickListener() {
            @Override public void onClick(View v) { logoMode = 1; regenerate(); }
        }));
        styleRow.addView(makeToggleChip("相册选Logo", new View.OnClickListener() {
            @Override public void onClick(View v) { pickLogoFromGallery(); }
        }));
        qrOptionsBox.addView(styleRow);
        content.addView(qrOptionsBox);

        // Barcode Family Options (9 symbologies)
        barcodeOptionsBox = new LinearLayout(this);
        barcodeOptionsBox.setOrientation(LinearLayout.VERTICAL);
        barcodeOptionsBox.setVisibility(View.GONE);
        barcodeOptionsBox.setPadding(0, QrConfig.dp(this, 12), 0, 0);
        addLabel(barcodeOptionsBox, "选择条码 / 二维条码标准（共 9 种）", txtMain);
        for (int rowStart = 0; rowStart < BARCODE_NAMES.length; rowStart += 3) {
            LinearLayout barRow = new LinearLayout(this);
            barRow.setOrientation(LinearLayout.HORIZONTAL);
            for (int k = 0; k < 3 && rowStart + k < BARCODE_NAMES.length; k++) {
                final int idx = rowStart + k;
                TextView bb = makeChip(BARCODE_NAMES[idx], cardBg, txtMain);
                bb.setTextSize(11.5f);
                bb.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { selectBarcode(idx, true); }
                });
                barcodeChips[idx] = bb;
                barRow.addView(bb);
            }
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.topMargin = QrConfig.dp(this, 4);
            barRow.setLayoutParams(rlp);
            barcodeOptionsBox.addView(barRow);
        }
        tvBarcodeRule = new TextView(this);
        tvBarcodeRule.setTextSize(11.5f);
        tvBarcodeRule.setTextColor(txtSub);
        tvBarcodeRule.setPadding(0, QrConfig.dp(this, 8), 0, 0);
        barcodeOptionsBox.addView(tvBarcodeRule);
        content.addView(barcodeOptionsBox);

        // Wi-Fi Poster + Batch generation box
        wifiBox = new LinearLayout(this);
        wifiBox.setOrientation(LinearLayout.VERTICAL);
        wifiBox.setVisibility(View.GONE);
        wifiBox.setPadding(0, QrConfig.dp(this, 8), 0, 0);

        TextView wifiTitle = new TextView(this);
        wifiTitle.setText("📶 Wi-Fi 访客卡片海报");
        wifiTitle.setTextSize(16f);
        wifiTitle.setTypeface(null, Typeface.BOLD);
        wifiTitle.setTextColor(txtMain);
        wifiTitle.setPadding(0, QrConfig.dp(this, 8), 0, QrConfig.dp(this, 4));
        wifiBox.addView(wifiTitle);

        TextView wifiDesc = new TextView(this);
        wifiDesc.setText("输入 Wi-Fi 名称（SSID）、加密类型与密码，自动生成 1080×1400 高清访客海报（品牌绿顶栏、圆角白卡、高容错二维码、SSID/密码排版，可选显示明文密码），支持保存相册与系统分享。全程本地渲染，零联网。");
        wifiDesc.setTextSize(12.5f);
        wifiDesc.setTextColor(txtSub);
        wifiDesc.setLineSpacing(QrConfig.dp(this, 2), 1f);
        wifiBox.addView(wifiDesc);

        LinearLayout wifiBtnRow = new LinearLayout(this);
        wifiBtnRow.setOrientation(LinearLayout.HORIZONTAL);
        wifiBtnRow.setPadding(0, QrConfig.dp(this, 14), 0, 0);
        wifiBtnRow.addView(makeBigBtn("生成 Wi-Fi 访客卡片", 0xFF1CAB70, new View.OnClickListener() {
            @Override public void onClick(View v) {
                WifiCardHelper.showDialog(QrStudioActivity.this);
            }
        }));
        wifiBtnRow.addView(makeBigBtn("查看/生成示例", 0xFF3B82F6, new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    String ssid = "QRScanner_Guest";
                    Bitmap bmp = WifiCardHelper.renderPoster(ssid, "WPA", "12345678",
                            "欢迎连接 Wi-Fi", false);
                    WifiCardHelper.showPreviewDialog(QrStudioActivity.this, bmp);
                } catch (Throwable e) {
                    Toast.makeText(QrStudioActivity.this, "生成示例失败: " + e.getMessage(), Toast.LENGTH_SHORT).show();
                }
            }
        }));
        wifiBox.addView(wifiBtnRow);

        TextView batchTitle = new TextView(this);
        batchTitle.setText("📦 批量生码导出 ZIP");
        batchTitle.setTextSize(16f);
        batchTitle.setTypeface(null, Typeface.BOLD);
        batchTitle.setTextColor(txtMain);
        batchTitle.setPadding(0, QrConfig.dp(this, 20), 0, QrConfig.dp(this, 4));
        wifiBox.addView(batchTitle);

        TextView batchDesc = new TextView(this);
        batchDesc.setText("多行文本输入，每行一条（支持「标签|内容」或纯「内容」），后台批量生成高清 PNG 并打包为 qr_batch_export.zip 供系统分享；单批最多 100 条，自动安全过滤文件名。");
        batchDesc.setTextSize(12.5f);
        batchDesc.setTextColor(txtSub);
        batchDesc.setLineSpacing(QrConfig.dp(this, 2), 1f);
        wifiBox.addView(batchDesc);

        LinearLayout batchRow = new LinearLayout(this);
        batchRow.setOrientation(LinearLayout.HORIZONTAL);
        batchRow.setPadding(0, QrConfig.dp(this, 12), 0, 0);
        batchRow.addView(makeBigBtn("批量生码导出 ZIP", 0xFF7C3AED, new View.OnClickListener() {
            @Override public void onClick(View v) {
                BatchGenHelper.showDialog(QrStudioActivity.this);
            }
        }));
        wifiBox.addView(batchRow);
        content.addView(wifiBox);

        // Save HD PNG & Share buttons (mode 0/1)
        LinearLayout btnRow = new LinearLayout(this);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setPadding(0, QrConfig.dp(this, 16), 0, 0);
        btnRow.addView(makeBigBtn("保存高清 PNG 到相册", 0xFF1CAB70, new View.OnClickListener() {
            @Override public void onClick(View v) { saveToGallery(); }
        }));
        btnRow.addView(makeBigBtn("系统分享图片", 0xFF3B82F6, new View.OnClickListener() {
            @Override public void onClick(View v) { shareCurrentBitmap(); }
        }));
        content.addView(btnRow);

        // Batch export entry also reachable from main studio area (any mode)
        LinearLayout batchQuickRow = new LinearLayout(this);
        batchQuickRow.setOrientation(LinearLayout.HORIZONTAL);
        batchQuickRow.setPadding(0, QrConfig.dp(this, 10), 0, 0);
        batchQuickRow.addView(makeBigBtn("批量生码导出 ZIP（多行→压缩包）", 0xFF7C3AED, new View.OnClickListener() {
            @Override public void onClick(View v) {
                BatchGenHelper.showDialog(QrStudioActivity.this);
            }
        }));
        content.addView(batchQuickRow);

        scroll.addView(content);
        root.addView(scroll);
        setContentView(root);

        selectBarcode(barcodeIdx, false);
        int initMode = getIntent() != null ? getIntent().getIntExtra("studio_mode", 0) : 0;
        setMode(initMode);
    }

    private TextView tvBarcodeRule;

    private void selectBarcode(int idx, boolean replaceInput) {
        barcodeIdx = idx;
        if (idx < 0 || idx >= BARCODE_NAMES.length) barcodeIdx = 0;
        refreshBarcodeChips();
        if (tvBarcodeRule != null) tvBarcodeRule.setText(BARCODE_HINTS[barcodeIdx]);
        if (etInput != null) etInput.setHint(BARCODE_NAMES[barcodeIdx] + " 内容");
        if (replaceInput && etInput != null) {
            etInput.setText(BARCODE_SAMPLES[barcodeIdx]);
        }
        regenerate();
    }

    private void refreshBarcodeChips() {
        for (int i = 0; i < barcodeChips.length; i++) {
            TextView tv = barcodeChips[i];
            if (tv == null) continue;
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(this, 8));
            if (i == barcodeIdx) {
                gd.setColor(0xFF1CAB70);
                tv.setTextColor(Color.WHITE);
                tv.setTypeface(null, Typeface.BOLD);
            } else {
                gd.setColor(night ? 0xFF28303B : 0xFFF1F5F9);
                tv.setTextColor(night ? 0xFFE2E8F0 : 0xFF1E293B);
                tv.setTypeface(null, Typeface.NORMAL);
            }
            tv.setBackground(gd);
        }
    }

    private TextView makeTab(String label, boolean active) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(13f);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(0, QrConfig.dp(this, 12), 0, QrConfig.dp(this, 12));
        tv.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        styleTab(tv, active);
        return tv;
    }

    private void styleTab(TextView tv, boolean active) {
        tv.setTextColor(active ? 0xFF1CAB70 : (night ? 0xFF94A3B8 : 0xFF64748B));
        tv.setTypeface(null, active ? Typeface.BOLD : Typeface.NORMAL);
    }

    private void setMode(int m) {
        if (m < 0 || m > 2) m = 0;
        mode = m;
        styleTab(tabQr, m == 0);
        styleTab(tabBar, m == 1);
        styleTab(tabWifi, m == 2);
        qrOptionsBox.setVisibility(m == 0 ? View.VISIBLE : View.GONE);
        barcodeOptionsBox.setVisibility(m == 1 ? View.VISIBLE : View.GONE);
        wifiBox.setVisibility(m == 2 ? View.VISIBLE : View.GONE);
        etInput.setVisibility(m == 2 ? View.GONE : View.VISIBLE);
        previewWrap.setVisibility(m == 2 ? View.GONE : View.VISIBLE);
        if (m == 1) {
            ViewGroup.LayoutParams lp = ivPreview.getLayoutParams();
            lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
            lp.height = QrConfig.dp(this, 180);
            ivPreview.setLayoutParams(lp);
            String cur = etInput.getText().toString().trim();
            boolean isBarcodeSample = false;
            for (String s : BARCODE_SAMPLES) {
                if (s.equals(cur)) { isBarcodeSample = true; break; }
            }
            if (cur.startsWith("http") || cur.isEmpty() || isBarcodeSample) {
                etInput.setText(BARCODE_SAMPLES[barcodeIdx]);
            }
        } else if (m == 0) {
            ViewGroup.LayoutParams lp = ivPreview.getLayoutParams();
            int sz = QrConfig.dp(this, 230);
            lp.width = sz; lp.height = sz;
            ivPreview.setLayoutParams(lp);
        }
        regenerate();
    }

    private void addLabel(LinearLayout parent, String text, int color) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(13f);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setTextColor(color);
        tv.setPadding(0, QrConfig.dp(this, 8), 0, QrConfig.dp(this, 6));
        parent.addView(tv);
    }

    private TextView makeChip(String text, int bgColor, int txtColor) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(11.5f);
        tv.setTextColor(txtColor);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(QrConfig.dp(this, 4), QrConfig.dp(this, 8), QrConfig.dp(this, 4), QrConfig.dp(this, 8));
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 8));
        gd.setColor(bgColor);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.setMargins(QrConfig.dp(this, 2), 0, QrConfig.dp(this, 2), 0);
        tv.setLayoutParams(lp);
        return tv;
    }

    private TextView makeToggleChip(String text, View.OnClickListener l) {
        TextView tv = makeChip(text, night ? 0xFF28303B : 0xFFE2E8F0, night ? 0xFFE2E8F0 : 0xFF1E293B);
        tv.setOnClickListener(l);
        return tv;
    }

    private TextView makeBigBtn(String label, int color, View.OnClickListener l) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(14f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(QrConfig.dp(this, 10), QrConfig.dp(this, 13), QrConfig.dp(this, 10), QrConfig.dp(this, 13));
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(this, 10));
        gd.setColor(color);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.setMargins(QrConfig.dp(this, 4), 0, QrConfig.dp(this, 4), 0);
        tv.setLayoutParams(lp);
        tv.setOnClickListener(l);
        return tv;
    }

    private void pickLogoFromGallery() {
        try {
            Intent it = new Intent(Intent.ACTION_GET_CONTENT);
            it.setType("image/*");
            startActivityForResult(Intent.createChooser(it, "选择二维码中心 Logo 图片"), REQ_PICK_LOGO);
        } catch (Throwable e) {
            Toast.makeText(this, "无法打开相册", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PICK_LOGO && resultCode == RESULT_OK && data != null && data.getData() != null) {
            try {
                InputStream in = getContentResolver().openInputStream(data.getData());
                if (in != null) {
                    customLogo = BitmapFactory.decodeStream(in);
                    in.close();
                    logoMode = 2;
                    regenerate();
                }
            } catch (Throwable e) {
                Toast.makeText(this, "读取 Logo 失败", Toast.LENGTH_SHORT).show();
            }
        }
    }

    // ----------------------------------------------------------------
    // GTIN check digit helpers (EAN-8 / EAN-13 / UPC-A)
    // ----------------------------------------------------------------

    /** Compute GS1 Mod-10 check digit for the given digits WITHOUT the check digit. */
    private static int gs1CheckDigit(String digitsWithoutCheck) {
        int sum = 0;
        int len = digitsWithoutCheck.length();
        // Weight alternates 3,1 from the rightmost data digit
        for (int i = 0; i < len; i++) {
            int d = digitsWithoutCheck.charAt(len - 1 - i) - '0';
            sum += (i % 2 == 0) ? d * 3 : d;
        }
        return (10 - (sum % 10)) % 10;
    }

    private static String buildGtin(String rawDigits, int dataLen, String name) {
        String digits = rawDigits.replaceAll("[^0-9]", "");
        if (digits.length() == dataLen) {
            int check = gs1CheckDigit(digits);
            return digits + (char) ('0' + check);
        }
        if (digits.length() == dataLen + 1) {
            int expect = gs1CheckDigit(digits.substring(0, dataLen));
            int actual = digits.charAt(dataLen) - '0';
            if (expect != actual) {
                throw new IllegalArgumentException(name + " 校验位错误：第 " + (dataLen + 1)
                        + " 位应为 " + expect + "，请检查输入");
            }
            return digits;
        }
        throw new IllegalArgumentException(name + " 需要 " + dataLen + " 位数字（自动补校验位）或 "
                + (dataLen + 1) + " 位完整数字，当前 " + digits.length() + " 位");
    }

    /** Validate & normalize payload for the selected symbology, throwing friendly Chinese errors. */
    private static String prepareBarcodePayload(String text, int idx) {
        if (text == null) text = "";
        if (text.isEmpty()) throw new IllegalArgumentException("请输入条码内容");
        switch (idx) {
            case 0: { // Code 128
                if (text.length() > 80) throw new IllegalArgumentException("Code 128 内容不能超过 80 字符");
                for (int i = 0; i < text.length(); i++) {
                    if (text.charAt(i) < 32 || text.charAt(i) > 126) {
                        throw new IllegalArgumentException("Code 128 仅支持可打印 ASCII 字符（第 " + (i + 1) + " 位不合法）");
                    }
                }
                return text;
            }
            case 1: // EAN-13
                return buildGtin(text, 12, "EAN-13");
            case 2: { // Code 39
                String up = text.toUpperCase();
                if (up.length() > 48) throw new IllegalArgumentException("Code 39 内容不能超过 48 字符");
                for (int i = 0; i < up.length(); i++) {
                    char c = up.charAt(i);
                    boolean ok = (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z')
                            || c == '-' || c == '.' || c == ' ' || c == '$' || c == '/' || c == '+' || c == '%';
                    if (!ok) throw new IllegalArgumentException("Code 39 仅支持 A-Z、0-9 和 - . 空格 $ / + %（第 " + (i + 1) + " 位不合法）");
                }
                return up;
            }
            case 3: // EAN-8
                return buildGtin(text, 7, "EAN-8");
            case 4: // UPC-A
                return buildGtin(text, 11, "UPC-A");
            case 5: { // ITF
                String digits = text.replaceAll("[^0-9]", "");
                if (digits.length() < 2 || digits.length() > 40) {
                    throw new IllegalArgumentException("ITF 需要 2-40 位纯数字，当前 " + digits.length() + " 位");
                }
                if (digits.length() % 2 != 0) {
                    throw new IllegalArgumentException("ITF 位数必须为偶数，当前 " + digits.length() + " 位（可在前面补 0）");
                }
                if (!digits.equals(text.trim())) {
                    throw new IllegalArgumentException("ITF 仅支持纯数字，请去除字母或符号");
                }
                return digits;
            }
            case 6: // PDF417
                if (text.length() > 800) throw new IllegalArgumentException("PDF417 内容过长（建议不超过 800 字符）");
                return text;
            case 7: // DataMatrix
                if (text.length() > 800) throw new IllegalArgumentException("DataMatrix 内容过长（建议不超过 800 字符）");
                return text;
            case 8: // Aztec
                if (text.length() > 800) throw new IllegalArgumentException("Aztec 内容过长（建议不超过 800 字符）");
                return text;
            default:
                throw new IllegalArgumentException("未知码制");
        }
    }

    private boolean is2DBarcodeFormat(int idx) {
        return idx >= 6; // PDF417 / DataMatrix / Aztec
    }

    private void regenerate() {
        if (tvHint == null) return;
        if (mode == 2) return;
        String text = etInput.getText().toString().trim();
        if (text.isEmpty()) {
            tvHint.setText("请输入内容");
            return;
        }
        try {
            Bitmap bmp;
            if (mode == 0) {
                bmp = renderBeautifiedQr(text, 1024);
                tvHint.setText("QR_CODE · H级30%高容错 · 1024×1024 高清渲染");
            } else {
                String payload = prepareBarcodePayload(text, barcodeIdx);
                String field = BARCODE_FIELDS[barcodeIdx];
                if (is2DBarcodeFormat(barcodeIdx)) {
                    bmp = render2DBarcode(payload, field, 900);
                    tvHint.setText(BARCODE_NAMES[barcodeIdx] + "（二维） · " + payload.length()
                            + " 字符 · 高清渲染");
                } else {
                    bmp = render1DBarcode(payload, field, 1080, 420);
                    tvHint.setText(BARCODE_NAMES[barcodeIdx] + " · " + payload);
                }
            }
            if (bmp != null) {
                currentBitmap = bmp;
                ivPreview.setImageBitmap(bmp);
            }
        } catch (Throwable e) {
            currentBitmap = null;
            String msg = e.getMessage();
            if (msg == null || msg.isEmpty()) msg = e.getClass().getSimpleName();
            tvHint.setText("格式提示：" + msg);
            try { ivPreview.setImageDrawable(null); } catch (Throwable ignored) {}
        }
    }

    private Bitmap renderBeautifiedQr(String content, int outSize) throws Exception {
        // Request minimal matrix (1x1) so we get exact logical module count!
        boolean[][] bits = HostBridge.encodeMatrix(content, "l", 1, 1, true, 2);
        int mh = bits.length;
        int mw = bits[0].length;
        Bitmap bmp = Bitmap.createBitmap(outSize, outSize, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);
        canvas.drawColor(Color.WHITE);

        float cell = (float) outSize / Math.max(mw, mh);
        float ox = (outSize - mw * cell) / 2f;
        float oy = (outSize - mh * cell) / 2f;

        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(fgColor);
        paint.setStyle(Paint.Style.FILL);

        for (int y = 0; y < mh; y++) {
            for (int x = 0; x < mw; x++) {
                if (!bits[y][x]) continue;
                float left = ox + x * cell;
                float top = oy + y * cell;
                if (dotStyle) {
                    // Keep finder corners crisp square, body dots round
                    boolean inFinder = (x < 9 && y < 9) || (x >= mw - 9 && y < 9) || (x < 9 && y >= mh - 9);
                    if (inFinder) {
                        canvas.drawRect(left, top, left + cell + 0.5f, top + cell + 0.5f, paint);
                    } else {
                        canvas.drawCircle(left + cell / 2f, top + cell / 2f, cell * 0.44f, paint);
                    }
                } else {
                    canvas.drawRect(left, top, left + cell + 0.5f, top + cell + 0.5f, paint);
                }
            }
        }

        // Draw optional center logo with rounded white protection border
        Bitmap logo = null;
        if (logoMode == 1) {
            Drawable d = getApplicationInfo().loadIcon(getPackageManager());
            if (d != null) {
                logo = Bitmap.createBitmap(160, 160, Bitmap.Config.ARGB_8888);
                Canvas lc = new Canvas(logo);
                d.setBounds(0, 0, 160, 160);
                d.draw(lc);
            }
        } else if (logoMode == 2 && customLogo != null && !customLogo.isRecycled()) {
            logo = customLogo;
        }
        if (logo != null) {
            float logoSize = outSize * 0.20f;
            float borderPad = outSize * 0.022f;
            float cx = outSize / 2f;
            float cy = outSize / 2f;
            Paint wp = new Paint(Paint.ANTI_ALIAS_FLAG);
            wp.setColor(Color.WHITE);
            RectF bgRect = new RectF(cx - logoSize / 2f - borderPad, cy - logoSize / 2f - borderPad,
                    cx + logoSize / 2f + borderPad, cy + logoSize / 2f + borderPad);
            canvas.drawRoundRect(bgRect, borderPad * 1.4f, borderPad * 1.4f, wp);
            RectF dst = new RectF(cx - logoSize / 2f, cy - logoSize / 2f, cx + logoSize / 2f, cy + logoSize / 2f);
            canvas.drawBitmap(logo, null, dst, paint);
        }
        return bmp;
    }

    private Bitmap render1DBarcode(String content, String formatField, int outW, int outH) throws Exception {
        int barH = (int) (outH * 0.72f);
        boolean[][] bits = HostBridge.encodeMatrix(content, formatField, outW - 80, barH, false, 10);
        int mh = bits.length;
        int mw = bits[0].length;
        if (mw <= 0 || mh <= 0) throw new IllegalStateException("条码编码失败");
        Bitmap bmp = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);
        canvas.drawColor(Color.WHITE);

        int ox = (outW - mw) / 2;
        int oy = 24;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(Color.BLACK);
        int row = mh / 2;
        for (int x = 0; x < mw; x++) {
            if (bits[row][x]) {
                canvas.drawRect(ox + x, oy, ox + x + 1, oy + barH, p);
            }
        }
        p.setTextSize(42f);
        p.setTextAlign(Paint.Align.CENTER);
        p.setTypeface(Typeface.MONOSPACE);
        canvas.drawText(content, outW / 2f, oy + barH + 58f, p);
        return bmp;
    }

    /** Render 2D matrix symbologies (PDF417 / DataMatrix / Aztec) preserving module aspect. */
    private Bitmap render2DBarcode(String content, String formatField, int outSize) throws Exception {
        boolean[][] bits = HostBridge.encodeMatrix(content, formatField, 600, 600, false, 2);
        int mh = bits.length;
        if (mh == 0) throw new IllegalStateException("二维编码失败");
        int mw = bits[0].length;
        if (mw == 0) throw new IllegalStateException("二维编码失败");

        Bitmap bmp = Bitmap.createBitmap(outSize, outSize, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);
        canvas.drawColor(Color.WHITE);
        float cell = (float) outSize / Math.max(mw, mh);
        float ox = (outSize - mw * cell) / 2f;
        float oy = (outSize - mh * cell) / 2f;
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(Color.BLACK);
        paint.setStyle(Paint.Style.FILL);
        for (int y = 0; y < mh; y++) {
            boolean[] rowBits = bits[y];
            for (int x = 0; x < mw; x++) {
                if (!rowBits[x]) continue;
                float left = ox + x * cell;
                float top = oy + y * cell;
                canvas.drawRect(left, top, left + cell + 0.5f, top + cell + 0.5f, paint);
            }
        }
        return bmp;
    }

    private void saveToGallery() {
        if (currentBitmap == null) {
            Toast.makeText(this, "当前没有可保存的图片", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            String filename = "QRStudio_" + System.currentTimeMillis() + ".png";
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues cv = new ContentValues();
                cv.put(MediaStore.Images.Media.DISPLAY_NAME, filename);
                cv.put(MediaStore.Images.Media.MIME_TYPE, "image/png");
                cv.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/QRScanner");
                Uri uri = getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cv);
                if (uri != null) {
                    OutputStream os = getContentResolver().openOutputStream(uri);
                    if (os != null) {
                        currentBitmap.compress(Bitmap.CompressFormat.PNG, 100, os);
                        os.close();
                        Toast.makeText(this, "已保存高清图片至相册 Pictures/QRScanner", Toast.LENGTH_LONG).show();
                        return;
                    }
                }
            }
            File dir = new File(getExternalFilesDir(Environment.DIRECTORY_PICTURES), "QRScanner");
            dir.mkdirs();
            File f = new File(dir, filename);
            FileOutputStream fos = new FileOutputStream(f);
            currentBitmap.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.close();
            Toast.makeText(this, "已保存至 " + f.getAbsolutePath(), Toast.LENGTH_LONG).show();
        } catch (Throwable e) {
            Toast.makeText(this, "保存失败: " + e.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void shareCurrentBitmap() {
        if (currentBitmap == null) {
            Toast.makeText(this, "当前没有可分享的图片", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            File dir = new File(getCacheDir(), "exports");
            dir.mkdirs();
            File f = new File(dir, "qr_studio_share.png");
            FileOutputStream fos = new FileOutputStream(f);
            currentBitmap.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.close();
            CsvExporter.shareFile(this, f, "image/png", "分享高清二维码/条码");
        } catch (Throwable e) {
            Toast.makeText(this, "分享失败", Toast.LENGTH_SHORT).show();
        }
    }
}
