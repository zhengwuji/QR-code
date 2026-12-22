.class Lqrfix/QrStudioActivity$10;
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

    iput-object p1, p0, Lqrfix/QrStudioActivity$10;->this$0:Lqrfix/QrStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/QrStudioActivity$10;->this$0:Lqrfix/QrStudioActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lqrfix/QrStudioActivity;->access$402(Lqrfix/QrStudioActivity;I)I

    iget-object p1, p0, Lqrfix/QrStudioActivity$10;->this$0:Lqrfix/QrStudioActivity;

    invoke-static {p1}, Lqrfix/QrStudioActivity;->access$100(Lqrfix/QrStudioActivity;)V

    return-void
.end method
