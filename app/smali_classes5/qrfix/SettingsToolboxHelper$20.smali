.class Lqrfix/SettingsToolboxHelper$20;
.super Ljava/lang/Object;
.source "SettingsToolboxHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/SettingsToolboxHelper;->showRetentionPicker(Landroid/content/Context;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$valView:Landroid/widget/TextView;

.field final synthetic val$vals:[I


# direct methods
.method constructor <init>([ILandroid/content/Context;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/SettingsToolboxHelper$20;->val$vals:[I

    iput-object p2, p0, Lqrfix/SettingsToolboxHelper$20;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lqrfix/SettingsToolboxHelper$20;->val$valView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lqrfix/SettingsToolboxHelper$20;->val$vals:[I

    aget p1, p1, p2

    if-gez p1, :cond_0

    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lqrfix/SettingsToolboxHelper$20$1;

    invoke-direct {p2, p0}, Lqrfix/SettingsToolboxHelper$20$1;-><init>(Lqrfix/SettingsToolboxHelper$20;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_0
    iget-object p2, p0, Lqrfix/SettingsToolboxHelper$20;->val$ctx:Landroid/content/Context;

    invoke-static {p2, p1}, Lqrfix/QrConfig;->setRetentionDays(Landroid/content/Context;I)V

    iget-object p2, p0, Lqrfix/SettingsToolboxHelper$20;->val$valView:Landroid/widget/TextView;

    invoke-static {p1}, Lqrfix/SettingsToolboxHelper;->access$300(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez p1, :cond_1

    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lqrfix/SettingsToolboxHelper$20$2;

    invoke-direct {v0, p0, p1}, Lqrfix/SettingsToolboxHelper$20$2;-><init>(Lqrfix/SettingsToolboxHelper$20;I)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method
