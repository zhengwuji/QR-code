.class public final Lqrfix/TotpDialogHelper;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lqrfix/TotpDialogHelper;->renderRows(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lqrfix/TotpDialogHelper;->showAddDialog(Landroid/app/Activity;)V

    return-void
.end method

.method private static makeBtn(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p1, v2, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p0, v2, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static renderRows(Landroid/app/Activity;Landroid/widget/LinearLayout;III)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move/from16 v7, p4

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-static {v1}, Lqrfix/QrConfig;->loadLocal2fa(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6682\u65e0\u672c\u5730 2FA \u6761\u76ee\u3002\n\u5728\u626b\u63cf\u7ed3\u679c\u9875\u8bc6\u522b otpauth:// \u540e\u53ef\u70b9\u300c\u4fdd\u5b58\u5230\u672c\u5730 2FA \u5217\u8868\u300d\uff0c\u6216\u70b9\u4e0b\u65b9\u300c\u6dfb\u52a0 2FA\u300d\u7c98\u8d34\u94fe\u63a5\u3002"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v3, v9, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    move v10, v9

    :goto_0
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_4

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqrfix/QrConfig$Local2fa;

    iget-object v2, v0, Lqrfix/QrConfig$Local2fa;->digits:Ljava/lang/String;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lqrfix/TotpHelper;->parseDigits(Ljava/lang/String;I)I

    move-result v2

    iget-object v3, v0, Lqrfix/QrConfig$Local2fa;->period:Ljava/lang/String;

    const-wide/16 v4, 0x1e

    invoke-static {v3, v4, v5}, Lqrfix/TotpHelper;->parsePeriod(Ljava/lang/String;J)J

    move-result-wide v3

    iget-object v5, v0, Lqrfix/QrConfig$Local2fa;->secret:Ljava/lang/String;

    iget-object v11, v0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    invoke-static {v5, v11, v2, v3, v4}, Lqrfix/TotpHelper;->currentCode(Ljava/lang/String;Ljava/lang/String;IJ)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4}, Lqrfix/TotpHelper;->remainingSeconds(J)I

    move-result v11

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v1, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v12, v15, v15, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v1, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v15, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move/from16 v9, p2

    invoke-virtual {v15, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v1, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    const v13, -0xd2ccc5

    invoke-virtual {v15, v14, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v1, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lqrfix/QrConfig$Local2fa;->displayName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-virtual {v13, v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move/from16 v14, p3

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_2

    const-string v15, "\u65e0\u6548\u5bc6\u94a5"

    goto :goto_1

    :cond_2
    invoke-static {v5}, Lqrfix/TotpHelper;->formatCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :goto_1
    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41e00000    # 28.0f

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v15, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    move-object/from16 v16, v5

    const/4 v5, 0x1

    invoke-virtual {v13, v15, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    const v5, -0x10bbbc

    goto :goto_2

    :cond_3
    const v5, -0xe35490

    :goto_2
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v1, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v1, v15}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    const/4 v6, 0x0

    invoke-virtual {v13, v6, v5, v6, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lqrfix/QrConfig$Local2fa;->algorithm:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " \u00b7 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "\u4f4d \u00b7 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "\u79d2 \u00b7 \u5269\u4f59 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u79d2"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v1, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v11, v13, v5, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v5, "\u590d\u5236\u52a8\u6001\u7801"

    const v6, -0xe35490

    invoke-static {v1, v5, v6}, Lqrfix/TotpDialogHelper;->makeBtn(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v15

    move-object v1, v0

    new-instance v0, Lqrfix/TotpDialogHelper$4;

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v5}, Lqrfix/TotpDialogHelper$4;-><init>(Lqrfix/QrConfig$Local2fa;IJLandroid/app/Activity;)V

    move-object v1, v5

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "\u5220\u9664"

    const v2, -0x10bbbc

    invoke-static {v1, v0, v2}, Lqrfix/TotpDialogHelper;->makeBtn(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    move-object v2, v0

    new-instance v0, Lqrfix/TotpDialogHelper$5;

    move-object/from16 v3, p1

    move v6, v7

    move v4, v9

    move v5, v14

    move-object v7, v2

    move v2, v10

    invoke-direct/range {v0 .. v6}, Lqrfix/TotpDialogHelper$5;-><init>(Landroid/app/Activity;ILandroid/widget/LinearLayout;III)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v2, 0x1

    move-object/from16 v1, p0

    move/from16 v7, p4

    move-object v6, v3

    move v9, v13

    goto/16 :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 12

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v1, -0xe1ddd8

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_0
    move v6, v1

    if-eqz v0, :cond_2

    const v1, -0x111112

    goto :goto_1

    :cond_2
    const v1, -0xe1d6c5

    :goto_1
    move v7, v1

    if-eqz v0, :cond_3

    const v0, -0x6b5c48

    goto :goto_2

    :cond_3
    const v0, -0x9b8b75

    :goto_2
    move v8, v0

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v5, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v4, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-array v10, v0, [Ljava/lang/Runnable;

    new-array v3, v0, [Landroid/app/AlertDialog;

    new-instance v2, Lqrfix/TotpDialogHelper$1;

    move v9, v8

    move v8, v7

    move v7, v6

    move-object v6, v5

    move-object v5, p0

    invoke-direct/range {v2 .. v9}, Lqrfix/TotpDialogHelper$1;-><init>([Landroid/app/AlertDialog;Landroid/os/Handler;Landroid/app/Activity;Landroid/widget/LinearLayout;III)V

    move v11, v9

    move-object v9, v4

    move-object v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v8

    move v8, v11

    const/4 p0, 0x0

    aput-object v2, v10, p0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\ud83d\udd10 2FA \u9a8c\u8bc1\u5668\uff08\u672c\u5730\u4fdd\u5b58\uff09"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6dfb\u52a0 2FA"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    aput-object v0, v3, p0

    new-instance v2, Lqrfix/TotpDialogHelper$2;

    invoke-direct/range {v2 .. v10}, Lqrfix/TotpDialogHelper$2;-><init>([Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/LinearLayout;IIILandroid/os/Handler;[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    new-instance p0, Lqrfix/TotpDialogHelper$3;

    invoke-direct {p0, v9, v10, v3}, Lqrfix/TotpDialogHelper$3;-><init>(Landroid/os/Handler;[Ljava/lang/Runnable;[Landroid/app/AlertDialog;)V

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :cond_4
    :goto_3
    return-void
.end method

.method private static showAddDialog(Landroid/app/Activity;)V
    .locals 3

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "otpauth://totp/\u53d1\u884c\u65b9:\u8d26\u53f7?secret=...&digits=6&period=30"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6dfb\u52a0 2FA\uff08\u7c98\u8d34 otpauth:// \u94fe\u63a5\uff09"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lqrfix/TotpDialogHelper$6;

    invoke-direct {v2, v0, p0}, Lqrfix/TotpDialogHelper$6;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    const-string p0, "\u4fdd\u5b58"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
