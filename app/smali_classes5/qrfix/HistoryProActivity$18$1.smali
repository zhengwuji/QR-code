.class Lqrfix/HistoryProActivity$18$1;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lqrfix/HistoryProActivity$18;

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity$18;I)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$18$1;->this$1:Lqrfix/HistoryProActivity$18;

    iput p2, p0, Lqrfix/HistoryProActivity$18$1;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lqrfix/HistoryProActivity$18$1;->this$1:Lqrfix/HistoryProActivity$18;

    iget-object v0, v0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6210\u529f\u5bfc\u5165 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lqrfix/HistoryProActivity$18$1;->val$n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u6761\u65b0\u8bb0\u5f55\uff08\u6536\u85cf\u4e0e\u5907\u6ce8\u5df2\u5408\u5e76\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lqrfix/HistoryProActivity$18$1;->this$1:Lqrfix/HistoryProActivity$18;

    iget-object v0, v0, Lqrfix/HistoryProActivity$18;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v0}, Lqrfix/HistoryProActivity;->access$900(Lqrfix/HistoryProActivity;)V

    return-void
.end method
