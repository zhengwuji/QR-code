.class public final Lqrfix/HostBridge$HistoryItem;
.super Ljava/lang/Object;
.source "HostBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/HostBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HistoryItem"
.end annotation


# instance fields
.field public barcodeFormat:Ljava/lang/String;

.field public contentFormat:Ljava/lang/String;

.field public display:Ljava/lang/String;

.field public extra:Ljava/lang/String;

.field public id:J

.field public raw:Ljava/lang/String;

.field public final rawEntity:Ljava/lang/Object;

.field public timestamp:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqrfix/HostBridge$HistoryItem;->rawEntity:Ljava/lang/Object;

    iput-wide p2, p0, Lqrfix/HostBridge$HistoryItem;->id:J

    iput-wide p4, p0, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    if-nez p6, :cond_0

    const-string p6, "QR_CODE"

    :cond_0
    iput-object p6, p0, Lqrfix/HostBridge$HistoryItem;->barcodeFormat:Ljava/lang/String;

    if-nez p7, :cond_1

    const-string p7, "TEXT"

    :cond_1
    iput-object p7, p0, Lqrfix/HostBridge$HistoryItem;->contentFormat:Ljava/lang/String;

    const-string p1, ""

    if-nez p8, :cond_2

    move-object p8, p1

    :cond_2
    iput-object p8, p0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    if-nez p9, :cond_3

    move-object p9, p1

    :cond_3
    iput-object p9, p0, Lqrfix/HostBridge$HistoryItem;->display:Ljava/lang/String;

    if-nez p10, :cond_4

    move-object p10, p1

    :cond_4
    iput-object p10, p0, Lqrfix/HostBridge$HistoryItem;->extra:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public key()Ljava/lang/String;
    .locals 3

    iget-wide v0, p0, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    iget-object v2, p0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lqrfix/QrConfig;->itemKey(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
