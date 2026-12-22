.class public final Lqrfix/ScanResultEnhancer;
.super Ljava/lang/Object;
.source "ScanResultEnhancer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lqrfix/ScanResultEnhancer;->showTechDialog(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V

    return-void
.end method

.method private static addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p3, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41480000    # 12.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p3, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public static enhance(Landroid/app/Activity;)V
    .locals 25

    move-object/from16 v5, p0

    const-string v0, "qrfix_smart_card"

    if-nez v5, :cond_0

    goto/16 :goto_1a

    :cond_0
    :try_start_0
    invoke-static {v5}, Lqrfix/HostBridge;->extractScanResultRaw(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4b

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    goto/16 :goto_1a

    :cond_1
    :try_start_1
    invoke-static {v5}, Lqrfix/ScanOverlayManager;->vibrateFeedback(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    invoke-static {v5}, Lqrfix/ScanOverlayManager;->playBeepIfEnabled(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :try_start_3
    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "view_bottom_ad"

    const-string v3, "id"

    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v5, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    goto/16 :goto_1a

    :cond_3
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_4

    goto/16 :goto_1a

    :cond_4
    move-object v7, v1

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v7, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    goto/16 :goto_1a

    :cond_5
    const/4 v8, 0x0

    move v1, v8

    :goto_1
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_6

    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    invoke-static {v5}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v9

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v5, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v10, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v5, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v0, -0x1

    if-eqz v9, :cond_7

    const v2, -0xe1ddd8

    goto :goto_2

    :cond_7
    move v2, v0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v5, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    if-eqz v9, :cond_8

    const v3, -0xccc4ba

    goto :goto_3

    :cond_8
    const v3, -0x1d1710

    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v0, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v5, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v5, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v0, v3, v0, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_9

    const v0, -0x111112

    goto :goto_4

    :cond_9
    const v0, -0xe5dfd4

    :goto_4
    move v12, v0

    if-eqz v9, :cond_a

    const v0, -0x5f5140

    goto :goto_5

    :cond_a
    const v0, -0xa59a88

    :goto_5
    move v13, v0

    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseOtp(Ljava/lang/String;)Lqrfix/SmartAnalyzer$OtpInfo;

    move-result-object v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v22, "\u672a\u6307\u5b9a"

    const v0, -0xe35490

    if-eqz v15, :cond_d

    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud83d\udd10 2FA / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Lqrfix/SmartAnalyzer$OtpInfo;->type:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u8eab\u4efd\u9a8c\u8bc1\u5668\u5bc6\u94a5"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v3, -0x84b201

    invoke-static {v5, v10, v1, v3}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u53d1\u884c\u65b9\uff1a"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->issuer:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    move-object/from16 v4, v22

    goto :goto_6

    :cond_b
    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->issuer:Ljava/lang/String;

    :goto_6
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8d26  \u53f7\uff1a"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->account:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    move-object/from16 v4, v22

    goto :goto_7

    :cond_c
    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->account:Ljava/lang/String;

    :goto_7
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u53c2  \u6570\uff1a"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->algorithm:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->digits:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u4f4d \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lqrfix/SmartAnalyzer$OtpInfo;->period:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u79d2"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    iget-object v1, v15, Lqrfix/SmartAnalyzer$OtpInfo;->digits:Ljava/lang/String;

    const/4 v4, 0x6

    invoke-static {v1, v4}, Lqrfix/TotpHelper;->parseDigits(Ljava/lang/String;I)I

    move-result v16

    iget-object v1, v15, Lqrfix/SmartAnalyzer$OtpInfo;->period:Ljava/lang/String;

    move/from16 v24, v9

    const-wide/16 v8, 0x1e

    invoke-static {v1, v8, v9}, Lqrfix/TotpHelper;->parsePeriod(Ljava/lang/String;J)J

    move-result-wide v17

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v5, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x11

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v5, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {v4, v8, v8, v8, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v14, Lqrfix/ScanResultEnhancer$1;

    move-object/from16 v19, v1

    move-object/from16 v21, v2

    move-object/from16 v20, v4

    invoke-direct/range {v14 .. v21}, Lqrfix/ScanResultEnhancer$1;-><init>(Lqrfix/SmartAnalyzer$OtpInfo;IJLandroid/widget/TextView;Landroid/widget/TextView;Landroid/os/Handler;)V

    move-object/from16 v1, v21

    new-instance v2, Lqrfix/ScanResultEnhancer$2;

    invoke-direct {v2, v1, v14}, Lqrfix/ScanResultEnhancer$2;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {v1, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-string v1, "\u5bc6  \u94a5\uff1a\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022\uff08\u70b9\u51fb\u4e0b\u65b9\u663e\u793a\uff09"

    const v2, -0x2688fa

    invoke-static {v5, v10, v1, v2}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    new-array v2, v11, [Z

    const/16 v23, 0x0

    aput-boolean v23, v2, v23

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v4

    const-string v8, "\u663e\u793a/\u9690\u85cf\u5bc6\u94a5"

    new-instance v9, Lqrfix/ScanResultEnhancer$3;

    invoke-direct {v9, v2, v1, v15}, Lqrfix/ScanResultEnhancer$3;-><init>([ZLandroid/widget/TextView;Lqrfix/SmartAnalyzer$OtpInfo;)V

    const v1, -0xb8aa97

    invoke-static {v5, v8, v1, v9}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u590d\u5236 Secret"

    new-instance v2, Lqrfix/ScanResultEnhancer$4;

    invoke-direct {v2, v5, v15}, Lqrfix/ScanResultEnhancer$4;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$OtpInfo;)V

    invoke-static {v5, v1, v3, v2}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v9, "\u590d\u5236\u52a8\u6001\u7801"

    move v1, v0

    new-instance v0, Lqrfix/ScanResultEnhancer$5;

    move v14, v1

    move-object v1, v15

    move/from16 v2, v16

    move-wide/from16 v3, v17

    invoke-direct/range {v0 .. v5}, Lqrfix/ScanResultEnhancer$5;-><init>(Lqrfix/SmartAnalyzer$OtpInfo;IJLandroid/app/Activity;)V

    move-object v15, v1

    invoke-static {v5, v9, v14, v0}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u4fdd\u5b58\u5230\u672c\u57302FA\u5217\u8868"

    new-instance v1, Lqrfix/ScanResultEnhancer$6;

    invoke-direct {v1, v15, v6, v5}, Lqrfix/ScanResultEnhancer$6;-><init>(Lqrfix/SmartAnalyzer$OtpInfo;Ljava/lang/String;Landroid/app/Activity;)V

    const v2, -0x83c513

    invoke-static {v5, v0, v2, v1}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v0, v11

    move v1, v0

    goto :goto_8

    :cond_d
    move v14, v0

    move/from16 v24, v9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseWifi(Ljava/lang/String;)Lqrfix/SmartAnalyzer$WifiInfoParsed;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-string v3, ")"

    const-string v4, " ("

    const v8, -0xc47d0a

    if-eqz v2, :cond_10

    :try_start_5
    const-string v0, "\ud83d\udcf6 Wi-Fi \u5feb\u6377\u8fde\u63a5"

    invoke-static {v5, v10, v0, v14}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u540d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$WifiInfoParsed;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$WifiInfoParsed;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    iget-object v0, v2, Lqrfix/SmartAnalyzer$WifiInfoParsed;->password:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5bc6  \u7801\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$WifiInfoParsed;->password:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_e
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u4e00\u952e\u8fde\u63a5 Wi-Fi"

    new-instance v9, Lqrfix/ScanResultEnhancer$7;

    invoke-direct {v9, v5, v2}, Lqrfix/ScanResultEnhancer$7;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$WifiInfoParsed;)V

    invoke-static {v5, v1, v14, v9}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v2, Lqrfix/SmartAnalyzer$WifiInfoParsed;->password:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "\u590d\u5236\u5bc6\u7801"

    new-instance v9, Lqrfix/ScanResultEnhancer$8;

    invoke-direct {v9, v5, v2}, Lqrfix/ScanResultEnhancer$8;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$WifiInfoParsed;)V

    invoke-static {v5, v1, v8, v9}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_f
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v0, v11

    move v1, v0

    :cond_10
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseContact(Ljava/lang/String;)Lqrfix/SmartAnalyzer$ContactInfo;

    move-result-object v2

    const v9, -0xf15a17

    if-eqz v2, :cond_17

    const-string v0, "\ud83d\udc64 \u540d\u7247\u8054\u7cfb\u4eba"

    invoke-static {v5, v10, v0, v9}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    iget-object v0, v2, Lqrfix/SmartAnalyzer$ContactInfo;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u59d3  \u540d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ContactInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_11
    iget-object v0, v2, Lqrfix/SmartAnalyzer$ContactInfo;->org:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u516c  \u53f8\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ContactInfo;->org:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_12
    iget-object v0, v2, Lqrfix/SmartAnalyzer$ContactInfo;->phones:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const-string v1, " / "

    if-nez v0, :cond_13

    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u7535  \u8bdd\uff1a"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v2, Lqrfix/SmartAnalyzer$ContactInfo;->phones:Ljava/util/List;

    invoke-static {v15, v1}, Lqrfix/ScanResultEnhancer;->joinList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_13
    iget-object v0, v2, Lqrfix/SmartAnalyzer$ContactInfo;->emails:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u90ae  \u7bb1\uff1a"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v2, Lqrfix/SmartAnalyzer$ContactInfo;->emails:Ljava/util/List;

    invoke-static {v15, v1}, Lqrfix/ScanResultEnhancer;->joinList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_14
    iget-object v0, v2, Lqrfix/SmartAnalyzer$ContactInfo;->address:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5730  \u5740\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ContactInfo;->address:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_15
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u5b58\u5165\u901a\u8baf\u5f55"

    new-instance v15, Lqrfix/ScanResultEnhancer$9;

    invoke-direct {v15, v5, v2}, Lqrfix/ScanResultEnhancer$9;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$ContactInfo;)V

    invoke-static {v5, v1, v9, v15}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ContactInfo;->phones:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "\u590d\u5236\u7535\u8bdd"

    new-instance v15, Lqrfix/ScanResultEnhancer$10;

    invoke-direct {v15, v5, v2}, Lqrfix/ScanResultEnhancer$10;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$ContactInfo;)V

    invoke-static {v5, v1, v8, v15}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_16
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v0, v11

    move v1, v0

    :cond_17
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseCalendar(Ljava/lang/String;)Lqrfix/SmartAnalyzer$CalendarInfo;

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const-string v15, "\u2026"

    const-string v11, ""

    if-eqz v2, :cond_1c

    :try_start_7
    const-string v0, "\ud83d\udcc5 \u65e5\u5386\u65e5\u7a0b"

    invoke-static {v5, v10, v0, v8}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6807  \u9898\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v8, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->startMillis:J

    invoke-static {v8, v9}, Lqrfix/SmartAnalyzer;->formatDateTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->endMillis:J

    invoke-static {v8, v9}, Lqrfix/SmartAnalyzer;->formatDateTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u65f6  \u95f4\uff1a"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->allDay:Z

    if-eqz v0, :cond_18

    const-string v0, "\uff08\u5168\u5929\uff09"

    goto :goto_9

    :cond_18
    move-object v0, v11

    :goto_9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    iget-object v0, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->location:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5730  \u70b9\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->location:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_19
    iget-object v0, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->description:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, v2, Lqrfix/SmartAnalyzer$CalendarInfo;->description:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v8, 0x12c

    if-le v1, v8, :cond_1a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v8, 0x12c

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u63cf  \u8ff0\uff1a"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_1b
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u52a0\u5165\u7cfb\u7edf\u65e5\u5386"

    new-instance v8, Lqrfix/ScanResultEnhancer$11;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$11;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$CalendarInfo;)V

    const v2, -0xc47d0a

    invoke-static {v5, v1, v2, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_1c
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseStructured(Ljava/lang/String;)Lqrfix/SmartAnalyzer$StructuredInfo;

    move-result-object v2

    const v9, -0xda9c15

    if-eqz v2, :cond_27

    const-string v0, "sms"

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const-string v1, "\u53f7  \u7801\uff1a"

    if-eqz v0, :cond_20

    :try_start_8
    const-string v0, "\ud83d\udcac \u77ed\u4fe1\u5185\u5bb9"

    const v14, -0xe95cb6

    invoke-static {v5, v10, v0, v14}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    iget-object v0, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->number:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_1d
    iget-object v0, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5185  \u5bb9\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_1e
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u6253\u5f00\u77ed\u4fe1\u5e94\u7528"

    new-instance v8, Lqrfix/ScanResultEnhancer$12;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$12;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    invoke-static {v5, v1, v14, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    const-string v1, "\u590d\u5236\u5185\u5bb9"

    new-instance v8, Lqrfix/ScanResultEnhancer$13;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$13;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    const v2, -0xc47d0a

    invoke-static {v5, v1, v2, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1f
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_b

    :cond_20
    const-string v0, "mailto"

    iget-object v8, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->kind:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "\u2709\ufe0f \u90ae\u4ef6"

    invoke-static {v5, v10, v0, v9}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6536\u4ef6\u4eba\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->email:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    move-object/from16 v1, v22

    goto :goto_a

    :cond_21
    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->email:Ljava/lang/String;

    :goto_a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    iget-object v0, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->subject:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e3b  \u9898\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->subject:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_22
    iget-object v0, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6b63  \u6587\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->body:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_23
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u5199\u90ae\u4ef6"

    new-instance v8, Lqrfix/ScanResultEnhancer$14;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$14;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    invoke-static {v5, v1, v9, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->email:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    const-string v1, "\u590d\u5236\u90ae\u7bb1"

    new-instance v8, Lqrfix/ScanResultEnhancer$15;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$15;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    const v2, -0xc47d0a

    invoke-static {v5, v1, v2, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_24
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_25
    const-string v0, "tel"

    iget-object v8, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->kind:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "\ud83d\udcde \u7535\u8bdd\u53f7\u7801"

    const v8, -0x15a7f4

    invoke-static {v5, v10, v0, v8}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$StructuredInfo;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u62e8\u6253\u7535\u8bdd"

    new-instance v8, Lqrfix/ScanResultEnhancer$16;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$16;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    const v14, -0x15a7f4

    invoke-static {v5, v1, v14, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u590d\u5236\u53f7\u7801"

    new-instance v8, Lqrfix/ScanResultEnhancer$17;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$17;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$StructuredInfo;)V

    const v2, -0xc47d0a

    invoke-static {v5, v1, v2, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_26
    :goto_b
    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_27
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->detectExpressCarrier(Ljava/lang/String;)Lqrfix/SmartAnalyzer$ExpressInfo;

    move-result-object v2

    if-eqz v2, :cond_28

    if-nez v0, :cond_28

    const-string v0, "\ud83d\udce6 \u5feb\u9012\u5355\u53f7\u8bc6\u522b\uff08\u79bb\u7ebf\u89c4\u5219\u63a8\u6d4b\uff09"

    const v1, -0xf15a17

    invoke-static {v5, v10, v0, v1}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u627f\u8fd0\u5546\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ExpressInfo;->carrier:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5355  \u53f7\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ExpressInfo;->trackingNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8bf4  \u660e\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lqrfix/SmartAnalyzer$ExpressInfo;->note:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u590d\u5236\u5355\u53f7"

    new-instance v8, Lqrfix/ScanResultEnhancer$18;

    invoke-direct {v8, v5, v2}, Lqrfix/ScanResultEnhancer$18;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$ExpressInfo;)V

    const v14, -0xf15a17

    invoke-static {v5, v1, v14, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_28
    invoke-static {v6}, Lqrfix/SmartAnalyzer;->parseGeo(Ljava/lang/String;)Lqrfix/SmartAnalyzer$GeoInfo;

    move-result-object v8

    if-eqz v8, :cond_2a

    const-string v0, "\ud83d\udccd \u5730\u7406\u4f4d\u7f6e\u76f4\u8fbe"

    invoke-static {v5, v10, v0, v9}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5750\u6807\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lqrfix/SmartAnalyzer$GeoInfo;->lat:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lqrfix/SmartAnalyzer$GeoInfo;->lng:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lqrfix/SmartAnalyzer$GeoInfo;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_29

    move-object v1, v11

    goto :goto_c

    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lqrfix/SmartAnalyzer$GeoInfo;->query:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v10, v0, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u5728\u5730\u56fe\u4e2d\u6253\u5f00"

    new-instance v3, Lqrfix/ScanResultEnhancer$19;

    invoke-direct {v3, v5, v8}, Lqrfix/ScanResultEnhancer$19;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$GeoInfo;)V

    invoke-static {v5, v1, v9, v3}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_2a
    invoke-static {v5, v6}, Lqrfix/SmartAnalyzer;->analyzeUrl(Landroid/content/Context;Ljava/lang/String;)Lqrfix/SmartAnalyzer$UrlReport;

    move-result-object v3

    iget-boolean v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->isUrl:Z

    if-eqz v4, :cond_42

    iget-boolean v0, v3, Lqrfix/SmartAnalyzer$UrlReport;->isAlipay:Z

    if-eqz v0, :cond_2b

    const-string v0, "\ud83d\udcb3 \u652f\u4ed8\u5b9d\u4e8c\u7ef4\u7801\u76f4\u8fbe"

    const v1, -0xe98801    # -2.0000725E38f

    invoke-static {v5, v10, v0, v1}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v4, "\u6253\u5f00\u652f\u4ed8\u5b9d\u5904\u7406"

    new-instance v8, Lqrfix/ScanResultEnhancer$20;

    invoke-direct {v8, v5, v3}, Lqrfix/ScanResultEnhancer$20;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    invoke-static {v5, v4, v1, v8}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2b
    iget-boolean v0, v3, Lqrfix/SmartAnalyzer$UrlReport;->blacklisted:Z

    if-nez v0, :cond_2d

    iget-boolean v0, v3, Lqrfix/SmartAnalyzer$UrlReport;->phishingRisk:Z

    if-eqz v0, :cond_2c

    goto :goto_d

    :cond_2c
    const/4 v0, 0x0

    goto :goto_e

    :cond_2d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    if-eqz v24, :cond_2e

    const v1, -0x35a5b

    goto :goto_f

    :cond_2e
    const v1, -0x23d9da

    :goto_f
    iget-boolean v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->blacklisted:Z

    if-eqz v4, :cond_2f

    const-string v4, "\u26d4 \u547d\u4e2d\u7528\u6237\u57df\u540d\u9ed1\u540d\u5355"

    const v8, -0x23d9da

    invoke-static {v5, v10, v4, v8}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v4, "\u8be5\u57df\u540d\u5728\u4f60\u7684\u81ea\u5b9a\u4e49\u9ed1\u540d\u5355\u4e2d\uff0c\u8bf7\u52ff\u8f93\u5165\u8d26\u53f7\u5bc6\u7801\u6216\u652f\u4ed8\u4fe1\u606f\uff01"

    invoke-static {v5, v10, v4, v1}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_2f
    iget-boolean v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->phishingRisk:Z

    if-eqz v4, :cond_31

    const-string v4, "\ud83c\udfa3 \u7591\u4f3c\u9493\u9c7c / \u4eff\u5192\u57df\u540d"

    const v8, -0x15a7f4

    invoke-static {v5, v10, v4, v8}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    iget-object v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->phishingDetail:Ljava/lang/String;

    if-eqz v24, :cond_30

    const v8, -0x2458c

    goto :goto_10

    :cond_30
    const v8, -0x3dbef4

    :goto_10
    invoke-static {v5, v10, v4, v8}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_31
    iget-object v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->host:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_33

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u4e3b\u673a\uff1a"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Lqrfix/SmartAnalyzer$UrlReport;->host:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  \u00b7  \u4e3b\u57df\u540d\uff1a"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Lqrfix/SmartAnalyzer$UrlReport;->mainDomain:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_32

    goto :goto_11

    :cond_32
    move v1, v13

    :goto_11
    invoke-static {v5, v10, v4, v1}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_33
    iget-object v1, v3, Lqrfix/SmartAnalyzer$UrlReport;->warnings:Ljava/util/List;

    const/4 v4, 0x0

    const/4 v8, 0x0

    :goto_12
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v4, v9, :cond_3a

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_34

    goto :goto_13

    :cond_34
    iget-boolean v14, v3, Lqrfix/SmartAnalyzer$UrlReport;->blacklisted:Z

    if-eqz v14, :cond_35

    const-string v14, "\u547d\u4e2d\u7528\u6237\u57df\u540d\u9ed1\u540d\u5355"

    invoke-virtual {v9, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_36

    :cond_35
    iget-boolean v14, v3, Lqrfix/SmartAnalyzer$UrlReport;->phishingRisk:Z

    if-eqz v14, :cond_37

    const-string v14, "\u7591\u4f3c\u9493\u9c7c/\u4eff\u5192\u57df\u540d"

    invoke-virtual {v9, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_37

    :cond_36
    :goto_13
    move/from16 v18, v0

    goto :goto_16

    :cond_37
    if-nez v8, :cond_38

    const-string v14, "\u26a0\ufe0f \u79bb\u7ebf\u5b89\u5168\u68c0\u6d4b\u63d0\u9192"

    move/from16 v18, v0

    const v0, -0x15a7f4

    invoke-static {v5, v10, v14, v0}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    goto :goto_14

    :cond_38
    move/from16 v18, v0

    const v0, -0x15a7f4

    :goto_14
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u2022 "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v24, :cond_39

    const v9, -0x2458c

    goto :goto_15

    :cond_39
    const v9, -0x3dbef4

    :goto_15
    invoke-static {v5, v10, v0, v9}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    add-int/lit8 v8, v8, 0x1

    :goto_16
    add-int/lit8 v4, v4, 0x1

    move/from16 v0, v18

    goto :goto_12

    :cond_3a
    move/from16 v18, v0

    if-nez v8, :cond_3b

    if-nez v18, :cond_3b

    iget-boolean v0, v3, Lqrfix/SmartAnalyzer$UrlReport;->isAlipay:Z

    if-nez v0, :cond_3b

    const-string v0, "\ud83d\udee1\ufe0f \u79bb\u7ebf\u5b89\u5168\u68c0\u6d4b\uff1aHTTPS \u6b63\u5e38\u94fe\u63a5"

    const v1, -0xe35490

    invoke-static {v5, v10, v0, v1}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    :cond_3b
    invoke-static {v5}, Lqrfix/SmartAnalyzer;->hasInternetPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3c

    const-string v1, "\ud83d\udcf4 \u7eaf\u79bb\u7ebf\u7248\uff1a\u70b9\u51fb\u5c06\u7531\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00\uff0c\u672c\u5e94\u7528\u4e0d\u53d1\u8d77\u4efb\u4f55\u7f51\u7edc\u8bf7\u6c42\u3002"

    invoke-static {v5, v10, v1, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_3c
    iget v1, v3, Lqrfix/SmartAnalyzer$UrlReport;->strippedCount:I

    if-lez v1, :cond_3d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2728 \u5df2\u8bc6\u522b "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->strippedCount:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u4e2a\u8ffd\u8e2a\u53c2\u6570\uff0c\u51c0\u5316\u540e\uff1a\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lqrfix/SmartAnalyzer$UrlReport;->cleanedUrl:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_3d
    if-nez v0, :cond_3f

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u590d\u5236\u5e72\u51c0\u94fe\u63a5"

    new-instance v4, Lqrfix/ScanResultEnhancer$21;

    invoke-direct {v4, v5, v3}, Lqrfix/ScanResultEnhancer$21;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    const v14, -0xe35490

    invoke-static {v5, v1, v14, v4}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v1, v3, Lqrfix/SmartAnalyzer$UrlReport;->strippedCount:I

    if-lez v1, :cond_3e

    const-string v1, "\u6d4f\u89c8\u5668\u6253\u5f00\u51c0\u5316\u94fe\u63a5"

    goto :goto_17

    :cond_3e
    const-string v1, "\u6d4f\u89c8\u5668\u6253\u5f00"

    :goto_17
    new-instance v4, Lqrfix/ScanResultEnhancer$22;

    invoke-direct {v4, v5, v3}, Lqrfix/ScanResultEnhancer$22;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    const v3, -0xc47d0a

    invoke-static {v5, v1, v3, v4}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_18

    :cond_3f
    iget v0, v3, Lqrfix/SmartAnalyzer$UrlReport;->strippedCount:I

    if-lez v0, :cond_40

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u6253\u5f00\u51c0\u5316\u94fe\u63a5"

    new-instance v4, Lqrfix/ScanResultEnhancer$23;

    invoke-direct {v4, v5, v3}, Lqrfix/ScanResultEnhancer$23;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    const v14, -0xe35490

    invoke-static {v5, v1, v14, v4}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u590d\u5236\u51c0\u5316\u94fe\u63a5"

    new-instance v4, Lqrfix/ScanResultEnhancer$24;

    invoke-direct {v4, v5, v3}, Lqrfix/ScanResultEnhancer$24;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    const v3, -0xc47d0a

    invoke-static {v5, v1, v3, v4}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_18

    :cond_40
    if-eqz v18, :cond_41

    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u590d\u5236\u539f\u94fe\u63a5\uff08\u52ff\u8bbf\u95ee\uff09"

    new-instance v4, Lqrfix/ScanResultEnhancer$25;

    invoke-direct {v4, v5, v3}, Lqrfix/ScanResultEnhancer$25;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$UrlReport;)V

    const v3, -0x9b8b75

    invoke-static {v5, v1, v3, v4}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_41
    :goto_18
    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_42
    if-nez v0, :cond_49

    invoke-static {v6}, Lqrfix/SmartAnalyzer;->analyzeTechText(Ljava/lang/String;)Lqrfix/SmartAnalyzer$TechInfo;

    move-result-object v0

    if-eqz v2, :cond_43

    iget-boolean v2, v0, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    if-eqz v2, :cond_43

    const/4 v8, 0x0

    iput-boolean v8, v0, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    iput-object v11, v0, Lqrfix/SmartAnalyzer$TechInfo;->base64Decoded:Ljava/lang/String;

    :cond_43
    invoke-virtual {v0}, Lqrfix/SmartAnalyzer$TechInfo;->hasAny()Z

    move-result v2

    if-eqz v2, :cond_49

    const-string v1, "\ud83e\udde9 \u6280\u672f\u6587\u672c\u667a\u80fd\u8bc6\u522b"

    const v2, -0xf76e4e

    invoke-static {v5, v10, v1, v2}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    iget-boolean v1, v0, Lqrfix/SmartAnalyzer$TechInfo;->isJson:Z

    if-eqz v1, :cond_44

    const-string v1, "\u2022 \u68c0\u6d4b\u5230 JSON\uff08\u53ef\u683c\u5f0f\u5316\u67e5\u770b\uff09"

    invoke-static {v5, v10, v1, v12}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_44
    iget-boolean v1, v0, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    const/16 v2, 0x50

    if-eqz v1, :cond_46

    iget-object v1, v0, Lqrfix/SmartAnalyzer$TechInfo;->base64Decoded:Ljava/lang/String;

    const-string v3, "\n"

    const-string v4, " "

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_45

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_45
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2022 \u68c0\u6d4b\u5230 Base64 \u7f16\u7801\u6587\u672c\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_46
    iget-boolean v1, v0, Lqrfix/SmartAnalyzer$TechInfo;->isUrlEncoded:Z

    if-eqz v1, :cond_48

    iget-object v1, v0, Lqrfix/SmartAnalyzer$TechInfo;->urlDecoded:Ljava/lang/String;

    const-string v3, "\n"

    const-string v4, " "

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_47

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2022 \u68c0\u6d4b\u5230 URL \u7f16\u7801\u6587\u672c\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v10, v1, v13}, Lqrfix/ScanResultEnhancer;->addInfoLine(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    :cond_48
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u683c\u5f0f\u5316 / \u89e3\u7801\u67e5\u770b"

    new-instance v3, Lqrfix/ScanResultEnhancer$26;

    invoke-direct {v3, v5, v0}, Lqrfix/ScanResultEnhancer$26;-><init>(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V

    const v0, -0xf76e4e

    invoke-static {v5, v2, v0, v3}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v11, 0x1

    goto :goto_19

    :cond_49
    move v11, v1

    :goto_19
    if-nez v11, :cond_4a

    const-string v0, "\u2728 \u5feb\u6377\u5de5\u5177"

    const v14, -0xe35490

    invoke-static {v5, v10, v0, v14}, Lqrfix/ScanResultEnhancer;->addHeader(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    :cond_4a
    invoke-static {v5}, Lqrfix/ScanResultEnhancer;->makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u7f8e\u5316 / \u5bfc\u51fa\u9ad8\u6e05\u7801"

    new-instance v2, Lqrfix/ScanResultEnhancer$27;

    invoke-direct {v2, v5, v6}, Lqrfix/ScanResultEnhancer$27;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const v3, -0xf08992

    invoke-static {v5, v1, v3, v2}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u590d\u5236\u539f\u6587"

    new-instance v2, Lqrfix/ScanResultEnhancer$28;

    invoke-direct {v2, v5, v6}, Lqrfix/ScanResultEnhancer$28;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const v3, -0xb8aa97

    invoke-static {v5, v1, v3, v2}, Lqrfix/ScanResultEnhancer;->makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->setVisibility(I)V

    invoke-virtual {v7, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    :cond_4b
    :goto_1a
    return-void
.end method

.method private static joinList(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static makeActionBtn(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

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

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, p1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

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

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static makeBtnRow(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v2, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private static showTechDialog(Landroid/app/Activity;Lqrfix/SmartAnalyzer$TechInfo;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p1, Lqrfix/SmartAnalyzer$TechInfo;->isJson:Z

    const-string v2, "\n\n"

    if-eqz v1, :cond_0

    const-string v1, "\u3010JSON \u683c\u5f0f\u5316\u3011\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lqrfix/SmartAnalyzer$TechInfo;->jsonPretty:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-boolean v1, p1, Lqrfix/SmartAnalyzer$TechInfo;->isBase64:Z

    if-eqz v1, :cond_1

    const-string v1, "\u3010Base64 \u89e3\u7801\u3011\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lqrfix/SmartAnalyzer$TechInfo;->base64Decoded:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-boolean v1, p1, Lqrfix/SmartAnalyzer$TechInfo;->isUrlEncoded:Z

    if-eqz v1, :cond_2

    const-string v1, "\u3010URL \u89e3\u7801\u3011\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lqrfix/SmartAnalyzer$TechInfo;->urlDecoded:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "\u6ca1\u6709\u53ef\u5c55\u793a\u7684\u89e3\u7801\u7ed3\u679c"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_3
    invoke-static {p0}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v0, :cond_4

    const v0, -0x1a1815

    goto :goto_0

    :cond_4
    const v0, -0xeee7d9

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u683c\u5f0f\u5316 / \u89e3\u7801\u7ed3\u679c"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lqrfix/ScanResultEnhancer$29;

    invoke-direct {v1, p0, p1}, Lqrfix/ScanResultEnhancer$29;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const-string p0, "\u590d\u5236\u7ed3\u679c"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u5173\u95ed"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
