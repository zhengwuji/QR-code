.class Lqrfix/QrStudioActivity$14;
.super Ljava/lang/Object;
.source "QrStudioActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/QrStudioActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/QrStudioActivity;


# direct methods
.method constructor <init>(Lqrfix/QrStudioActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/QrStudioActivity$14;->this$0:Lqrfix/QrStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x0

    :try_start_0
    const-string v0, "QRScanner_Guest"

    const-string v1, "WPA"

    const-string v2, "12345678"

    const-string v3, "\u6b22\u8fce\u8fde\u63a5 Wi-Fi"

    invoke-static {v0, v1, v2, v3, p1}, Lqrfix/WifiCardHelper;->renderPoster(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lqrfix/QrStudioActivity$14;->this$0:Lqrfix/QrStudioActivity;

    invoke-static {v1, v0}, Lqrfix/WifiCardHelper;->showPreviewDialog(Landroid/app/Activity;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lqrfix/QrStudioActivity$14;->this$0:Lqrfix/QrStudioActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u751f\u6210\u793a\u4f8b\u5931\u8d25: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
