.class Lqrfix/BatchScanActivity$6;
.super Ljava/lang/Object;
.source "BatchScanActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/BatchScanActivity;->processUris(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/BatchScanActivity;

.field final synthetic val$arr:[Lqrfix/BatchScanActivity$BatchItem;

.field final synthetic val$doneCount:[I

.field final synthetic val$idx:I

.field final synthetic val$okCount:[I

.field final synthetic val$total:I

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lqrfix/BatchScanActivity;Landroid/net/Uri;[Lqrfix/BatchScanActivity$BatchItem;I[I[II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    iput-object p1, p0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    iput-object p2, p0, Lqrfix/BatchScanActivity$6;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lqrfix/BatchScanActivity$6;->val$arr:[Lqrfix/BatchScanActivity$BatchItem;

    iput p4, p0, Lqrfix/BatchScanActivity$6;->val$idx:I

    iput-object p5, p0, Lqrfix/BatchScanActivity$6;->val$doneCount:[I

    iput-object p6, p0, Lqrfix/BatchScanActivity$6;->val$okCount:[I

    iput p7, p0, Lqrfix/BatchScanActivity$6;->val$total:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    iget-object v1, p0, Lqrfix/BatchScanActivity$6;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lqrfix/EnhancedDecoder;->decodeUri(Landroid/content/Context;Landroid/net/Uri;)Lqrfix/EnhancedDecoder$DecodedResult;

    move-result-object v0

    iget-object v1, p0, Lqrfix/BatchScanActivity$6;->val$arr:[Lqrfix/BatchScanActivity$BatchItem;

    iget v2, p0, Lqrfix/BatchScanActivity$6;->val$idx:I

    new-instance v3, Lqrfix/BatchScanActivity$BatchItem;

    iget v4, p0, Lqrfix/BatchScanActivity$6;->val$idx:I

    add-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lqrfix/BatchScanActivity$6;->val$uri:Landroid/net/Uri;

    invoke-direct {v3, v4, v5, v0}, Lqrfix/BatchScanActivity$BatchItem;-><init>(ILandroid/net/Uri;Lqrfix/EnhancedDecoder$DecodedResult;)V

    aput-object v3, v1, v2

    iget-object v1, p0, Lqrfix/BatchScanActivity$6;->val$doneCount:[I

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lqrfix/BatchScanActivity$6;->val$doneCount:[I

    const/4 v3, 0x0

    aget v4, v2, v3

    add-int/lit8 v4, v4, 0x1

    aput v4, v2, v3

    if-eqz v0, :cond_0

    iget-object v0, p0, Lqrfix/BatchScanActivity$6;->val$okCount:[I

    aget v4, v0, v3

    add-int/lit8 v4, v4, 0x1

    aput v4, v0, v3

    :cond_0
    aget v0, v2, v3

    iget-object v2, p0, Lqrfix/BatchScanActivity$6;->val$okCount:[I

    aget v2, v2, v3

    iget-object v3, p0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    new-instance v4, Lqrfix/BatchScanActivity$6$1;

    invoke-direct {v4, p0, v0, v2}, Lqrfix/BatchScanActivity$6$1;-><init>(Lqrfix/BatchScanActivity$6;II)V

    invoke-virtual {v3, v4}, Lqrfix/BatchScanActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
