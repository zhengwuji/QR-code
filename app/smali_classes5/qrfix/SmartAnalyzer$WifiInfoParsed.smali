.class public final Lqrfix/SmartAnalyzer$WifiInfoParsed;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WifiInfoParsed"
.end annotation


# instance fields
.field public hidden:Z

.field public password:Ljava/lang/String;

.field public ssid:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$WifiInfoParsed;->ssid:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$WifiInfoParsed;->password:Ljava/lang/String;

    const-string v0, "WPA"

    iput-object v0, p0, Lqrfix/SmartAnalyzer$WifiInfoParsed;->type:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lqrfix/SmartAnalyzer$WifiInfoParsed;->hidden:Z

    return-void
.end method
