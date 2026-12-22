.class final Lqrfix/ScanOverlayManager$GuideFrameView;
.super Landroid/view/View;
.source "ScanOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lqrfix/ScanOverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GuideFrameView"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->stroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->fill:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->rect:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, -0xdd2f86

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {p1, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p1, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/4 v2, 0x0

    const v3, -0x55ff198a

    invoke-virtual {v0, p1, v2, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/4 p1, 0x0

    :try_start_0
    invoke-virtual {p0, v1, p1}, Lqrfix/ScanOverlayManager$GuideFrameView;->setLayerType(ILandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object p1, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->fill:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->fill:Landroid/graphics/Paint;

    const v0, 0x1a22d07a

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lqrfix/ScanOverlayManager$GuideFrameView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lqrfix/ScanOverlayManager$GuideFrameView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->rect:Landroid/graphics/RectF;

    int-to-float v3, v0

    invoke-virtual {p0}, Lqrfix/ScanOverlayManager$GuideFrameView;->getWidth()I

    move-result v4

    sub-int/2addr v4, v0

    int-to-float v4, v4

    invoke-virtual {p0}, Lqrfix/ScanOverlayManager$GuideFrameView;->getHeight()I

    move-result v5

    sub-int/2addr v5, v0

    int-to-float v0, v5

    invoke-virtual {v2, v3, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lqrfix/ScanOverlayManager$GuideFrameView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method
