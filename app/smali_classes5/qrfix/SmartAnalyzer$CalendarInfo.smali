.class public final Lqrfix/SmartAnalyzer$CalendarInfo;
.super Ljava/lang/Object;
.source "SmartAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/SmartAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CalendarInfo"
.end annotation


# instance fields
.field public allDay:Z

.field public description:Ljava/lang/String;

.field public endMillis:J

.field public location:Ljava/lang/String;

.field public raw:Ljava/lang/String;

.field public startMillis:J

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->title:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->location:Ljava/lang/String;

    iput-object v0, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->description:Ljava/lang/String;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->startMillis:J

    iput-wide v1, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->endMillis:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->allDay:Z

    iput-object v0, p0, Lqrfix/SmartAnalyzer$CalendarInfo;->raw:Ljava/lang/String;

    return-void
.end method
