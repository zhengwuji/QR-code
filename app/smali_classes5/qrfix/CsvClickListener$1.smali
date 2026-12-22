.class Lqrfix/CsvClickListener$1;
.super Ljava/lang/Object;
.source "CsvClickListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/CsvClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/CsvClickListener;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lqrfix/CsvClickListener;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/CsvClickListener$1;->this$0:Lqrfix/CsvClickListener;

    iput-object p2, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    if-nez p2, :cond_0

    iget-object p1, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    const-class v1, Lqrfix/HistoryProActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    iget-object p1, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lqrfix/CsvExporter;->export(Landroid/content/Context;)V

    return-void

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    iget-object p1, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lqrfix/CsvExporter;->exportJson(Landroid/content/Context;)V

    return-void

    :cond_2
    const/4 v0, 0x3

    if-ne p2, v0, :cond_3

    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    const-class v1, Lqrfix/HistoryProActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "auto_import"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p1, p0, Lqrfix/CsvClickListener$1;->val$ctx:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_3
    return-void
.end method
