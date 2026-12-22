.class Lqrfix/BatchScanActivity$6$1;
.super Ljava/lang/Object;
.source "BatchScanActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/BatchScanActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lqrfix/BatchScanActivity$6;

.field final synthetic val$d:I

.field final synthetic val$ok:I


# direct methods
.method constructor <init>(Lqrfix/BatchScanActivity$6;II)V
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

    iput-object p1, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iput p2, p0, Lqrfix/BatchScanActivity$6$1;->val$d:I

    iput p3, p0, Lqrfix/BatchScanActivity$6$1;->val$ok:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget-object v0, v0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    invoke-static {v0}, Lqrfix/BatchScanActivity;->access$400(Lqrfix/BatchScanActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8fdb\u5ea6\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lqrfix/BatchScanActivity$6$1;->val$d:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget v2, v2, Lqrfix/BatchScanActivity$6;->val$total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff08\u6210\u529f\u8bc6\u522b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lqrfix/BatchScanActivity$6$1;->val$ok:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9879\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p0, Lqrfix/BatchScanActivity$6$1;->val$d:I

    iget-object v1, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget v1, v1, Lqrfix/BatchScanActivity$6;->val$total:I

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget-object v0, v0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    invoke-static {v0}, Lqrfix/BatchScanActivity;->access$500(Lqrfix/BatchScanActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget-object v0, v0, Lqrfix/BatchScanActivity$6;->val$arr:[Lqrfix/BatchScanActivity$BatchItem;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    iget-object v4, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget-object v4, v4, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    invoke-static {v4}, Lqrfix/BatchScanActivity;->access$500(Lqrfix/BatchScanActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lqrfix/BatchScanActivity$6$1;->this$1:Lqrfix/BatchScanActivity$6;

    iget-object v0, v0, Lqrfix/BatchScanActivity$6;->this$0:Lqrfix/BatchScanActivity;

    invoke-static {v0}, Lqrfix/BatchScanActivity;->access$600(Lqrfix/BatchScanActivity;)V

    :cond_2
    return-void
.end method
