.class public final Lqrfix/QrConfig$SessionScan;
.super Ljava/lang/Object;
.source "QrConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/QrConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SessionScan"
.end annotation


# instance fields
.field public final format:Ljava/lang/String;

.field public final raw:Ljava/lang/String;

.field public final time:J


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lqrfix/QrConfig$SessionScan;->time:J

    if-nez p3, :cond_0

    const-string p3, "QR_CODE"

    :cond_0
    iput-object p3, p0, Lqrfix/QrConfig$SessionScan;->format:Ljava/lang/String;

    if-nez p4, :cond_1

    const-string p4, ""

    :cond_1
    iput-object p4, p0, Lqrfix/QrConfig$SessionScan;->raw:Ljava/lang/String;

    return-void
.end method
