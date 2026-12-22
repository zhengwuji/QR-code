.class Lqrfix/HistoryProActivity$3;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    iput-object p1, p0, Lqrfix/HistoryProActivity$3;->this$0:Lqrfix/HistoryProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lqrfix/HistoryProActivity$3;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/CsvExporter;->exportJson(Landroid/content/Context;)V

    return-void
.end method
