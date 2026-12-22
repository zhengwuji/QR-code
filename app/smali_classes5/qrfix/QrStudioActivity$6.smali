.class Lqrfix/QrStudioActivity$6;
.super Ljava/lang/Object;
.source "QrStudioActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/QrStudioActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/QrStudioActivity;

.field final synthetic val$col:I


# direct methods
.method constructor <init>(Lqrfix/QrStudioActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/QrStudioActivity$6;->this$0:Lqrfix/QrStudioActivity;

    iput p2, p0, Lqrfix/QrStudioActivity$6;->val$col:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/QrStudioActivity$6;->this$0:Lqrfix/QrStudioActivity;

    iget v0, p0, Lqrfix/QrStudioActivity$6;->val$col:I

    invoke-static {p1, v0}, Lqrfix/QrStudioActivity;->access$202(Lqrfix/QrStudioActivity;I)I

    iget-object p1, p0, Lqrfix/QrStudioActivity$6;->this$0:Lqrfix/QrStudioActivity;

    invoke-static {p1}, Lqrfix/QrStudioActivity;->access$100(Lqrfix/QrStudioActivity;)V

    return-void
.end method
