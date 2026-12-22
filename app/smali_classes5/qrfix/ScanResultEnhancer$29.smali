.class Lqrfix/ScanResultEnhancer$29;
.super Ljava/lang/Object;
.source "ScanResultEnhancer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/ScanResultEnhancer;->showTechDialog(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$result:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$29;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$29;->val$result:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$29;->val$act:Landroid/app/Activity;

    const-string p2, "\u89e3\u7801\u7ed3\u679c"

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$29;->val$result:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$29;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u590d\u5236\u89e3\u7801\u7ed3\u679c"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
