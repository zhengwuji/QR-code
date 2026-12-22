package qrfix;

import android.content.Context;
import android.view.View;
import android.widget.Toast;

public final class ContinuousToggleListener implements View.OnLongClickListener {
    @Override
    public boolean onLongClick(View v) {
        if (v == null || v.getContext() == null) return false;
        Context ctx = v.getContext();
        boolean next = !QrConfig.isContinuous(ctx);
        QrConfig.setContinuous(ctx, next);
        ScanOverlayManager.refreshStatusBar();
        Toast.makeText(ctx, next ? "连续扫码模式：已开启" : "连续扫码模式：已关闭", Toast.LENGTH_SHORT).show();
        return true;
    }
}
