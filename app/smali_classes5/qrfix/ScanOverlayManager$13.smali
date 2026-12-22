.class Lqrfix/ScanOverlayManager$13;
.super Ljava/lang/Object;
.source "ScanOverlayManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanOverlayManager;->showContinuousSessionDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dedup:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanOverlayManager$13;->val$ctx:Landroid/content/Context;

    iput-boolean p2, p0, Lqrfix/ScanOverlayManager$13;->val$dedup:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanOverlayManager$13;->val$ctx:Landroid/content/Context;

    iget-boolean p2, p0, Lqrfix/ScanOverlayManager$13;->val$dedup:Z

    xor-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lqrfix/QrConfig;->setContinuousDedup(Landroid/content/Context;Z)V

    iget-object p1, p0, Lqrfix/ScanOverlayManager$13;->val$ctx:Landroid/content/Context;

    iget-boolean p2, p0, Lqrfix/ScanOverlayManager$13;->val$dedup:Z

    if-nez p2, :cond_0

    const-string p2, "\u5df2\u5f00\u542f\u540c\u7801\u53bb\u91cd"

    goto :goto_0

    :cond_0
    const-string p2, "\u5df2\u5173\u95ed\u540c\u7801\u53bb\u91cd"

    :goto_0
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
