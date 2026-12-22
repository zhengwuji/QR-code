.class Lqrfix/HistoryProActivity$19$1;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lqrfix/HistoryProActivity$19;

.field final synthetic val$f:Ljava/util/Map;

.field final synthetic val$loaded:Ljava/util/List;

.field final synthetic val$n:Ljava/util/Map;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity$19;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$19$1;->this$1:Lqrfix/HistoryProActivity$19;

    iput-object p2, p0, Lqrfix/HistoryProActivity$19$1;->val$loaded:Ljava/util/List;

    iput-object p3, p0, Lqrfix/HistoryProActivity$19$1;->val$f:Ljava/util/Map;

    iput-object p4, p0, Lqrfix/HistoryProActivity$19$1;->val$n:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lqrfix/HistoryProActivity$19$1;->this$1:Lqrfix/HistoryProActivity$19;

    iget-object v0, v0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    iget-object v1, p0, Lqrfix/HistoryProActivity$19$1;->val$loaded:Ljava/util/List;

    invoke-static {v0, v1}, Lqrfix/HistoryProActivity;->access$1102(Lqrfix/HistoryProActivity;Ljava/util/List;)Ljava/util/List;

    iget-object v0, p0, Lqrfix/HistoryProActivity$19$1;->this$1:Lqrfix/HistoryProActivity$19;

    iget-object v0, v0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    iget-object v1, p0, Lqrfix/HistoryProActivity$19$1;->val$f:Ljava/util/Map;

    invoke-static {v0, v1}, Lqrfix/HistoryProActivity;->access$1202(Lqrfix/HistoryProActivity;Ljava/util/Map;)Ljava/util/Map;

    iget-object v0, p0, Lqrfix/HistoryProActivity$19$1;->this$1:Lqrfix/HistoryProActivity$19;

    iget-object v0, v0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    iget-object v1, p0, Lqrfix/HistoryProActivity$19$1;->val$n:Ljava/util/Map;

    invoke-static {v0, v1}, Lqrfix/HistoryProActivity;->access$1302(Lqrfix/HistoryProActivity;Ljava/util/Map;)Ljava/util/Map;

    iget-object v0, p0, Lqrfix/HistoryProActivity$19$1;->this$1:Lqrfix/HistoryProActivity$19;

    iget-object v0, v0, Lqrfix/HistoryProActivity$19;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {v0}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    return-void
.end method
