.class Lqrfix/ScanOverlayManager$9;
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

.field final synthetic val$lowLight:Landroid/widget/TextView;

.field final synthetic val$rootView:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$9;->val$rootView:Landroid/view/View;

    iput-object p2, p0, Lqrfix/ScanOverlayManager$9;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lqrfix/ScanOverlayManager$9;->val$lowLight:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanOverlayManager$9;->val$rootView:Landroid/view/View;

    iget-object v0, p0, Lqrfix/ScanOverlayManager$9;->val$ctx:Landroid/content/Context;

    invoke-static {p1, v0}, Lqrfix/ScanOverlayManager;->access$200(Landroid/view/View;Landroid/content/Context;)V

    iget-object p1, p0, Lqrfix/ScanOverlayManager$9;->val$lowLight:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
