package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.util.List;

/**
 * Unified local 2FA/TOTP manager dialog:
 * live code + countdown per saved entry, tap to copy, add from otpauth:// URI, delete.
 */
public final class TotpDialogHelper {

    private TotpDialogHelper() {}

    public static void show(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final boolean night = QrConfig.isNightMode(act);
        final int bgColor = night ? 0xFF1E2228 : 0xFFFFFFFF;
        final int txtMain = night ? 0xFFEEEEEE : 0xFF1E293B;
        final int txtSub = night ? 0xFF94A3B8 : 0xFF64748B;

        final LinearLayout listBox = new LinearLayout(act);
        listBox.setOrientation(LinearLayout.VERTICAL);
        listBox.setPadding(QrConfig.dp(act, 16), QrConfig.dp(act, 8),
                QrConfig.dp(act, 16), QrConfig.dp(act, 8));

        ScrollView scroll = new ScrollView(act);
        scroll.addView(listBox);

        final Handler handler = new Handler(Looper.getMainLooper());
        final Runnable[] tick = new Runnable[1];
        final AlertDialog[] dlgRef = new AlertDialog[1];

        tick[0] = new Runnable() {
            @Override public void run() {
                AlertDialog d = dlgRef[0];
                if (d == null || !d.isShowing()) {
                    handler.removeCallbacks(this);
                    return;
                }
                renderRows(act, listBox, bgColor, txtMain, txtSub);
                handler.postDelayed(this, 1000L);
            }
        };

        AlertDialog dialog = new AlertDialog.Builder(act)
                .setTitle("🔐 2FA 验证器（本地保存）")
                .setView(scroll)
                .setNeutralButton("添加 2FA", null)
                .setNegativeButton("关闭", null)
                .create();
        dlgRef[0] = dialog;
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override public void onShow(DialogInterface d) {
                AlertDialog ad = dlgRef[0];
                if (ad == null) return;
                try {
                    ad.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            showAddDialog(act);
                        }
                    });
                } catch (Throwable ignored) {}
                renderRows(act, listBox, bgColor, txtMain, txtSub);
                handler.removeCallbacks(tick[0]);
                handler.post(tick[0]);
            }
        });
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface d) {
                handler.removeCallbacks(tick[0]);
                dlgRef[0] = null;
            }
        });
        dialog.show();
    }

    private static void renderRows(final Activity act, final LinearLayout listBox,
                                   int bgColor, int txtMain, int txtSub) {
        if (act == null || act.isFinishing()) return;
        listBox.removeAllViews();
        final List<QrConfig.Local2fa> entries = QrConfig.loadLocal2fa(act);
        if (entries.isEmpty()) {
            TextView empty = new TextView(act);
            empty.setText("暂无本地 2FA 条目。\n在扫描结果页识别 otpauth:// 后可点「保存到本地 2FA 列表」，或点下方「添加 2FA」粘贴链接。");
            empty.setTextSize(13f);
            empty.setTextColor(txtSub);
            empty.setPadding(0, QrConfig.dp(act, 16), 0, QrConfig.dp(act, 16));
            listBox.addView(empty);
            return;
        }
        for (int i = 0; i < entries.size(); i++) {
            final int idx = i;
            final QrConfig.Local2fa e = entries.get(i);
            final int digits = TotpHelper.parseDigits(e.digits, 6);
            final long period = TotpHelper.parsePeriod(e.period, 30L);
            final String code = TotpHelper.currentCode(e.secret, e.algorithm, digits, period);
            final int rem = TotpHelper.remainingSeconds(period);

            LinearLayout card = new LinearLayout(act);
            card.setOrientation(LinearLayout.VERTICAL);
            int p = QrConfig.dp(act, 12);
            card.setPadding(p, p, p, p);
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(act, 12));
            gd.setColor(bgColor);
            gd.setStroke(QrConfig.dp(act, 1), 0xFF2D333B);
            card.setBackground(gd);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = QrConfig.dp(act, 10);
            card.setLayoutParams(lp);

            TextView tvName = new TextView(act);
            tvName.setText(e.displayName());
            tvName.setTextSize(14f);
            tvName.setTypeface(null, Typeface.BOLD);
            tvName.setTextColor(txtMain);
            card.addView(tvName);

            TextView tvCode = new TextView(act);
            tvCode.setText(code.isEmpty() ? "无效密钥" : TotpHelper.formatCode(code));
            tvCode.setTextSize(28f);
            tvCode.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
            tvCode.setTextColor(code.isEmpty() ? 0xFFEF4444 : 0xFF1CAB70);
            tvCode.setPadding(0, QrConfig.dp(act, 4), 0, QrConfig.dp(act, 2));
            card.addView(tvCode);

            TextView tvRemain = new TextView(act);
            tvRemain.setText(e.algorithm + " · " + digits + "位 · " + period + "秒 · 剩余 " + rem + " 秒");
            tvRemain.setTextSize(12f);
            tvRemain.setTextColor(txtSub);
            card.addView(tvRemain);

            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setPadding(0, QrConfig.dp(act, 8), 0, 0);

            TextView btnCopy = makeBtn(act, "复制动态码", 0xFF1CAB70);
            btnCopy.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    String c = TotpHelper.currentCode(e.secret, e.algorithm, digits, period);
                    if (c.isEmpty()) {
                        Toast.makeText(act, "密钥无效，无法计算动态码", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    SmartAnalyzer.copyText(act, "2FA动态码", c);
                    Toast.makeText(act, "已复制动态码 " + TotpHelper.formatCode(c), Toast.LENGTH_SHORT).show();
                }
            });
            TextView btnDel = makeBtn(act, "删除", 0xFFEF4444);
            btnDel.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (QrConfig.removeLocal2faAt(act, idx)) {
                        Toast.makeText(act, "已删除该 2FA 条目", Toast.LENGTH_SHORT).show();
                        renderRows(act, listBox, bgColor, txtMain, txtSub);
                    }
                }
            });
            row.addView(btnCopy);
            row.addView(btnDel);
            card.addView(row);
            listBox.addView(card);
        }
    }

    private static TextView makeBtn(Activity act, String label, int color) {
        TextView tv = new TextView(act);
        tv.setText(label);
        tv.setTextSize(12.5f);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(null, Typeface.BOLD);
        tv.setGravity(Gravity.CENTER);
        int hp = QrConfig.dp(act, 12);
        int vp = QrConfig.dp(act, 7);
        tv.setPadding(hp, vp, hp, vp);
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(act, 8));
        gd.setColor(color);
        tv.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        int m = QrConfig.dp(act, 4);
        lp.setMargins(m, 0, m, 0);
        tv.setLayoutParams(lp);
        return tv;
    }

    private static void showAddDialog(final Activity act) {
        final EditText et = new EditText(act);
        et.setHint("otpauth://totp/发行方:账号?secret=...&digits=6&period=30");
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        et.setTextSize(13f);
        int p = QrConfig.dp(act, 16);
        et.setPadding(p, p, p, p);
        new AlertDialog.Builder(act)
                .setTitle("添加 2FA（粘贴 otpauth:// 链接）")
                .setView(et)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        String raw = et.getText().toString().trim();
                        SmartAnalyzer.OtpInfo info = SmartAnalyzer.parseOtp(raw);
                        if (info == null) {
                            Toast.makeText(act, "格式无效：需要 otpauth://totp/... 链接", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        QrConfig.Local2fa entry = new QrConfig.Local2fa(
                                info.issuer, info.account, info.secret, info.digits,
                                info.period, info.algorithm, raw, System.currentTimeMillis());
                        if (QrConfig.addLocal2fa(act, entry)) {
                            Toast.makeText(act, "已添加到本地 2FA 列表", Toast.LENGTH_SHORT).show();
                        } else {
                            Toast.makeText(act, "该 2FA 条目已存在", Toast.LENGTH_SHORT).show();
                        }
                        show(act);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }
}
