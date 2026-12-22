.class Lqrfix/BiometricLockHelper$1;
.super Ljava/lang/Object;
.source "BiometricLockHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/BiometricLockHelper$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/BiometricLockHelper$1;->val$t:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/BiometricLockHelper$1;->val$onSuccess:Ljava/lang/Runnable;

    iput-object p4, p0, Lqrfix/BiometricLockHelper$1;->val$onCancel:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lqrfix/BiometricLockHelper$1;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lqrfix/BiometricLockHelper$1;->val$t:Ljava/lang/String;

    iget-object v0, p0, Lqrfix/BiometricLockHelper$1;->val$onSuccess:Ljava/lang/Runnable;

    iget-object v1, p0, Lqrfix/BiometricLockHelper$1;->val$onCancel:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0, v1}, Lqrfix/BiometricLockHelper;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
