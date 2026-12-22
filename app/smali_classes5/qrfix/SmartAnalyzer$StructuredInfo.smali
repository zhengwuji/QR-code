.class public final Lqrfix/SmartAnalyzer$StructuredInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StructuredInfo"
.end annotation


# instance fields
.field public body:Ljava/lang/String;

.field public email:Ljava/lang/String;

.field public kind:Ljava/lang/String;

.field public number:Ljava/lang/String;

.field public raw:Ljava/lang/String;

.field public subject:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->kind:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->number:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->email:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->subject:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$StructuredInfo;->raw:Ljava/lang/String;

    return-void
.end method
