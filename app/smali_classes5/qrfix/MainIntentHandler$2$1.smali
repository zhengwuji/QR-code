.class Lqrfix/MainIntentHandler$2$1;
.super Ljava/lang/Object;
.source "MainIntentHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/MainIntentHandler$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/MainIntentHandler$2;


# direct methods
.method constructor <init>(Lqrfix/MainIntentHandler$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/MainIntentHandler$2$1;->this$0:Lqrfix/MainIntentHandler$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lqrfix/MainIntentHandler$2$1;->this$0:Lqrfix/MainIntentHandler$2;

    iget-object v0, v0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lqrfix/MainIntentHandler$2$1;->this$0:Lqrfix/MainIntentHandler$2;

    iget-object v1, v1, Lqrfix/MainIntentHandler$2;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lqrfix/HostBridge;->launchScanAlbum(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
