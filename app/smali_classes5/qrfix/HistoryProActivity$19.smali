.class Lqrfix/HistoryProActivity$19;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->reloadData()V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v0}, Lqrfix/HostBridge;->loadAllHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v1}, Lqrfix/QrConfig;->loadFavorites(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v2}, Lqrfix/QrConfig;->loadNotes(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    new-instance v4, Lqrfix/HistoryProActivity$19$1;

    invoke-direct {v4, p0, v0, v1, v2}, Lqrfix/HistoryProActivity$19$1;-><init>(Lqrfix/HistoryProActivity$19;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    invoke-virtual {v3, v4}, Lqrfix/HistoryProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
