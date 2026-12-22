.class Lqrfix/ScanResultEnhancer$10;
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

.field final synthetic val$contact:Lqrfix/SmartAnalyzer$ContactInfo;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$ContactInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$10;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$10;->val$contact:Lqrfix/SmartAnalyzer$ContactInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$10;->val$contact:Lqrfix/SmartAnalyzer$ContactInfo;

    iget-object v0, v0, Lqrfix/SmartAnalyzer$ContactInfo;->phones:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "\u540d\u7247\u7535\u8bdd"

    invoke-static {p1, v2, v0}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$10;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u590d\u5236\u7535\u8bdd\u53f7\u7801"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
