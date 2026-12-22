.class Lqrfix/HistoryProActivity$22;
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

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$note:Ljava/lang/String;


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

    iput-object p1, p0, Lqrfix/HistoryProActivity$22;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$22;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/HistoryProActivity$22;->val$note:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/HistoryProActivity$22;->this$0:Lqrfix/HistoryProActivity;

    iget-object v0, p0, Lqrfix/HistoryProActivity$22;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lqrfix/HistoryProActivity$22;->val$note:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lqrfix/HistoryProActivity;->access$1400(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
