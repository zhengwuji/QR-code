package qrfix;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Build;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/**
 * Android Quick Settings notification-shade "扫一扫" Tile.
 * Compatible with Android 7 ~ 15+ (uses PendingIntent overload on API 34+).
 */
public class QuickScanTileService extends TileService {

    @Override
    public void onStartListening() {
        super.onStartListening();
        try {
            Tile tile = getQsTile();
            if (tile != null) {
                tile.setState(Tile.STATE_INACTIVE);
                tile.updateTile();
            }
        } catch (Throwable ignored) {}
    }

    @Override
    public void onClick() {
        super.onClick();
        try {
            Intent intent = new Intent();
            intent.setClassName(getPackageName(),
                    "qrcodereader.barcodescanner.scan.qrscanner.page.MainActivity");
            intent.putExtra("qr_tab", "1");
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            if (Build.VERSION.SDK_INT >= 34) {
                PendingIntent pi = PendingIntent.getActivity(
                        this, 0, intent, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
                startActivityAndCollapse(pi);
            } else {
                startActivityAndCollapse(intent);
            }
        } catch (Throwable ignored) {}
    }
}
