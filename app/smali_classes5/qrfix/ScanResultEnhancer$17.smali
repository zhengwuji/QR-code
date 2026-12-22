.class Lqrfix/ScanResultEnhancer$17;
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

.field final synthetic val$struct:Lqrfix/SmartAnalyzer$StructuredInfo;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$17;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$17;->val$struct:Lqrfix/SmartAnalyzer$StructuredInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$17;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$17;->val$struct:Lqrfix/SmartAnalyzer$StructuredInfo;

    iget-object v0, v0, Lqrfix/SmartAnalyzer$StructuredInfo;->number:Ljava/lang/String;

    const-string v1, "\u7535\u8bdd\u53f7\u7801"

    invoke-static {p1, v1, v0}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$17;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u590d\u5236\u7535\u8bdd\u53f7\u7801"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
