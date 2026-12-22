.class Lqrfix/ScanResultEnhancer$2;
.super Ljava/lang/Object;
.source "ScanResultEnhancer.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanResultEnhancer;->enhance(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$otpHandler:Landroid/os/Handler;

.field final synthetic val$otpTick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$2;->val$otpHandler:Landroid/os/Handler;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$2;->val$otpTick:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$2;->val$otpHandler:Landroid/os/Handler;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$2;->val$otpTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$2;->val$otpHandler:Landroid/os/Handler;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$2;->val$otpTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$2;->val$otpHandler:Landroid/os/Handler;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$2;->val$otpTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
