.class Lqrfix/HistoryProActivity$25;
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$25;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$25;->val$it:Lqrfix/HostBridge$HistoryItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lqrfix/HistoryProActivity$25;->this$0:Lqrfix/HistoryProActivity;

    const-class v1, Lqrfix/QrStudioActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v0, p0, Lqrfix/HistoryProActivity$25;->val$it:Lqrfix/HostBridge$HistoryItem;

    iget-object v0, v0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    const-string v1, "qr_text"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lqrfix/HistoryProActivity$25;->this$0:Lqrfix/HistoryProActivity;

    invoke-virtual {v0, p1}, Lqrfix/HistoryProActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
