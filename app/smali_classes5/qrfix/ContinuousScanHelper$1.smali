.class Lqrfix/ContinuousScanHelper$1;
.super Ljava/lang/Object;
.source "ContinuousScanHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ContinuousScanHelper;->savePayloadToHistory(Landroid/content/Context;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$cnt:I

.field final synthetic val$incog:Z

.field final synthetic val$preview:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ZILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ContinuousScanHelper$1;->val$appCtx:Landroid/content/Context;

    iput-boolean p2, p0, Lqrfix/ContinuousScanHelper$1;->val$incog:Z

    iput p3, p0, Lqrfix/ContinuousScanHelper$1;->val$cnt:I

    iput-object p4, p0, Lqrfix/ContinuousScanHelper$1;->val$preview:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V

    iget-object v0, p0, Lqrfix/ContinuousScanHelper$1;->val$appCtx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lqrfix/ContinuousScanHelper$1;->val$incog:Z

    if-eqz v2, :cond_0

    const-string v2, "[\u65e0\u75d5 #"

    goto :goto_0

    :cond_0
    const-string v2, "[\u5df2\u8fde\u626b #"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lqrfix/ContinuousScanHelper$1;->val$cnt:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lqrfix/ContinuousScanHelper$1;->val$preview:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
