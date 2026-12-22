.class Lqrfix/TotpDialogHelper$2;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/TotpDialogHelper;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bgColor:I

.field final synthetic val$dlgRef:[Landroid/app/AlertDialog;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$listBox:Landroid/widget/LinearLayout;

.field final synthetic val$tick:[Ljava/lang/Runnable;

.field final synthetic val$txtMain:I

.field final synthetic val$txtSub:I


# direct methods
.method constructor <init>([Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/LinearLayout;IIILandroid/os/Handler;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$2;->val$dlgRef:[Landroid/app/AlertDialog;

    iput-object p2, p0, Lqrfix/TotpDialogHelper$2;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lqrfix/TotpDialogHelper$2;->val$listBox:Landroid/widget/LinearLayout;

    iput p4, p0, Lqrfix/TotpDialogHelper$2;->val$bgColor:I

    iput p5, p0, Lqrfix/TotpDialogHelper$2;->val$txtMain:I

    iput p6, p0, Lqrfix/TotpDialogHelper$2;->val$txtSub:I

    iput-object p7, p0, Lqrfix/TotpDialogHelper$2;->val$handler:Landroid/os/Handler;

    iput-object p8, p0, Lqrfix/TotpDialogHelper$2;->val$tick:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 5

    iget-object p1, p0, Lqrfix/TotpDialogHelper$2;->val$dlgRef:[Landroid/app/AlertDialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v1, -0x3

    :try_start_0
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v1, Lqrfix/TotpDialogHelper$2$1;

    invoke-direct {v1, p0}, Lqrfix/TotpDialogHelper$2$1;-><init>(Lqrfix/TotpDialogHelper$2;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object p1, p0, Lqrfix/TotpDialogHelper$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lqrfix/TotpDialogHelper$2;->val$listBox:Landroid/widget/LinearLayout;

    iget v2, p0, Lqrfix/TotpDialogHelper$2;->val$bgColor:I

    iget v3, p0, Lqrfix/TotpDialogHelper$2;->val$txtMain:I

    iget v4, p0, Lqrfix/TotpDialogHelper$2;->val$txtSub:I

    invoke-static {p1, v1, v2, v3, v4}, Lqrfix/TotpDialogHelper;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V

    iget-object p1, p0, Lqrfix/TotpDialogHelper$2;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lqrfix/TotpDialogHelper$2;->val$tick:[Ljava/lang/Runnable;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lqrfix/TotpDialogHelper$2;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lqrfix/TotpDialogHelper$2;->val$tick:[Ljava/lang/Runnable;

    aget-object v0, v1, v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
