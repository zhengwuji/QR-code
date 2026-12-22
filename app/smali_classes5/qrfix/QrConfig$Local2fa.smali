.class public final Lqrfix/QrConfig$Local2fa;
.super Ljava/lang/Object;
.source "QrConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/QrConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Local2fa"
.end annotation


# instance fields
.field public account:Ljava/lang/String;

.field public addedAt:J

.field public algorithm:Ljava/lang/String;

.field public digits:Ljava/lang/String;

.field public issuer:Ljava/lang/String;

.field public period:Ljava/lang/String;

.field public raw:Ljava/lang/String;

.field public secret:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->issuer:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->account:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->secret:Ljava/lang/String;

    const-string v1, "6"

    iput-object v1, p0, Lqrfix/QrConfig$Local2fa;->digits:Ljava/lang/String;

    const-string v1, "30"

    iput-object v1, p0, Lqrfix/QrConfig$Local2fa;->period:Ljava/lang/String;

    const-string v1, "SHA1"

    iput-object v1, p0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->raw:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lqrfix/QrConfig$Local2fa;->addedAt:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->issuer:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->account:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->secret:Ljava/lang/String;

    const-string v1, "6"

    iput-object v1, p0, Lqrfix/QrConfig$Local2fa;->digits:Ljava/lang/String;

    const-string v2, "30"

    iput-object v2, p0, Lqrfix/QrConfig$Local2fa;->period:Ljava/lang/String;

    const-string v3, "SHA1"

    iput-object v3, p0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/QrConfig$Local2fa;->raw:Ljava/lang/String;

    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lqrfix/QrConfig$Local2fa;->addedAt:J

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lqrfix/QrConfig$Local2fa;->issuer:Ljava/lang/String;

    if-nez p2, :cond_1

    move-object p2, v0

    :cond_1
    iput-object p2, p0, Lqrfix/QrConfig$Local2fa;->account:Ljava/lang/String;

    if-nez p3, :cond_2

    move-object p3, v0

    :cond_2
    iput-object p3, p0, Lqrfix/QrConfig$Local2fa;->secret:Ljava/lang/String;

    if-eqz p4, :cond_3

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    move-object p4, v1

    :cond_4
    iput-object p4, p0, Lqrfix/QrConfig$Local2fa;->digits:Ljava/lang/String;

    if-eqz p5, :cond_5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_5
    move-object p5, v2

    :cond_6
    iput-object p5, p0, Lqrfix/QrConfig$Local2fa;->period:Ljava/lang/String;

    if-eqz p6, :cond_7

    invoke-virtual {p6}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_7
    move-object p6, v3

    :cond_8
    iput-object p6, p0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    if-nez p7, :cond_9

    move-object p7, v0

    :cond_9
    iput-object p7, p0, Lqrfix/QrConfig$Local2fa;->raw:Ljava/lang/String;

    iput-wide p8, p0, Lqrfix/QrConfig$Local2fa;->addedAt:J

    return-void
.end method


# virtual methods
.method public displayName()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lqrfix/QrConfig$Local2fa;->issuer:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-object v2, p0, Lqrfix/QrConfig$Local2fa;->account:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    return-object v0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    return-object v1

    :cond_4
    const-string v0, "2FA \u6761\u76ee"

    return-object v0
.end method
