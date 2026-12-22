.class final Lqrfix/BatchScanActivity$BatchItem;
.super Ljava/lang/Object;
.source "BatchScanActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/BatchScanActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BatchItem"
.end annotation


# instance fields
.field final index:I

.field result:Lqrfix/EnhancedDecoder$DecodedResult;

.field final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(ILandroid/net/Uri;Lqrfix/EnhancedDecoder$DecodedResult;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lqrfix/BatchScanActivity$BatchItem;->index:I

    iput-object p2, p0, Lqrfix/BatchScanActivity$BatchItem;->uri:Landroid/net/Uri;

    iput-object p3, p0, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    return-void
.end method
