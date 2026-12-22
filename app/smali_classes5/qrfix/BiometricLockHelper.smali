.class public final Lqrfix/BiometricLockHelper;
.super Ljava/lang/Object;
.source "BiometricLockHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lqrfix/BiometricLockHelper$MainExecutor;
    }
.end annotation


# static fields
.field public static final REQ_AUTH:I = 0xb10f

.field private static sPendingAct:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sPendingCancel:Ljava/lang/Runnable;

.field private static sPendingSuccess:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/BiometricLockHelper;->sPendingAct:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lqrfix/BiometricLockHelper;->fallbackKeyguard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static fallbackKeyguard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 2

    :try_start_0
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "\u8bf7\u9a8c\u8bc1\u8eab\u4efd\u4ee5\u7ee7\u7eed"

    invoke-virtual {v0, p1, v1}, Landroid/app/KeyguardManager;->createConfirmDeviceCredentialIntent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "\u5f53\u524d\u8bbe\u5907\u4e0d\u652f\u6301\u9501\u5c4f\u9a8c\u8bc1\uff0c\u5df2\u653e\u884c"

    invoke-static {p0, p1}, Lqrfix/BiometricLockHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p2}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    const-class v0, Lqrfix/BiometricLockHelper;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    sput-object p2, Lqrfix/BiometricLockHelper;->sPendingSuccess:Ljava/lang/Runnable;

    sput-object p3, Lqrfix/BiometricLockHelper;->sPendingCancel:Ljava/lang/Runnable;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lqrfix/BiometricLockHelper;->sPendingAct:Ljava/lang/ref/WeakReference;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const v0, 0xb10f

    :try_start_2
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    :try_start_3
    const-class p1, Lqrfix/BiometricLockHelper;

    monitor-enter p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/4 v0, 0x0

    :try_start_4
    sput-object v0, Lqrfix/BiometricLockHelper;->sPendingSuccess:Ljava/lang/Runnable;

    sput-object v0, Lqrfix/BiometricLockHelper;->sPendingCancel:Ljava/lang/Runnable;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lqrfix/BiometricLockHelper;->sPendingAct:Ljava/lang/ref/WeakReference;

    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    const-string p1, "\u65e0\u6cd5\u542f\u52a8\u8eab\u4efd\u9a8c\u8bc1\uff0c\u5df2\u53d6\u6d88"

    invoke-static {p0, p1}, Lqrfix/BiometricLockHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p3}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_2
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw p0

    :cond_2
    :goto_0
    const-string p1, "\u672a\u8bbe\u7f6e\u9501\u5c4f\u5bc6\u7801\uff0c\u5df2\u8df3\u8fc7\u9a8c\u8bc1"

    invoke-static {p0, p1}, Lqrfix/BiometricLockHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p2}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    return-void

    :catchall_3
    invoke-static {p2}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method

.method public static handleActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .locals 3

    const p3, 0xb10f

    if-eq p1, p3, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-class p1, Lqrfix/BiometricLockHelper;

    monitor-enter p1

    :try_start_0
    sget-object p3, Lqrfix/BiometricLockHelper;->sPendingAct:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/Activity;

    const/4 v0, 0x1

    if-eqz p3, :cond_1

    if-eqz p0, :cond_1

    if-eq p3, p0, :cond_1

    monitor-exit p1

    return v0

    :cond_1
    sget-object p0, Lqrfix/BiometricLockHelper;->sPendingSuccess:Ljava/lang/Runnable;

    sget-object p3, Lqrfix/BiometricLockHelper;->sPendingCancel:Ljava/lang/Runnable;

    const/4 v1, 0x0

    sput-object v1, Lqrfix/BiometricLockHelper;->sPendingSuccess:Ljava/lang/Runnable;

    sput-object v1, Lqrfix/BiometricLockHelper;->sPendingCancel:Ljava/lang/Runnable;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lqrfix/BiometricLockHelper;->sPendingAct:Ljava/lang/ref/WeakReference;

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    invoke-static {p0}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    invoke-static {p3}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    :goto_0
    return v0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static requireAuthIfNeeded(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 4

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "\u8eab\u4efd\u9a8c\u8bc1"

    :cond_2
    :try_start_0
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v0

    if-eqz v0, :cond_5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_4

    :try_start_1
    new-instance v0, Lqrfix/BiometricLockHelper$MainExecutor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lqrfix/BiometricLockHelper$MainExecutor;-><init>(Lqrfix/BiometricLockHelper$1;)V

    new-instance v1, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v1, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_3

    const v2, 0x80ff

    invoke-virtual {v1, v2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    goto :goto_0

    :cond_3
    const-string v2, "\u4f7f\u7528\u9501\u5c4f\u5bc6\u7801"

    new-instance v3, Lqrfix/BiometricLockHelper$1;

    invoke-direct {v3, p0, p1, p2, p3}, Lqrfix/BiometricLockHelper$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    :goto_0
    invoke-virtual {v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v1

    new-instance v2, Landroid/os/CancellationSignal;

    invoke-direct {v2}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v3, Lqrfix/BiometricLockHelper$2;

    invoke-direct {v3, p2, p3, p0, p1}, Lqrfix/BiometricLockHelper$2;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    :cond_4
    :try_start_2
    invoke-static {p0, p1, p2, p3}, Lqrfix/BiometricLockHelper;->fallbackKeyguard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_5
    const-string p1, "\u672a\u8bbe\u7f6e\u9501\u5c4f\u5bc6\u7801\uff0c\u5df2\u8df3\u8fc7\u9a8c\u8bc1"

    invoke-static {p0, p1}, Lqrfix/BiometricLockHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p2}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    invoke-static {p2}, Lqrfix/BiometricLockHelper;->runSafe(Ljava/lang/Runnable;)V

    :cond_6
    :goto_1
    return-void
.end method

.method private static runSafe(Ljava/lang/Runnable;)V
    .locals 0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
