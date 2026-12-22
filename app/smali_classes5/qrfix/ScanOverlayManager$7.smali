.class Lqrfix/ScanOverlayManager$7;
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
.field final synthetic val$progresses:[I

.field final synthetic val$seekBar:Landroid/widget/SeekBar;

.field final synthetic val$zBtns:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$7;->val$seekBar:Landroid/widget/SeekBar;

    iput-object p2, p0, Lqrfix/ScanOverlayManager$7;->val$zBtns:[Landroid/widget/TextView;

    iput-object p3, p0, Lqrfix/ScanOverlayManager$7;->val$progresses:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    :try_start_0
    iget-object p1, p0, Lqrfix/ScanOverlayManager$7;->val$seekBar:Landroid/widget/SeekBar;

    iget-object v0, p0, Lqrfix/ScanOverlayManager$7;->val$zBtns:[Landroid/widget/TextView;

    iget-object v1, p0, Lqrfix/ScanOverlayManager$7;->val$progresses:[I

    invoke-static {p1, v0, v1}, Lqrfix/ScanOverlayManager;->access$100(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
