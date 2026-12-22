.class public Lqrfix/QrStudioActivity;
.super Landroid/app/Activity;
.source "QrStudioActivity.java"


# static fields
.field private static final BARCODE_FIELDS:[Ljava/lang/String;

.field private static final BARCODE_HINTS:[Ljava/lang/String;

.field private static final BARCODE_NAMES:[Ljava/lang/String;

.field private static final BARCODE_SAMPLES:[Ljava/lang/String;

.field private static final COLOR_NAMES:[Ljava/lang/String;

.field private static final COLOR_VALS:[I

.field private static final REQ_PICK_LOGO:I = 0x1c85


# instance fields
.field private final barcodeChips:[Landroid/widget/TextView;

.field private barcodeIdx:I

.field private barcodeOptionsBox:Landroid/widget/LinearLayout;

.field private currentBitmap:Landroid/graphics/Bitmap;

.field private customLogo:Landroid/graphics/Bitmap;

.field private dotStyle:Z

.field private etInput:Landroid/widget/EditText;

.field private fgColor:I

.field private ivPreview:Landroid/widget/ImageView;

.field private logoMode:I

.field private mode:I

.field private night:Z

.field private previewWrap:Landroid/widget/LinearLayout;

.field private qrOptionsBox:Landroid/widget/LinearLayout;

.field private tabBar:Landroid/widget/TextView;

.field private tabQr:Landroid/widget/TextView;

.field private tabWifi:Landroid/widget/TextView;

.field private tvBarcodeRule:Landroid/widget/TextView;

.field private tvHint:Landroid/widget/TextView;

.field private wifiBox:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const-string v4, "\u4f18\u96c5\u7d2b"

    const-string v5, "\u7425\u73c0\u68d5"

    const-string v0, "\u7ecf\u5178\u9ed1"

    const-string v1, "\u5546\u52a1\u84dd"

    const-string v2, "\u7fe1\u7fe0\u7eff"

    const-string v3, "\u5b9d\u77f3\u7ea2"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/QrStudioActivity;->COLOR_NAMES:[Ljava/lang/String;

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lqrfix/QrStudioActivity;->COLOR_VALS:[I

    const-string v8, "DataMatrix"

    const-string v9, "Aztec"

    const-string v1, "Code 128"

    const-string v2, "EAN-13"

    const-string v3, "Code 39"

    const-string v4, "EAN-8"

    const-string v5, "UPC-A"

    const-string v6, "ITF"

    const-string v7, "PDF417"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    const-string v8, "f"

    const-string v9, "a"

    const-string v1, "e"

    const-string v2, "h"

    const-string v3, "c"

    const-string v4, "g"

    const-string v5, "o"

    const-string v6, "i"

    const-string v7, "k"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/QrStudioActivity;->BARCODE_FIELDS:[Ljava/lang/String;

    const-string v8, "DATAMATRIX-2026"

    const-string v9, "AZTEC-QR-2026"

    const-string v1, "HELLO-QR-128"

    const-string v2, "690123456789"

    const-string v3, "QR-2026-CODE39"

    const-string v4, "6901234"

    const-string v5, "01234567890"

    const-string v6, "12345678"

    const-string v7, "PDF417-QR-STUDIO"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/QrStudioActivity;->BARCODE_SAMPLES:[Ljava/lang/String;

    const-string v8, "DataMatrix\uff1a\u4efb\u610f\u6587\u672c\uff0c\u5efa\u8bae 1-800 \u5b57\u7b26"

    const-string v9, "Aztec\uff1a\u4efb\u610f\u6587\u672c\uff0c\u5efa\u8bae 1-800 \u5b57\u7b26"

    const-string v1, "Code 128\uff1a\u4efb\u610f ASCII \u5b57\u7b26\uff081-80 \u5b57\u7b26\uff09"

    const-string v2, "EAN-13\uff1a\u8f93\u5165 12 \u4f4d\u6570\u5b57\u81ea\u52a8\u8865\u6821\u9a8c\u4f4d\uff0c\u6216\u8f93\u5165 13 \u4f4d\u6570\u5b57\u6821\u9a8c"

    const-string v3, "Code 39\uff1a\u5927\u5199\u5b57\u6bcd / \u6570\u5b57 / - . \u7a7a\u683c $ / + %\uff08\u81ea\u52a8\u8f6c\u5927\u5199\uff09"

    const-string v4, "EAN-8\uff1a\u8f93\u5165 7 \u4f4d\u6570\u5b57\u81ea\u52a8\u8865\u6821\u9a8c\u4f4d\uff0c\u6216\u8f93\u5165 8 \u4f4d\u6570\u5b57\u6821\u9a8c"

    const-string v5, "UPC-A\uff1a\u8f93\u5165 11 \u4f4d\u6570\u5b57\u81ea\u52a8\u8865\u6821\u9a8c\u4f4d\uff0c\u6216\u8f93\u5165 12 \u4f4d\u6570\u5b57\u6821\u9a8c"

    const-string v6, "ITF\uff1a\u7eaf\u6570\u5b57\u4e14\u4f4d\u6570\u4e3a\u5076\u6570\uff082-40 \u4f4d\uff09\uff0c\u5982 12345678"

    const-string v7, "PDF417\uff1a\u4efb\u610f\u6587\u672c\uff0c\u5efa\u8bae 1-800 \u5b57\u7b26"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/QrStudioActivity;->BARCODE_HINTS:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        -0xeee7d9
        -0xe2b128
        -0xf075a1
        -0x41edc4
        -0x92d727
        -0x6dbff2
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lqrfix/QrStudioActivity;->mode:I

    sget-object v1, Lqrfix/QrStudioActivity;->COLOR_VALS:[I

    aget v1, v1, v0

    iput v1, p0, Lqrfix/QrStudioActivity;->fgColor:I

    iput-boolean v0, p0, Lqrfix/QrStudioActivity;->dotStyle:Z

    iput v0, p0, Lqrfix/QrStudioActivity;->logoMode:I

    const/4 v1, 0x0

    iput-object v1, p0, Lqrfix/QrStudioActivity;->customLogo:Landroid/graphics/Bitmap;

    iput v0, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    sget-object v0, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lqrfix/QrStudioActivity;->barcodeChips:[Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$000(Lqrfix/QrStudioActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lqrfix/QrStudioActivity;->setMode(I)V

    return-void
.end method

.method static synthetic access$100(Lqrfix/QrStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/QrStudioActivity;->regenerate()V

    return-void
.end method

.method static synthetic access$202(Lqrfix/QrStudioActivity;I)I
    .locals 0

    iput p1, p0, Lqrfix/QrStudioActivity;->fgColor:I

    return p1
.end method

.method static synthetic access$302(Lqrfix/QrStudioActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lqrfix/QrStudioActivity;->dotStyle:Z

    return p1
.end method

.method static synthetic access$402(Lqrfix/QrStudioActivity;I)I
    .locals 0

    iput p1, p0, Lqrfix/QrStudioActivity;->logoMode:I

    return p1
.end method

.method static synthetic access$500(Lqrfix/QrStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/QrStudioActivity;->pickLogoFromGallery()V

    return-void
.end method

.method static synthetic access$600(Lqrfix/QrStudioActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lqrfix/QrStudioActivity;->selectBarcode(IZ)V

    return-void
.end method

.method static synthetic access$700(Lqrfix/QrStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/QrStudioActivity;->saveToGallery()V

    return-void
.end method

.method static synthetic access$800(Lqrfix/QrStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/QrStudioActivity;->shareCurrentBitmap()V

    return-void
.end method

.method private addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p0, p3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static buildGtin(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "[^0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, p1, :cond_0

    invoke-static {p0}, Lqrfix/QrStudioActivity;->gs1CheckDigit(Ljava/lang/String;)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x30

    int-to-char p0, p1

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lqrfix/QrStudioActivity;->gs1CheckDigit(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    if-ne v0, p1, :cond_1

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u6821\u9a8c\u4f4d\u9519\u8bef\uff1a\u7b2c "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u4f4d\u5e94\u4e3a "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\uff0c\u8bf7\u68c0\u67e5\u8f93\u5165"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u9700\u8981 "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4f4d\u6570\u5b57\uff08\u81ea\u52a8\u8865\u6821\u9a8c\u4f4d\uff09\u6216 "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4f4d\u5b8c\u6574\u6570\u5b57\uff0c\u5f53\u524d "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u4f4d"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static gs1CheckDigit(Ljava/lang/String;)I
    .locals 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    add-int/lit8 v3, v0, -0x1

    sub-int/2addr v3, v1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    rem-int/lit8 v4, v1, 0x2

    if-nez v4, :cond_0

    mul-int/lit8 v3, v3, 0x3

    :cond_0
    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    rem-int/lit8 v2, v2, 0xa

    rsub-int/lit8 p0, v2, 0xa

    rem-int/lit8 p0, p0, 0xa

    return p0
.end method

.method private is2DBarcodeFormat(I)Z
    .locals 1

    const/4 v0, 0x6

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p1, v2, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v1, v2, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeChip(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, p3, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, p3, v1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0, p2}, Lqrfix/QrStudioActivity;->styleTab(Landroid/widget/TextView;Z)V

    return-object v0
.end method

.method private makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    iget-boolean v0, p0, Lqrfix/QrStudioActivity;->night:Z

    const v1, -0x1d1710

    if-eqz v0, :cond_0

    const v2, -0xd7cfc5

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const v1, -0xe1d6c5

    :goto_1
    invoke-direct {p0, p1, v2, v1}, Lqrfix/QrStudioActivity;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private pickLogoFromGallery()V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "\u9009\u62e9\u4e8c\u7ef4\u7801\u4e2d\u5fc3 Logo \u56fe\u7247"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1c85

    invoke-virtual {p0, v0, v1}, Lqrfix/QrStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u76f8\u518c"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static prepareBarcodePayload(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, " \u4f4d\u4e0d\u5408\u6cd5\uff09"

    const/16 v2, 0x20

    const/4 v3, 0x0

    const/16 v4, 0x320

    packed-switch p1, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u672a\u77e5\u7801\u5236"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, v4, :cond_1

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Aztec \u5185\u5bb9\u8fc7\u957f\uff08\u5efa\u8bae\u4e0d\u8d85\u8fc7 800 \u5b57\u7b26\uff09"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, v4, :cond_2

    goto/16 :goto_3

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "DataMatrix \u5185\u5bb9\u8fc7\u957f\uff08\u5efa\u8bae\u4e0d\u8d85\u8fc7 800 \u5b57\u7b26\uff09"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, v4, :cond_3

    goto/16 :goto_3

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "PDF417 \u5185\u5bb9\u8fc7\u957f\uff08\u5efa\u8bae\u4e0d\u8d85\u8fc7 800 \u5b57\u7b26\uff09"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_3
    const-string p1, "[^0-9]"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x28

    if-gt v0, v2, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/2addr v0, v1

    if-nez v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    return-object p1

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ITF \u4ec5\u652f\u6301\u7eaf\u6570\u5b57\uff0c\u8bf7\u53bb\u9664\u5b57\u6bcd\u6216\u7b26\u53f7"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ITF \u4f4d\u6570\u5fc5\u987b\u4e3a\u5076\u6570\uff0c\u5f53\u524d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4f4d\uff08\u53ef\u5728\u524d\u9762\u8865 0\uff09"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ITF \u9700\u8981 2-40 \u4f4d\u7eaf\u6570\u5b57\uff0c\u5f53\u524d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4f4d"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_4
    const/16 p1, 0xb

    const-string v0, "UPC-A"

    invoke-static {p0, p1, v0}, Lqrfix/QrStudioActivity;->buildGtin(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const/4 p1, 0x7

    const-string v0, "EAN-8"

    invoke-static {p0, p1, v0}, Lqrfix/QrStudioActivity;->buildGtin(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x30

    if-gt p1, v0, :cond_c

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v3, p1, :cond_b

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-lt p1, v0, :cond_7

    const/16 v4, 0x39

    if-le p1, v4, :cond_a

    :cond_7
    const/16 v4, 0x41

    if-lt p1, v4, :cond_8

    const/16 v4, 0x5a

    if-le p1, v4, :cond_a

    :cond_8
    const/16 v4, 0x2d

    if-eq p1, v4, :cond_a

    const/16 v4, 0x2e

    if-eq p1, v4, :cond_a

    if-eq p1, v2, :cond_a

    const/16 v4, 0x24

    if-eq p1, v4, :cond_a

    const/16 v4, 0x2f

    if-eq p1, v4, :cond_a

    const/16 v4, 0x2b

    if-eq p1, v4, :cond_a

    const/16 v4, 0x25

    if-ne p1, v4, :cond_9

    goto :goto_1

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Code 39 \u4ec5\u652f\u6301 A-Z\u30010-9 \u548c - . \u7a7a\u683c $ / + %\uff08\u7b2c "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_b
    return-object p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Code 39 \u5185\u5bb9\u4e0d\u80fd\u8d85\u8fc7 48 \u5b57\u7b26"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_7
    const/16 p1, 0xc

    const-string v0, "EAN-13"

    invoke-static {p0, p1, v0}, Lqrfix/QrStudioActivity;->buildGtin(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x50

    if-gt p1, v0, :cond_f

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v3, p1, :cond_e

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-lt p1, v2, :cond_d

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x7e

    if-gt p1, v0, :cond_d

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Code 128 \u4ec5\u652f\u6301\u53ef\u6253\u5370 ASCII \u5b57\u7b26\uff08\u7b2c "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    :goto_3
    return-object p0

    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Code 128 \u5185\u5bb9\u4e0d\u80fd\u8d85\u8fc7 80 \u5b57\u7b26"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8bf7\u8f93\u5165\u6761\u7801\u5185\u5bb9"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private refreshBarcodeChips()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lqrfix/QrStudioActivity;->barcodeChips:[Landroid/widget/TextView;

    array-length v3, v2

    if-ge v1, v3, :cond_4

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    goto :goto_4

    :cond_0
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget v4, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    const/4 v5, 0x0

    if-ne v1, v4, :cond_1

    const v4, -0xe35490

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x1

    invoke-virtual {v2, v5, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_3

    :cond_1
    iget-boolean v4, p0, Lqrfix/QrStudioActivity;->night:Z

    if-eqz v4, :cond_2

    const v4, -0xd7cfc5

    goto :goto_1

    :cond_2
    const v4, -0xe0a07

    :goto_1
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-boolean v4, p0, Lqrfix/QrStudioActivity;->night:Z

    if-eqz v4, :cond_3

    const v4, -0x1d1710

    goto :goto_2

    :cond_3
    const v4, -0xe1d6c5

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private regenerate()V
    .locals 6

    iget-object v0, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget v0, p0, Lqrfix/QrStudioActivity;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    goto/16 :goto_2

    :cond_1
    iget-object v0, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u8f93\u5165\u5185\u5bb9"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    :try_start_0
    iget v1, p0, Lqrfix/QrStudioActivity;->mode:I

    if-nez v1, :cond_3

    const/16 v1, 0x400

    invoke-direct {p0, v0, v1}, Lqrfix/QrStudioActivity;->renderBeautifiedQr(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const-string v2, "QR_CODE \u00b7 H\u7ea730%\u9ad8\u5bb9\u9519 \u00b7 1024\u00d71024 \u9ad8\u6e05\u6e32\u67d3"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    iget v1, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    invoke-static {v0, v1}, Lqrfix/QrStudioActivity;->prepareBarcodePayload(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lqrfix/QrStudioActivity;->BARCODE_FIELDS:[Ljava/lang/String;

    iget v2, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v1, v1, v2

    invoke-direct {p0, v2}, Lqrfix/QrStudioActivity;->is2DBarcodeFormat(I)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x384

    invoke-direct {p0, v0, v1, v2}, Lqrfix/QrStudioActivity;->render2DBarcode(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    iget v5, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff08\u4e8c\u7ef4\uff09 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u5b57\u7b26 \u00b7 \u9ad8\u6e05\u6e32\u67d3"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_4
    const/16 v2, 0x438

    const/16 v3, 0x1a4

    invoke-direct {p0, v0, v1, v2, v3}, Lqrfix/QrStudioActivity;->render1DBarcode(Ljava/lang/String;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    iget v5, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_7

    iput-object v0, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    iput-object v1, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    :cond_6
    iget-object v0, p0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u683c\u5f0f\u63d0\u793a\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :try_start_1
    iget-object v0, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_7
    :goto_2
    return-void
.end method

.method private render1DBarcode(Ljava/lang/String;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move/from16 v0, p3

    move/from16 v1, p4

    int-to-float v2, v1

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v3

    float-to-int v6, v2

    add-int/lit8 v5, v0, -0x50

    const/4 v7, 0x0

    const/16 v8, 0xa

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-static/range {v3 .. v8}, Lqrfix/HostBridge;->encodeMatrix(Ljava/lang/String;Ljava/lang/String;IIZI)[[Z

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    aget-object v5, v2, v4

    array-length v5, v5

    if-lez v5, :cond_2

    if-lez v3, :cond_2

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->drawColor(I)V

    sub-int v8, v0, v5

    div-int/lit8 v13, v8, 0x2

    new-instance v12, Landroid/graphics/Paint;

    const/4 v14, 0x1

    invoke-direct {v12, v14}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v8, -0x1000000

    invoke-virtual {v12, v8}, Landroid/graphics/Paint;->setColor(I)V

    div-int/lit8 v3, v3, 0x2

    :goto_0
    const/16 v8, 0x18

    if-ge v4, v5, :cond_1

    aget-object v9, v2, v3

    aget-boolean v9, v9, v4

    if-eqz v9, :cond_0

    add-int v9, v13, v4

    int-to-float v10, v9

    move v11, v9

    int-to-float v9, v8

    add-int/2addr v11, v14

    int-to-float v11, v11

    add-int/2addr v8, v6

    int-to-float v8, v8

    move v15, v11

    move v11, v8

    move v8, v10

    move v10, v15

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/high16 v2, 0x42280000    # 42.0f

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-int/2addr v8, v6

    int-to-float v2, v8

    const/high16 v3, 0x42680000    # 58.0f

    add-float/2addr v2, v3

    move-object/from16 v3, p1

    invoke-virtual {v7, v3, v0, v2, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v1

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u6761\u7801\u7f16\u7801\u5931\u8d25"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private render2DBarcode(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move/from16 v0, p3

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/16 v3, 0x258

    const/16 v4, 0x258

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {v1 .. v6}, Lqrfix/HostBridge;->encodeMatrix(Ljava/lang/String;Ljava/lang/String;IIZI)[[Z

    move-result-object v1

    array-length v2, v1

    const-string v3, "\u4e8c\u7ef4\u7f16\u7801\u5931\u8d25"

    if-eqz v2, :cond_4

    const/4 v4, 0x0

    aget-object v5, v1, v4

    array-length v5, v5

    if-eqz v5, :cond_3

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/graphics/Canvas;->drawColor(I)V

    int-to-float v0, v0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    div-float v12, v0, v7

    int-to-float v7, v5

    mul-float/2addr v7, v12

    sub-float v7, v0, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v13, v7, v8

    int-to-float v7, v2

    mul-float/2addr v7, v12

    sub-float/2addr v0, v7

    div-float/2addr v0, v8

    new-instance v11, Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-direct {v11, v7}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v7, -0x1000000

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move v14, v4

    :goto_0
    if-ge v14, v2, :cond_2

    aget-object v15, v1, v14

    move v7, v4

    :goto_1
    if-ge v7, v5, :cond_1

    aget-boolean v8, v15, v7

    if-nez v8, :cond_0

    move/from16 v16, v7

    goto :goto_2

    :cond_0
    int-to-float v8, v7

    mul-float/2addr v8, v12

    add-float/2addr v8, v13

    int-to-float v9, v14

    mul-float/2addr v9, v12

    add-float/2addr v9, v0

    add-float v10, v8, v12

    const/high16 v16, 0x3f000000    # 0.5f

    add-float v10, v10, v16

    add-float v17, v9, v12

    add-float v17, v17, v16

    move/from16 v16, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move/from16 v10, v17

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v7, v16, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_2
    return-object v3

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private renderBeautifiedQr(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    const/4 v6, 0x1

    const/4 v7, 0x2

    const-string v3, "l"

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lqrfix/HostBridge;->encodeMatrix(Ljava/lang/String;Ljava/lang/String;IIZI)[[Z

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    aget-object v5, v2, v4

    array-length v5, v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v13, -0x1

    invoke-virtual {v7, v13}, Landroid/graphics/Canvas;->drawColor(I)V

    int-to-float v1, v1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    div-float v14, v1, v8

    int-to-float v8, v5

    mul-float/2addr v8, v14

    sub-float v8, v1, v8

    const/high16 v15, 0x40000000    # 2.0f

    div-float v16, v8, v15

    int-to-float v8, v3

    mul-float/2addr v8, v14

    sub-float v8, v1, v8

    div-float v17, v8, v15

    new-instance v12, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v12, v8}, Landroid/graphics/Paint;-><init>(I)V

    iget v9, v0, Lqrfix/QrStudioActivity;->fgColor:I

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move v9, v4

    :goto_0
    if-ge v9, v3, :cond_7

    move v10, v4

    :goto_1
    if-ge v10, v5, :cond_6

    aget-object v11, v2, v9

    aget-boolean v11, v11, v10

    if-nez v11, :cond_0

    move v4, v8

    move v13, v9

    move/from16 p2, v15

    move v15, v10

    goto/16 :goto_2

    :cond_0
    int-to-float v11, v10

    mul-float/2addr v11, v14

    add-float v11, v16, v11

    int-to-float v8, v9

    mul-float/2addr v8, v14

    add-float v8, v17, v8

    move/from16 p2, v15

    iget-boolean v15, v0, Lqrfix/QrStudioActivity;->dotStyle:Z

    const/high16 v18, 0x3f000000    # 0.5f

    if-eqz v15, :cond_5

    const/16 v15, 0x9

    if-ge v10, v15, :cond_1

    if-lt v9, v15, :cond_3

    :cond_1
    add-int/lit8 v13, v5, -0x9

    if-lt v10, v13, :cond_2

    if-lt v9, v15, :cond_3

    :cond_2
    if-ge v10, v15, :cond_4

    add-int/lit8 v13, v3, -0x9

    if-lt v9, v13, :cond_4

    :cond_3
    add-float v13, v11, v14

    add-float v13, v13, v18

    add-float v15, v8, v14

    add-float v15, v15, v18

    move v4, v9

    move v9, v8

    move v8, v11

    move v11, v15

    move v15, v10

    move v10, v13

    move v13, v4

    const/4 v4, 0x1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_4
    move v13, v9

    move v15, v10

    const/4 v4, 0x1

    move v9, v8

    move v8, v11

    div-float v10, v14, p2

    add-float v11, v8, v10

    add-float v8, v9, v10

    const v9, 0x3ee147ae    # 0.44f

    mul-float/2addr v9, v14

    invoke-virtual {v7, v11, v8, v9, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_5
    move v13, v9

    move v15, v10

    const/4 v4, 0x1

    move v9, v8

    move v8, v11

    add-float v11, v8, v14

    add-float v10, v11, v18

    add-float v11, v9, v14

    add-float v11, v11, v18

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v10, v15, 0x1

    move/from16 v15, p2

    move v8, v4

    move v9, v13

    const/4 v4, 0x0

    const/4 v13, -0x1

    goto :goto_1

    :cond_6
    move v4, v8

    move v13, v9

    move/from16 p2, v15

    add-int/lit8 v9, v13, 0x1

    const/4 v4, 0x0

    const/4 v13, -0x1

    goto :goto_0

    :cond_7
    move v4, v8

    move/from16 p2, v15

    iget v2, v0, Lqrfix/QrStudioActivity;->logoMode:I

    const/4 v3, 0x0

    if-ne v2, v4, :cond_8

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_9

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v8, 0xa0

    invoke-static {v8, v8, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v10, v8, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v2, v9}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_3

    :cond_8
    const/4 v5, 0x2

    if-ne v2, v5, :cond_9

    iget-object v2, v0, Lqrfix/QrStudioActivity;->customLogo:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_9

    iget-object v5, v0, Lqrfix/QrStudioActivity;->customLogo:Landroid/graphics/Bitmap;

    goto :goto_3

    :cond_9
    move-object v5, v3

    :goto_3
    if-eqz v5, :cond_a

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v1

    const v8, 0x3cb43958    # 0.022f

    mul-float/2addr v8, v1

    div-float v1, v1, p2

    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, -0x1

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v4, Landroid/graphics/RectF;

    div-float v2, v2, p2

    sub-float v10, v1, v2

    sub-float v11, v10, v8

    add-float/2addr v1, v2

    add-float v2, v1, v8

    invoke-direct {v4, v11, v11, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v8, v2

    invoke-virtual {v7, v4, v8, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v10, v10, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v7, v5, v3, v2, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_a
    return-object v6
.end method

.method private saveToGallery()V
    .locals 9

    const-string v0, "\u5df2\u4fdd\u5b58\u81f3 "

    const-string v1, "QRStudio_"

    iget-object v2, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const-string v0, "\u5f53\u524d\u6ca1\u6709\u53ef\u4fdd\u5b58\u7684\u56fe\u7247"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".png"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    const/4 v5, 0x1

    const/16 v6, 0x64

    if-lt v2, v4, :cond_1

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "_display_name"

    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "mime_type"

    const-string v7, "image/png"

    invoke-virtual {v2, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "relative_path"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/QRScanner"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lqrfix/QrStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v7, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v4, v7, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lqrfix/QrStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v0, v1, v6, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    const-string v0, "\u5df2\u4fdd\u5b58\u9ad8\u6e05\u56fe\u7247\u81f3\u76f8\u518c Pictures/QRScanner"

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    new-instance v2, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lqrfix/QrStudioActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const-string v7, "QRScanner"

    invoke-direct {v2, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v7, v6, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4fdd\u5b58\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private selectBarcode(IZ)V
    .locals 3

    iput p1, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    if-ltz p1, :cond_0

    sget-object v0, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    iput p1, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    :cond_1
    invoke-direct {p0}, Lqrfix/QrStudioActivity;->refreshBarcodeChips()V

    iget-object p1, p0, Lqrfix/QrStudioActivity;->tvBarcodeRule:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    sget-object v0, Lqrfix/QrStudioActivity;->BARCODE_HINTS:[Ljava/lang/String;

    iget v1, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object p1, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    if-eqz p1, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    iget v2, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u5185\u5bb9"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz p2, :cond_4

    iget-object p1, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    if-eqz p1, :cond_4

    sget-object p2, Lqrfix/QrStudioActivity;->BARCODE_SAMPLES:[Ljava/lang/String;

    iget v0, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    invoke-direct {p0}, Lqrfix/QrStudioActivity;->regenerate()V

    return-void
.end method

.method private setMode(I)V
    .locals 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    if-le p1, v0, :cond_1

    :cond_0
    move p1, v1

    :cond_1
    iput p1, p0, Lqrfix/QrStudioActivity;->mode:I

    iget-object v2, p0, Lqrfix/QrStudioActivity;->tabQr:Landroid/widget/TextView;

    const/4 v3, 0x1

    if-nez p1, :cond_2

    move v4, v3

    goto :goto_0

    :cond_2
    move v4, v1

    :goto_0
    invoke-direct {p0, v2, v4}, Lqrfix/QrStudioActivity;->styleTab(Landroid/widget/TextView;Z)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->tabBar:Landroid/widget/TextView;

    if-ne p1, v3, :cond_3

    move v4, v3

    goto :goto_1

    :cond_3
    move v4, v1

    :goto_1
    invoke-direct {p0, v2, v4}, Lqrfix/QrStudioActivity;->styleTab(Landroid/widget/TextView;Z)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->tabWifi:Landroid/widget/TextView;

    if-ne p1, v0, :cond_4

    move v4, v3

    goto :goto_2

    :cond_4
    move v4, v1

    :goto_2
    invoke-direct {p0, v2, v4}, Lqrfix/QrStudioActivity;->styleTab(Landroid/widget/TextView;Z)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    if-nez p1, :cond_5

    move v5, v1

    goto :goto_3

    :cond_5
    move v5, v4

    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    if-ne p1, v3, :cond_6

    move v5, v1

    goto :goto_4

    :cond_6
    move v5, v4

    :goto_4
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_7

    move v5, v1

    goto :goto_5

    :cond_7
    move v5, v4

    :goto_5
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    if-ne p1, v0, :cond_8

    move v5, v4

    goto :goto_6

    :cond_8
    move v5, v1

    :goto_6
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v2, p0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_9

    goto :goto_7

    :cond_9
    move v4, v1

    :goto_7
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-ne p1, v3, :cond_d

    iget-object p1, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v0, 0x43340000    # 180.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lqrfix/QrStudioActivity;->BARCODE_SAMPLES:[Ljava/lang/String;

    array-length v2, v0

    move v4, v1

    :goto_8
    if-ge v4, v2, :cond_b

    aget-object v5, v0, v4

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    move v1, v3

    goto :goto_9

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_b
    :goto_9
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_c

    if-eqz v1, :cond_e

    :cond_c
    iget-object p1, p0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    sget-object v0, Lqrfix/QrStudioActivity;->BARCODE_SAMPLES:[Ljava/lang/String;

    iget v1, p0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    :cond_d
    if-nez p1, :cond_e

    iget-object p1, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/high16 v0, 0x43660000    # 230.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e
    :goto_a
    invoke-direct {p0}, Lqrfix/QrStudioActivity;->regenerate()V

    return-void
.end method

.method private shareCurrentBitmap()V
    .locals 6

    iget-object v0, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "\u5f53\u524d\u6ca1\u6709\u53ef\u5206\u4eab\u7684\u56fe\u7247"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lqrfix/QrStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "exports"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v2, Ljava/io/File;

    const-string v3, "qr_studio_share.png"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget-object v3, p0, Lqrfix/QrStudioActivity;->currentBitmap:Landroid/graphics/Bitmap;

    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v3, v4, v5, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    const-string v0, "image/png"

    const-string v3, "\u5206\u4eab\u9ad8\u6e05\u4e8c\u7ef4\u7801/\u6761\u7801"

    invoke-static {p0, v2, v0, v3}, Lqrfix/CsvExporter;->shareFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "\u5206\u4eab\u5931\u8d25"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private styleTab(Landroid/widget/TextView;Z)V
    .locals 1

    if-eqz p2, :cond_0

    const v0, -0xe35490

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lqrfix/QrStudioActivity;->night:Z

    if-eqz v0, :cond_1

    const v0, -0x6b5c48

    goto :goto_0

    :cond_1
    const v0, -0x9b8b75

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1c85

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lqrfix/QrStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lqrfix/QrStudioActivity;->customLogo:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    const/4 p1, 0x2

    iput p1, p0, Lqrfix/QrStudioActivity;->logoMode:I

    invoke-direct {p0}, Lqrfix/QrStudioActivity;->regenerate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string p1, "\u8bfb\u53d6 Logo \u5931\u8d25"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v1, -0xe35490

    :try_start_0
    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {v0}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, v0, Lqrfix/QrStudioActivity;->night:Z

    if-eqz v2, :cond_0

    const v3, -0xedebe9

    goto :goto_0

    :cond_0
    const v3, -0xc0a08

    :goto_0
    const/4 v4, -0x1

    if-eqz v2, :cond_1

    const v5, -0xe1ddd8

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-eqz v2, :cond_2

    const v6, -0x111112

    goto :goto_2

    :cond_2
    const v6, -0xe1d6c5

    :goto_2
    if-eqz v2, :cond_3

    const v2, -0x6b5c48

    goto :goto_3

    :cond_3
    const v2, -0x9b8b75

    :goto_3
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v3, v12, v14, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "\u2190"

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x41b00000    # 22.0f

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v12, v15, v10, v1, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Lqrfix/QrStudioActivity$1;

    invoke-direct {v1, v0}, Lqrfix/QrStudioActivity$1;-><init>(Lqrfix/QrStudioActivity;)V

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v15, "\u4e8c\u7ef4\u7801\u7f8e\u5316 & \u6761\u7801\u5de5\u4f5c\u5ba4"

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41900000    # 18.0f

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const-string v3, "\u4e8c\u7ef4\u7801\u7f8e\u5316"

    invoke-direct {v0, v3, v9}, Lqrfix/QrStudioActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lqrfix/QrStudioActivity;->tabQr:Landroid/widget/TextView;

    const-string v3, "\u591a\u7801\u5236\u6761\u7801"

    invoke-direct {v0, v3, v10}, Lqrfix/QrStudioActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lqrfix/QrStudioActivity;->tabBar:Landroid/widget/TextView;

    const-string v3, "Wi-Fi \u6d77\u62a5"

    invoke-direct {v0, v3, v10}, Lqrfix/QrStudioActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lqrfix/QrStudioActivity;->tabWifi:Landroid/widget/TextView;

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabQr:Landroid/widget/TextView;

    new-instance v12, Lqrfix/QrStudioActivity$2;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$2;-><init>(Lqrfix/QrStudioActivity;)V

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabBar:Landroid/widget/TextView;

    new-instance v12, Lqrfix/QrStudioActivity$3;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$3;-><init>(Lqrfix/QrStudioActivity;)V

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabWifi:Landroid/widget/TextView;

    new-instance v12, Lqrfix/QrStudioActivity$4;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$4;-><init>(Lqrfix/QrStudioActivity;)V

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabQr:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabBar:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lqrfix/QrStudioActivity;->tabWifi:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v15, 0x41800000    # 16.0f

    invoke-static {v0, v15}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v15}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-static {v0, v15}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v3, v14, v7, v10, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u6587\u672c\u3001\u7f51\u5740\u6216\u6761\u7801\u6570\u5b57..."

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    const/high16 v10, 0x41680000    # 14.5f

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setMinLines(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    const/4 v10, 0x4

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setMaxLines(I)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v7, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    iget-boolean v15, v0, Lqrfix/QrStudioActivity;->night:Z

    if-eqz v15, :cond_4

    const v15, -0xccc4ba

    goto :goto_4

    :cond_4
    const v15, -0x231c14

    :goto_4
    invoke-virtual {v7, v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v14, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v14, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v14, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v14, v7, v7, v7, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    const-string v14, "qr_text"

    invoke-virtual {v7, v14}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_5
    const/4 v7, 0x0

    :goto_5
    if-eqz v7, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_6

    iget-object v14, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v14, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_6
    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    const-string v14, "https://github.com/zhengwuji/QR-code"

    invoke-virtual {v7, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :goto_6
    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    new-instance v14, Lqrfix/QrStudioActivity$5;

    invoke-direct {v14, v0}, Lqrfix/QrStudioActivity$5;-><init>(Lqrfix/QrStudioActivity;)V

    invoke-virtual {v7, v14}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    const/16 v14, 0x11

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v7, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    const v10, -0x1d1710

    invoke-virtual {v7, v15, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v10, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1d

    if-lt v7, v10, :cond_7

    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    const/4 v15, 0x0

    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setForceDarkAllowed(Z)V

    :cond_7
    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v7, v15, v12, v9, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v12, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v7, v10, :cond_8

    iget-object v7, v0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    const/4 v15, 0x0

    invoke-virtual {v7, v15}, Landroid/widget/ImageView;->setForceDarkAllowed(Z)V

    :cond_8
    iget-object v7, v0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v7, 0x43660000    # 230.0f

    invoke-static {v0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, v0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lqrfix/QrStudioActivity;->ivPreview:Landroid/widget/ImageView;

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const/high16 v10, 0x41380000    # 11.5f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const v12, -0x9b8b75

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const/16 v12, 0x11

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v7, v14, v15, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    iget-object v12, v0, Lqrfix/QrStudioActivity;->tvHint:Landroid/widget/TextView;

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->previewWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    const/4 v12, 0x1

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v15, 0x0

    invoke-virtual {v7, v15, v12, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    const-string v12, "\u914d\u8272\u4e3b\u9898"

    invoke-direct {v0, v7, v12, v6}, Lqrfix/QrStudioActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v12, 0x0

    :goto_7
    sget-object v13, Lqrfix/QrStudioActivity;->COLOR_NAMES:[Ljava/lang/String;

    array-length v14, v13

    if-ge v12, v14, :cond_9

    sget-object v14, Lqrfix/QrStudioActivity;->COLOR_VALS:[I

    aget v14, v14, v12

    aget-object v13, v13, v12

    invoke-direct {v0, v13, v14, v4}, Lqrfix/QrStudioActivity;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v13

    new-instance v15, Lqrfix/QrStudioActivity$6;

    invoke-direct {v15, v0, v14}, Lqrfix/QrStudioActivity$6;-><init>(Lqrfix/QrStudioActivity;I)V

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_9
    iget-object v12, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    const-string v12, "\u7801\u70b9\u6837\u5f0f & \u4e2d\u5fc3 Logo\uff08\u81ea\u52a8 H \u7ea7 30% \u9ad8\u5bb9\u9519\uff09"

    invoke-direct {v0, v7, v12, v6}, Lqrfix/QrStudioActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Lqrfix/QrStudioActivity$7;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$7;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v13, "\u7ecf\u5178\u65b9\u683c"

    invoke-direct {v0, v13, v12}, Lqrfix/QrStudioActivity;->makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Lqrfix/QrStudioActivity$8;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$8;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v13, "\u5706\u70b9\u98ce\u683c"

    invoke-direct {v0, v13, v12}, Lqrfix/QrStudioActivity;->makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Lqrfix/QrStudioActivity$9;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$9;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v13, "\u65e0 Logo"

    invoke-direct {v0, v13, v12}, Lqrfix/QrStudioActivity;->makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Lqrfix/QrStudioActivity$10;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$10;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v13, "\u5e94\u7528\u56fe\u6807"

    invoke-direct {v0, v13, v12}, Lqrfix/QrStudioActivity;->makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Lqrfix/QrStudioActivity$11;

    invoke-direct {v12, v0}, Lqrfix/QrStudioActivity$11;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v13, "\u76f8\u518c\u9009Logo"

    invoke-direct {v0, v13, v12}, Lqrfix/QrStudioActivity;->makeToggleChip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v12, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->qrOptionsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    const/4 v12, 0x1

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    const/16 v12, 0x8

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    const/4 v15, 0x0

    invoke-virtual {v7, v15, v13, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v7, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    const-string v13, "\u9009\u62e9\u6761\u7801 / \u4e8c\u7ef4\u6761\u7801\u6807\u51c6\uff08\u5171 9 \u79cd\uff09"

    invoke-direct {v0, v7, v13, v6}, Lqrfix/QrStudioActivity;->addLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    move v7, v15

    :goto_8
    sget-object v13, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    array-length v13, v13

    if-ge v7, v13, :cond_b

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v15, 0x0

    :goto_9
    const/4 v11, 0x3

    if-ge v15, v11, :cond_a

    add-int v11, v7, v15

    sget-object v12, Lqrfix/QrStudioActivity;->BARCODE_NAMES:[Ljava/lang/String;

    array-length v14, v12

    if-ge v11, v14, :cond_a

    aget-object v12, v12, v11

    invoke-direct {v0, v12, v5, v6}, Lqrfix/QrStudioActivity;->makeChip(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v14, Lqrfix/QrStudioActivity$12;

    invoke-direct {v14, v0, v11}, Lqrfix/QrStudioActivity$12;-><init>(Lqrfix/QrStudioActivity;I)V

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v14, v0, Lqrfix/QrStudioActivity;->barcodeChips:[Landroid/widget/TextView;

    aput-object v12, v14, v11

    invoke-virtual {v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v15, v15, 0x1

    const/16 v12, 0x8

    goto :goto_9

    :cond_a
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v11, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x3

    const/high16 v11, 0x41400000    # 12.0f

    const/16 v12, 0x8

    const/4 v15, 0x0

    goto :goto_8

    :cond_b
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lqrfix/QrStudioActivity;->tvBarcodeRule:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->tvBarcodeRule:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->tvBarcodeRule:Landroid/widget/TextView;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v15, 0x0

    invoke-virtual {v4, v15, v7, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lqrfix/QrStudioActivity;->tvBarcodeRule:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->barcodeOptionsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    const/4 v12, 0x1

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-static {v0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v15, 0x0

    invoke-virtual {v4, v15, v7, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\ud83d\udcf6 Wi-Fi \u8bbf\u5ba2\u5361\u7247\u6d77\u62a5"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v4, v15, v5, v15, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v5, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u8f93\u5165 Wi-Fi \u540d\u79f0\uff08SSID\uff09\u3001\u52a0\u5bc6\u7c7b\u578b\u4e0e\u5bc6\u7801\uff0c\u81ea\u52a8\u751f\u6210 1080\u00d71400 \u9ad8\u6e05\u8bbf\u5ba2\u6d77\u62a5\uff08\u54c1\u724c\u7eff\u9876\u680f\u3001\u5706\u89d2\u767d\u5361\u3001\u9ad8\u5bb9\u9519\u4e8c\u7ef4\u7801\u3001SSID/\u5bc6\u7801\u6392\u7248\uff0c\u53ef\u9009\u663e\u793a\u660e\u6587\u5bc6\u7801\uff09\uff0c\u652f\u6301\u4fdd\u5b58\u76f8\u518c\u4e0e\u7cfb\u7edf\u5206\u4eab\u3002\u5168\u7a0b\u672c\u5730\u6e32\u67d3\uff0c\u96f6\u8054\u7f51\u3002"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v4, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v9, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v4, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v0, v9}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v4, v15, v9, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Lqrfix/QrStudioActivity$13;

    invoke-direct {v9, v0}, Lqrfix/QrStudioActivity$13;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v10, "\u751f\u6210 Wi-Fi \u8bbf\u5ba2\u5361\u7247"

    const v11, -0xe35490

    invoke-direct {v0, v10, v11, v9}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Lqrfix/QrStudioActivity$14;

    invoke-direct {v9, v0}, Lqrfix/QrStudioActivity$14;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v10, "\u67e5\u770b/\u751f\u6210\u793a\u4f8b"

    const v11, -0xc47d0a

    invoke-direct {v0, v10, v11, v9}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v9, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\ud83d\udce6 \u6279\u91cf\u751f\u7801\u5bfc\u51fa ZIP"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x0

    const/4 v12, 0x1

    invoke-virtual {v4, v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v0, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    const/4 v15, 0x0

    invoke-virtual {v4, v15, v6, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v6, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u591a\u884c\u6587\u672c\u8f93\u5165\uff0c\u6bcf\u884c\u4e00\u6761\uff08\u652f\u6301\u300c\u6807\u7b7e|\u5185\u5bb9\u300d\u6216\u7eaf\u300c\u5185\u5bb9\u300d\uff09\uff0c\u540e\u53f0\u6279\u91cf\u751f\u6210\u9ad8\u6e05 PNG \u5e76\u6253\u5305\u4e3a qr_batch_export.zip \u4f9b\u7cfb\u7edf\u5206\u4eab\uff1b\u5355\u6279\u6700\u591a 100 \u6761\uff0c\u81ea\u52a8\u5b89\u5168\u8fc7\u6ee4\u6587\u4ef6\u540d\u3002"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v4, v2, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v2, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v15, v4, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lqrfix/QrStudioActivity$15;

    invoke-direct {v4, v0}, Lqrfix/QrStudioActivity$15;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v5, "\u6279\u91cf\u751f\u7801\u5bfc\u51fa ZIP"

    const v6, -0x83c513

    invoke-direct {v0, v5, v6, v4}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lqrfix/QrStudioActivity;->wifiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v15, v4, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lqrfix/QrStudioActivity$16;

    invoke-direct {v4, v0}, Lqrfix/QrStudioActivity$16;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v5, "\u4fdd\u5b58\u9ad8\u6e05 PNG \u5230\u76f8\u518c"

    const v6, -0xe35490

    invoke-direct {v0, v5, v6, v4}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Lqrfix/QrStudioActivity$17;

    invoke-direct {v4, v0}, Lqrfix/QrStudioActivity$17;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v5, "\u7cfb\u7edf\u5206\u4eab\u56fe\u7247"

    invoke-direct {v0, v5, v11, v4}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v15, v4, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lqrfix/QrStudioActivity$18;

    invoke-direct {v4, v0}, Lqrfix/QrStudioActivity$18;-><init>(Lqrfix/QrStudioActivity;)V

    const-string v5, "\u6279\u91cf\u751f\u7801\u5bfc\u51fa ZIP\uff08\u591a\u884c\u2192\u538b\u7f29\u5305\uff09"

    const v6, -0x83c513

    invoke-direct {v0, v5, v6, v4}, Lqrfix/QrStudioActivity;->makeBigBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v8}, Lqrfix/QrStudioActivity;->setContentView(Landroid/view/View;)V

    iget v1, v0, Lqrfix/QrStudioActivity;->barcodeIdx:I

    const/4 v15, 0x0

    invoke-direct {v0, v1, v15}, Lqrfix/QrStudioActivity;->selectBarcode(IZ)V

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v0}, Lqrfix/QrStudioActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "studio_mode"

    invoke-virtual {v1, v2, v15}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v10

    goto :goto_a

    :cond_c
    move v10, v15

    :goto_a
    invoke-direct {v0, v10}, Lqrfix/QrStudioActivity;->setMode(I)V

    return-void
.end method
