.class Lqrfix/WifiCardHelper$1$1;
.super Ljava/lang/Object;
.source "WifiCardHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/WifiCardHelper$1;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/WifiCardHelper$1;


# direct methods
.method constructor <init>(Lqrfix/WifiCardHelper$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    iget-object p1, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object p1, p1, Lqrfix/WifiCardHelper$1;->val$etSsid:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v0, v0, Lqrfix/WifiCardHelper$1;->val$etPass:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v1, v1, Lqrfix/WifiCardHelper$1;->val$etEnc:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v2, v2, Lqrfix/WifiCardHelper$1;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-object p1, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object p1, p1, Lqrfix/WifiCardHelper$1;->val$act:Landroid/app/Activity;

    const-string v0, "\u8bf7\u8f93\u5165 Wi-Fi \u540d\u79f0\uff08SSID\uff09"

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v5, "WPA"

    if-eqz v3, :cond_1

    move-object v1, v5

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v2, "\u6b22\u8fce\u8fde\u63a5 Wi-Fi"

    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    xor-int/lit8 v6, v3, 0x1

    invoke-static {v1, v6}, Lqrfix/WifiCardHelper;->access$000(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    if-nez v3, :cond_3

    const-string v3, "nopass"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move-object v5, v1

    :goto_0
    :try_start_0
    iget-object v1, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v1, v1, Lqrfix/WifiCardHelper$1;->val$swShow:Landroid/widget/Switch;

    invoke-virtual {v1}, Landroid/widget/Switch;->isChecked()Z

    move-result v1

    invoke-static {p1, v5, v0, v2, v1}, Lqrfix/WifiCardHelper;->renderPoster(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v0, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v0, v0, Lqrfix/WifiCardHelper$1;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    iget-object v0, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v0, v0, Lqrfix/WifiCardHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lqrfix/WifiCardHelper;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lqrfix/WifiCardHelper$1$1;->this$0:Lqrfix/WifiCardHelper$1;

    iget-object v0, v0, Lqrfix/WifiCardHelper$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6d77\u62a5\u751f\u6210\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
