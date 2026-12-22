.class Lqrfix/HistoryProActivity$15$1;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity$15;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lqrfix/HistoryProActivity$15;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity$15;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/HistoryProActivity$15$1;->this$1:Lqrfix/HistoryProActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lqrfix/HistoryProActivity$15$1;->this$1:Lqrfix/HistoryProActivity$15;

    iget-object v0, v0, Lqrfix/HistoryProActivity$15;->this$0:Lqrfix/HistoryProActivity;

    iget-object v1, p0, Lqrfix/HistoryProActivity$15$1;->this$1:Lqrfix/HistoryProActivity$15;

    iget-object v1, v1, Lqrfix/HistoryProActivity$15;->val$toDelete:Ljava/util/List;

    invoke-static {v0, v1}, Lqrfix/HostBridge;->deleteHistoryEntities(Landroid/content/Context;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object v0, p0, Lqrfix/HistoryProActivity$15$1;->this$1:Lqrfix/HistoryProActivity$15;

    iget-object v0, v0, Lqrfix/HistoryProActivity$15;->this$0:Lqrfix/HistoryProActivity;

    new-instance v1, Lqrfix/HistoryProActivity$15$1$1;

    invoke-direct {v1, p0}, Lqrfix/HistoryProActivity$15$1$1;-><init>(Lqrfix/HistoryProActivity$15$1;)V

    invoke-virtual {v0, v1}, Lqrfix/HistoryProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
