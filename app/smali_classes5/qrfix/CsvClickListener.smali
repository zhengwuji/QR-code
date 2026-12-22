.class public final Lqrfix/CsvClickListener;
.super Ljava/lang/Object;
.source "CsvClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\ud83d\udcbe \u5907\u4efd\u5168\u90e8\u5386\u53f2\u4e3a JSON\uff08\u542b\u6536\u85cf\u4e0e\u5907\u6ce8\uff09"

    const-string v1, "\ud83d\udce5 \u4ece JSON \u5907\u4efd\u5bfc\u5165\u6062\u590d"

    const-string v2, "\ud83d\udd0d \u9ad8\u7ea7\u5386\u53f2\u7ba1\u7406\uff08\u641c\u7d22 / \u7b5b\u9009 / \u6536\u85cf / \u5907\u6ce8\uff09"

    const-string v3, "\ud83d\udcca \u5bfc\u51fa\u5386\u53f2\u4e3a CSV\uff08Excel \u517c\u5bb9\uff09"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5386\u53f2\u8bb0\u5f55\u5de5\u5177\u7bb1"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lqrfix/CsvClickListener$1;

    invoke-direct {v2, p0, p1}, Lqrfix/CsvClickListener$1;-><init>(Lqrfix/CsvClickListener;Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method
