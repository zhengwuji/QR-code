.class Lqrfix/TotpDialogHelper$1;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$txtMain:I

.field final synthetic val$txtSub:I


# direct methods
.method constructor <init>([Landroid/app/AlertDialog;Landroid/os/Handler;Landroid/app/Activity;Landroid/widget/LinearLayout;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$1;->val$dlgRef:[Landroid/app/AlertDialog;

    iput-object p2, p0, Lqrfix/TotpDialogHelper$1;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lqrfix/TotpDialogHelper$1;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lqrfix/TotpDialogHelper$1;->val$listBox:Landroid/widget/LinearLayout;

    iput p5, p0, Lqrfix/TotpDialogHelper$1;->val$bgColor:I

    iput p6, p0, Lqrfix/TotpDialogHelper$1;->val$txtMain:I

    iput p7, p0, Lqrfix/TotpDialogHelper$1;->val$txtSub:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lqrfix/TotpDialogHelper$1;->val$dlgRef:[Landroid/app/AlertDialog;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqrfix/TotpDialogHelper$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lqrfix/TotpDialogHelper$1;->val$listBox:Landroid/widget/LinearLayout;

    iget v2, p0, Lqrfix/TotpDialogHelper$1;->val$bgColor:I

    iget v3, p0, Lqrfix/TotpDialogHelper$1;->val$txtMain:I

    iget v4, p0, Lqrfix/TotpDialogHelper$1;->val$txtSub:I

    invoke-static {v0, v1, v2, v3, v4}, Lqrfix/TotpDialogHelper;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V

    iget-object v0, p0, Lqrfix/TotpDialogHelper$1;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    :goto_0
    iget-object v0, p0, Lqrfix/TotpDialogHelper$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
