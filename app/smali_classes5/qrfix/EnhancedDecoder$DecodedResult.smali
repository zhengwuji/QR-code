.class public final Lqrfix/EnhancedDecoder$DecodedResult;
.super Ljava/lang/Object;
.source "EnhancedDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/EnhancedDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DecodedResult"
.end annotation


# instance fields
.field public final format:Ljava/lang/String;

.field public final method:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    if-nez p2, :cond_0

    const-string p2, "QR_CODE"

    :cond_0
    iput-object p2, p0, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/EnhancedDecoder$DecodedResult;->method:Ljava/lang/String;

    return-void
.end method
