.class Lqrfix/MainIntentHandler$2;
.super Ljava/lang/Object;
.source "MainIntentHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/MainIntentHandler;->tryQuickDecodeImage(Landroid/app/Activity;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/MainIntentHandler$2;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    :try_start_0
    iget-object v0, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lqrfix/MainIntentHandler$2;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lqrfix/EnhancedDecoder;->decodeUri(Landroid/content/Context;Landroid/net/Uri;)Lqrfix/EnhancedDecoder$DecodedResult;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_3

    iget-object v1, v0, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, v0, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, "QR_CODE"

    :goto_1
    move-object v3, v1

    :try_start_1
    iget-object v2, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    iget-object v4, v0, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    iget-object v5, v0, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    const-string v6, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static/range {v2 .. v8}, Lqrfix/HostBridge;->insertHistory(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    iget-object v1, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    new-instance v2, Lqrfix/MainIntentHandler$2$3;

    invoke-direct {v2, p0, v0, v3}, Lqrfix/MainIntentHandler$2$3;-><init>(Lqrfix/MainIntentHandler$2;Lqrfix/EnhancedDecoder$DecodedResult;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    :goto_2
    iget-object v0, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    new-instance v1, Lqrfix/MainIntentHandler$2$2;

    invoke-direct {v1, p0}, Lqrfix/MainIntentHandler$2$2;-><init>(Lqrfix/MainIntentHandler$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_1
    iget-object v0, p0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    new-instance v1, Lqrfix/MainIntentHandler$2$1;

    invoke-direct {v1, p0}, Lqrfix/MainIntentHandler$2$1;-><init>(Lqrfix/MainIntentHandler$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
