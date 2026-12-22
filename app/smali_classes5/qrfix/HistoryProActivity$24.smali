.class Lqrfix/HistoryProActivity$24;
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$24;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$24;->val$it:Lqrfix/HostBridge$HistoryItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/HistoryProActivity$24;->this$0:Lqrfix/HistoryProActivity;

    iget-object v0, p0, Lqrfix/HistoryProActivity$24;->val$it:Lqrfix/HostBridge$HistoryItem;

    iget-object v0, v0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    const-string v1, "\u5386\u53f2\u5185\u5bb9"

    invoke-static {p1, v1, v0}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lqrfix/HistoryProActivity$24;->this$0:Lqrfix/HistoryProActivity;

    const-string v0, "\u5df2\u590d\u5236"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
