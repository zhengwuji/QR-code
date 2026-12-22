.class public final Lqrfix/SmartAnalyzer$ExpressInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExpressInfo"
.end annotation


# instance fields
.field public final carrier:Ljava/lang/String;

.field public final note:Ljava/lang/String;

.field public final trackingNumber:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqrfix/SmartAnalyzer$ExpressInfo;->carrier:Ljava/lang/String;

    const-string p1, ""

    if-nez p2, :cond_0

    move-object p2, p1

    :cond_0
    iput-object p2, p0, Lqrfix/SmartAnalyzer$ExpressInfo;->trackingNumber:Ljava/lang/String;

    if-nez p3, :cond_1

    move-object p3, p1

    :cond_1
    iput-object p3, p0, Lqrfix/SmartAnalyzer$ExpressInfo;->note:Ljava/lang/String;

    return-void
.end method
