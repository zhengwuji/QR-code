.class Lqrfix/HistoryProActivity$14;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->confirmDedupe()V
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

.field final synthetic val$fRef:Ljava/util/Map;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Ljava/util/Map;)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$14;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$14;->val$fRef:Ljava/util/Map;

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

    invoke-virtual {p0, p1, p2}, Lqrfix/HistoryProActivity$14;->compare(Lqrfix/HostBridge$HistoryItem;Lqrfix/HostBridge$HistoryItem;)I

    move-result p1

    return p1
.end method

.method public compare(Lqrfix/HostBridge$HistoryItem;Lqrfix/HostBridge$HistoryItem;)I
    .locals 4

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lqrfix/HistoryProActivity$14;->val$fRef:Ljava/util/Map;

    invoke-virtual {p1}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lqrfix/HistoryProActivity$14;->val$fRef:Ljava/util/Map;

    invoke-virtual {p2}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    iget-wide v0, p2, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    iget-wide p1, p1, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method
