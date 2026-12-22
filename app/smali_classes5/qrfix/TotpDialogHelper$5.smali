.class Lqrfix/TotpDialogHelper$5;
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

.field final synthetic val$bgColor:I

.field final synthetic val$idx:I

.field final synthetic val$listBox:Landroid/widget/LinearLayout;

.field final synthetic val$txtMain:I

.field final synthetic val$txtSub:I


# direct methods
.method constructor <init>(Landroid/app/Activity;ILandroid/widget/LinearLayout;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$5;->val$act:Landroid/app/Activity;

    iput p2, p0, Lqrfix/TotpDialogHelper$5;->val$idx:I

    iput-object p3, p0, Lqrfix/TotpDialogHelper$5;->val$listBox:Landroid/widget/LinearLayout;

    iput p4, p0, Lqrfix/TotpDialogHelper$5;->val$bgColor:I

    iput p5, p0, Lqrfix/TotpDialogHelper$5;->val$txtMain:I

    iput p6, p0, Lqrfix/TotpDialogHelper$5;->val$txtSub:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lqrfix/TotpDialogHelper$5;->val$act:Landroid/app/Activity;

    iget v0, p0, Lqrfix/TotpDialogHelper$5;->val$idx:I

    invoke-static {p1, v0}, Lqrfix/QrConfig;->removeLocal2faAt(Landroid/content/Context;I)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lqrfix/TotpDialogHelper$5;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u5220\u9664\u8be5 2FA \u6761\u76ee"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lqrfix/TotpDialogHelper$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lqrfix/TotpDialogHelper$5;->val$listBox:Landroid/widget/LinearLayout;

    iget v1, p0, Lqrfix/TotpDialogHelper$5;->val$bgColor:I

    iget v2, p0, Lqrfix/TotpDialogHelper$5;->val$txtMain:I

    iget v3, p0, Lqrfix/TotpDialogHelper$5;->val$txtSub:I

    invoke-static {p1, v0, v1, v2, v3}, Lqrfix/TotpDialogHelper;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V

    :cond_0
    return-void
.end method
