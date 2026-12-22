.class Lqrfix/HistoryProActivity$26;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;

.field final synthetic val$it:Lqrfix/HostBridge$HistoryItem;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Lqrfix/HostBridge$HistoryItem;)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$26;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$26;->val$it:Lqrfix/HostBridge$HistoryItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lqrfix/HistoryProActivity$26;->val$it:Lqrfix/HostBridge$HistoryItem;

    iget-object v0, v0, Lqrfix/HostBridge$HistoryItem;->rawEntity:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lqrfix/HistoryProActivity$26;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v0, p1}, Lqrfix/HostBridge;->deleteHistoryEntities(Landroid/content/Context;Ljava/util/List;)V

    iget-object p1, p0, Lqrfix/HistoryProActivity$26;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$1100(Lqrfix/HistoryProActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lqrfix/HistoryProActivity$26;->val$it:Lqrfix/HostBridge$HistoryItem;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lqrfix/HistoryProActivity$26;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    iget-object p1, p0, Lqrfix/HistoryProActivity$26;->this$0:Lqrfix/HistoryProActivity;

    const-string v0, "\u5df2\u5220\u9664"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
