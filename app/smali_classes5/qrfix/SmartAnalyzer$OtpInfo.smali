.class public final Lqrfix/SmartAnalyzer$OtpInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OtpInfo"
.end annotation


# instance fields
.field public account:Ljava/lang/String;

.field public algorithm:Ljava/lang/String;

.field public digits:Ljava/lang/String;

.field public issuer:Ljava/lang/String;

.field public period:Ljava/lang/String;

.field public secret:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "TOTP"

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->type:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->issuer:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->account:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->secret:Ljava/lang/String;

    const-string v0, "6"

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->digits:Ljava/lang/String;

    const-string v0, "30"

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->period:Ljava/lang/String;

    const-string v0, "SHA1"

    iput-object v0, p0, Lqrfix/SmartAnalyzer$OtpInfo;->algorithm:Ljava/lang/String;

    return-void
.end method
