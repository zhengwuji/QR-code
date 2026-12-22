.class Lqrfix/HistoryProActivity$17;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->importBackupUri(Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$etPw:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/HistoryProActivity$17;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$17;->val$content:Ljava/lang/String;

    iput-object p3, p0, Lqrfix/HistoryProActivity$17;->val$etPw:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lqrfix/HistoryProActivity$17;->this$0:Lqrfix/HistoryProActivity;

    iget-object p2, p0, Lqrfix/HistoryProActivity$17;->val$content:Ljava/lang/String;

    iget-object v0, p0, Lqrfix/HistoryProActivity$17;->val$etPw:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lqrfix/HistoryProActivity;->access$1000(Lqrfix/HistoryProActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
