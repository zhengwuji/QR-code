.class Lqrfix/TotpDialogHelper$3;
.super Ljava/lang/Object;
.source "TotpDialogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/TotpDialogHelper;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlgRef:[Landroid/app/AlertDialog;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$tick:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;[Ljava/lang/Runnable;[Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/TotpDialogHelper$3;->val$handler:Landroid/os/Handler;

    iput-object p2, p0, Lqrfix/TotpDialogHelper$3;->val$tick:[Ljava/lang/Runnable;

    iput-object p3, p0, Lqrfix/TotpDialogHelper$3;->val$dlgRef:[Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    iget-object p1, p0, Lqrfix/TotpDialogHelper$3;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lqrfix/TotpDialogHelper$3;->val$tick:[Ljava/lang/Runnable;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lqrfix/TotpDialogHelper$3;->val$dlgRef:[Landroid/app/AlertDialog;

    const/4 v0, 0x0

    aput-object v0, p1, v1

    return-void
.end method
