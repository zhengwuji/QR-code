.class Lqrfix/ScanOverlayManager$5;
.super Ljava/lang/Object;
.source "ScanOverlayManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanOverlayManager;->attachToScanFragment(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$idx:I

.field final synthetic val$progresses:[I

.field final synthetic val$seekBar:Landroid/widget/SeekBar;

.field final synthetic val$zBtns:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;[IILandroid/content/Context;[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$5;->val$seekBar:Landroid/widget/SeekBar;

    iput-object p2, p0, Lqrfix/ScanOverlayManager$5;->val$progresses:[I

    iput p3, p0, Lqrfix/ScanOverlayManager$5;->val$idx:I

    iput-object p4, p0, Lqrfix/ScanOverlayManager$5;->val$ctx:Landroid/content/Context;

    iput-object p5, p0, Lqrfix/ScanOverlayManager$5;->val$zBtns:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lqrfix/ScanOverlayManager$5;->val$seekBar:Landroid/widget/SeekBar;

    iget-object v0, p0, Lqrfix/ScanOverlayManager$5;->val$progresses:[I

    iget v1, p0, Lqrfix/ScanOverlayManager$5;->val$idx:I

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lqrfix/ScanOverlayManager$5;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lqrfix/ScanOverlayManager$5;->val$zBtns:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    iget v3, p0, Lqrfix/ScanOverlayManager$5;->val$idx:I

    if-ne v0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, p1

    :goto_1
    invoke-static {v1, v2, v3, p1}, Lqrfix/ScanOverlayManager;->access$000(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
