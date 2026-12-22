package qrfix;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.os.Bundle;
import android.widget.Toast;

/**
 * One-tap clipboard-to-QR launcher (supports Android 10+ window-focus clipboard rule,
 * desktop shortcut, and qrscanner://clipboard deep link).
 */
public class ClipboardQrActivity extends Activity {
    private boolean handled = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (!hasFocus || handled) return;
        handled = true;
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
            String text = "";
            if (cm != null && cm.hasPrimaryClip()) {
                ClipData cd = cm.getPrimaryClip();
                if (cd != null && cd.getItemCount() > 0) {
                    CharSequence cs = cd.getItemAt(0).coerceToText(this);
                    if (cs != null) text = cs.toString().trim();
                }
            }
            if (text.isEmpty()) {
                Toast.makeText(this, "剪贴板为空，请先复制任意文本或链接", Toast.LENGTH_SHORT).show();
            } else {
                HostBridge.launchCreateResult(this, text);
            }
        } catch (Throwable e) {
            Toast.makeText(this, "读取剪贴板失败", Toast.LENGTH_SHORT).show();
        }
        finish();
    }
}
