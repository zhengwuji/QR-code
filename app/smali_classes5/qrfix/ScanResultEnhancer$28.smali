.class Lqrfix/ScanResultEnhancer$28;
.super Ljava/lang/Object;
.source "ScanResultEnhancer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanResultEnhancer;->enhance(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$raw:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$28;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$28;->val$raw:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$28;->val$act:Landroid/app/Activity;

    const-string v0, "\u626b\u7801\u5185\u5bb9"

    iget-object v1, p0, Lqrfix/ScanResultEnhancer$28;->val$raw:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$28;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
