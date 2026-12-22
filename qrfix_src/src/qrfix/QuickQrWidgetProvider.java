package qrfix;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.widget.RemoteViews;

/**
 * Home-screen widget provider: "快速扫码" and "剪贴板生码".
 * All resource IDs are resolved dynamically via getIdentifier so the class
 * compiles and runs without a compile-time R.java reference.
 */
public final class QuickQrWidgetProvider extends AppWidgetProvider {

    @Override
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] appWidgetIds) {
        if (context == null || appWidgetManager == null || appWidgetIds == null) return;
        for (int i = 0; i < appWidgetIds.length; i++) {
            try {
                int appWidgetId = appWidgetIds[i];
                RemoteViews views = buildViews(context);
                if (views == null) continue;
                appWidgetManager.updateAppWidget(appWidgetId, views);
            } catch (Throwable ignored) {}
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        try {
            super.onReceive(context, intent);
        } catch (Throwable ignored) {}
    }

    /** Update every widget instance currently bound to this provider. */
    public static void refreshAll(Context context) {
        if (context == null) return;
        try {
            AppWidgetManager mgr = AppWidgetManager.getInstance(context);
            if (mgr == null) return;
            ComponentName cn = new ComponentName(context, QuickQrWidgetProvider.class);
            int[] ids = mgr.getAppWidgetIds(cn);
            if (ids == null || ids.length == 0) return;
            for (int i = 0; i < ids.length; i++) {
                RemoteViews views = buildViews(context);
                if (views != null) mgr.updateAppWidget(ids[i], views);
            }
        } catch (Throwable ignored) {}
    }

    private static RemoteViews buildViews(Context ctx) {
        try {
            String pkg = ctx.getPackageName();
            int layoutId = ctx.getResources().getIdentifier(
                    "widget_quick_qr", "layout", pkg);
            if (layoutId == 0) return null;
            RemoteViews rv = new RemoteViews(pkg, layoutId);

            int scanBtnId = ctx.getResources().getIdentifier(
                    "btn_widget_scan", "id", pkg);
            int clipBtnId = ctx.getResources().getIdentifier(
                    "btn_widget_clip", "id", pkg);

            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 23) {
                flags |= PendingIntent.FLAG_IMMUTABLE;
            }

            if (scanBtnId != 0) {
                Intent scanIntent = new Intent();
                scanIntent.setClassName(pkg,
                        "qrcodereader.barcodescanner.scan.qrscanner.page.MainActivity");
                scanIntent.putExtra("qr_tab", "1");
                scanIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                        | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                PendingIntent pi = PendingIntent.getActivity(
                        ctx, 1001, scanIntent, flags);
                rv.setOnClickPendingIntent(scanBtnId, pi);
            }

            if (clipBtnId != 0) {
                Intent clipIntent = new Intent(ctx, ClipboardQrActivity.class);
                clipIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                PendingIntent pi2 = PendingIntent.getActivity(
                        ctx, 1002, clipIntent, flags);
                rv.setOnClickPendingIntent(clipBtnId, pi2);
            }
            return rv;
        } catch (Throwable ignored) {
            return null;
        }
    }
}
