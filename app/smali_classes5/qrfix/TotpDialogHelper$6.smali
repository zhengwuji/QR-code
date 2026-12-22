.class Lqrfix/TotpDialogHelper$6;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/TotpDialogHelper;->showAddDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$et:Landroid/widget/EditText;

    iput-object p2, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 10

    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lqrfix/SmartAnalyzer;->parseOtp(Ljava/lang/String;)Lqrfix/SmartAnalyzer$OtpInfo;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u683c\u5f0f\u65e0\u6548\uff1a\u9700\u8981 otpauth://totp/... \u94fe\u63a5"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance v0, Lqrfix/QrConfig$Local2fa;

    iget-object v1, p1, Lqrfix/SmartAnalyzer$OtpInfo;->issuer:Ljava/lang/String;

    iget-object v2, p1, Lqrfix/SmartAnalyzer$OtpInfo;->account:Ljava/lang/String;

    iget-object v3, p1, Lqrfix/SmartAnalyzer$OtpInfo;->secret:Ljava/lang/String;

    iget-object v4, p1, Lqrfix/SmartAnalyzer$OtpInfo;->digits:Ljava/lang/String;

    iget-object v5, p1, Lqrfix/SmartAnalyzer$OtpInfo;->period:Ljava/lang/String;

    iget-object v6, p1, Lqrfix/SmartAnalyzer$OtpInfo;->algorithm:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lqrfix/QrConfig$Local2fa;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lqrfix/QrConfig;->addLocal2fa(Landroid/content/Context;Lqrfix/QrConfig$Local2fa;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u5df2\u6dfb\u52a0\u5230\u672c\u5730 2FA \u5217\u8868"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u8be5 2FA \u6761\u76ee\u5df2\u5b58\u5728"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    iget-object p1, p0, Lqrfix/TotpDialogHelper$6;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lqrfix/TotpDialogHelper;->show(Landroid/app/Activity;)V

    return-void
.end method
