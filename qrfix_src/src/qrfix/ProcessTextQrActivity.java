package qrfix;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;

/**
 * Handles system ACTION_PROCESS_TEXT ("生成二维码" in any app's text selection toolbar!).
 */
public class ProcessTextQrActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            CharSequence cs = getIntent() != null ? getIntent().getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT) : null;
            String text = cs == null ? "" : cs.toString().trim();
            if (text.isEmpty()) {
                Toast.makeText(this, "未获取到选中文本", Toast.LENGTH_SHORT).show();
            } else {
                HostBridge.launchCreateResult(this, text);
            }
        } catch (Throwable ignored) {}
        finish();
    }
}
