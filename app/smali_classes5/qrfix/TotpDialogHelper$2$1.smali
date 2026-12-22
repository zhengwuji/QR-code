.class Lqrfix/TotpDialogHelper$2$1;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/TotpDialogHelper$2;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/TotpDialogHelper$2;


# direct methods
.method constructor <init>(Lqrfix/TotpDialogHelper$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$2$1;->this$0:Lqrfix/TotpDialogHelper$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lqrfix/TotpDialogHelper$2$1;->this$0:Lqrfix/TotpDialogHelper$2;

    iget-object p1, p1, Lqrfix/TotpDialogHelper$2;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lqrfix/TotpDialogHelper;->access$100(Landroid/app/Activity;)V

    return-void
.end method
