.class public final Lqrfix/SmartAnalyzer$ContactInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ContactInfo"
.end annotation


# instance fields
.field public address:Ljava/lang/String;

.field public final emails:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public name:Ljava/lang/String;

.field public org:Ljava/lang/String;

.field public final phones:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public raw:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$ContactInfo;->name:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$ContactInfo;->org:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$ContactInfo;->address:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lqrfix/SmartAnalyzer$ContactInfo;->phones:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lqrfix/SmartAnalyzer$ContactInfo;->emails:Ljava/util/List;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$ContactInfo;->raw:Ljava/lang/String;

    return-void
.end method
