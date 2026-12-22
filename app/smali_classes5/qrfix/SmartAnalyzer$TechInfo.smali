.class public final Lqrfix/SmartAnalyzer$TechInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TechInfo"
.end annotation


# instance fields
.field public base64Decoded:Ljava/lang/String;

.field public isBase64:Z

.field public isJson:Z

.field public isUrlEncoded:Z

.field public jsonPretty:Ljava/lang/String;

.field public urlDecoded:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isJson:Z

    const-string v1, ""

    iput-object v1, p0, Lqrfix/SmartAnalyzer$TechInfo;->jsonPretty:Ljava/lang/String;

    iput-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    iput-object v1, p0, Lqrfix/SmartAnalyzer$TechInfo;->base64Decoded:Ljava/lang/String;

    iput-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isUrlEncoded:Z

    iput-object v1, p0, Lqrfix/SmartAnalyzer$TechInfo;->urlDecoded:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public hasAny()Z
    .locals 1

    iget-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isJson:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lqrfix/SmartAnalyzer$TechInfo;->isUrlEncoded:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
