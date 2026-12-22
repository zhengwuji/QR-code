.class public final Lqrfix/SmartAnalyzer$UrlReport;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UrlReport"
.end annotation


# instance fields
.field public blacklisted:Z

.field public final cleanedUrl:Ljava/lang/String;

.field public host:Ljava/lang/String;

.field public final isAlipay:Z

.field public final isUrl:Z

.field public mainDomain:Ljava/lang/String;

.field public final originalUrl:Ljava/lang/String;

.field public phishingDetail:Ljava/lang/String;

.field public phishingRisk:Z

.field public final strippedCount:I

.field public final warnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/lang/String;Ljava/lang/String;IZ)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lqrfix/SmartAnalyzer$UrlReport;->warnings:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$UrlReport;->host:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$UrlReport;->mainDomain:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lqrfix/SmartAnalyzer$UrlReport;->blacklisted:Z

    iput-boolean v1, p0, Lqrfix/SmartAnalyzer$UrlReport;->phishingRisk:Z

    iput-object v0, p0, Lqrfix/SmartAnalyzer$UrlReport;->phishingDetail:Ljava/lang/String;

    iput-boolean p1, p0, Lqrfix/SmartAnalyzer$UrlReport;->isUrl:Z

    iput-object p2, p0, Lqrfix/SmartAnalyzer$UrlReport;->originalUrl:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/SmartAnalyzer$UrlReport;->cleanedUrl:Ljava/lang/String;

    iput p4, p0, Lqrfix/SmartAnalyzer$UrlReport;->strippedCount:I

    iput-boolean p5, p0, Lqrfix/SmartAnalyzer$UrlReport;->isAlipay:Z

    return-void
.end method
