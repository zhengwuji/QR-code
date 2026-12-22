.class Lqrfix/HistoryProActivity$15;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->confirmDedupe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;

.field final synthetic val$toDelete:Ljava/util/List;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Ljava/util/List;)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$15;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$15;->val$toDelete:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lqrfix/HistoryProActivity$15$1;

    invoke-direct {p2, p0}, Lqrfix/HistoryProActivity$15$1;-><init>(Lqrfix/HistoryProActivity$15;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
