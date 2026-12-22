.class Lqrfix/WifiCardHelper$1;
.super Ljava/lang/Object;
.source "WifiCardHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/WifiCardHelper;->showDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$etEnc:Landroid/widget/EditText;

.field final synthetic val$etPass:Landroid/widget/EditText;

.field final synthetic val$etSsid:Landroid/widget/EditText;

.field final synthetic val$etTitle:Landroid/widget/EditText;

.field final synthetic val$swShow:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Landroid/widget/Switch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/WifiCardHelper$1;->val$dlg:Landroid/app/AlertDialog;

    iput-object p2, p0, Lqrfix/WifiCardHelper$1;->val$etSsid:Landroid/widget/EditText;

    iput-object p3, p0, Lqrfix/WifiCardHelper$1;->val$etPass:Landroid/widget/EditText;

    iput-object p4, p0, Lqrfix/WifiCardHelper$1;->val$etEnc:Landroid/widget/EditText;

    iput-object p5, p0, Lqrfix/WifiCardHelper$1;->val$etTitle:Landroid/widget/EditText;

    iput-object p6, p0, Lqrfix/WifiCardHelper$1;->val$act:Landroid/app/Activity;

    iput-object p7, p0, Lqrfix/WifiCardHelper$1;->val$swShow:Landroid/widget/Switch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lqrfix/WifiCardHelper$1;->val$dlg:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lqrfix/WifiCardHelper$1$1;

    invoke-direct {v0, p0}, Lqrfix/WifiCardHelper$1$1;-><init>(Lqrfix/WifiCardHelper$1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
