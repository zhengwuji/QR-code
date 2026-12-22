.class Lqrfix/ScanResultEnhancer$26;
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

.field final synthetic val$tech:Lqrfix/SmartAnalyzer$TechInfo;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$26;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$26;->val$tech:Lqrfix/SmartAnalyzer$TechInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$26;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$26;->val$tech:Lqrfix/SmartAnalyzer$TechInfo;

    invoke-static {p1, v0}, Lqrfix/ScanResultEnhancer;->access$000(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V

    return-void
.end method
