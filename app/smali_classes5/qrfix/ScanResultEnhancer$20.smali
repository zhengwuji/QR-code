.class Lqrfix/ScanResultEnhancer$20;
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

.field final synthetic val$urlRep:Lqrfix/SmartAnalyzer$UrlReport;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$20;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$20;->val$urlRep:Lqrfix/SmartAnalyzer$UrlReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$20;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$20;->val$urlRep:Lqrfix/SmartAnalyzer$UrlReport;

    iget-object v0, v0, Lqrfix/SmartAnalyzer$UrlReport;->originalUrl:Ljava/lang/String;

    invoke-static {p1, v0}, Lqrfix/SmartAnalyzer;->openAlipay(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
