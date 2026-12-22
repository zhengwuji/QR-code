.class Lqrfix/HistoryProActivity$9;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/HistoryProActivity$9;->this$0:Lqrfix/HistoryProActivity;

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

    iget-object p2, p0, Lqrfix/HistoryProActivity$9;->this$0:Lqrfix/HistoryProActivity;

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p2, p1}, Lqrfix/HistoryProActivity;->access$402(Lqrfix/HistoryProActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lqrfix/HistoryProActivity$9;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    return-void
.end method
