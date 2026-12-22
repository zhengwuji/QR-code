.class public final Lqrfix/ContinuousToggleListener;
.super Ljava/lang/Object;
.source "ContinuousToggleListener.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lqrfix/QrConfig;->isContinuous(Landroid/content/Context;)Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    invoke-static {p1, v2}, Lqrfix/QrConfig;->setContinuous(Landroid/content/Context;Z)V

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V

    if-nez v1, :cond_1

    const-string v1, "\u8fde\u7eed\u626b\u7801\u6a21\u5f0f\uff1a\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v1, "\u8fde\u7eed\u626b\u7801\u6a21\u5f0f\uff1a\u5df2\u5173\u95ed"

    :goto_0
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_1
    return v0
.end method
