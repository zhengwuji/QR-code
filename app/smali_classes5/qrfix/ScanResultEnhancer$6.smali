.class Lqrfix/ScanResultEnhancer$6;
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

.field final synthetic val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

.field final synthetic val$raw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lqrfix/SmartAnalyzer$OtpInfo;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iput-object p2, p0, Lqrfix/ScanResultEnhancer$6;->val$raw:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/ScanResultEnhancer$6;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    new-instance v0, Lqrfix/QrConfig$Local2fa;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v1, p1, Lqrfix/SmartAnalyzer$OtpInfo;->issuer:Ljava/lang/String;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v2, p1, Lqrfix/SmartAnalyzer$OtpInfo;->account:Ljava/lang/String;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v3, p1, Lqrfix/SmartAnalyzer$OtpInfo;->secret:Ljava/lang/String;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v4, p1, Lqrfix/SmartAnalyzer$OtpInfo;->digits:Ljava/lang/String;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v5, p1, Lqrfix/SmartAnalyzer$OtpInfo;->period:Ljava/lang/String;

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$otp:Lqrfix/SmartAnalyzer$OtpInfo;

    iget-object v6, p1, Lqrfix/SmartAnalyzer$OtpInfo;->algorithm:Ljava/lang/String;

    iget-object v7, p0, Lqrfix/ScanResultEnhancer$6;->val$raw:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lqrfix/QrConfig$Local2fa;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lqrfix/QrConfig;->addLocal2fa(Landroid/content/Context;Lqrfix/QrConfig$Local2fa;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u4fdd\u5b58\u5230\u672c\u5730 2FA \u5217\u8868\uff08\u53ef\u5728\u5de5\u5177\u7bb1/\u5386\u53f2\u9875\u6253\u5f00 2FA \u9a8c\u8bc1\u5668\uff09"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object p1, p0, Lqrfix/ScanResultEnhancer$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u8be5 2FA \u6761\u76ee\u5df2\u5b58\u5728"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
