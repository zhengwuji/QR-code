.class Lqrfix/BatchGenHelper$1$1;
.super Ljava/lang/Object;
.source "BatchGenHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/BatchGenHelper$1;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/BatchGenHelper$1;


# direct methods
.method constructor <init>(Lqrfix/BatchGenHelper$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/BatchGenHelper$1$1;->this$0:Lqrfix/BatchGenHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/BatchGenHelper$1$1;->this$0:Lqrfix/BatchGenHelper$1;

    iget-object p1, p1, Lqrfix/BatchGenHelper$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqrfix/BatchGenHelper$1$1;->this$0:Lqrfix/BatchGenHelper$1;

    iget-object v0, v0, Lqrfix/BatchGenHelper$1;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    iget-object v0, p0, Lqrfix/BatchGenHelper$1$1;->this$0:Lqrfix/BatchGenHelper$1;

    iget-object v0, v0, Lqrfix/BatchGenHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lqrfix/BatchGenHelper;->startExport(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lqrfix/BatchGenHelper$1$1;->this$0:Lqrfix/BatchGenHelper$1;

    iget-object p1, p1, Lqrfix/BatchGenHelper$1;->val$act:Landroid/app/Activity;

    const-string v0, "\u8bf7\u8f93\u5165\u81f3\u5c11\u4e00\u6761\u5185\u5bb9"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
