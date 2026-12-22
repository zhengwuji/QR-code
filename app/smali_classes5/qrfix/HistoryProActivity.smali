.class public Lqrfix/HistoryProActivity;
.super Landroid/app/Activity;
.source "HistoryProActivity.java"


# static fields
.field private static final FILTERS:[Ljava/lang/String;

.field private static final REQ_IMPORT_JSON:I = 0x1bbd


# instance fields
.field private allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lqrfix/HostBridge$HistoryItem;",
            ">;"
        }
    .end annotation
.end field

.field private final chipViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private currentFilter:Ljava/lang/String;

.field private currentQuery:Ljava/lang/String;

.field private favs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private listContainer:Landroid/widget/LinearLayout;

.field private night:Z

.field private notes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tvSummary:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-string v5, "\u6761\u7801"

    const-string v6, "\u6587\u672c"

    const-string v0, "\u5168\u90e8"

    const-string v1, "\u6536\u85cf"

    const-string v2, "\u7f51\u5740"

    const-string v3, "Wi-Fi"

    const-string v4, "2FA"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lqrfix/HistoryProActivity;->FILTERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    const-string v0, "\u5168\u90e8"

    iput-object v0, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lqrfix/HistoryProActivity;->chipViews:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->startJsonImportPicker()V

    return-void
.end method

.method static synthetic access$100(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->showStatsDialog()V

    return-void
.end method

.method static synthetic access$1000(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lqrfix/HistoryProActivity;->doImport(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lqrfix/HistoryProActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1102(Lqrfix/HistoryProActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    iput-object p1, p0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1200(Lqrfix/HistoryProActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1202(Lqrfix/HistoryProActivity;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    iput-object p1, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$1300(Lqrfix/HistoryProActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1302(Lqrfix/HistoryProActivity;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    iput-object p1, p0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$1400(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lqrfix/HistoryProActivity;->showEditNoteDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->confirmDedupe()V

    return-void
.end method

.method static synthetic access$300(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->showEncryptedBackupDialog()V

    return-void
.end method

.method static synthetic access$402(Lqrfix/HistoryProActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->renderList()V

    return-void
.end method

.method static synthetic access$602(Lqrfix/HistoryProActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->updateChipStyles()V

    return-void
.end method

.method static synthetic access$800(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->startAfterUnlock()V

    return-void
.end method

.method static synthetic access$900(Lqrfix/HistoryProActivity;)V
    .locals 0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->reloadData()V

    return-void
.end method

.method private static classify(Lqrfix/HostBridge$HistoryItem;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "wifi:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "WIFI"

    iget-object v2, p0, Lqrfix/HostBridge$HistoryItem;->contentFormat:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    :cond_1
    const-string v1, "otpauth://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "2FA"

    return-object p0

    :cond_2
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-static {v1}, Lqrfix/SmartAnalyzer;->detectExpressCarrier(Ljava/lang/String;)Lqrfix/SmartAnalyzer$ExpressInfo;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string p0, "\u5feb\u9012"

    return-object p0

    :cond_4
    const-string v1, "begin:vcard"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "mecard:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    const-string v0, "QR_CODE"

    iget-object p0, p0, Lqrfix/HostBridge$HistoryItem;->barcodeFormat:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "\u6761\u7801"

    return-object p0

    :cond_6
    const-string p0, "\u6587\u672c"

    return-object p0

    :cond_7
    :goto_1
    const-string p0, "\u540d\u7247"

    return-object p0

    :cond_8
    :goto_2
    const-string p0, "URL"

    return-object p0

    :cond_9
    :goto_3
    const-string p0, "Wi-Fi"

    return-object p0
.end method

.method private confirmDedupe()V
    .locals 9

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    iget-object v3, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    if-nez v3, :cond_1

    invoke-static {p0}, Lqrfix/QrConfig;->loadFavorites(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqrfix/HostBridge$HistoryItem;

    iget-object v5, v4, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    if-nez v5, :cond_2

    const-string v5, ""

    goto :goto_1

    :cond_2
    iget-object v5, v4, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-nez v6, :cond_3

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-gt v5, v6, :cond_6

    goto :goto_2

    :cond_6
    new-instance v5, Lqrfix/HistoryProActivity$14;

    invoke-direct {v5, p0, v3}, Lqrfix/HistoryProActivity$14;-><init>(Lqrfix/HistoryProActivity;Ljava/util/Map;)V

    invoke-static {v4, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqrfix/HostBridge$HistoryItem;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lqrfix/HostBridge$HistoryItem;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-ne v6, v5, :cond_8

    goto :goto_3

    :cond_8
    if-eqz v7, :cond_9

    goto :goto_3

    :cond_9
    const-class v7, Ljava/lang/Object;

    iget-object v8, v6, Lqrfix/HostBridge$HistoryItem;->rawEntity:Ljava/lang/Object;

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    iget-object v7, v6, Lqrfix/HostBridge$HistoryItem;->rawEntity:Ljava/lang/Object;

    if-eqz v7, :cond_7

    iget-object v6, v6, Lqrfix/HostBridge$HistoryItem;->rawEntity:Ljava/lang/Object;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_a
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "\u6ca1\u6709\u91cd\u590d\u8bb0\u5f55\u9700\u8981\u6e05\u7406"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_b
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u4e00\u952e\u53bb\u91cd"

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c06\u6309\u539f\u59cb\u5185\u5bb9\u7cbe\u786e\u53bb\u91cd\uff0c\u4fdd\u7559\u6700\u65b0\u4e00\u6761\u53ca\u6240\u6709\u5df2\u6536\u85cf\u6761\u76ee\u3002\n\u9884\u8ba1\u6e05\u7406 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6761\u91cd\u590d\u8bb0\u5f55\uff0c\u662f\u5426\u7ee7\u7eed\uff1f"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v3, "\u6e05\u7406"

    new-instance v4, Lqrfix/HistoryProActivity$15;

    invoke-direct {v4, p0, v2}, Lqrfix/HistoryProActivity$15;-><init>(Lqrfix/HistoryProActivity;Ljava/util/List;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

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
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u53bb\u91cd\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private doImport(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lqrfix/HistoryProActivity$18;

    invoke-direct {v1, p0, p1, p2}, Lqrfix/HistoryProActivity$18;-><init>(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static extractHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_2

    const/16 v5, 0x3f

    if-eq v4, v5, :cond_2

    const/16 v5, 0x23

    if-eq v4, v5, :cond_2

    const/16 v5, 0x3a

    if-ne v4, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    move v1, v3

    :cond_3
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "www."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-object p0

    :catchall_0
    return-object v0
.end method

.method private importBackupUri(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    invoke-static {p0, p1}, Lqrfix/CsvExporter;->readUriText(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lqrfix/CsvExporter;->looksEncrypted(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v0, "\u8f93\u5165\u5907\u4efd\u53e3\u4ee4"

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v0, 0x81

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0, v0}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u52a0\u5bc6\u5907\u4efd\u6062\u590d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u68c0\u6d4b\u5230\u52a0\u5bc6\u5907\u4efd\u6587\u4ef6\uff0c\u8bf7\u8f93\u5165\u5bfc\u51fa\u65f6\u8bbe\u7f6e\u7684\u53e3\u4ee4\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u89e3\u5bc6\u5bfc\u5165"

    new-instance v2, Lqrfix/HistoryProActivity$17;

    invoke-direct {v2, p0, p1, p2}, Lqrfix/HistoryProActivity$17;-><init>(Lqrfix/HistoryProActivity;Ljava/lang/String;Landroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_1
    invoke-direct {p0, p1, p2}, Lqrfix/HistoryProActivity;->doImport(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u8bfb\u53d6\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private makeSmallAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 p2, 0x41800000    # 16.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeStripBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 p1, 0x41300000    # 11.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;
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

    const/high16 p1, 0x41100000    # 9.0f

    invoke-static {p0, p1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, 0x33ffffff

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private matchesFilter(Lqrfix/HostBridge$HistoryItem;)Z
    .locals 9

    invoke-virtual {p1}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    if-eqz v3, :cond_1

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v2, p0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :cond_1
    iget-object v3, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_4

    iget-object v3, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    :cond_2
    iget-object v2, p1, Lqrfix/HostBridge$HistoryItem;->barcodeFormat:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lqrfix/HistoryProActivity;->currentQuery:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    return v4

    :cond_4
    :goto_1
    const-string v2, "\u5168\u90e8"

    iget-object v3, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    return v3

    :cond_5
    const-string v2, "\u6536\u85cf"

    iget-object v5, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object p1, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    if-eqz p1, :cond_6

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    return v3

    :cond_6
    return v4

    :cond_7
    const-string v0, "\u7f51\u5740"

    iget-object v2, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "https://"

    const-string v5, "http://"

    if-eqz v0, :cond_a

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "URI"

    iget-object p1, p1, Lqrfix/HostBridge$HistoryItem;->contentFormat:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    return v4

    :cond_9
    :goto_2
    return v3

    :cond_a
    const-string v0, "Wi-Fi"

    iget-object v6, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "wifi:"

    if-eqz v0, :cond_d

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "WIFI"

    iget-object p1, p1, Lqrfix/HostBridge$HistoryItem;->contentFormat:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_3

    :cond_b
    return v4

    :cond_c
    :goto_3
    return v3

    :cond_d
    const-string v0, "2FA"

    iget-object v7, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "otpauth://"

    if-eqz v0, :cond_e

    invoke-virtual {v1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_e
    const-string v0, "\u6761\u7801"

    iget-object v8, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "QR_CODE"

    iget-object p1, p1, Lqrfix/HostBridge$HistoryItem;->barcodeFormat:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    xor-int/2addr p1, v3

    return p1

    :cond_f
    const-string p1, "\u6587\u672c"

    iget-object v0, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    return v3

    :cond_10
    return v4

    :cond_11
    return v3
.end method

.method private reloadData()V
    .locals 2

    iget-object v0, p0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u5386\u53f2\u8bb0\u5f55..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lqrfix/HistoryProActivity$19;

    invoke-direct {v1, p0}, Lqrfix/HistoryProActivity$19;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderList()V
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lqrfix/HostBridge$HistoryItem;

    invoke-direct {v0, v3}, Lqrfix/HistoryProActivity;->matchesFilter(Lqrfix/HostBridge$HistoryItem;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v2, Lqrfix/HistoryProActivity$20;

    invoke-direct {v2, v0}, Lqrfix/HistoryProActivity$20;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v2, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5171 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6761\u5386\u53f2\uff0c\u5f53\u524d\u663e\u793a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6761\uff08\u6536\u85cf\u9879\u81ea\u52a8\u7f6e\u9876\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const v3, -0x6b5c48

    const v4, -0x9b8b75

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6ca1\u6709\u5339\u914d\u7684\u5386\u53f2\u8bb0\u5f55"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-boolean v2, v0, Lqrfix/HistoryProActivity;->night:Z

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x42700000    # 60.0f

    invoke-static {v0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v5, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_3
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget-boolean v6, v0, Lqrfix/HistoryProActivity;->night:Z

    if-eqz v6, :cond_4

    const v8, -0xe1ddd8

    goto :goto_2

    :cond_4
    const/4 v8, -0x1

    :goto_2
    if-eqz v6, :cond_5

    const v9, -0xd2ccc5

    goto :goto_3

    :cond_5
    const v9, -0x1d1710

    :goto_3
    if-eqz v6, :cond_6

    const v10, -0x111112

    goto :goto_4

    :cond_6
    const v10, -0xe1d6c5

    :goto_4
    if-eqz v6, :cond_7

    goto :goto_5

    :cond_7
    move v3, v4

    :goto_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqrfix/HostBridge$HistoryItem;

    invoke-virtual {v4}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v6

    iget-object v11, v0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    const/4 v12, 0x1

    if-eqz v11, :cond_8

    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v13, v0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    invoke-interface {v13, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    move v11, v12

    goto :goto_7

    :cond_8
    move v11, v5

    :goto_7
    iget-object v13, v0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    const-string v14, ""

    if-eqz v13, :cond_9

    invoke-interface {v13, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    iget-object v13, v0, Lqrfix/HistoryProActivity;->notes:Ljava/util/Map;

    invoke-interface {v13, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    goto :goto_8

    :cond_9
    move-object v13, v14

    :goto_8
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v15, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v0, v7}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    const v16, -0xa61f5

    if-eqz v11, :cond_a

    move/from16 v7, v16

    goto :goto_9

    :cond_a
    move v7, v9

    :goto_9
    invoke-virtual {v5, v12, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v12, -0x1

    invoke-direct {v5, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move/from16 v17, v8

    iget-wide v7, v4, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    const-wide/16 v19, 0x0

    cmp-long v7, v7, v19

    if-lez v7, :cond_b

    new-instance v7, Ljava/util/Date;

    move/from16 v19, v9

    iget-wide v8, v4, Lqrfix/HostBridge$HistoryItem;->timestamp:J

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    goto :goto_a

    :cond_b
    move/from16 v19, v9

    move-object v7, v14

    :goto_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v11, :cond_c

    const-string v14, "\u2b50 "

    :cond_c
    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v4, Lqrfix/HostBridge$HistoryItem;->barcodeFormat:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz v11, :cond_d

    move/from16 v9, v16

    goto :goto_b

    :cond_d
    const v9, -0xe35490

    :goto_b
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v9, 0x0

    const/4 v14, 0x1

    invoke-virtual {v12, v9, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v9, v7, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v11, :cond_e

    const-string v8, "\u53d6\u6d88\u6536\u85cf"

    goto :goto_c

    :cond_e
    const-string v8, "\u2606 \u6536\u85cf"

    :goto_c
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz v11, :cond_f

    move/from16 v8, v16

    goto :goto_d

    :cond_f
    move v8, v3

    :goto_d
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    move-object/from16 v16, v1

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v9, v14, v1, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Lqrfix/HistoryProActivity$21;

    invoke-direct {v1, v0, v6}, Lqrfix/HistoryProActivity$21;-><init>(Lqrfix/HistoryProActivity;Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u270e \u5907\u6ce8"

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const v8, -0xc47d0a

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v0, v9}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v8, 0x40800000    # 4.0f

    move-object/from16 v18, v2

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v1, v9, v14, v2, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Lqrfix/HistoryProActivity$22;

    invoke-direct {v2, v0, v6, v13}, Lqrfix/HistoryProActivity$22;-><init>(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v2, v4, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v2, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v13, :cond_10

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u5907\u6ce8\uff1a"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0xc47d0a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v7, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_e

    :cond_10
    const/4 v7, 0x0

    :goto_e
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v8}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Lqrfix/HistoryProActivity$23;

    invoke-direct {v2, v0, v4}, Lqrfix/HistoryProActivity$23;-><init>(Lqrfix/HistoryProActivity;Lqrfix/HostBridge$HistoryItem;)V

    const-string v5, "\u67e5\u770b\u8be6\u60c5"

    const v6, -0xe35490

    invoke-direct {v0, v5, v6, v2}, Lqrfix/HistoryProActivity;->makeSmallAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lqrfix/HistoryProActivity$24;

    invoke-direct {v2, v0, v4}, Lqrfix/HistoryProActivity$24;-><init>(Lqrfix/HistoryProActivity;Lqrfix/HostBridge$HistoryItem;)V

    const-string v5, "\u590d\u5236"

    const v6, -0xc47d0a

    invoke-direct {v0, v5, v6, v2}, Lqrfix/HistoryProActivity;->makeSmallAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lqrfix/HistoryProActivity$25;

    invoke-direct {v2, v0, v4}, Lqrfix/HistoryProActivity$25;-><init>(Lqrfix/HistoryProActivity;Lqrfix/HostBridge$HistoryItem;)V

    const-string v5, "\u7f8e\u5316\u751f\u7801"

    const v6, -0x84b201

    invoke-direct {v0, v5, v6, v2}, Lqrfix/HistoryProActivity;->makeSmallAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lqrfix/HistoryProActivity$26;

    invoke-direct {v2, v0, v4}, Lqrfix/HistoryProActivity$26;-><init>(Lqrfix/HistoryProActivity;Lqrfix/HostBridge$HistoryItem;)V

    const-string v4, "\u5220\u9664"

    const v5, -0x10bbbc

    invoke-direct {v0, v4, v5, v2}, Lqrfix/HistoryProActivity;->makeSmallAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v5, v7

    move-object/from16 v1, v16

    move/from16 v8, v17

    move-object/from16 v2, v18

    move/from16 v9, v19

    goto/16 :goto_6

    :cond_11
    return-void
.end method

.method private showEditNoteDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string p2, "\u8f93\u5165\u81ea\u5b9a\u4e49\u5907\u6ce8\uff08\u5982\uff1a\u516c\u53f8WiFi\u3001\u5feb\u9012\u5355\u53f7\uff09"

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41800000    # 16.0f

    invoke-static {p0, p2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2, p2, p2, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7f16\u8f91\u5907\u6ce8"

    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lqrfix/HistoryProActivity$27;

    invoke-direct {v1, p0, v0, p1}, Lqrfix/HistoryProActivity$27;-><init>(Lqrfix/HistoryProActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {p2, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showEncryptedBackupDialog()V
    .locals 4

    :try_start_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "\u8f93\u5165\u5907\u4efd\u53e3\u4ee4\uff08\u81f3\u5c11 4 \u4f4d\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\ud83d\udd10 \u52a0\u5bc6\u5907\u4efd\u5bfc\u51fa"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4f7f\u7528 PBKDF2-HmacSHA256(100,000 \u6b21) + AES-256-GCM \u52a0\u5bc6\u6574\u4efd\u5386\u53f2\u5907\u4efd\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u52a0\u5bc6\u5bfc\u51fa"

    new-instance v3, Lqrfix/HistoryProActivity$16;

    invoke-direct {v3, p0, v0}, Lqrfix/HistoryProActivity$16;-><init>(Lqrfix/HistoryProActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u52a0\u5bc6\u5907\u4efd\u5f39\u7a97"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showStatsDialog()V
    .locals 13

    const-string v0, "\n"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lqrfix/HistoryProActivity;->allItems:Ljava/util/List;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    iget-object v3, p0, Lqrfix/HistoryProActivity;->favs:Ljava/util/Map;

    if-nez v3, :cond_1

    invoke-static {p0}, Lqrfix/QrConfig;->loadFavorites(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    :cond_1
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v7, v1

    :cond_2
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lqrfix/HostBridge$HistoryItem;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8}, Lqrfix/HostBridge$HistoryItem;->key()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    add-int/lit8 v7, v7, 0x1

    :cond_3
    invoke-static {v8}, Lqrfix/HistoryProActivity;->classify(Lqrfix/HostBridge$HistoryItem;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    const/4 v11, 0x1

    if-nez v10, :cond_4

    move v10, v11

    goto :goto_1

    :cond_4
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    add-int/2addr v10, v11

    :goto_1
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v8, Lqrfix/HostBridge$HistoryItem;->raw:Ljava/lang/String;

    invoke-static {v8}, Lqrfix/HistoryProActivity;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-nez v9, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v11, v9

    :goto_2
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_6
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v5, Lqrfix/HistoryProActivity$13;

    invoke-direct {v5, p0}, Lqrfix/HistoryProActivity$13;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u603b\u6761\u6570\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u6536\u85cf\u6570\uff1a"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u3010\u7c7b\u578b\u5206\u5e03\u3011\n"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "URL"

    const-string v7, "Wi-Fi"

    const-string v8, "2FA"

    const-string v9, "\u5feb\u9012"

    const-string v10, "\u540d\u7247"

    const-string v11, "\u6761\u7801"

    const-string v12, "\u6587\u672c"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v7, v1

    :goto_3
    const-string v8, "\uff1a"

    const/4 v9, 0x7

    if-ge v7, v9, :cond_8

    :try_start_1
    aget-object v9, v2, v7

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_7

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_8
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_a
    const-string v2, "\n\u3010Top 5 \u9ad8\u9891\u57df\u540d\u3011\n"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v0, "\u6682\u65e0 URL \u57df\u540d\u8bb0\u5f55\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_b
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v4, v1

    :goto_5
    if-ge v4, v2, :cond_c

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ". "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "  \u00d7"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v6

    goto :goto_5

    :cond_c
    :goto_6
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5386\u53f2\u8bb0\u5f55\u7edf\u8ba1\u5206\u6790"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u5173\u95ed"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7edf\u8ba1\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private startAfterUnlock()V
    .locals 3

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->reloadData()V

    invoke-virtual {p0}, Lqrfix/HistoryProActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lqrfix/HistoryProActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "auto_import"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lqrfix/HistoryProActivity;->startJsonImportPicker()V

    :cond_0
    return-void
.end method

.method private startJsonImportPicker()V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x1bbd

    invoke-virtual {p0, v0, v1}, Lqrfix/HistoryProActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private updateChipStyles()V
    .locals 5

    iget-object v0, p0, Lqrfix/HistoryProActivity;->chipViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lqrfix/HistoryProActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {p0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const v2, -0xe35490

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_3

    :cond_0
    iget-boolean v2, p0, Lqrfix/HistoryProActivity;->night:Z

    if-eqz v2, :cond_1

    const v2, -0xdbd5ce

    goto :goto_1

    :cond_1
    const v2, -0x19140f

    :goto_1
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-boolean v2, p0, Lqrfix/HistoryProActivity;->night:Z

    if-eqz v2, :cond_2

    const v2, -0x342a1f

    goto :goto_2

    :cond_2
    const v2, -0xb8aa97

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2, p3}, Lqrfix/BiometricLockHelper;->handleActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x1bbd

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lqrfix/HistoryProActivity;->importBackupUri(Landroid/net/Uri;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v1, -0xe35490

    :try_start_0
    invoke-virtual {v0}, Lqrfix/HistoryProActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {v0}, Lqrfix/QrConfig;->isNightMode(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, v0, Lqrfix/HistoryProActivity;->night:Z

    :try_start_1
    invoke-virtual {v0}, Lqrfix/HistoryProActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    iget-boolean v2, v0, Lqrfix/HistoryProActivity;->night:Z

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
    const v6, -0xe5dfd4

    :goto_2
    if-eqz v2, :cond_3

    const v2, -0x6b5c48

    goto :goto_3

    :cond_3
    const v2, -0x9b8b75

    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v3, v11, v13, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "\u2190"

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v11, v14, v9, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v14, Lqrfix/HistoryProActivity$1;

    invoke-direct {v14, v0}, Lqrfix/HistoryProActivity$1;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v15, "\u9ad8\u7ea7\u5386\u53f2\u7ba1\u7406"

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41980000    # 19.0f

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v15, 0x0

    invoke-virtual {v14, v15, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v15, v9, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v15, "CSV"

    invoke-direct {v0, v15}, Lqrfix/HistoryProActivity;->makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v15

    new-instance v13, Lqrfix/HistoryProActivity$2;

    invoke-direct {v13, v0}, Lqrfix/HistoryProActivity$2;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v13, "\u5907\u4efd"

    invoke-direct {v0, v13}, Lqrfix/HistoryProActivity;->makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v13

    new-instance v4, Lqrfix/HistoryProActivity$3;

    invoke-direct {v4, v0}, Lqrfix/HistoryProActivity$3;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v4, "\u5bfc\u5165"

    invoke-direct {v0, v4}, Lqrfix/HistoryProActivity;->makeTopBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v8, Lqrfix/HistoryProActivity$4;

    invoke-direct {v8, v0}, Lqrfix/HistoryProActivity$4;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v4, v8, v13, v14, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Lqrfix/HistoryProActivity$5;

    invoke-direct {v8, v0}, Lqrfix/HistoryProActivity$5;-><init>(Lqrfix/HistoryProActivity;)V

    const-string v13, "\ud83d\udcca \u7edf\u8ba1\u5206\u6790"

    const v14, -0xf15a17

    invoke-direct {v0, v13, v14, v8}, Lqrfix/HistoryProActivity;->makeStripBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Lqrfix/HistoryProActivity$6;

    invoke-direct {v8, v0}, Lqrfix/HistoryProActivity$6;-><init>(Lqrfix/HistoryProActivity;)V

    const-string v13, "\ud83e\uddf9 \u4e00\u952e\u53bb\u91cd"

    const v14, -0xa61f5

    invoke-direct {v0, v13, v14, v8}, Lqrfix/HistoryProActivity;->makeStripBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Lqrfix/HistoryProActivity$7;

    invoke-direct {v8, v0}, Lqrfix/HistoryProActivity$7;-><init>(Lqrfix/HistoryProActivity;)V

    const-string v13, "\ud83d\udd10 \u52a0\u5bc6\u5907\u4efd"

    const v14, -0x84b201

    invoke-direct {v0, v13, v14, v8}, Lqrfix/HistoryProActivity;->makeStripBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Lqrfix/HistoryProActivity$8;

    invoke-direct {v8, v0}, Lqrfix/HistoryProActivity$8;-><init>(Lqrfix/HistoryProActivity;)V

    const-string v13, "\ud83d\udd11 2FA \u9a8c\u8bc1\u5668"

    invoke-direct {v0, v13, v1, v8}, Lqrfix/HistoryProActivity;->makeStripBtn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v3, "\u641c\u7d22\u5185\u5bb9\u3001\u57df\u540d\u6216\u81ea\u5b9a\u4e49\u5907\u6ce8..."

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-virtual {v1, v12}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-boolean v5, v0, Lqrfix/HistoryProActivity;->night:Z

    if-eqz v5, :cond_4

    const v5, -0xccc4ba

    goto :goto_4

    :cond_4
    const v5, -0x231c14

    :goto_4
    invoke-virtual {v3, v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v12}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v11}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v3, v4, v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lqrfix/HistoryProActivity$9;

    invoke-direct {v3, v0}, Lqrfix/HistoryProActivity$9;-><init>(Lqrfix/HistoryProActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v3, v4, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    sget-object v4, Lqrfix/HistoryProActivity;->FILTERS:[Ljava/lang/String;

    array-length v5, v4

    move v6, v9

    :goto_5
    if-ge v6, v5, :cond_5

    aget-object v8, v4, v6

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41480000    # 12.5f

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v10}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v11, v13, v15, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x40800000    # 4.0f

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v13}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v10, v14, v9, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Lqrfix/HistoryProActivity$10;

    invoke-direct {v10, v0, v8}, Lqrfix/HistoryProActivity$10;-><init>(Lqrfix/HistoryProActivity;Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v8, v0, Lqrfix/HistoryProActivity;->chipViews:Ljava/util/List;

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v12, 0x41600000    # 14.0f

    goto :goto_5

    :cond_5
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0}, Lqrfix/HistoryProActivity;->updateChipStyles()V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v0, v4}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v3}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v0, v5}, Lqrfix/QrConfig;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v9, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, v0, Lqrfix/HistoryProActivity;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v7}, Lqrfix/HistoryProActivity;->setContentView(Landroid/view/View;)V

    iget-object v1, v0, Lqrfix/HistoryProActivity;->tvSummary:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u9a8c\u8bc1\u8eab\u4efd..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Lqrfix/QrConfig;->isHistoryLockEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Lqrfix/HistoryProActivity$11;

    invoke-direct {v1, v0}, Lqrfix/HistoryProActivity$11;-><init>(Lqrfix/HistoryProActivity;)V

    new-instance v2, Lqrfix/HistoryProActivity$12;

    invoke-direct {v2, v0}, Lqrfix/HistoryProActivity$12;-><init>(Lqrfix/HistoryProActivity;)V

    const-string v3, "\u89e3\u9501\u5386\u53f2\u8bb0\u5f55"

    invoke-static {v0, v3, v1, v2}, Lqrfix/BiometricLockHelper;->requireAuthIfNeeded(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_6
    invoke-direct {v0}, Lqrfix/HistoryProActivity;->startAfterUnlock()V

    :goto_6
    return-void
.end method
