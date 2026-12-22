package qrfix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import android.text.InputType;
import android.widget.EditText;
import java.util.ArrayList;
import java.util.List;

/**
 * Injects:
 * 1) "增强工具箱与高级设置" card into Settings Tab (MoreFragment)
 * 2) "美化 / 高清" quick button into CreateResultActivity
 */
public final class SettingsToolboxHelper {

    public static void attachToSettings(View rootView) {
        if (rootView == null || rootView.getContext() == null) return;
        final Context ctx = rootView.getContext();
        try {
            if (rootView.findViewWithTag("qrfix_settings_toolbox") != null) return;
            // Find the ScrollView child inside fragment_more.xml
            ScrollView sv = findScrollView(rootView);
            if (sv == null || sv.getChildCount() == 0) return;
            View inner = sv.getChildAt(0);
            if (!(inner instanceof ViewGroup)) return;

            // Wrap original ConstraintLayout + our toolbox card cleanly inside a vertical LinearLayout!
            // Note: wrapping preserves all existing ConstraintLayout constraints 100% intact!
            sv.removeView(inner);
            LinearLayout wrapper = new LinearLayout(ctx);
            wrapper.setOrientation(LinearLayout.VERTICAL);
            wrapper.setTag("qrfix_settings_toolbox");
            wrapper.addView(inner, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final boolean night = QrConfig.isNightMode(ctx);
            int cardBgColor = night ? 0xFF1E2228 : 0xFFFFFFFF;
            int txtMain = night ? 0xFFEEEEEE : 0xFF1B1B1B;
            int txtSub = night ? 0xFF94A3B8 : 0xFF7F7F7F;
            int dividerColor = night ? 0xFF2D333B : 0xFFE0E6F1;

            // Section Title
            TextView tvSec = new TextView(ctx);
            tvSec.setText("增强功能与隐私工具箱");
            tvSec.setTextSize(13f);
            tvSec.setTypeface(null, Typeface.BOLD);
            tvSec.setTextColor(0xFF00B66E);
            tvSec.setPadding(QrConfig.dp(ctx, 20), 0, QrConfig.dp(ctx, 20), QrConfig.dp(ctx, 10));
            wrapper.addView(tvSec);

            // Card container
            LinearLayout card = new LinearLayout(ctx);
            card.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(QrConfig.dp(ctx, 16));
            bg.setColor(cardBgColor);
            card.setBackground(bg);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.setMargins(0, 0, 0, QrConfig.dp(ctx, 32));
            card.setLayoutParams(clp);
            card.setPadding(QrConfig.dp(ctx, 20), QrConfig.dp(ctx, 8), QrConfig.dp(ctx, 20), QrConfig.dp(ctx, 8));

            // 1. Toggle: Continuous Scan
            addSwitchRow(ctx, card, "连续扫码模式", "扫完不中断取景，自动防抖连续采集",
                    QrConfig.isContinuous(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setContinuous(ctx, checked);
                            ScanOverlayManager.refreshStatusBar();
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 2. Toggle: Continuous Dedup
            addSwitchRow(ctx, card, "连续扫码同码去重", "本次连扫中自动跳过已扫过的相同码",
                    QrConfig.isContinuousDedup(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setContinuousDedup(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 3. Toggle: Incognito Mode
            addSwitchRow(ctx, card, "无痕扫码模式", "开启后扫码不保存至本地历史数据库",
                    QrConfig.isIncognito(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setIncognito(ctx, checked);
                            ScanOverlayManager.refreshStatusBar();
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4. Retention Policy
            final TextView tvRetVal = addActionRow(ctx, card, "历史自动保留周期", "到期自动清理普通记录（收藏项永不删）",
                    retentionLabel(QrConfig.getRetentionDays(ctx)), txtMain, txtSub, null);
            ((View) tvRetVal.getParent()).setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    showRetentionPicker(ctx, tvRetVal);
                }
            });
            addDivider(ctx, card, dividerColor);

            // 4.1 History privacy lock
            addSwitchRow(ctx, card, "历史隐私锁", "进入高级历史管理时校验指纹 / 锁屏密码",
                    QrConfig.isHistoryLockEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setHistoryLockEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.2 Quick popup mode
            addSwitchRow(ctx, card, "极速结果弹窗", "单图分享 / 文本直出弹窗结果，不跳转详情页",
                    QrConfig.isQuickPopupEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setQuickPopupEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.3 1D narrow frame guide
            addSwitchRow(ctx, card, "一维窄框辅助", "扫码界面显示横向绿框，方便对准快递单 / 条码",
                    QrConfig.is1dFrameEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.set1dFrameEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.4 Low light hint
            addSwitchRow(ctx, card, "暗光环境提示", "照度低于 15 lux 时提示一键开启手电筒",
                    QrConfig.isLowLightHintEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setLowLightHintEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.5 Vibrate feedback
            addSwitchRow(ctx, card, "扫码震动反馈", "识别到结果时轻震提示（需设备支持）",
                    QrConfig.isVibrateEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setVibrateEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.6 Beep hint
            addSwitchRow(ctx, card, "提示音开关", "识别成功时播放短促提示音",
                    QrConfig.isBeepHintEnabled(ctx), txtMain, txtSub, new CompoundButton.OnCheckedChangeListener() {
                        @Override public void onCheckedChanged(CompoundButton b, boolean checked) {
                            QrConfig.setBeepHintEnabled(ctx, checked);
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.7 Domain phishing blacklist manager
            addActionRow(ctx, card, "域名防钓鱼黑名单", "自定义拦截 / 高亮可疑主域名（如 alipay.com.evil.com）",
                    "管理 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) { showDomainBlacklistDialog(ctx); }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.8 Local 2FA authenticator
            addActionRow(ctx, card, "本地 2FA 验证器", "离线实时动态口令，管理已保存的 otpauth 条目",
                    "打开 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            if (ctx instanceof Activity) {
                                try { TotpDialogHelper.show((Activity) ctx); } catch (Throwable ignored) {}
                            } else {
                                Toast.makeText(ctx, "请在设置页内打开 2FA 验证器", Toast.LENGTH_SHORT).show();
                            }
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 4.9 Encrypted backup info
            addActionRow(ctx, card, "加密备份说明", "PBKDF2-HmacSHA256 100k 次 + AES-256-GCM 本地加密",
                    "查看 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) { showEncryptedBackupInfo(ctx); }
                    });
            addDivider(ctx, card, dividerColor);

            // 5. QR Beautify & 1D Barcode Studio
            addActionRow(ctx, card, "二维码美化 & 一维条码工作室", "配色 / 圆点 / 中心 Logo / Code128 / EAN-13 / Code39",
                    "打开 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            ctx.startActivity(new Intent(ctx, QrStudioActivity.class));
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 6. History Pro Manager
            addActionRow(ctx, card, "高级历史管理与备份恢复", "搜索 / 分类筛选 / 收藏置顶 / 备注 / CSV & JSON",
                    "打开 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            ctx.startActivity(new Intent(ctx, HistoryProActivity.class));
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 7. Batch Album Scan
            addActionRow(ctx, card, "相册批量识图（长图/反色增强）", "多选图片并发识别，支持长截图切片与反色二维码",
                    "打开 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            ctx.startActivity(new Intent(ctx, BatchScanActivity.class));
                        }
                    });
            addDivider(ctx, card, dividerColor);

            // 8. Clipboard to QR
            addActionRow(ctx, card, "剪贴板一键生码", "直接将当前剪贴板文本生成二维码",
                    "生成 ›", txtMain, txtSub, new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            ctx.startActivity(new Intent(ctx, ClipboardQrActivity.class));
                        }
                    });

            wrapper.addView(card);
            sv.addView(wrapper, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        } catch (Throwable ignored) {}
    }

    /** Inject a clean "美化/高清" button into CreateResultActivity top bar. */
    public static void attachToCreateResult(final Activity act) {
        if (act == null) return;
        try {
            int barId = act.getResources().getIdentifier("ll_top_bar", "id", act.getPackageName());
            View bar = barId != 0 ? act.findViewById(barId) : null;
            if (!(bar instanceof ViewGroup)) return;
            ViewGroup vg = (ViewGroup) bar;
            if (vg.findViewWithTag("qrfix_beautify_btn") != null) return;

            TextView btn = new TextView(act);
            btn.setTag("qrfix_beautify_btn");
            btn.setText("✨ 美化 / 条码");
            btn.setTextSize(13f);
            btn.setTextColor(Color.WHITE);
            btn.setTypeface(null, Typeface.BOLD);
            btn.setGravity(Gravity.CENTER);
            int hp = QrConfig.dp(act, 12);
            int vp = QrConfig.dp(act, 6);
            btn.setPadding(hp, vp, hp, vp);
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(QrConfig.dp(act, 14));
            gd.setColor(0x33FFFFFF);
            btn.setBackground(gd);

            // RelativeLayout params: align to iv_close vertical bounds so wrap_content top bar NEVER stretches!
            int closeId = act.getResources().getIdentifier("iv_close", "id", act.getPackageName());
            android.widget.RelativeLayout.LayoutParams lp = new android.widget.RelativeLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.addRule(android.widget.RelativeLayout.CENTER_HORIZONTAL);
            if (closeId != 0) {
                lp.addRule(android.widget.RelativeLayout.ALIGN_TOP, closeId);
                lp.addRule(android.widget.RelativeLayout.ALIGN_BOTTOM, closeId);
                lp.topMargin = QrConfig.dp(act, 10);
                lp.bottomMargin = QrConfig.dp(act, 10);
            } else {
                lp.addRule(android.widget.RelativeLayout.CENTER_VERTICAL);
            }
            btn.setLayoutParams(lp);
            btn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    String raw = HostBridge.extractCreateResultRaw(act);
                    Intent it = new Intent(act, QrStudioActivity.class);
                    if (!raw.isEmpty()) it.putExtra("qr_text", raw);
                    act.startActivity(it);
                }
            });
            vg.addView(btn);
        } catch (Throwable ignored) {}
    }

    private static ScrollView findScrollView(View v) {
        if (v instanceof ScrollView) return (ScrollView) v;
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                ScrollView s = findScrollView(vg.getChildAt(i));
                if (s != null) return s;
            }
        }
        return null;
    }

    private static String retentionLabel(int days) {
        if (days <= 0) return "永久保留";
        return days + " 天";
    }

    private static void showDomainBlacklistDialog(final Context ctx) {
        try {
            final EditText et = new EditText(ctx);
            et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
            List<String> cur = QrConfig.getDomainBlacklist(ctx);
            StringBuilder sb = new StringBuilder();
            if (cur != null) {
                for (int i = 0; i < cur.size(); i++) {
                    if (i > 0) sb.append('\n');
                    sb.append(cur.get(i));
                }
            }
            et.setText(sb.toString());
            et.setHint("每行一个域名，例如：\nalipay.com.evil.com\nevil-bank.cn");
            et.setMinLines(4);
            int p = QrConfig.dp(ctx, 16);
            et.setPadding(p, p, p, p);
            new AlertDialog.Builder(ctx)
                    .setTitle("域名防钓鱼黑名单")
                    .setMessage("扫码结果为 URL 时，若主域名命中此列表将红色告警。")
                    .setView(et)
                    .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                        @Override public void onClick(DialogInterface d, int w) {
                            List<String> list = new ArrayList<>();
                            String[] lines = et.getText().toString().split("\\r?\\n");
                            for (String s : lines) {
                                String t = s.trim().toLowerCase();
                                if (!t.isEmpty() && !list.contains(t)) list.add(t);
                            }
                            QrConfig.setDomainBlacklist(ctx, list);
                            Toast.makeText(ctx, "已保存 " + list.size() + " 个黑名单域名", Toast.LENGTH_SHORT).show();
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "打开黑名单设置失败", Toast.LENGTH_SHORT).show();
        }
    }

    private static void showEncryptedBackupInfo(final Context ctx) {
        try {
            String msg = "高级历史管理 → 加密备份：\n"
                    + "• 密钥派生：PBKDF2WithHmacSHA256，100,000 次迭代，随机 16 字节盐\n"
                    + "• 加密算法：AES-256-GCM，12 字节随机 IV，128-bit 标签\n"
                    + "• 输出信封 JSON：{\"qrfix_encrypted\":true,\"v\":1,\"iter\":100000,\"salt\":\"...\",\"iv\":\"...\",\"ct\":\"...\"}\n"
                    + "• 兼容导入旧版明文 JSON 备份；口令错误将拒绝导入\n"
                    + "• 全部在本地完成，不上传任何数据";
            new AlertDialog.Builder(ctx)
                    .setTitle("加密备份说明")
                    .setMessage(msg)
                    .setPositiveButton("知道了", null)
                    .show();
        } catch (Throwable ignored) {}
    }

    private static void showRetentionPicker(final Context ctx, final TextView valView) {
        final String[] labels = {"永久保留", "仅保留最近 7 天", "仅保留最近 30 天", "立即清理 7 天前记录"};
        final int[] vals = {0, 7, 30, -7};
        new AlertDialog.Builder(ctx)
                .setTitle("历史记录保留策略")
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        int v = vals[which];
                        if (v < 0) {
                            new Thread(new Runnable() {
                                @Override public void run() {
                                    final int n = HostBridge.pruneOldHistory(ctx, 7);
                                    valView.post(new Runnable() {
                                        @Override public void run() {
                                            Toast.makeText(ctx, "已清理 " + n + " 条旧记录", Toast.LENGTH_SHORT).show();
                                        }
                                    });
                                }
                            }).start();
                        } else {
                            QrConfig.setRetentionDays(ctx, v);
                            valView.setText(retentionLabel(v));
                            if (v > 0) {
                                final int days = v;
                                new Thread(new Runnable() {
                                    @Override public void run() { HostBridge.pruneOldHistory(ctx, days); }
                                }).start();
                            }
                        }
                    }
                })
                .show();
    }

    private static void addSwitchRow(Context ctx, LinearLayout parent, String title, String sub,
                                     boolean checked, int txtMain, int txtSub,
                                     CompoundButton.OnCheckedChangeListener listener) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, QrConfig.dp(ctx, 13), 0, QrConfig.dp(ctx, 13));

        LinearLayout textBox = new LinearLayout(ctx);
        textBox.setOrientation(LinearLayout.VERTICAL);
        textBox.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView t1 = new TextView(ctx);
        t1.setText(title);
        t1.setTextSize(15.5f);
        t1.setTypeface(null, Typeface.BOLD);
        t1.setTextColor(txtMain);

        TextView t2 = new TextView(ctx);
        t2.setText(sub);
        t2.setTextSize(12.5f);
        t2.setTextColor(txtSub);
        t2.setPadding(0, QrConfig.dp(ctx, 3), QrConfig.dp(ctx, 8), 0);

        textBox.addView(t1);
        textBox.addView(t2);

        Switch sw = new Switch(ctx);
        sw.setChecked(checked);
        sw.setOnCheckedChangeListener(listener);

        row.addView(textBox);
        row.addView(sw);
        parent.addView(row);
    }

    private static TextView addActionRow(Context ctx, LinearLayout parent, String title, String sub,
                                         String rightText, int txtMain, int txtSub, View.OnClickListener l) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, QrConfig.dp(ctx, 13), 0, QrConfig.dp(ctx, 13));

        LinearLayout textBox = new LinearLayout(ctx);
        textBox.setOrientation(LinearLayout.VERTICAL);
        textBox.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView t1 = new TextView(ctx);
        t1.setText(title);
        t1.setTextSize(15.5f);
        t1.setTypeface(null, Typeface.BOLD);
        t1.setTextColor(txtMain);

        TextView t2 = new TextView(ctx);
        t2.setText(sub);
        t2.setTextSize(12.5f);
        t2.setTextColor(txtSub);
        t2.setPadding(0, QrConfig.dp(ctx, 3), QrConfig.dp(ctx, 8), 0);

        textBox.addView(t1);
        textBox.addView(t2);

        TextView tr = new TextView(ctx);
        tr.setText(rightText);
        tr.setTextSize(14f);
        tr.setTypeface(null, Typeface.BOLD);
        tr.setTextColor(0xFF00B66E);

        row.addView(textBox);
        row.addView(tr);
        if (l != null) row.setOnClickListener(l);
        parent.addView(row);
        return tr;
    }

    private static void addDivider(Context ctx, LinearLayout parent, int color) {
        View v = new View(ctx);
        v.setBackgroundColor(color);
        v.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, QrConfig.dp(ctx, 1)));
        parent.addView(v);
    }
}
