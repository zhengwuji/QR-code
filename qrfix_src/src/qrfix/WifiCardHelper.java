package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;

/**
 * Wi-Fi guest card poster generator: renders a 1080x1400 high-resolution poster
 * with a high-error-correction QR code, SSID, password and title, then supports
 * saving to the gallery and sharing via the system share sheet (file provider).
 */
public final class WifiCardHelper {

    public static final int POSTER_W = 1080;
    public static final int POSTER_H = 1400;

    private WifiCardHelper() {}

    public static void showDialog(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final boolean night = QrConfig.isNightMode(act);
        final int labelColor = night ? 0xFFE5E7EB : 0xFF334155;
        final int bg = night ? 0xFF1E2228 : 0xFFFFFFFF;

        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(QrConfig.dp(act, 18), QrConfig.dp(act, 10),
                QrConfig.dp(act, 18), QrConfig.dp(act, 10));
        root.setBackgroundColor(bg);

        final EditText etSsid = addField(act, root, "Wi-Fi 名称（SSID）", "", labelColor);
        final EditText etPass = addField(act, root, "Wi-Fi 密码（留空表示无密码）", "", labelColor);
        final EditText etEnc = addField(act, root, "加密类型（WPA / WEP / 无）", "WPA", labelColor);
        final EditText etTitle = addField(act, root, "海报标题", "欢迎连接 Wi-Fi", labelColor);

        final Switch swShow = new Switch(act);
        swShow.setText("海报上显示明文密码");
        swShow.setTextSize(13f);
        swShow.setTextColor(labelColor);
        swShow.setPadding(0, QrConfig.dp(act, 8), 0, QrConfig.dp(act, 4));
        root.addView(swShow);

        ScrollView scroll = new ScrollView(act);
        scroll.addView(root);

        final AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle("Wi-Fi 访客卡片海报")
                .setView(scroll)
                .setPositiveButton("生成海报", null)
                .setNegativeButton("取消", null)
                .create();
        dlg.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override public void onShow(DialogInterface d) {
                Button b = dlg.getButton(AlertDialog.BUTTON_POSITIVE);
                if (b == null) return;
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        String ssid = etSsid.getText().toString().trim();
                        String pass = etPass.getText().toString().trim();
                        String enc = etEnc.getText().toString().trim();
                        String title = etTitle.getText().toString().trim();
                        if (ssid.isEmpty()) {
                            Toast.makeText(act, "请输入 Wi-Fi 名称（SSID）", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (enc.isEmpty()) enc = "WPA";
                        if (title.isEmpty()) title = "欢迎连接 Wi-Fi";
                        boolean hasPass = !pass.isEmpty();
                        String encNorm = normalizeEnc(enc, hasPass);
                        if (hasPass && "nopass".equals(encNorm)) encNorm = "WPA";
                        try {
                            final Bitmap bmp = renderPoster(ssid, encNorm, pass, title, swShow.isChecked());
                            dlg.dismiss();
                            showPreviewDialog(act, bmp);
                        } catch (Throwable e) {
                            Toast.makeText(act, "海报生成失败：" + e.getMessage(), Toast.LENGTH_SHORT).show();
                        }
                    }
                });
            }
        });
        dlg.show();
    }

    private static EditText addField(Activity act, LinearLayout parent, String label,
                                     String def, int labelColor) {
        TextView tv = new TextView(act);
        tv.setText(label);
        tv.setTextSize(12.5f);
        tv.setTextColor(labelColor);
        tv.setPadding(0, QrConfig.dp(act, 10), 0, QrConfig.dp(act, 2));
        parent.addView(tv);
        EditText et = new EditText(act);
        et.setText(def);
        et.setTextSize(14f);
        et.setSingleLine(true);
        et.setInputType(InputType.TYPE_CLASS_TEXT);
        parent.addView(et);
        return et;
    }

    private static String normalizeEnc(String enc, boolean hasPass) {
        String e = enc == null ? "" : enc.trim().toLowerCase();
        if (!hasPass || e.equals("无") || e.equals("none") || e.equals("nopass") || e.equals("open")) {
            return "nopass";
        }
        if (e.equals("wep")) return "WEP";
        return "WPA";
    }

    private static String escapeWifi(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '\\' || c == ';' || c == ',' || c == '"' || c == ':') {
                sb.append('\\');
            }
            sb.append(c);
        }
        return sb.toString();
    }

    public static String buildWifiString(String ssid, String encType, String password) {
        String s = escapeWifi(ssid);
        boolean noPass = encType == null || encType.equalsIgnoreCase("nopass");
        if (noPass) {
            return "WIFI:T:nopass;S:" + s + ";;";
        }
        return "WIFI:T:" + encType + ";S:" + s + ";P:" + escapeWifi(password) + ";;";
    }

    /** Render the 1080x1400 guest card poster. Pure local drawing, no network. */
    public static Bitmap renderPoster(String ssid, String encType, String password,
                                      String title, boolean showPassword) throws Exception {
        if (ssid == null || ssid.trim().isEmpty()) {
            ssid = "Wi-Fi";
        }
        if (encType == null || encType.trim().isEmpty()) encType = "WPA";
        if (password == null) password = "";
        if (title == null || title.trim().isEmpty()) title = "欢迎连接 Wi-Fi";

        int W = POSTER_W;
        int H = POSTER_H;
        Bitmap bmp = Bitmap.createBitmap(W, H, Bitmap.Config.ARGB_8888);
        Canvas cv = new Canvas(bmp);
        cv.drawColor(0xFFEFF7F2);

        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        // Card
        RectF card = new RectF(50, 100, W - 50, H - 70);
        p.setColor(Color.WHITE);
        p.setStyle(Paint.Style.FILL);
        cv.drawRoundRect(card, 48, 48, p);
        // subtle shadow-ish border
        p.setColor(0x22000000);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        cv.drawRoundRect(card, 48, 48, p);
        p.setStyle(Paint.Style.FILL);

        // Green header
        int headerBottom = 350;
        p.setColor(0xFF1CAB70);
        RectF head = new RectF(50, 100, W - 50, headerBottom);
        cv.drawRoundRect(head, 48, 48, p);
        cv.drawRect(50, headerBottom - 60, W - 50, headerBottom, p);

        // Brand
        p.setColor(0xCCFFFFFF);
        p.setTextSize(28f);
        p.setTypeface(Typeface.DEFAULT_BOLD);
        p.setTextAlign(Paint.Align.CENTER);
        cv.drawText("QR SCANNER  ·  访客网络", W / 2f, 170, p);

        // Title
        p.setColor(Color.WHITE);
        p.setTypeface(Typeface.DEFAULT_BOLD);
        float titleSize = 54f;
        if (title.length() > 16) titleSize = 44f;
        if (title.length() > 24) titleSize = 36f;
        p.setTextSize(titleSize);
        cv.drawText(title, W / 2f, 270, p);

        // QR
        String wifi = buildWifiString(ssid, encType, password);
        boolean[][] m = HostBridge.encodeMatrix(wifi, "l", 0, 0, true, 2);
        int mw = m.length;
        int mh = m[0].length;
        int qrArea = 640;
        int cell = qrArea / Math.max(mw, mh);
        if (cell < 1) cell = 1;
        int qrW = cell * mw;
        int qrH = cell * mh;
        int qrX = (W - qrW) / 2;
        int qrY = 410;

        p.setColor(0xFFF7FAF8);
        RectF qrBg = new RectF(qrX - 28, qrY - 28, qrX + qrW + 28, qrY + qrH + 28);
        cv.drawRoundRect(qrBg, 28, 28, p);

        p.setColor(0xFF0B3B2E);
        for (int x = 0; x < mw; x++) {
            for (int y = 0; y < mh; y++) {
                if (m[x][y]) {
                    cv.drawRect(qrX + x * cell, qrY + y * cell,
                            qrX + (x + 1) * cell, qrY + (y + 1) * cell, p);
                }
            }
        }

        // SSID
        p.setTextAlign(Paint.Align.CENTER);
        p.setTypeface(Typeface.DEFAULT);
        p.setColor(0xFF64748B);
        p.setTextSize(26f);
        cv.drawText("网络名称", W / 2f, qrY + qrH + 90, p);
        p.setColor(0xFF0F172A);
        p.setTypeface(Typeface.DEFAULT_BOLD);
        float ssidSize = 46f;
        if (ssid.length() > 20) ssidSize = 36f;
        if (ssid.length() > 34) ssidSize = 28f;
        p.setTextSize(ssidSize);
        cv.drawText(ssid, W / 2f, qrY + qrH + 150, p);

        // Password
        String passLine;
        int passColor;
        boolean noPass = "nopass".equalsIgnoreCase(encType);
        if (noPass || password.isEmpty()) {
            passLine = "无需密码 · 直接扫码连接";
            passColor = 0xFF1CAB70;
        } else if (showPassword) {
            passLine = "密码：" + password;
            passColor = 0xFF0F172A;
        } else {
            passLine = "密码：" + maskPass(password);
            passColor = 0xFF334155;
        }
        float passSize = 34f;
        if (passLine.length() > 22) passSize = 28f;
        p.setTextSize(passSize);
        p.setColor(passColor);
        p.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        cv.drawText(passLine, W / 2f, qrY + qrH + 220, p);

        // Footer
        p.setTypeface(Typeface.DEFAULT);
        p.setTextSize(26f);
        p.setColor(0xFF94A3B8);
        String tip = "打开相机或扫码器扫码即可连接";
        cv.drawText(tip, W / 2f, H - 120, p);
        p.setTextSize(22f);
        cv.drawText("加密方式：" + (noPass ? "开放网络" : encType) + "   ·   本地生成 · 无联网", W / 2f, H - 84, p);
        return bmp;
    }

    private static String maskPass(String password) {
        StringBuilder sb = new StringBuilder();
        int n = Math.min(password.length(), 12);
        for (int i = 0; i < n; i++) sb.append('•');
        return sb.toString();
    }

    public static void showPreviewDialog(final Activity act, final Bitmap bmp) {
        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(QrConfig.dp(act, 12), QrConfig.dp(act, 8),
                QrConfig.dp(act, 12), QrConfig.dp(act, 8));
        root.setGravity(Gravity.CENTER_HORIZONTAL);

        ImageView iv = new ImageView(act);
        iv.setImageBitmap(bmp);
        iv.setAdjustViewBounds(true);
        iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
        root.addView(iv, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, QrConfig.dp(act, 300)));

        TextView tip = new TextView(act);
        tip.setText("1080 × 1400 高清海报 · 高容错二维码");
        tip.setTextSize(12f);
        tip.setGravity(Gravity.CENTER);
        tip.setPadding(0, QrConfig.dp(act, 6), 0, QrConfig.dp(act, 6));
        root.addView(tip);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER);

        Button saveBtn = new Button(act);
        saveBtn.setText("保存到相册");
        saveBtn.setTextSize(13f);
        row.addView(saveBtn);
        Button shareBtn = new Button(act);
        shareBtn.setText("系统分享");
        shareBtn.setTextSize(13f);
        row.addView(shareBtn);
        root.addView(row);

        final AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle("Wi-Fi 访客卡片预览")
                .setView(root)
                .setNegativeButton("关闭", null)
                .create();

        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                String msg;
                try {
                    Uri uri = savePosterToGallery(act, bmp);
                    msg = uri != null ? "已保存到相册" : "保存失败：无可用存储";
                } catch (Throwable e) {
                    msg = "保存失败：" + e.getMessage();
                }
                Toast.makeText(act, msg, Toast.LENGTH_SHORT).show();
            }
        });
        shareBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    File dir = new File(act.getCacheDir(), "exports");
                    if (!dir.exists()) dir.mkdirs();
                    File f = new File(dir, "wifi_card_" + System.currentTimeMillis() + ".png");
                    FileOutputStream fos = new FileOutputStream(f);
                    bmp.compress(Bitmap.CompressFormat.PNG, 100, fos);
                    fos.flush();
                    fos.close();
                    CsvExporter.shareFile(act, f, "image/png", "分享 Wi-Fi 访客卡片");
                } catch (Throwable e) {
                    Toast.makeText(act, "分享失败：" + e.getMessage(), Toast.LENGTH_SHORT).show();
                }
            }
        });
        dlg.show();
    }

    /** Save poster bitmap through MediaStore (API 29+) or legacy public Pictures dir. */
    public static Uri savePosterToGallery(Context ctx, Bitmap bmp) throws Exception {
        if (ctx == null || bmp == null) return null;
        long ts = System.currentTimeMillis();
        String name = "WiFiCard_" + ts + ".png";
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.Images.Media.DISPLAY_NAME, name);
            cv.put(MediaStore.Images.Media.MIME_TYPE, "image/png");
            cv.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/QRScanner");
            Uri uri = ctx.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) throw new IllegalStateException("MediaStore insert returned null");
            OutputStream os = ctx.getContentResolver().openOutputStream(uri);
            if (os == null) throw new IllegalStateException("openOutputStream returned null");
            try {
                if (!bmp.compress(Bitmap.CompressFormat.PNG, 100, os)) {
                    throw new IllegalStateException("PNG compress failed");
                }
                os.flush();
            } finally {
                try { os.close(); } catch (Throwable ignored) {}
            }
            return uri;
        }
        File dir = new File(Environment.getExternalStoragePublicDirectory(
                Environment.DIRECTORY_PICTURES), "QRScanner");
        if (!dir.exists() && !dir.mkdirs()) {
            throw new IllegalStateException("无法创建目录: " + dir);
        }
        File out = new File(dir, name);
        FileOutputStream fos = new FileOutputStream(out);
        try {
            if (!bmp.compress(Bitmap.CompressFormat.PNG, 100, fos)) {
                throw new IllegalStateException("PNG compress failed");
            }
            fos.flush();
        } finally {
            try { fos.close(); } catch (Throwable ignored) {}
        }
        Intent scan = new Intent(Intent.ACTION_MEDIA_SCANNER_SCAN_FILE);
        scan.setData(Uri.fromFile(out));
        try { ctx.sendBroadcast(scan); } catch (Throwable ignored) {}
        return Uri.fromFile(out);
    }
}
