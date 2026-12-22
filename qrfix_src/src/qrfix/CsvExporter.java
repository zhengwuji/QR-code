package qrfix;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Fixed & upgraded history exporter/importer:
 * - UTF-8 BOM CSV export (Excel-friendly, includes Favorites & Notes!)
 * - Full lossless JSON backup & restore (DB records + Favorites + Notes!)
 */
public final class CsvExporter {

    private static String csvEscape(String s) {
        if (s == null) return "";
        return s.replace("\"", "\"\"");
    }

    public static void export(final Context ctx) {
        if (ctx == null) return;
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    List<HostBridge.HistoryItem> items = HostBridge.loadAllHistory(ctx);
                    if (items.isEmpty()) {
                        toast(ctx, "没有可导出的历史记录");
                        return;
                    }
                    Map<String, Boolean> favs = QrConfig.loadFavorites(ctx);
                    Map<String, String> notes = QrConfig.loadNotes(ctx);
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.getDefault());
                    StringBuilder sb = new StringBuilder();
                    sb.append("ID,Time,DateTime,BarcodeFormat,ContentType,Favorite,Note,Content,Display\n");
                    for (HostBridge.HistoryItem it : items) {
                        String k = it.key();
                        boolean fav = Boolean.TRUE.equals(favs.get(k));
                        String note = notes.containsKey(k) ? notes.get(k) : "";
                        String dt = it.timestamp > 0 ? sdf.format(new Date(it.timestamp)) : "";
                        sb.append(it.id).append(',')
                          .append(it.timestamp).append(',')
                          .append('"').append(dt).append("\",")
                          .append(it.barcodeFormat).append(',')
                          .append(it.contentFormat).append(',')
                          .append(fav ? "YES" : "NO").append(',')
                          .append('"').append(csvEscape(note)).append("\",\"")
                          .append(csvEscape(it.raw)).append("\",\"")
                          .append(csvEscape(it.display)).append("\"\n");
                    }
                    File dir = new File(ctx.getCacheDir(), "exports");
                    dir.mkdirs();
                    File out = new File(dir, "qr_history_export.csv");
                    FileOutputStream fos = new FileOutputStream(out);
                    fos.write(new byte[]{(byte) 0xEF, (byte) 0xBB, (byte) 0xBF});
                    fos.write(sb.toString().getBytes("UTF-8"));
                    fos.flush();
                    fos.close();

                    shareFile(ctx, out, "text/csv", "导出扫描历史 CSV (" + items.size() + " 条)");
                } catch (Throwable e) {
                    toast(ctx, "导出 CSV 失败: " + e.getMessage());
                }
            }
        }).start();
    }

    public static void exportJson(final Context ctx) {
        if (ctx == null) return;
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    List<HostBridge.HistoryItem> items = HostBridge.loadAllHistory(ctx);
                    if (items.isEmpty()) {
                        toast(ctx, "没有可备份的历史记录");
                        return;
                    }
                    JSONObject root = buildBackupObject(ctx, items);

                    File dir = new File(ctx.getCacheDir(), "exports");
                    dir.mkdirs();
                    File out = new File(dir, "qr_history_backup.json");
                    FileOutputStream fos = new FileOutputStream(out);
                    fos.write(root.toString(2).getBytes("UTF-8"));
                    fos.flush();
                    fos.close();

                    shareFile(ctx, out, "application/json", "备份扫描历史 JSON (" + items.size() + " 条)");
                } catch (Throwable e) {
                    toast(ctx, "备份 JSON 失败: " + e.getMessage());
                }
            }
        }).start();
    }

    private static JSONObject buildBackupObject(Context ctx, List<HostBridge.HistoryItem> items) throws Exception {
        Map<String, Boolean> favs = QrConfig.loadFavorites(ctx);
        Map<String, String> notes = QrConfig.loadNotes(ctx);
        JSONObject root = new JSONObject();
        root.put("version", 2);
        root.put("exportedAt", System.currentTimeMillis());
        JSONArray arr = new JSONArray();
        for (HostBridge.HistoryItem it : items) {
            JSONObject o = new JSONObject();
            String k = it.key();
            o.put("timestamp", it.timestamp);
            o.put("barcodeFormat", it.barcodeFormat);
            o.put("contentFormat", it.contentFormat);
            o.put("raw", it.raw);
            o.put("display", it.display);
            o.put("extra", it.extra);
            o.put("favorite", Boolean.TRUE.equals(favs.get(k)));
            o.put("note", notes.containsKey(k) ? notes.get(k) : "");
            arr.put(o);
        }
        root.put("items", arr);
        return root;
    }

    /** AES-256-GCM encrypted JSON backup (PBKDF2-HmacSHA256 100k iterations). */
    public static void exportJsonEncrypted(final Context ctx, final String password) {
        if (ctx == null) return;
        if (password == null || password.length() < 4) {
            toast(ctx, "口令至少 4 位");
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    List<HostBridge.HistoryItem> items = HostBridge.loadAllHistory(ctx);
                    if (items.isEmpty()) {
                        toast(ctx, "没有可备份的历史记录");
                        return;
                    }
                    String plain = buildBackupObject(ctx, items).toString();
                    String envelope = CryptoBackupHelper.encrypt(plain, password);
                    File dir = new File(ctx.getCacheDir(), "exports");
                    dir.mkdirs();
                    File out = new File(dir, "qr_history_backup_encrypted.json");
                    FileOutputStream fos = new FileOutputStream(out);
                    fos.write(envelope.getBytes("UTF-8"));
                    fos.flush();
                    fos.close();
                    shareFile(ctx, out, "application/json", "加密备份扫描历史 (" + items.size() + " 条)");
                } catch (Throwable e) {
                    toast(ctx, "加密备份失败: " + e.getMessage());
                }
            }
        }).start();
    }

    public static String readUriText(Context ctx, Uri uri) throws Exception {
        InputStream in = ctx.getContentResolver().openInputStream(uri);
        if (in == null) throw new Exception("无法读取文件");
        try {
            StringBuilder sb = new StringBuilder();
            BufferedReader br = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = br.readLine()) != null) sb.append(line).append('\n');
            br.close();
            return sb.toString();
        } finally {
            try { in.close(); } catch (Throwable ignored) {}
        }
    }

    public static boolean looksEncrypted(String content) {
        return content != null && content.contains("\"qrfix_encrypted\"") && CryptoBackupHelper.isEncrypted(content);
    }

    public static int importJsonFromUri(Context ctx, Uri uri) throws Exception {
        return importJsonFromText(ctx, readUriText(ctx, uri), null);
    }

    public static int importJsonFromUri(Context ctx, Uri uri, String password) throws Exception {
        return importJsonFromText(ctx, readUriText(ctx, uri), password);
    }

    public static int importJsonFromText(Context ctx, String content, String password) throws Exception {
        if (content == null || content.trim().isEmpty()) throw new Exception("文件内容为空");
        String text = content;
        if (looksEncrypted(text)) {
            if (password == null || password.length() == 0) {
                throw new Exception("备份已加密，请输入口令");
            }
            try {
                text = CryptoBackupHelper.decrypt(text, password);
            } catch (Throwable e) {
                throw new Exception("口令错误或文件已损坏");
            }
        }
        JSONObject root = new JSONObject(text.trim());
        JSONArray arr = root.optJSONArray("items");
        if (arr == null) return 0;

        // Deduplicate against existing items by (timestamp + raw)
        List<HostBridge.HistoryItem> existing = HostBridge.loadAllHistory(ctx);
        java.util.HashSet<String> seen = new java.util.HashSet<>();
        for (HostBridge.HistoryItem e : existing) {
            seen.add(e.key());
        }
        Map<String, Boolean> favs = QrConfig.loadFavorites(ctx);
        Map<String, String> notes = QrConfig.loadNotes(ctx);

        int imported = 0;
        for (int i = 0; i < arr.length(); i++) {
            JSONObject o = arr.optJSONObject(i);
            if (o == null) continue;
            String raw = o.optString("raw", "");
            if (raw.isEmpty()) continue;
            long ts = o.optLong("timestamp", System.currentTimeMillis());
            String key = QrConfig.itemKey(ts, raw);
            if (o.optBoolean("favorite", false)) favs.put(key, Boolean.TRUE);
            String note = o.optString("note", "");
            if (!note.isEmpty()) notes.put(key, note);
            if (!seen.contains(key)) {
                String bf = o.optString("barcodeFormat", "QR_CODE");
                String disp = o.optString("display", raw);
                String extra = o.optString("extra", "");
                HostBridge.insertHistory(ctx, bf, raw, disp, extra, ts);
                seen.add(key);
                imported++;
            }
        }
        QrConfig.saveFavorites(ctx, favs);
        QrConfig.saveNotes(ctx, notes);
        return imported;
    }

    public static void shareFile(final Context ctx, final File file, final String mime, final String title) throws Exception {
        final Uri uri = HostBridge.getFileProviderUri(ctx, file);
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    Intent send = new Intent(Intent.ACTION_SEND);
                    send.setType(mime);
                    send.putExtra(Intent.EXTRA_STREAM, uri);
                    send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    Intent chooser = Intent.createChooser(send, title);
                    chooser.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    ctx.startActivity(chooser);
                } catch (Throwable e) {
                    Toast.makeText(ctx, "调起系统分享失败", Toast.LENGTH_SHORT).show();
                }
            }
        });
    }

    private static void toast(final Context ctx, final String msg) {
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(ctx, msg, Toast.LENGTH_SHORT).show();
            }
        });
    }
}
