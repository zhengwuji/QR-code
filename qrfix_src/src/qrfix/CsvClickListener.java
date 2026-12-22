package qrfix;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.view.View;

/**
 * Bound to the History tab top-right action button.
 * Opens a clean menu with History Pro (Search/Filter/Favorite/Notes), CSV Export, and JSON Backup/Restore.
 */
public final class CsvClickListener implements View.OnClickListener {
    @Override
    public void onClick(View v) {
        if (v == null || v.getContext() == null) return;
        final Context ctx = v.getContext();
        String[] options = new String[]{
                "🔍 高级历史管理（搜索 / 筛选 / 收藏 / 备注）",
                "📊 导出历史为 CSV（Excel 兼容）",
                "💾 备份全部历史为 JSON（含收藏与备注）",
                "📥 从 JSON 备份导入恢复"
        };
        new AlertDialog.Builder(ctx)
                .setTitle("历史记录工具箱")
                .setItems(options, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            ctx.startActivity(new Intent(ctx, HistoryProActivity.class));
                        } else if (which == 1) {
                            CsvExporter.export(ctx);
                        } else if (which == 2) {
                            CsvExporter.exportJson(ctx);
                        } else if (which == 3) {
                            Intent it = new Intent(ctx, HistoryProActivity.class);
                            it.putExtra("auto_import", true);
                            ctx.startActivity(it);
                        }
                    }
                })
                .show();
    }
}
