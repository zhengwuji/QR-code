.class Lqrfix/BiometricLockHelper$2;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "BiometricLockHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/BiometricLockHelper;->requireAuthIfNeeded(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$onCancel:Ljava/lang/Runnable;

.field final synthetic val$onSuccess:Ljava/lang/Runnable;

.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lqrfix/BiometricLockHelper$2;->val$onSuccess:Ljava/lang/Runnable;

    iput-object p2, p0, Lqrfix/BiometricLockHelper$2;->val$onCancel:Ljava/lang/Runnable;

    iput-object p3, p0, Lqrfix/BiometricLockHelper$2;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lqrfix/BiometricLockHelper$2;->val$t:Ljava/lang/String;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 2

    const/4 p2, 0x5

    if-eq p1, p2, :cond_1

    const/16 p2, 0xa

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lqrfix/BiometricLockHelper$2;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lqrfix/BiometricLockHelper$2;->val$t:Ljava/lang/String;

    iget-object v0, p0, Lqrfix/BiometricLockHelper$2;->val$onSuccess:Ljava/lang/Runnable;

    iget-object v1, p0, Lqrfix/BiometricLockHelper$2;->val$onCancel:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0, v1}, Lqrfix/BiometricLockHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lqrfix/BiometricLockHelper$2;->val$onCancel:Ljava/lang/Runnable;

    invoke-static {p1}, Lqrfix/BiometricLockHelper;->access$200(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAuthenticationFailed()V
    .locals 0

    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 0

    iget-object p1, p0, Lqrfix/BiometricLockHelper$2;->val$onSuccess:Ljava/lang/Runnable;

    invoke-static {p1}, Lqrfix/BiometricLockHelper;->access$200(Ljava/lang/Runnable;)V

    return-void
.end method
