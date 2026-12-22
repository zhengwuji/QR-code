.class Lqrfix/HistoryProActivity$21;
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$21;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$21;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/HistoryProActivity$21;->this$0:Lqrfix/HistoryProActivity;

    iget-object v0, p0, Lqrfix/HistoryProActivity$21;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lqrfix/QrConfig;->toggleFavorite(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lqrfix/HistoryProActivity$21;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lqrfix/HistoryProActivity$21;->val$key:Ljava/lang/String;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lqrfix/HistoryProActivity$21;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lqrfix/HistoryProActivity$21;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    iget-object p1, p0, Lqrfix/HistoryProActivity$21;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    return-void
.end method
