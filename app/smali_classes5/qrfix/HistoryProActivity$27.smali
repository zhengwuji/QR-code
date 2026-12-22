.class Lqrfix/HistoryProActivity$27;
.super Ljava/lang/Object;
.source "HistoryProActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/HistoryProActivity;->showEditNoteDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/HistoryProActivity;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lqrfix/HistoryProActivity;Landroid/widget/EditText;Ljava/lang/String;)V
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

    iput-object p1, p0, Lqrfix/HistoryProActivity$27;->this$0:Lqrfix/HistoryProActivity;

    iput-object p2, p0, Lqrfix/HistoryProActivity$27;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lqrfix/HistoryProActivity$27;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lqrfix/HistoryProActivity$27;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lqrfix/HistoryProActivity$27;->this$0:Lqrfix/HistoryProActivity;

    iget-object v0, p0, Lqrfix/HistoryProActivity$27;->val$key:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lqrfix/QrConfig;->setNote(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p1, p0, Lqrfix/HistoryProActivity$27;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$1300(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lqrfix/HistoryProActivity$27;->val$key:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lqrfix/HistoryProActivity$27;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p2}, Lqrfix/HistoryProActivity;->access$1300(Lqrfix/HistoryProActivity;)Ljava/util/Map;

    move-result-object p2

    iget-object v0, p0, Lqrfix/HistoryProActivity$27;->val$key:Ljava/lang/String;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    iget-object p1, p0, Lqrfix/HistoryProActivity$27;->this$0:Lqrfix/HistoryProActivity;

    invoke-static {p1}, Lqrfix/HistoryProActivity;->access$500(Lqrfix/HistoryProActivity;)V

    return-void
.end method
