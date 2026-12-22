.class Lqrfix/HistoryProActivity$20;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lqrfix/HostBridge$HistoryItem;",
        ">;"
    }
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$20;->this$0:Lqrfix/HistoryProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    check-cast p1, Lqrfix/HostBridge$HistoryItem;

    check-cast p2, Lqrfix/HostBridge$HistoryItem;

    invoke-virtual {p0, p1, p2}, Lqrfix/HistoryProActivity$20;->compare(Lqrfix/HostBridge$HistoryItem;Lqrfix/HostBridge$HistoryItem;)I

    move-result p1

    return p1
.end method

.method public compare(Lqrfix/HostBridge$HistoryItem;Lqrfix/HostBridge$HistoryItem;)I
    .locals 6

    iget-object v0, p0, Lqrfix/HistoryProActivity$20;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v0}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, p0, Lqrfix/HistoryProActivity$20;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v3}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v3, p0, Lqrfix/HistoryProActivity$20;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v3}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p0, Lqrfix/HistoryProActivity$20;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v4}, Lqrfix/HistoryProActivity;->access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {p2}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v2

    :cond_1
    if-eq v0, v1, :cond_3

    if-eqz v0, :cond_2

    const/4 p1, -0x1

    return p1

    :cond_2
    return v2

    :cond_3
    iget-wide v0, p2, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    iget-wide p1, p1, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method
