.class public final Lqrfix/ScanOverlayManager;
.super Ljava/lang/Object;
.source "ScanOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lqrfix/ScanOverlayManager$GuideFrameView;
    }
.end annotation


# static fields
.field private static sContBtn:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static sCtx:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static sGuide1d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sIncogBtn:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static sLowLightCapsule:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static sSessionBtn:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static sToneGen:Landroid/media/ToneGenerator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sContBtn:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sSessionBtn:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sIncogBtn:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sCtx:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sGuide1d:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sLowLightCapsule:Ljava/lang/ref/WeakReference;

    sput-object v1, Lqrfix/ScanOverlayManager;->sToneGen:Landroid/media/ToneGenerator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/widget/TextView;ZZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    return-void
.end method

.method static synthetic access$100(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lqrfix/ScanOverlayManager;->toggleZoom12(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V

    return-void
.end method

.method static synthetic access$200(Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lqrfix/ScanOverlayManager;->toggleNativeFlashlight(Landroid/view/View;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lqrfix/ScanOverlayManager;->sLowLightCapsule:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    sput-object p0, Lqrfix/ScanOverlayManager;->sLowLightCapsule:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private static attach1dGuide(Landroid/view/ViewGroup;Landroid/content/Context;)V
    .locals 10

    const-string v0, "qrfix_1d_guide"

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x33000000

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setClickable(Z)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v5, v7, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x43040000    # 132.0f

    invoke-static {p1, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lqrfix/ScanOverlayManager$GuideFrameView;

    invoke-direct {v5, p1}, Lqrfix/ScanOverlayManager$GuideFrameView;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41900000    # 18.0f

    invoke-static {p1, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {p1, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p1, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-static {p1, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setClickable(Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3faccccd    # 1.35f

    invoke-direct {p1, v7, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, v7, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lqrfix/ScanOverlayManager;->sGuide1d:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static attachToScanFragment(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "id"

    const-string v2, "qrfix_scan_overlay"

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lqrfix/ScanOverlayManager;->sCtx:Ljava/lang/ref/WeakReference;

    :try_start_0
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V

    return-void

    :cond_1
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-nez v3, :cond_2

    goto/16 :goto_3

    :cond_2
    move-object v3, v0

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "zoom_seekbar"

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v1, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "zoom_container"

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v1, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_3

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    move-object v5, v1

    :try_start_1
    invoke-static {v8}, Lqrfix/QrConfig;->is1dFrameEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {v3, v8}, Lqrfix/ScanOverlayManager;->attach1dGuide(Landroid/view/ViewGroup;Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_4
    :try_start_2
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v7, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x51

    iput v9, v7, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v12, 0x42e40000    # 114.0f

    invoke-static {v8, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v7, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v7, "\u8fde\u626b: \u5173"

    invoke-static {v8, v7, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    const-string v12, "\u6e05\u5355(0)"

    invoke-static {v8, v12, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v12

    const/16 v13, 0x8

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v14, "\u65e0\u75d5: \u5173"

    invoke-static {v8, v14, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v14

    const-string v15, "\u6279\u91cf\u8bc6\u56fe"

    invoke-static {v8, v15, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v15

    new-instance v10, Ljava/lang/ref/WeakReference;

    invoke-direct {v10, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v10, Lqrfix/ScanOverlayManager;->sContBtn:Ljava/lang/ref/WeakReference;

    new-instance v10, Ljava/lang/ref/WeakReference;

    invoke-direct {v10, v12}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v10, Lqrfix/ScanOverlayManager;->sSessionBtn:Ljava/lang/ref/WeakReference;

    new-instance v10, Ljava/lang/ref/WeakReference;

    invoke-direct {v10, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v10, Lqrfix/ScanOverlayManager;->sIncogBtn:Ljava/lang/ref/WeakReference;

    new-instance v10, Lqrfix/ScanOverlayManager$1;

    invoke-direct {v10, v8}, Lqrfix/ScanOverlayManager$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Lqrfix/ScanOverlayManager$2;

    invoke-direct {v10, v8}, Lqrfix/ScanOverlayManager$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Lqrfix/ScanOverlayManager$3;

    invoke-direct {v10, v8}, Lqrfix/ScanOverlayManager$3;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Lqrfix/ScanOverlayManager$4;

    invoke-direct {v10, v8}, Lqrfix/ScanOverlayManager$4;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    if-eqz v5, :cond_7

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v6, 0x42940000    # 74.0f

    invoke-static {v8, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "1x"

    const-string v6, "2x"

    const-string v7, "3x"

    filled-new-array {v4, v6, v7}, [Ljava/lang/String;

    move-result-object v12

    const/16 v4, 0x8c

    const/16 v6, 0x42

    filled-new-array {v2, v6, v4}, [I

    move-result-object v6

    const/4 v14, 0x3

    new-array v9, v14, [Landroid/widget/TextView;

    move v7, v2

    :goto_1
    if-ge v7, v14, :cond_6

    aget-object v4, v12, v7

    if-nez v7, :cond_5

    const/4 v15, 0x1

    goto :goto_2

    :cond_5
    move v15, v2

    :goto_2
    invoke-static {v8, v4, v15}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v15

    aput-object v15, v9, v7

    new-instance v4, Lqrfix/ScanOverlayManager$5;

    invoke-direct/range {v4 .. v9}, Lqrfix/ScanOverlayManager$5;-><init>(Landroid/widget/SeekBar;[IILandroid/content/Context;[Landroid/widget/TextView;)V

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    const-string v4, "1x\u21c42x"

    invoke-static {v8, v4, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    new-instance v7, Landroid/view/GestureDetector;

    new-instance v12, Lqrfix/ScanOverlayManager$6;

    invoke-direct {v12, v5, v9, v6}, Lqrfix/ScanOverlayManager$6;-><init>(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V

    invoke-direct {v7, v8, v12}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    new-instance v12, Lqrfix/ScanOverlayManager$7;

    invoke-direct {v12, v5, v9, v6}, Lqrfix/ScanOverlayManager$7;-><init>(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lqrfix/ScanOverlayManager$8;

    invoke-direct {v5, v7}, Lqrfix/ScanOverlayManager$8;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_7
    :try_start_3
    const-string v4, "\u6697\u5149\u73af\u5883 \u00b7 \u70b9\u6211\u5f00\u706f"

    invoke-static {v8, v4, v2}, Lqrfix/ScanOverlayManager;->makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x31

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v5, 0x429c0000    # 78.0f

    invoke-static {v8, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v4, Lqrfix/ScanOverlayManager$9;

    invoke-direct {v4, v0, v8, v2}, Lqrfix/ScanOverlayManager$9;-><init>(Landroid/view/View;Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lqrfix/ScanOverlayManager;->sLowLightCapsule:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-static {v8, v1, v2}, Lqrfix/ScanOverlayManager;->registerLightSensor(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :try_start_4
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lqrfix/ScanOverlayManager;->refreshStatusBar()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :cond_8
    :goto_3
    return-void
.end method

.method private static makePill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v0, p2, v2}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    return-object v0
.end method

.method public static playBeepIfEnabled(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {p0}, Lqrfix/QrConfig;->isBeepHintEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lqrfix/ScanOverlayManager;->sToneGen:Landroid/media/ToneGenerator;

    if-nez p0, :cond_2

    new-instance p0, Landroid/media/ToneGenerator;

    const/4 v0, 0x5

    const/16 v1, 0x37

    invoke-direct {p0, v0, v1}, Landroid/media/ToneGenerator;-><init>(II)V

    sput-object p0, Lqrfix/ScanOverlayManager;->sToneGen:Landroid/media/ToneGenerator;

    :cond_2
    sget-object p0, Lqrfix/ScanOverlayManager;->sToneGen:Landroid/media/ToneGenerator;

    const/16 v0, 0x18

    const/16 v1, 0x5a

    invoke-virtual {p0, v0, v1}, Landroid/media/ToneGenerator;->startTone(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static refreshStatusBar()V
    .locals 11

    sget-object v0, Lqrfix/ScanOverlayManager;->sCtx:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sget-object v1, Lqrfix/ScanOverlayManager;->sContBtn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget-object v2, Lqrfix/ScanOverlayManager;->sSessionBtn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    sget-object v3, Lqrfix/ScanOverlayManager;->sIncogBtn:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-static {v0}, Lqrfix/QrConfig;->isContinuous(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v0}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result v5

    invoke-static {}, Lqrfix/QrConfig;->getSessionCount()I

    move-result v6

    const/4 v7, 0x0

    if-eqz v1, :cond_2

    if-eqz v4, :cond_1

    const-string v8, "\u8fde\u626b: \u5f00"

    goto :goto_0

    :cond_1
    const-string v8, "\u8fde\u626b: \u5173"

    :goto_0
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, v1, v4, v7}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    :cond_2
    const/4 v1, 0x1

    const/16 v8, 0x8

    if-eqz v2, :cond_6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u5df2\u626b("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v4, :cond_4

    if-lez v6, :cond_3

    goto :goto_1

    :cond_3
    move v4, v8

    goto :goto_2

    :cond_4
    :goto_1
    move v4, v7

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    if-lez v6, :cond_5

    move v4, v1

    goto :goto_3

    :cond_5
    move v4, v7

    :goto_3
    invoke-static {v0, v2, v4, v7}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    :cond_6
    if-eqz v3, :cond_8

    if-eqz v5, :cond_7

    const-string v2, "\u65e0\u75d5: \u5f00"

    goto :goto_4

    :cond_7
    const-string v2, "\u65e0\u75d5: \u5173"

    :goto_4
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, v3, v5, v1}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    :cond_8
    sget-object v1, Lqrfix/ScanOverlayManager;->sGuide1d:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_a

    invoke-static {v0}, Lqrfix/QrConfig;->is1dFrameEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5

    :cond_9
    move v7, v8

    :goto_5
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    :goto_6
    return-void
.end method

.method private static registerLightSensor(Landroid/content/Context;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 3

    :try_start_0
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lqrfix/ScanOverlayManager$10;

    invoke-direct {v2, p2, p0}, Lqrfix/ScanOverlayManager$10;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    const/4 p0, 0x3

    invoke-virtual {v0, v2, v1, p0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    new-instance p0, Lqrfix/ScanOverlayManager$11;

    invoke-direct {p0, v0, v2, p2}, Lqrfix/ScanOverlayManager$11;-><init>(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/widget/TextView;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static showContinuousSessionDialog(Landroid/content/Context;)V
    .locals 6

    invoke-static {}, Lqrfix/QrConfig;->getSessionScans()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lqrfix/QrConfig;->isContinuousDedup(Landroid/content/Context;)Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u672c\u6b21\u8fde\u626b\u6682\u65e0\u8bb0\u5f55\u3002\n\u5f00\u542f\u300c\u8fde\u626b\u300d\u540e\u5bf9\u51c6\u591a\u4e2a\u7801\u5373\u53ef\u81ea\u52a8\u8fde\u7eed\u91c7\u96c6\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqrfix/QrConfig$SessionScan;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ". ["

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v4, Lqrfix/QrConfig$SessionScan;->format:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "] "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v4, Lqrfix/QrConfig$SessionScan;->raw:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    :goto_1
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u672c\u6b21\u8fde\u7eed\u626b\u7801 ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u6761) \u00b7 \u540c\u7801\u53bb\u91cd:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_2

    const-string v5, "\u5f00"

    goto :goto_2

    :cond_2
    const-string v5, "\u5173"

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lqrfix/ScanOverlayManager$12;

    invoke-direct {v2, v0, p0}, Lqrfix/ScanOverlayManager$12;-><init>(Ljava/util/List;Landroid/content/Context;)V

    const-string v0, "\u590d\u5236\u5168\u90e8"

    invoke-virtual {v3, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    if-eqz v1, :cond_3

    const-string v0, "\u5173\u95ed\u53bb\u91cd"

    goto :goto_3

    :cond_3
    const-string v0, "\u5f00\u542f\u53bb\u91cd"

    :goto_3
    new-instance v2, Lqrfix/ScanOverlayManager$13;

    invoke-direct {v2, p0, v1}, Lqrfix/ScanOverlayManager$13;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v3, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lqrfix/ScanOverlayManager$14;

    invoke-direct {v0, p0}, Lqrfix/ScanOverlayManager$14;-><init>(Landroid/content/Context;)V

    const-string p0, "\u6e05\u7a7a\u672c\u6b21"

    invoke-virtual {v3, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    const p2, -0x2284b201

    goto :goto_0

    :cond_0
    const p2, -0x22e35490

    :goto_0
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    const p2, -0x77000001

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_1

    :cond_1
    const/high16 p2, -0x78000000

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p0

    const p2, 0x44ffffff    # 2047.9999f

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static toggleNativeFlashlight(Landroid/view/View;Landroid/content/Context;)V
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "btn_flashlight"

    const-string v2, "flashlight_btn"

    const-string v3, "flashlight"

    const-string v4, "btn_flash"

    const-string v5, "flash_btn"

    const-string v6, "torch_btn"

    const-string v7, "btn_torch"

    const-string v8, "iv_flashlight"

    const-string v9, "iv_flash"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    move v2, v0

    :goto_0
    const/16 v3, 0x9

    if-ge v2, v3, :cond_1

    aget-object v3, v1, v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->performClick()Z

    return-void

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "\u8bf7\u5728\u626b\u7801\u754c\u9762\u70b9\u53f3\u4e0a\u89d2\u624b\u7535\u7b52\u6309\u94ae"

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    :try_start_1
    const-string p0, "\u5f00\u542f\u624b\u7535\u7b52\u5931\u8d25"

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private static toggleZoom12(Landroid/widget/SeekBar;[Landroid/widget/TextView;[I)V
    .locals 5

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    const/16 v1, 0x28

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    aget p2, p2, v0

    invoke-virtual {p0, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p0

    move p2, v3

    :goto_1
    array-length v1, p1

    if-ge p2, v1, :cond_3

    aget-object v1, p1, p2

    if-eqz v1, :cond_2

    if-ne p2, v0, :cond_1

    move v4, v2

    goto :goto_2

    :cond_1
    move v4, v3

    :goto_2
    invoke-static {p0, v1, v4, v3}, Lqrfix/ScanOverlayManager;->stylePill(Landroid/content/Context;Landroid/widget/TextView;ZZ)V

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static vibrateFeedback(Landroid/content/Context;)V
    .locals 5

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {p0}, Lqrfix/QrConfig;->isVibrateEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    :try_start_1
    const-string v0, "vibrator_manager"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, v0

    :catchall_0
    :cond_2
    if-nez v2, :cond_3

    :try_start_2
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Landroid/os/Vibrator;

    :cond_3
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    const-wide/16 v3, 0x23

    if-lt p0, v0, :cond_5

    const/4 p0, -0x1

    invoke-static {v3, v4, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    :cond_5
    invoke-virtual {v2, v3, v4}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_6
    :goto_0
    return-void
.end method
