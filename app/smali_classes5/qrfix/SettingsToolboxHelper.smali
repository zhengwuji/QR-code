.class public final Lqrfix/SettingsToolboxHelper;
.super Ljava/lang/Object;
.source "SettingsToolboxHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0

    invoke-static {p0, p1}, Lqrfix/SettingsToolboxHelper;->showRetentionPicker(Landroid/content/Context;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lqrfix/SettingsToolboxHelper;->showDomainBlacklistDialog(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lqrfix/SettingsToolboxHelper;->showEncryptedBackupInfo(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$300(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lqrfix/SettingsToolboxHelper;->retentionLabel(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41780000    # 15.5f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x0

    invoke-virtual {v4, p2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41480000    # 12.5f

    invoke-virtual {p5, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x40400000    # 3.0f

    invoke-static {p0, p3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 p6, 0x41000000    # 8.0f

    invoke-static {p0, p6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p6

    invoke-virtual {p5, v1, p3, p6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p3, p2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const p0, -0xff4992

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p7, :cond_0

    invoke-virtual {v0, p7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p3
.end method

.method private static addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V
    .locals 2

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v1, -0x1

    invoke-direct {p2, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41780000    # 15.5f

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x0

    invoke-virtual {v4, p2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41480000    # 12.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p2, p6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x40400000    # 3.0f

    invoke-static {p0, p3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 p5, 0x41000000    # 8.0f

    invoke-static {p0, p5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p5

    invoke-virtual {p2, v1, p3, p5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/Switch;

    invoke-direct {p2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p4}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {p2, p7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static attachToCreateResult(Landroid/app/Activity;)V
    .locals 6

    const-string v0, "qrfix_beautify_btn"

    const-string v1, "id"

    if-nez p0, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "ll_top_bar"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    :goto_0
    instance-of v4, v2, Landroid/view/ViewGroup;

    if-nez v4, :cond_2

    goto/16 :goto_2

    :cond_2
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_3

    goto/16 :goto_2

    :cond_3
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v0, "\u2728 \u7f8e\u5316 / \u6761\u7801"

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, -0x1

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x1

    invoke-virtual {v4, v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v0, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0x33ffffff

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "iv_close"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v1, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    if-eqz v0, :cond_4

    const/4 v3, 0x6

    invoke-virtual {v1, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v3, 0x8

    invoke-virtual {v1, v3, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_1

    :cond_4
    const/16 v0, 0xf

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_1
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lqrfix/SettingsToolboxHelper$18;

    invoke-direct {v0, p0}, Lqrfix/SettingsToolboxHelper$18;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_2
    return-void
.end method

.method public static attachToSettings(Landroid/view/View;)V
    .locals 15

    const-string v0, "qrfix_settings_toolbox"

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-static {p0}, Lqrfix/SettingsToolboxHelper;->findScrollView(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_4

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual {p0, v3}, Landroid/widget/ScrollView;->removeView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v12, -0x1

    invoke-direct {v0, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    const v3, -0xe1ddd8

    goto :goto_0

    :cond_4
    move v3, v12

    :goto_0
    if-eqz v0, :cond_5

    const v5, -0x111112

    goto :goto_1

    :cond_5
    const v5, -0xe4e4e5

    :goto_1
    move v7, v5

    if-eqz v0, :cond_6

    const v5, -0x6b5c48

    goto :goto_2

    :cond_6
    const v5, -0x808081

    :goto_2
    move v8, v5

    if-eqz v0, :cond_7

    const v0, -0xd2ccc5

    goto :goto_3

    :cond_7
    const v0, -0x1f190f

    :goto_3
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u589e\u5f3a\u529f\u80fd\u4e0e\u9690\u79c1\u5de5\u5177\u7bb1"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v6, -0xff4992

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v2, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v2, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v2, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v5, v9, v1, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v5, v3

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v2, v9}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v4, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {v2, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v1, v1, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v2, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v2, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v1, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v4, "\u8fde\u7eed\u626b\u7801\u6a21\u5f0f"

    const-string v5, "\u626b\u5b8c\u4e0d\u4e2d\u65ad\u53d6\u666f\uff0c\u81ea\u52a8\u9632\u6296\u8fde\u7eed\u91c7\u96c6"

    invoke-static {v2}, Lqrfix/QrConfig;->isContinuous(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$1;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$1;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u8fde\u7eed\u626b\u7801\u540c\u7801\u53bb\u91cd"

    const-string v5, "\u672c\u6b21\u8fde\u626b\u4e2d\u81ea\u52a8\u8df3\u8fc7\u5df2\u626b\u8fc7\u7684\u76f8\u540c\u7801"

    invoke-static {v2}, Lqrfix/QrConfig;->isContinuousDedup(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$2;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$2;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u65e0\u75d5\u626b\u7801\u6a21\u5f0f"

    const-string v5, "\u5f00\u542f\u540e\u626b\u7801\u4e0d\u4fdd\u5b58\u81f3\u672c\u5730\u5386\u53f2\u6570\u636e\u5e93"

    invoke-static {v2}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$3;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$3;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u5386\u53f2\u81ea\u52a8\u4fdd\u7559\u5468\u671f"

    const-string v5, "\u5230\u671f\u81ea\u52a8\u6e05\u7406\u666e\u901a\u8bb0\u5f55\uff08\u6536\u85cf\u9879\u6c38\u4e0d\u5220\uff09"

    invoke-static {v2}, Lqrfix/QrConfig;->getRetentionDays(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Lqrfix/SettingsToolboxHelper;->retentionLabel(I)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    new-instance v5, Lqrfix/SettingsToolboxHelper$4;

    invoke-direct {v5, v2, v1}, Lqrfix/SettingsToolboxHelper$4;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u5386\u53f2\u9690\u79c1\u9501"

    const-string v5, "\u8fdb\u5165\u9ad8\u7ea7\u5386\u53f2\u7ba1\u7406\u65f6\u6821\u9a8c\u6307\u7eb9 / \u9501\u5c4f\u5bc6\u7801"

    invoke-static {v2}, Lqrfix/QrConfig;->isHistoryLockEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$5;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$5;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u6781\u901f\u7ed3\u679c\u5f39\u7a97"

    const-string v5, "\u5355\u56fe\u5206\u4eab / \u6587\u672c\u76f4\u51fa\u5f39\u7a97\u7ed3\u679c\uff0c\u4e0d\u8df3\u8f6c\u8be6\u60c5\u9875"

    invoke-static {v2}, Lqrfix/QrConfig;->isQuickPopupEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$6;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$6;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u4e00\u7ef4\u7a84\u6846\u8f85\u52a9"

    const-string v5, "\u626b\u7801\u754c\u9762\u663e\u793a\u6a2a\u5411\u7eff\u6846\uff0c\u65b9\u4fbf\u5bf9\u51c6\u5feb\u9012\u5355 / \u6761\u7801"

    invoke-static {v2}, Lqrfix/QrConfig;->is1dFrameEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$7;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$7;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u6697\u5149\u73af\u5883\u63d0\u793a"

    const-string v5, "\u7167\u5ea6\u4f4e\u4e8e 15 lux \u65f6\u63d0\u793a\u4e00\u952e\u5f00\u542f\u624b\u7535\u7b52"

    invoke-static {v2}, Lqrfix/QrConfig;->isLowLightHintEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$8;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$8;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u626b\u7801\u9707\u52a8\u53cd\u9988"

    const-string v5, "\u8bc6\u522b\u5230\u7ed3\u679c\u65f6\u8f7b\u9707\u63d0\u793a\uff08\u9700\u8bbe\u5907\u652f\u6301\uff09"

    invoke-static {v2}, Lqrfix/QrConfig;->isVibrateEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$9;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$9;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u63d0\u793a\u97f3\u5f00\u5173"

    const-string v5, "\u8bc6\u522b\u6210\u529f\u65f6\u64ad\u653e\u77ed\u4fc3\u63d0\u793a\u97f3"

    invoke-static {v2}, Lqrfix/QrConfig;->isBeepHintEnabled(Landroid/content/Context;)Z

    move-result v6

    new-instance v9, Lqrfix/SettingsToolboxHelper$10;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$10;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addSwitchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZIILandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u57df\u540d\u9632\u9493\u9c7c\u9ed1\u540d\u5355"

    const-string v5, "\u81ea\u5b9a\u4e49\u62e6\u622a / \u9ad8\u4eae\u53ef\u7591\u4e3b\u57df\u540d\uff08\u5982 alipay.com.evil.com\uff09"

    const-string v6, "\u7ba1\u7406 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$11;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$11;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u672c\u5730 2FA \u9a8c\u8bc1\u5668"

    const-string v5, "\u79bb\u7ebf\u5b9e\u65f6\u52a8\u6001\u53e3\u4ee4\uff0c\u7ba1\u7406\u5df2\u4fdd\u5b58\u7684 otpauth \u6761\u76ee"

    const-string v6, "\u6253\u5f00 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$12;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$12;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u52a0\u5bc6\u5907\u4efd\u8bf4\u660e"

    const-string v5, "PBKDF2-HmacSHA256 100k \u6b21 + AES-256-GCM \u672c\u5730\u52a0\u5bc6"

    const-string v6, "\u67e5\u770b \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$13;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$13;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u4e8c\u7ef4\u7801\u7f8e\u5316 & \u4e00\u7ef4\u6761\u7801\u5de5\u4f5c\u5ba4"

    const-string v5, "\u914d\u8272 / \u5706\u70b9 / \u4e2d\u5fc3 Logo / Code128 / EAN-13 / Code39"

    const-string v6, "\u6253\u5f00 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$14;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$14;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u9ad8\u7ea7\u5386\u53f2\u7ba1\u7406\u4e0e\u5907\u4efd\u6062\u590d"

    const-string v5, "\u641c\u7d22 / \u5206\u7c7b\u7b5b\u9009 / \u6536\u85cf\u7f6e\u9876 / \u5907\u6ce8 / CSV & JSON"

    const-string v6, "\u6253\u5f00 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$15;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$15;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u76f8\u518c\u6279\u91cf\u8bc6\u56fe\uff08\u957f\u56fe/\u53cd\u8272\u589e\u5f3a\uff09"

    const-string v5, "\u591a\u9009\u56fe\u7247\u5e76\u53d1\u8bc6\u522b\uff0c\u652f\u6301\u957f\u622a\u56fe\u5207\u7247\u4e0e\u53cd\u8272\u4e8c\u7ef4\u7801"

    const-string v6, "\u6253\u5f00 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$16;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$16;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-static {v2, v3, v0}, Lqrfix/SettingsToolboxHelper;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v4, "\u526a\u8d34\u677f\u4e00\u952e\u751f\u7801"

    const-string v5, "\u76f4\u63a5\u5c06\u5f53\u524d\u526a\u8d34\u677f\u6587\u672c\u751f\u6210\u4e8c\u7ef4\u7801"

    const-string v6, "\u751f\u6210 \u203a"

    new-instance v9, Lqrfix/SettingsToolboxHelper$17;

    invoke-direct {v9, v2}, Lqrfix/SettingsToolboxHelper$17;-><init>(Landroid/content/Context;)V

    invoke-static/range {v2 .. v9}, Lqrfix/SettingsToolboxHelper;->addActionRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v12, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v10, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_8
    :goto_4
    return-void
.end method

.method private static findScrollView(Landroid/view/View;)Landroid/widget/ScrollView;
    .locals 2

    instance-of v0, p0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ScrollView;

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lqrfix/SettingsToolboxHelper;->findScrollView(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static retentionLabel(I)Ljava/lang/String;
    .locals 1

    if-gtz p0, :cond_0

    const-string p0, "\u6c38\u4e45\u4fdd\u7559"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u5929"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static showDomainBlacklistDialog(Landroid/content/Context;)V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v2, 0x20001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    invoke-static {p0}, Lqrfix/QrConfig;->getDomainBlacklist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_1

    move v4, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    if-lez v4, :cond_0

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "\u6bcf\u884c\u4e00\u4e2a\u57df\u540d\uff0c\u4f8b\u5982\uff1a\nalipay.com.evil.com\nevil-bank.cn"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u57df\u540d\u9632\u9493\u9c7c\u9ed1\u540d\u5355"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u626b\u7801\u7ed3\u679c\u4e3a URL \u65f6\uff0c\u82e5\u4e3b\u57df\u540d\u547d\u4e2d\u6b64\u5217\u8868\u5c06\u7ea2\u8272\u544a\u8b66\u3002"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u4fdd\u5b58"

    new-instance v4, Lqrfix/SettingsToolboxHelper$19;

    invoke-direct {v4, v1, p0}, Lqrfix/SettingsToolboxHelper$19;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v1, "\u6253\u5f00\u9ed1\u540d\u5355\u8bbe\u7f6e\u5931\u8d25"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static showEncryptedBackupInfo(Landroid/content/Context;)V
    .locals 2

    :try_start_0
    const-string v0, "\u9ad8\u7ea7\u5386\u53f2\u7ba1\u7406 \u2192 \u52a0\u5bc6\u5907\u4efd\uff1a\n\u2022 \u5bc6\u94a5\u6d3e\u751f\uff1aPBKDF2WithHmacSHA256\uff0c100,000 \u6b21\u8fed\u4ee3\uff0c\u968f\u673a 16 \u5b57\u8282\u76d0\n\u2022 \u52a0\u5bc6\u7b97\u6cd5\uff1aAES-256-GCM\uff0c12 \u5b57\u8282\u968f\u673a IV\uff0c128-bit \u6807\u7b7e\n\u2022 \u8f93\u51fa\u4fe1\u5c01 JSON\uff1a{\"qrfix_encrypted\":true,\"v\":1,\"iter\":100000,\"salt\":\"...\",\"iv\":\"...\",\"ct\":\"...\"}\n\u2022 \u517c\u5bb9\u5bfc\u5165\u65e7\u7248\u660e\u6587 JSON \u5907\u4efd\uff1b\u53e3\u4ee4\u9519\u8bef\u5c06\u62d2\u7edd\u5bfc\u5165\n\u2022 \u5168\u90e8\u5728\u672c\u5730\u5b8c\u6210\uff0c\u4e0d\u4e0a\u4f20\u4efb\u4f55\u6570\u636e"

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "\u52a0\u5bc6\u5907\u4efd\u8bf4\u660e"

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u77e5\u9053\u4e86"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static showRetentionPicker(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 5

    const-string v0, "\u4ec5\u4fdd\u7559\u6700\u8fd1 30 \u5929"

    const-string v1, "\u7acb\u5373\u6e05\u7406 7 \u5929\u524d\u8bb0\u5f55"

    const-string v2, "\u6c38\u4e45\u4fdd\u7559"

    const-string v3, "\u4ec5\u4fdd\u7559\u6700\u8fd1 7 \u5929"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1e

    const/4 v2, -0x7

    const/4 v3, 0x0

    const/4 v4, 0x7

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5386\u53f2\u8bb0\u5f55\u4fdd\u7559\u7b56\u7565"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lqrfix/SettingsToolboxHelper$20;

    invoke-direct {v3, v1, p0, p1}, Lqrfix/SettingsToolboxHelper$20;-><init>([ILandroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
