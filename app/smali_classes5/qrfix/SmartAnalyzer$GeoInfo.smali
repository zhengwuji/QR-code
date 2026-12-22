.class public final Lqrfix/SmartAnalyzer$GeoInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GeoInfo"
.end annotation


# instance fields
.field public final lat:Ljava/lang/String;

.field public final lng:Ljava/lang/String;

.field public final query:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqrfix/SmartAnalyzer$GeoInfo;->lat:Ljava/lang/String;

    iput-object p2, p0, Lqrfix/SmartAnalyzer$GeoInfo;->lng:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/SmartAnalyzer$GeoInfo;->query:Ljava/lang/String;

    return-void
.end method
