.class Lqrfix/BatchScanActivity$8;
.super Ljava/lang/Object;
.source "BatchScanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/BatchScanActivity;->renderResults()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/BatchScanActivity;

.field final synthetic val$bi:Lqrfix/BatchScanActivity$BatchItem;


# direct methods
.method constructor <init>(Lqrfix/BatchScanActivity;Lqrfix/BatchScanActivity$BatchItem;)V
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

    iput-object p1, p0, Lqrfix/BatchScanActivity$8;->this$0:Lqrfix/BatchScanActivity;

    iput-object p2, p0, Lqrfix/BatchScanActivity$8;->val$bi:Lqrfix/BatchScanActivity$BatchItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/BatchScanActivity$8;->this$0:Lqrfix/BatchScanActivity;

    iget-object v0, p0, Lqrfix/BatchScanActivity$8;->val$bi:Lqrfix/BatchScanActivity$BatchItem;

    iget-object v0, v0, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v0, v0, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    iget-object v1, p0, Lqrfix/BatchScanActivity$8;->val$bi:Lqrfix/BatchScanActivity$BatchItem;

    iget-object v1, v1, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v1, v1, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lqrfix/HostBridge;->openRawInScanResult(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
