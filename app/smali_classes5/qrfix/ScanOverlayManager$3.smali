.class Lqrfix/ScanOverlayManager$3;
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


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$3;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/ScanOverlayManager$3;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result p1

    xor-int/lit8 v0, p1, 0x1

    iget-object v1, p0, Lqrfix/ScanOverlayManager$3;->val$ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Lqrfix/QrConfig;->setIncognito(Landroid/content/Context;Z)V

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V

    iget-object v0, p0, Lqrfix/ScanOverlayManager$3;->val$ctx:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p1, "\u65e0\u75d5\u626b\u7801\u5df2\u5f00\u542f\uff08\u4e0d\u4fdd\u5b58\u5386\u53f2\u8bb0\u5f55\uff09"

    goto :goto_0

    :cond_0
    const-string p1, "\u65e0\u75d5\u626b\u7801\u5df2\u5173\u95ed"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
