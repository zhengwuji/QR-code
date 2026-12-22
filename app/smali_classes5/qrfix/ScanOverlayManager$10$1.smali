.class Lqrfix/ScanOverlayManager$10$1;
.super Ljava/lang/Object;
.source "ScanOverlayManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanOverlayManager$10;->onSensorChanged(Landroid/hardware/SensorEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/ScanOverlayManager$10;

.field final synthetic val$lux:F


# direct methods
.method constructor <init>(Lqrfix/ScanOverlayManager$10;F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iput p2, p0, Lqrfix/ScanOverlayManager$10$1;->val$lux:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lqrfix/QrConfig;->isLowLightHintEnabled(Landroid/content/Context;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_2

    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lqrfix/ScanOverlayManager$10$1;->val$lux:F

    const/high16 v2, 0x41700000    # 15.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_1

    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_1
    const/high16 v2, 0x41c80000    # 25.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lqrfix/ScanOverlayManager$10$1;->this$0:Lqrfix/ScanOverlayManager$10;

    iget-object v0, v0, Lqrfix/ScanOverlayManager$10;->val$capsule:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method
