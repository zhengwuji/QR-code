package qrfix;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Build;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.MotionEvent;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.GestureDetector;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.List;

/**
 * Injects clean floating controls onto ScanFragment (ve/V):
 * 1) Quick zoom pills (1x / 2x / 3x) synced directly with native zoom_seekbar
 * 2) Live status pill bar: Continuous Scan toggle + session count viewer, Dedup toggle, Incognito toggle
 */
public final class ScanOverlayManager {

    private static WeakReference<TextView> sContBtn = new WeakReference<>(null);
    private static WeakReference<TextView> sSessionBtn = new WeakReference<>(null);
    private static WeakReference<TextView> sIncogBtn = new WeakReference<>(null);
    private static WeakReference<Context> sCtx = new WeakReference<>(null);
    private static WeakReference<View> sGuide1d = new WeakReference<>(null);
    private static WeakReference<TextView> sLowLightCapsule = new WeakReference<>(null);

    private static final class GuideFrameView extends View {
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        GuideFrameView(Context ctx) {
            super(ctx);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setColor(0xFF22D07A);
            stroke.setStrokeWidth(QrConfig.dp(ctx, 2.5f));
            stroke.setShadowLayer(QrConfig.dp(ctx, 4), 0, 0, 0xAA00E676);
            try { setLayerType(LAYER_TYPE_SOFTWARE, null); } catch (Throwable ignored) {}
            fill.setStyle(Paint.Style.FILL);
            fill.setColor(0x1A22D07A);
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            int pad = QrConfig.dp(getContext(), 3);
            float r = QrConfig.dp(getContext(), 12);
            rect.set(pad, pad, getWidth() - pad, getHeight() - pad);
            c.drawRoundRect(rect, r, r, fill);
            c.drawRoundRect(rect, r, r, stroke);
        }
    }

    public static void attachToScanFragment(View rootView) {
        if (rootView == null || rootView.getContext() == null) return;
        final Context ctx = rootView.getContext();
        sCtx = new WeakReference<>(ctx);

        try {
            // Avoid double-injection
            if (rootView.findViewWithTag("qrfix_scan_overlay") != null) {
                refreshStatusBar();
                return;
            }
            if (!(rootView instanceof ViewGroup)) return;
            ViewGroup vg = (ViewGroup) rootView;

            // Find native zoom_seekbar & zoom_container by name
            int zoomBarId = ctx.getResources().getIdentifier("zoom_seekbar", "id", ctx.getPackageName());
            int zoomContainerId = ctx.getResources().getIdentifier("zoom_container", "id", ctx.getPackageName());
            final SeekBar seekBar = zoomBarId != 0 ? (SeekBar) rootView.findViewById(zoomBarId) : null;

            // 1D narrow frame guide (non-blocking transparent overlay)
            try {
                if (QrConfig.is1dFrameEnabled(ctx)) {
                    attach1dGuide(vg, ctx);
                }
            } catch (Throwable ignored) {}

            // Build top-below-options compact pill bar + quick zoom pills inside a transparent FrameLayout overlay
            // Wait: rootView is CameraScanLayout (extends ConstraintLayout). We can add a full-size pass-through
            // LinearLayout/FrameLayout or position using margins cleanly!
            FrameLayout overlay = new FrameLayout(ctx);
            overlay.setTag("qrfix_scan_overlay");
            overlay.setClickable(false);
            overlay.setFocusable(false);

            // 1. Bottom-above-zoom compact pill bar (zero overlap with top buttons, low-light banner, or scan box)
            LinearLayout topRow = new LinearLayout(ctx);
            topRow.setOrientation(LinearLayout.HORIZONTAL);
            topRow.setGravity(Gravity.CENTER);
            FrameLayout.LayoutParams topLp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            topLp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
            topLp.bottomMargin = QrConfig.dp(ctx, 114);
            topRow.setLayoutParams(topLp);

            TextView btnCont = makePill(ctx, "连扫: 关", false);
            TextView btnSession = makePill(ctx, "清单(0)", false);
            btnSession.setVisibility(View.GONE);
            TextView btnIncog = makePill(ctx, "无痕: 关", false);
            TextView btnBatch = makePill(ctx, "批量识图", false);

            sContBtn = new WeakReference<>(btnCont);
            sSessionBtn = new WeakReference<>(btnSession);
            sIncogBtn = new WeakReference<>(btnIncog);

            btnCont.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    boolean next = !QrConfig.isContinuous(ctx);
                    QrConfig.setContinuous(ctx, next);
                    refreshStatusBar();
                    Toast.makeText(ctx, next ? "连续扫码已开启（扫码不中断）" : "连续扫码已关闭", Toast.LENGTH_SHORT).show();
                }
            });

            btnSession.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showContinuousSessionDialog(ctx);
                }
            });

            btnIncog.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    boolean next = !QrConfig.isIncognito(ctx);
                    QrConfig.setIncognito(ctx, next);
                    refreshStatusBar();
                    Toast.makeText(ctx, next ? "无痕扫码已开启（不保存历史记录）" : "无痕扫码已关闭", Toast.LENGTH_SHORT).show();
                }
            });

            btnBatch.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Intent it = new Intent(ctx, BatchScanActivity.class);
                    ctx.startActivity(it);
                }
            });

            topRow.addView(btnCont);
            topRow.addView(btnSession);
            topRow.addView(btnIncog);
            topRow.addView(btnBatch);
            overlay.addView(topRow);

            // 2. Quick zoom pills (1x / 2x / 3x) placed cleanly right above the bottom zoom slider
            if (seekBar != null) {
                LinearLayout zoomPills = new LinearLayout(ctx);
                zoomPills.setOrientation(LinearLayout.HORIZONTAL);
                zoomPills.setGravity(Gravity.CENTER);
                FrameLayout.LayoutParams zLp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                zLp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
                zLp.bottomMargin = QrConfig.dp(ctx, 74);
                zoomPills.setLayoutParams(zLp);

                final String[] labels = {"1x", "2x", "3x"};
                final int[] progresses = {0, 66, 140};
                final TextView[] zBtns = new TextView[3];
                for (int i = 0; i < 3; i++) {
                    final int idx = i;
                    TextView zb = makePill(ctx, labels[i], i == 0);
                    zBtns[i] = zb;
                    zb.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            seekBar.setProgress(progresses[idx]);
                            for (int j = 0; j < 3; j++) {
                                stylePill(ctx, zBtns[j], j == idx, false);
                            }
                        }
                    });
                    zoomPills.addView(zb);
                }
                // Double-tap / quick toggle 1x ↔ 2x capsule (non-intrusive)
                final TextView zToggle = makePill(ctx, "1x⇄2x", false);
                final GestureDetector gd = new GestureDetector(ctx, new GestureDetector.SimpleOnGestureListener() {
                    @Override public boolean onDoubleTap(MotionEvent e) {
                        try { toggleZoom12(seekBar, zBtns, progresses); } catch (Throwable ignored) {}
                        return true;
                    }
                });
                zToggle.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        try { toggleZoom12(seekBar, zBtns, progresses); } catch (Throwable ignored) {}
                    }
                });
                zToggle.setOnTouchListener(new View.OnTouchListener() {
                    @Override public boolean onTouch(View v, MotionEvent event) {
                        try { return gd.onTouchEvent(event); } catch (Throwable ignored) { return false; }
                    }
                });
                zoomPills.addView(zToggle);
                overlay.addView(zoomPills);
            }

            // 3. Low-light smart flashlight hint capsule (Sensor.TYPE_LIGHT, unregistered on detach)
            try {
                final TextView lowLight = makePill(ctx, "暗光环境 · 点我开灯", false);
                lowLight.setTextSize(11.5f);
                FrameLayout.LayoutParams llLp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                llLp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
                llLp.topMargin = QrConfig.dp(ctx, 78);
                lowLight.setLayoutParams(llLp);
                lowLight.setVisibility(View.GONE);
                lowLight.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        toggleNativeFlashlight(rootView, ctx);
                        lowLight.setVisibility(View.GONE);
                    }
                });
                sLowLightCapsule = new WeakReference<>(lowLight);
                overlay.addView(lowLight);
                registerLightSensor(ctx, overlay, lowLight);
            } catch (Throwable ignored) {}

            ViewGroup.LayoutParams ovLp = new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            vg.addView(overlay, ovLp);
            refreshStatusBar();
        } catch (Throwable ignored) {}
    }

    public static void refreshStatusBar() {
        Context ctx = sCtx.get();
        TextView cont = sContBtn.get();
        TextView sess = sSessionBtn.get();
        TextView incog = sIncogBtn.get();
        if (ctx == null) return;
        boolean isCont = QrConfig.isContinuous(ctx);
        boolean isIncog = QrConfig.isIncognito(ctx);
        int cnt = QrConfig.getSessionCount();
        if (cont != null) {
            cont.setText(isCont ? "连扫: 开" : "连扫: 关");
            stylePill(ctx, cont, isCont, false);
        }
        if (sess != null) {
            sess.setText("已扫(" + cnt + ")");
            sess.setVisibility((isCont || cnt > 0) ? View.VISIBLE : View.GONE);
            stylePill(ctx, sess, cnt > 0, false);
        }
        if (incog != null) {
            incog.setText(isIncog ? "无痕: 开" : "无痕: 关");
            stylePill(ctx, incog, isIncog, true);
        }
        View guide = sGuide1d.get();
        if (guide != null) {
            guide.setVisibility(QrConfig.is1dFrameEnabled(ctx) ? View.VISIBLE : View.GONE);
        }
    }

    private static void attach1dGuide(ViewGroup root, Context ctx) {
        if (root.findViewWithTag("qrfix_1d_guide") != null) return;
        FrameLayout guide = new FrameLayout(ctx);
        guide.setTag("qrfix_1d_guide");
        guide.setClickable(false);
        guide.setFocusable(false);

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setClickable(false);
        col.setFocusable(false);

        View topDim = new View(ctx);
        topDim.setBackgroundColor(0x33000000);
        topDim.setClickable(false);
        LinearLayout.LayoutParams dimLp1 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        col.addView(topDim, dimLp1);

        FrameLayout band = new FrameLayout(ctx);
        band.setClickable(false);
        band.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, QrConfig.dp(ctx, 132)));
        GuideFrameView frame = new GuideFrameView(ctx);
        FrameLayout.LayoutParams fLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        fLp.leftMargin = QrConfig.dp(ctx, 18);
        fLp.rightMargin = QrConfig.dp(ctx, 18);
        fLp.topMargin = QrConfig.dp(ctx, 6);
        fLp.bottomMargin = QrConfig.dp(ctx, 6);
        band.addView(frame, fLp);
        col.addView(band);

        View bottomDim = new View(ctx);
        bottomDim.setBackgroundColor(0x33000000);
        bottomDim.setClickable(false);
        LinearLayout.LayoutParams dimLp2 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.35f);
        col.addView(bottomDim, dimLp2);
        guide.addView(col, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        // add before overlay? root already contains host children; append here, then overlay goes after it
        root.addView(guide, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        sGuide1d = new WeakReference<>(guide);
    }

    private static void toggleZoom12(SeekBar seekBar, TextView[] zBtns, int[] progresses) {
        boolean toTwo = seekBar.getProgress() < 40;
        int idx = toTwo ? 1 : 0;
        seekBar.setProgress(progresses[idx]);
        Context ctx = seekBar.getContext();
        for (int j = 0; j < zBtns.length; j++) {
            if (zBtns[j] != null) stylePill(ctx, zBtns[j], j == idx, false);
        }
    }

    private static void registerLightSensor(final Context ctx, final View overlay, final TextView capsule) {
        try {
            final SensorManager sm = (SensorManager) ctx.getSystemService(Context.SENSOR_SERVICE);
            if (sm == null) return;
            Sensor light = sm.getDefaultSensor(Sensor.TYPE_LIGHT);
            if (light == null) return;
            final SensorEventListener listener = new SensorEventListener() {
                @Override public void onSensorChanged(final SensorEvent event) {
                    if (event == null || event.values == null || event.values.length == 0) return;
                    final float lux = event.values[0];
                    capsule.post(new Runnable() {
                        @Override public void run() {
                            try {
                                if (!QrConfig.isLowLightHintEnabled(ctx) || !capsule.isAttachedToWindow()) {
                                    capsule.setVisibility(View.GONE);
                                    return;
                                }
                                if (lux < 15f) {
                                    if (capsule.getVisibility() != View.VISIBLE) capsule.setVisibility(View.VISIBLE);
                                } else if (lux > 25f) {
                                    if (capsule.getVisibility() == View.VISIBLE) capsule.setVisibility(View.GONE);
                                }
                            } catch (Throwable ignored) {}
                        }
                    });
                }
                @Override public void onAccuracyChanged(Sensor sensor, int accuracy) {}
            };
            sm.registerListener(listener, light, SensorManager.SENSOR_DELAY_NORMAL);
            overlay.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override public void onViewAttachedToWindow(View v) {}
                @Override public void onViewDetachedFromWindow(View v) {
                    try { sm.unregisterListener(listener); } catch (Throwable ignored) {}
                    if (sLowLightCapsule != null && sLowLightCapsule.get() == capsule) {
                        sLowLightCapsule = new WeakReference<>(null);
                    }
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void toggleNativeFlashlight(View rootView, Context ctx) {
        try {
            String[] ids = {"btn_flashlight", "flashlight_btn", "flashlight", "btn_flash",
                    "flash_btn", "torch_btn", "btn_torch", "iv_flashlight", "iv_flash"};
            for (String name : ids) {
                int id = ctx.getResources().getIdentifier(name, "id", ctx.getPackageName());
                if (id != 0) {
                    View v = rootView.findViewById(id);
                    if (v != null) {
                        v.performClick();
                        return;
                    }
                }
            }
            Toast.makeText(ctx, "请在扫码界面点右上角手电筒按钮", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            try { Toast.makeText(ctx, "开启手电筒失败", Toast.LENGTH_SHORT).show(); } catch (Throwable ignored) {}
        }
    }

    /** Light vibration feedback if enabled (safe: checks service and permissions). */
    public static void vibrateFeedback(Context ctx) {
        if (ctx == null) return;
        try {
            if (!QrConfig.isVibrateEnabled(ctx)) return;
            Vibrator vib = null;
            if (Build.VERSION.SDK_INT >= 31) {
                try {
                    android.os.VibratorManager vm = (android.os.VibratorManager)
                            ctx.getSystemService(Context.VIBRATOR_MANAGER_SERVICE);
                    if (vm != null) vib = vm.getDefaultVibrator();
                } catch (Throwable ignored) {}
            }
            if (vib == null) vib = (Vibrator) ctx.getSystemService(Context.VIBRATOR_SERVICE);
            if (vib == null || !vib.hasVibrator()) return;
            if (Build.VERSION.SDK_INT >= 26) {
                vib.vibrate(VibrationEffect.createOneShot(35, VibrationEffect.DEFAULT_AMPLITUDE));
            } else {
                vib.vibrate(35);
            }
        } catch (Throwable ignored) {}
    }

    private static android.media.ToneGenerator sToneGen = null;

    /** Short beep feedback if enabled in settings. */
    public static void playBeepIfEnabled(Context ctx) {
        if (ctx == null) return;
        try {
            if (!QrConfig.isBeepHintEnabled(ctx)) return;
            if (sToneGen == null) {
                sToneGen = new android.media.ToneGenerator(android.media.AudioManager.STREAM_NOTIFICATION, 55);
            }
            sToneGen.startTone(android.media.ToneGenerator.TONE_PROP_BEEP, 90);
        } catch (Throwable ignored) {}
    }

    private static TextView makePill(Context ctx, String text, boolean active) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(11.5f);
        tv.setTextColor(Color.WHITE);
        int hp = QrConfig.dp(ctx, 10);
        int vp = QrConfig.dp(ctx, 5);
        tv.setPadding(hp, vp, hp, vp);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        int m = QrConfig.dp(ctx, 4);
        lp.setMargins(m, 0, m, 0);
        tv.setLayoutParams(lp);
        stylePill(ctx, tv, active, false);
        return tv;
    }

    private static void stylePill(Context ctx, TextView tv, boolean active, boolean purpleAccent) {
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(QrConfig.dp(ctx, 14));
        if (active) {
            gd.setColor(purpleAccent ? 0xDD7B4DFF : 0xDD1CAB70);
            gd.setStroke(QrConfig.dp(ctx, 1), 0x88FFFFFF);
        } else {
            gd.setColor(0x88000000);
            gd.setStroke(QrConfig.dp(ctx, 1), 0x44FFFFFF);
        }
        tv.setBackground(gd);
    }

    public static void showContinuousSessionDialog(final Context ctx) {
        final List<QrConfig.SessionScan> list = QrConfig.getSessionScans();
        final boolean dedup = QrConfig.isContinuousDedup(ctx);
        StringBuilder sb = new StringBuilder();
        if (list.isEmpty()) {
            sb.append("本次连扫暂无记录。\n开启「连扫」后对准多个码即可自动连续采集。");
        } else {
            for (int i = 0; i < list.size(); i++) {
                QrConfig.SessionScan s = list.get(i);
                sb.append(i + 1).append(". [").append(s.format).append("] ").append(s.raw).append("\n");
            }
        }
        AlertDialog.Builder b = new AlertDialog.Builder(ctx);
        b.setTitle("本次连续扫码 (" + list.size() + " 条) · 同码去重:" + (dedup ? "开" : "关"));
        b.setMessage(sb.toString());
        b.setPositiveButton("复制全部", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface d, int w) {
                if (list.isEmpty()) return;
                StringBuilder all = new StringBuilder();
                for (QrConfig.SessionScan s : list) {
                    all.append(s.raw).append("\n");
                }
                SmartAnalyzer.copyText(ctx, "连续扫码清单", all.toString().trim());
                Toast.makeText(ctx, "已复制 " + list.size() + " 条记录", Toast.LENGTH_SHORT).show();
            }
        });
        b.setNeutralButton(dedup ? "关闭去重" : "开启去重", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface d, int w) {
                QrConfig.setContinuousDedup(ctx, !dedup);
                Toast.makeText(ctx, !dedup ? "已开启同码去重" : "已关闭同码去重", Toast.LENGTH_SHORT).show();
            }
        });
        b.setNegativeButton("清空本次", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface d, int w) {
                QrConfig.clearSessionScans();
                refreshStatusBar();
                Toast.makeText(ctx, "已清空本次连扫缓存", Toast.LENGTH_SHORT).show();
            }
        });
        b.show();
    }
}
