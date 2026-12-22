.class public final Lqrfix/ContinuousScanHelper;
.super Ljava/lang/Object;
.source "ContinuousScanHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isContinuousEnabled(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lqrfix/QrConfig;->isContinuous(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static savePayloadToHistory(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 7

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lqrfix/HostBridge;->getPayloadRaw(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lqrfix/HostBridge;->getPayloadFormatName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v1, v2}, Lqrfix/QrConfig;->recordSessionScan(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string v4, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move-object v3, v2

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lqrfix/HostBridge;->insertHistory(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_0

    :cond_2
    move-object v0, p0

    :goto_0
    invoke-static {}, Lqrfix/QrConfig;->getSessionCount()I

    move-result p0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x24

    if-le v1, v3, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_3
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lqrfix/ContinuousScanHelper$1;

    invoke-direct {v3, v0, p1, p0, v2}, Lqrfix/ContinuousScanHelper$1;-><init>(Landroid/content/Context;ZILjava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    return-void
.end method

.method public static setContinuousEnabled(Landroid/content/Context;Z)V
    .locals 0

    invoke-static {p0, p1}, Lqrfix/QrConfig;->setContinuous(Landroid/content/Context;Z)V

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V

    return-void
.end method

.method public static shouldProcessPayload(Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p1}, Lqrfix/HostBridge;->getPayloadRaw(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lqrfix/QrConfig;->shouldProcessContinuous(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static shouldProcessScan()Z
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, v0}, Lqrfix/QrConfig;->shouldProcessContinuous(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static shouldSkipHistorySave(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method
