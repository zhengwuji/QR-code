.class Lqrfix/HistoryProActivity$18;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->doImport(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$password:Ljava/lang/String;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$18;->val$content:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/HistoryProActivity$18;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    iget-object v1, p0, Lqrfix/HistoryProActivity$18;->val$content:Ljava/lang/String;

    iget-object v2, p0, Lqrfix/HistoryProActivity$18;->val$password:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lqrfix/CsvExporter;->importJsonFromText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    new-instance v2, Lqrfix/HistoryProActivity$18$1;

    invoke-direct {v2, p0, v0}, Lqrfix/HistoryProActivity$18$1;-><init>(Lqrfix/HistoryProActivity$18;I)V

    invoke-virtual {v1, v2}, Lqrfix/HistoryProActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    new-instance v2, Lqrfix/HistoryProActivity$18$2;

    invoke-direct {v2, p0, v0}, Lqrfix/HistoryProActivity$18$2;-><init>(Lqrfix/HistoryProActivity$18;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lqrfix/HistoryProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
