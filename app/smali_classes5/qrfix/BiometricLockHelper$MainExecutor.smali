.class final Lqrfix/BiometricLockHelper$MainExecutor;
.super Ljava/lang/Object;
.source "BiometricLockHelper.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/BiometricLockHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MainExecutor"
.end annotation


# instance fields
.field private final h:Landroid/os/Handler;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lqrfix/BiometricLockHelper$MainExecutor;->h:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lqrfix/BiometricLockHelper$1;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BiometricLockHelper$MainExecutor;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lqrfix/BiometricLockHelper$MainExecutor;->h:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
