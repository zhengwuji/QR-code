.class Lqrfix/TotpDialogHelper$4;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/TotpDialogHelper;->renderRows(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$digits:I

.field final synthetic val$e:Lqrfix/QrConfig$Local2fa;

.field final synthetic val$period:J


# direct methods
.method constructor <init>(Lqrfix/QrConfig$Local2fa;IJLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$4;->val$e:Lqrfix/QrConfig$Local2fa;

    iput p2, p0, Lqrfix/TotpDialogHelper$4;->val$digits:I

    iput-wide p3, p0, Lqrfix/TotpDialogHelper$4;->val$period:J

    iput-object p5, p0, Lqrfix/TotpDialogHelper$4;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lqrfix/TotpDialogHelper$4;->val$e:Lqrfix/QrConfig$Local2fa;

    iget-object p1, p1, Lqrfix/QrConfig$Local2fa;->secret:Ljava/lang/String;

    iget-object v0, p0, Lqrfix/TotpDialogHelper$4;->val$e:Lqrfix/QrConfig$Local2fa;

    iget-object v0, v0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    iget v1, p0, Lqrfix/TotpDialogHelper$4;->val$digits:I

    iget-wide v2, p0, Lqrfix/TotpDialogHelper$4;->val$period:J

    invoke-static {p1, v0, v1, v2, v3}, Lqrfix/TotpHelper;->currentCode(Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lqrfix/TotpDialogHelper$4;->val$act:Landroid/app/Activity;

    const-string v0, "\u5bc6\u94a5\u65e0\u6548\uff0c\u65e0\u6cd5\u8ba1\u7b97\u52a8\u6001\u7801"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object v0, p0, Lqrfix/TotpDialogHelper$4;->val$act:Landroid/app/Activity;

    const-string v2, "2FA\u52a8\u6001\u7801"

    invoke-static {v0, v2, p1}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lqrfix/TotpDialogHelper$4;->val$act:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u590d\u5236\u52a8\u6001\u7801 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lqrfix/TotpHelper;->formatCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
