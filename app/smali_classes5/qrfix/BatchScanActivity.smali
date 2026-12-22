.class public Lqrfix/BatchScanActivity;
.super Landroid/app/Activity;
.source "BatchScanActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lqrfix/BatchScanActivity$BatchItem;
    }
.end annotation


# static fields
.field private static final EXTRA_URIS:Ljava/lang/String; = "batch_uris"

.field private static final REQ_PICK_MULTI:I = 0x1c21


# instance fields
.field private listContainer:Landroid/widget/LinearLayout;

.field private night:Z

.field private final results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lqrfix/BatchScanActivity$BatchItem;",
            ">;"
        }
    .end annotation
.end field

.field private tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lqrfix/BatchScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BatchScanActivity;->openMultiPicker()V

    return-void
.end method

.method static synthetic access$100(Lqrfix/BatchScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BatchScanActivity;->copyAll()V

    return-void
.end method

.method static synthetic access$200(Lqrfix/BatchScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BatchScanActivity;->saveAllToHistory()V

    return-void
.end method

.method static synthetic access$300(Lqrfix/BatchScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BatchScanActivity;->exportBatchCsv()V

    return-void
.end method

.method static synthetic access$400(Lqrfix/BatchScanActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lqrfix/BatchScanActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lqrfix/BatchScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/BatchScanActivity;->renderResults()V

    return-void
.end method

.method private copyAll()V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqrfix/BatchScanActivity$BatchItem;

    iget-object v5, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v5, :cond_0

    iget-object v4, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v4, v4, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    const-string v0, "\u6ca1\u6709\u53ef\u590d\u5236\u7684\u8bc6\u522b\u7ed3\u679c"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6279\u91cf\u8bc6\u56fe\u7ed3\u679c"

    invoke-static {p0, v1, v0}, Lqrfix/SmartAnalyzer;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u590d\u5236 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6761\u8bc6\u522b\u7ed3\u679c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private exportBatchCsv()V
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Index,Format,Method,Content\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqrfix/BatchScanActivity$BatchItem;

    iget-object v5, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v5, :cond_0

    iget v5, v4, Lqrfix/BatchScanActivity$BatchItem;->index:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x2c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v6, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v6, v6, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v5, v5, Lqrfix/EnhancedDecoder$DecodedResult;->method:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ",\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v4, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v4, v4, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    const-string v5, "\""

    const-string v6, "\"\""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    const-string v1, "\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u8bc6\u522b\u7ed3\u679c"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "exports"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    new-instance v3, Ljava/io/File;

    const-string v4, "batch_scan_export.csv"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v4, 0x3

    new-array v4, v4, [B

    fill-array-data v4, :array_0

    invoke-virtual {v2, v4}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    const-string v1, "text/csv"

    const-string v2, "\u5bfc\u51fa\u6279\u91cf\u8bc6\u56fe CSV"

    invoke-static {p0, v3, v1, v2}, Lqrfix/CsvExporter;->shareFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v1, "\u5bfc\u51fa\u5931\u8d25"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    nop

    :array_0
    .array-data 1
        -0x11t
        -0x45t
        -0x41t
    .end array-data
.end method

.method public static launchWithUris(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lqrfix/BatchScanActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "batch_uris"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_0

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private makeActionBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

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

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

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

.method private makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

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

    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v1, 0x33ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private openMultiPicker()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "\u9009\u62e9\u8981\u6279\u91cf\u8bc6\u56fe\u7684\u56fe\u7247"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1c21

    invoke-virtual {p0, v0, v1}, Lqrfix/BatchScanActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u76f8\u518c\u9009\u62e9\u5668"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private processUris(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    iget-object v0, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u5e76\u53d1\u8bc6\u522b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5f20\u56fe\u7247..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-array v4, v8, [Lqrfix/BatchScanActivity$BatchItem;

    const/4 v0, 0x0

    filled-new-array {v0}, [I

    move-result-object v6

    filled-new-array {v0}, [I

    move-result-object v7

    const/4 v1, 0x1

    invoke-static {v1, v8}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v9

    move v5, v0

    :goto_0
    if-ge v5, v8, :cond_0

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/Uri;

    new-instance v1, Lqrfix/BatchScanActivity$6;

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lqrfix/BatchScanActivity$6;-><init>(Lqrfix/BatchScanActivity;Landroid/net/Uri;[Lqrfix/BatchScanActivity$BatchItem;I[I[II)V

    invoke-interface {v9, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v9}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method private renderResults()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-boolean v1, v0, Lqrfix/BatchScanActivity;->night:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    const v3, -0xe1ddd8

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v1, :cond_1

    const v4, -0x111112

    goto :goto_1

    :cond_1
    const v4, -0xe1d6c5

    :goto_1
    if-eqz v1, :cond_2

    const v1, -0x6b5c48

    goto :goto_2

    :cond_2
    const v1, -0x9b8b75

    :goto_2
    iget-object v5, v0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lqrfix/BatchScanActivity$BatchItem;

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v7, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v10, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    iget-object v13, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    const v14, -0x10bbbc

    const v15, -0xe35490

    if-eqz v13, :cond_3

    move v13, v15

    goto :goto_4

    :cond_3
    move v13, v14

    :goto_4
    invoke-virtual {v10, v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v2, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v11, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    const-string v12, "#"

    if-eqz v11, :cond_4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, v6, Lqrfix/BatchScanActivity$BatchItem;->index:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "  ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v12, v12, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "]  \u5f15\u64ce: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v12, v12, Lqrfix/EnhancedDecoder$DecodedResult;->method:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_5

    :cond_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, v6, Lqrfix/BatchScanActivity$BatchItem;->index:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "  \u672a\u8bc6\u522b\u5230\u4e8c\u7ef4\u7801\u6216\u6761\u7801"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_5
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x0

    invoke-virtual {v10, v9, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v11, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v11, :cond_5

    iget-object v11, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v11, v11, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    goto :goto_6

    :cond_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v6, Lqrfix/BatchScanActivity$BatchItem;->uri:Landroid/net/Uri;

    invoke-virtual {v12}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_6
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v11, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v11, :cond_6

    move v11, v4

    goto :goto_7

    :cond_6
    move v11, v1

    :goto_7
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v10, v14, v11, v14, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v10, v6, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v10, :cond_7

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "\u590d\u5236\u5185\u5bb9"

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41480000    # 12.5f

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0xc47d0a

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v11, v9, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v12, 0x41900000    # 18.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v14, v2, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Lqrfix/BatchScanActivity$7;

    invoke-direct {v2, v0, v6}, Lqrfix/BatchScanActivity$7;-><init>(Lqrfix/BatchScanActivity;Lqrfix/BatchScanActivity$BatchItem;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v12, "\u667a\u80fd\u8be6\u60c5\u9875"

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v9, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v2, v14, v8, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v8, Lqrfix/BatchScanActivity$8;

    invoke-direct {v8, v0, v6}, Lqrfix/BatchScanActivity$8;-><init>(Lqrfix/BatchScanActivity;Lqrfix/BatchScanActivity$BatchItem;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_7
    iget-object v2, v0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, -0x1

    goto/16 :goto_3

    :cond_8
    return-void
.end method

.method private saveAllToHistory()V
    .locals 12

    invoke-static {p0}, Lqrfix/QrConfig;->isIncognito(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "\u5f53\u524d\u5904\u4e8e\u65e0\u75d5\u6a21\u5f0f\uff0c\u672a\u5199\u5165\u5386\u53f2\u8bb0\u5f55"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object v0, p0, Lqrfix/BatchScanActivity;->results:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lqrfix/BatchScanActivity$BatchItem;

    iget-object v4, v3, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v6, v4, Lqrfix/EnhancedDecoder$DecodedResult;->format:Ljava/lang/String;

    iget-object v4, v3, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v7, v4, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    iget-object v3, v3, Lqrfix/BatchScanActivity$BatchItem;->result:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v8, v3, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    const-string v9, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Lqrfix/HostBridge;->insertHistory(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object v5, p0

    goto :goto_0

    :cond_2
    move-object v5, p0

    if-lez v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u4fdd\u5b58 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u6761\u8bb0\u5f55\u5230\u5386\u53f2"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, "\u6ca1\u6709\u53ef\u4fdd\u5b58\u7684\u8bc6\u522b\u7ed3\u679c"

    :goto_1
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1c21

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    if-eqz p3, :cond_3

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p2}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-ge p3, v0, :cond_2

    invoke-virtual {p2, p3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-direct {p0, p1}, Lqrfix/BatchScanActivity;->processUris(Ljava/util/List;)V

    :cond_3
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, -0xe35490

    :try_start_0
    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {p0}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lqrfix/BatchScanActivity;->night:Z

    :try_start_1
    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v2, p0, Lqrfix/BatchScanActivity;->night:Z

    if-eqz v2, :cond_0

    const v2, -0xedebe9

    goto :goto_0

    :cond_0
    const v2, -0xc0a08

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u2190"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v4, v8, v3, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v8, Lqrfix/BatchScanActivity$1;

    invoke-direct {v8, p0}, Lqrfix/BatchScanActivity$1;-><init>(Lqrfix/BatchScanActivity;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\u76f8\u518c\u6279\u91cf\u8bc6\u56fe\uff08\u652f\u6301\u957f\u56fe/\u53cd\u8272\uff09"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x418c0000    # 17.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v3, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v10, "\u9009\u56fe"

    invoke-direct {p0, v10}, Lqrfix/BatchScanActivity;->makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    new-instance v11, Lqrfix/BatchScanActivity$2;

    invoke-direct {v11, p0}, Lqrfix/BatchScanActivity$2;-><init>(Lqrfix/BatchScanActivity;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {p0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v4, v8, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lqrfix/BatchScanActivity$3;

    invoke-direct {v4, p0}, Lqrfix/BatchScanActivity$3;-><init>(Lqrfix/BatchScanActivity;)V

    const-string v8, "\u590d\u5236\u5168\u90e8\u6210\u529f\u9879"

    invoke-direct {p0, v8, p1, v4}, Lqrfix/BatchScanActivity;->makeActionBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lqrfix/BatchScanActivity$4;

    invoke-direct {p1, p0}, Lqrfix/BatchScanActivity$4;-><init>(Lqrfix/BatchScanActivity;)V

    const-string v4, "\u5168\u90e8\u5199\u5165\u5386\u53f2"

    const v8, -0xc47d0a

    invoke-direct {p0, v4, v8, p1}, Lqrfix/BatchScanActivity;->makeActionBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lqrfix/BatchScanActivity$5;

    invoke-direct {p1, p0}, Lqrfix/BatchScanActivity$5;-><init>(Lqrfix/BatchScanActivity;)V

    const-string v4, "\u5bfc\u51faCSV"

    const v8, -0x84b201

    invoke-direct {p0, v4, v8, p1}, Lqrfix/BatchScanActivity;->makeActionBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    const-string v2, "\u70b9\u51fb\u53f3\u4e0a\u89d2\u300c\u9009\u56fe\u300d\u9009\u62e9\u591a\u5f20\u56fe\u7247\uff0c\u652f\u6301\u957f\u622a\u56fe\u5207\u7247\u4e0e\u53cd\u8272\u4e8c\u7ef4\u7801\u81ea\u52a8\u589e\u5f3a\u8bc6\u522b"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object p1, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    iget-boolean v2, p0, Lqrfix/BatchScanActivity;->night:Z

    if-eqz v2, :cond_1

    const v2, -0x6b5c48

    goto :goto_1

    :cond_1
    const v2, -0xb8aa97

    :goto_1
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {p1, v4, v7, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lqrfix/BatchScanActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {p0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lqrfix/BatchScanActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lqrfix/BatchScanActivity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "batch_uris"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    :cond_2
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_3
    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lqrfix/BatchScanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "batch_paths"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    :goto_2
    if-ge v3, v0, :cond_5

    aget-object v1, p1, v3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-direct {p0, v9}, Lqrfix/BatchScanActivity;->processUris(Ljava/util/List;)V

    goto :goto_3

    :cond_6
    invoke-direct {p0}, Lqrfix/BatchScanActivity;->openMultiPicker()V

    :goto_3
    return-void
.end method
