.class Lqrfix/MainIntentHandler$3;
.super Ljava/lang/Object;
.source "MainIntentHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/MainIntentHandler;->showQuickResultDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$formatName:Ljava/lang/String;

.field final synthetic val$raw:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/MainIntentHandler$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lqrfix/MainIntentHandler$3;->val$raw:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/MainIntentHandler$3;->val$formatName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Lqrfix/MainIntentHandler$3;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lqrfix/MainIntentHandler$3;->val$raw:Ljava/lang/String;

    iget-object v0, p0, Lqrfix/MainIntentHandler$3;->val$formatName:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lqrfix/HostBridge;->openRawInScanResult(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
