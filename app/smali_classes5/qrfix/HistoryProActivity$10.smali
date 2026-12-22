.class Lqrfix/HistoryProActivity$10;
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

.field final synthetic val$f:Ljava/lang/String;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Ljava/lang/String;)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$10;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$10;->val$f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/HistoryProActivity$10;->this$0:Lqrfix/HistoryProActivity;

    iget-object v0, p0, Lqrfix/HistoryProActivity$10;->val$f:Ljava/lang/String;

    invoke-static {p1, v0}, Lqrfix/HistoryProActivity;->access$602(Lqrfix/HistoryProActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lqrfix/HistoryProActivity$10;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$700(Lqrfix/HistoryProActivity;)V

    iget-object p1, p0, Lqrfix/HistoryProActivity$10;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    return-void
.end method
