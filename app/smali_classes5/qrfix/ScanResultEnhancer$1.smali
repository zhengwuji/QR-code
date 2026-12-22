.class Lqrfix/ScanResultEnhancer$1;
.super Ljava/lang/Object;
.source "ScanResultEnhancer.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$otpDigits:I

.field final synthetic val$otpHandler:Landroid/os/Handler;

.field final synthetic val$otpPeriod:J

.field final synthetic val$tvCode:Landroid/widget/TextView;

.field final synthetic val$tvCountdown:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lqrfix/SmartAnalyzer$OtpInfo;IJLandroid/widget/TextView;Landroid/widget/TextView;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$1;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iput p2, p0, Lqrfix/ScanResultEnhancer$1;->val$otpDigits:I

    iput-wide p3, p0, Lqrfix/ScanResultEnhancer$1;->val$otpPeriod:J

    iput-object p5, p0, Lqrfix/ScanResultEnhancer$1;->val$tvCode:Landroid/widget/TextView;

    iput-object p6, p0, Lqrfix/ScanResultEnhancer$1;->val$tvCountdown:Landroid/widget/TextView;

    iput-object p7, p0, Lqrfix/ScanResultEnhancer$1;->val$otpHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$1;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v0, v0, Lqrfix/SmartAnalyzer$OtpInfo;->secret:Ljava/lang/String;

    iget-object v1, p0, Lqrfix/ScanResultEnhancer$1;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v1, v1, Lqrfix/SmartAnalyzer$OtpInfo;->algorithm:Ljava/lang/String;

    iget v2, p0, Lqrfix/ScanResultEnhancer$1;->val$otpDigits:I

    iget-wide v3, p0, Lqrfix/ScanResultEnhancer$1;->val$otpPeriod:J

    invoke-static {v0, v1, v2, v3, v4}, Lqrfix/TotpHelper;->currentCode(Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$1;->val$tvCode:Landroid/widget/TextView;

    const-string v1, "\u65e0\u6548\u5bc6\u94a5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lqrfix/ScanResultEnhancer$1;->val$tvCode:Landroid/widget/TextView;

    invoke-static {v0}, Lqrfix/TotpHelper;->formatCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget-wide v0, p0, Lqrfix/ScanResultEnhancer$1;->val$otpPeriod:J

    invoke-static {v0, v1}, Lqrfix/TotpHelper;->remainingSeconds(J)I

    move-result v0

    iget-object v1, p0, Lqrfix/ScanResultEnhancer$1;->val$tvCountdown:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u52a8\u6001\u9a8c\u8bc1\u7801 \u00b7 \u5269\u4f59 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u79d2\u81ea\u52a8\u5237\u65b0\uff08\u7eaf\u672c\u5730\u8ba1\u7b97\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lqrfix/ScanResultEnhancer$1;->val$otpHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
