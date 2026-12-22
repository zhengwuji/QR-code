.class Lqrfix/ScanResultEnhancer$3;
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
.field final synthetic val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

.field final synthetic val$revealed:[Z

.field final synthetic val$tvSecret:Landroid/widget/TextView;


# direct methods
.method constructor <init>([ZLandroid/widget/TextView;Lqrfix/SmartAnalyzer$OtpInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$3;->val$revealed:[Z

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$3;->val$tvSecret:Landroid/widget/TextView;

    iput-object p3, p0, Lqrfix/ScanResultEnhancer$3;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$3;->val$revealed:[Z

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    xor-int/lit8 v2, v1, 0x1

    aput-boolean v2, p1, v0

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$3;->val$tvSecret:Landroid/widget/TextView;

    if-nez v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5bc6  \u94a5\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lqrfix/ScanResultEnhancer$3;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v1, v1, Lqrfix/SmartAnalyzer$OtpInfo;->secret:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u5bc6  \u94a5\uff1a\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\uff08\u5df2\u9690\u85cf\uff09"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
