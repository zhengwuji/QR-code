package qrfix;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.hardware.biometrics.BiometricManager;
import android.hardware.biometrics.BiometricPrompt;
import android.os.Build;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.concurrent.Executor;

/**
 * App-lock / biometric gate helper:
 * - API 28+: system BiometricPrompt (API 30+ allows device credential fallback)
 * - API 24-27 (and fallback): KeyguardManager.createConfirmDeviceCredentialIntent
 * - When no secure lock screen is configured, shows a clear toast and lets the user through
 *   so the app can never lock itself out.
 *
 * Activities using this helper must forward onActivityResult to
 * {@link #handleActivityResult(Activity, int, int, Intent)}.
 */
public final class BiometricLockHelper {

    public static final int REQ_AUTH = 0xB10F;

    private static Runnable sPendingSuccess;
    private static Runnable sPendingCancel;
    private static WeakReference<Activity> sPendingAct = new WeakReference<Activity>(null);

    private BiometricLockHelper() {}

    private static final class MainExecutor implements Executor {
        private final Handler h = new Handler(Looper.getMainLooper());
        @Override public void execute(Runnable command) {
            if (command != null) h.post(command);
        }
    }

    private static void toast(final Activity act, final String msg) {
        try {
            Toast.makeText(act, msg, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
    }

    private static void runSafe(final Runnable r) {
        if (r == null) return;
        try { r.run(); } catch (Throwable ignored) {}
    }

    public static void requireAuthIfNeeded(final Activity act, final String title,
                                           final Runnable onSuccess, final Runnable onCancel) {
        if (act == null || act.isFinishing()) return;
        final String t = (title == null || title.isEmpty()) ? "身份验证" : title;
        try {
            KeyguardManager km = (KeyguardManager) act.getSystemService(Context.KEYGUARD_SERVICE);
            boolean secure = km != null && km.isDeviceSecure();
            if (!secure) {
                toast(act, "未设置锁屏密码，已跳过验证");
                runSafe(onSuccess);
                return;
            }

            if (Build.VERSION.SDK_INT >= 28) {
                try {
                    final MainExecutor executor = new MainExecutor();
                    BiometricPrompt.Builder builder = new BiometricPrompt.Builder(act).setTitle(t);
                    if (Build.VERSION.SDK_INT >= 30) {
                        builder.setAllowedAuthenticators(
                                BiometricManager.Authenticators.BIOMETRIC_WEAK
                                        | BiometricManager.Authenticators.DEVICE_CREDENTIAL);
                    } else {
                        builder.setNegativeButton("使用锁屏密码", executor,
                                new DialogInterface.OnClickListener() {
                                    @Override public void onClick(DialogInterface d, int which) {
                                        fallbackKeyguard(act, t, onSuccess, onCancel);
                                    }
                                });
                    }
                    BiometricPrompt prompt = builder.build();
                    prompt.authenticate(new CancellationSignal(), executor,
                            new BiometricPrompt.AuthenticationCallback() {
                                @Override public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult result) {
                                    runSafe(onSuccess);
                                }

                                @Override public void onAuthenticationError(int errorCode, CharSequence errString) {
                                    // 5 = ERROR_CANCELED, 10 = ERROR_USER_CANCELED
                                    if (errorCode == 5 || errorCode == 10) {
                                        runSafe(onCancel);
                                    } else {
                                        // No biometrics / hardware unavailable / lockout -> lock screen fallback
                                        fallbackKeyguard(act, t, onSuccess, onCancel);
                                    }
                                }

                                @Override public void onAuthenticationFailed() {
                                    // Keep waiting; the prompt remains active for retries.
                                }
                            });
                    return;
                } catch (Throwable ignored) {
                    // Fall through to KeyguardManager path below.
                }
            }
            fallbackKeyguard(act, t, onSuccess, onCancel);
        } catch (Throwable ignored) {
            runSafe(onSuccess);
        }
    }

    private static void fallbackKeyguard(final Activity act, final String title,
                                         final Runnable onSuccess, final Runnable onCancel) {
        try {
            KeyguardManager km = (KeyguardManager) act.getSystemService(Context.KEYGUARD_SERVICE);
            if (km == null || !km.isDeviceSecure()) {
                toast(act, "未设置锁屏密码，已跳过验证");
                runSafe(onSuccess);
                return;
            }
            Intent it = km.createConfirmDeviceCredentialIntent(title, "请验证身份以继续");
            if (it == null) {
                toast(act, "当前设备不支持锁屏验证，已放行");
                runSafe(onSuccess);
                return;
            }
            synchronized (BiometricLockHelper.class) {
                sPendingSuccess = onSuccess;
                sPendingCancel = onCancel;
                sPendingAct = new WeakReference<Activity>(act);
            }
            try {
                act.startActivityForResult(it, REQ_AUTH);
            } catch (Throwable e) {
                synchronized (BiometricLockHelper.class) {
                    sPendingSuccess = null;
                    sPendingCancel = null;
                    sPendingAct = new WeakReference<Activity>(null);
                }
                toast(act, "无法启动身份验证，已取消");
                runSafe(onCancel);
            }
        } catch (Throwable ignored) {
            runSafe(onSuccess);
        }
    }

    /** Call from Activity.onActivityResult; returns true when the result belonged to this helper. */
    public static boolean handleActivityResult(Activity act, int requestCode, int resultCode, Intent data) {
        if (requestCode != REQ_AUTH) return false;
        Runnable ok;
        Runnable cancel;
        synchronized (BiometricLockHelper.class) {
            Activity expected = sPendingAct.get();
            if (expected != null && act != null && expected != act) {
                return true;
            }
            ok = sPendingSuccess;
            cancel = sPendingCancel;
            sPendingSuccess = null;
            sPendingCancel = null;
            sPendingAct = new WeakReference<Activity>(null);
        }
        if (resultCode == Activity.RESULT_OK) runSafe(ok);
        else runSafe(cancel);
        return true;
    }
}
