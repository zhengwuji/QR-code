.class Lqrfix/QrStudioActivity$5;
.super Ljava/lang/Object;
.source "QrStudioActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    iput-object p1, p0, Lqrfix/QrStudioActivity$5;->this$0:Lqrfix/QrStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    iget-object p1, p0, Lqrfix/QrStudioActivity$5;->this$0:Lqrfix/QrStudioActivity;

    invoke-static {p1}, Lqrfix/QrStudioActivity;->access$100(Lqrfix/QrStudioActivity;)V

    return-void
.end method
