.class Lqrfix/SettingsToolboxHelper$20$1;
.super Ljava/lang/Object;
.source "SettingsToolboxHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/SettingsToolboxHelper$20;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/SettingsToolboxHelper$20;


# direct methods
.method constructor <init>(Lqrfix/SettingsToolboxHelper$20;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lqrfix/SettingsToolboxHelper$20$1;->this$0:Lqrfix/SettingsToolboxHelper$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lqrfix/SettingsToolboxHelper$20$1;->this$0:Lqrfix/SettingsToolboxHelper$20;

    iget-object v0, v0, Lqrfix/SettingsToolboxHelper$20;->val$ctx:Landroid/content/Context;

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lqrfix/HostBridge;->pruneOldHistory(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lqrfix/SettingsToolboxHelper$20$1;->this$0:Lqrfix/SettingsToolboxHelper$20;

    iget-object v1, v1, Lqrfix/SettingsToolboxHelper$20;->val$valView:Landroid/widget/TextView;

    new-instance v2, Lqrfix/SettingsToolboxHelper$20$1$1;

    invoke-direct {v2, p0, v0}, Lqrfix/SettingsToolboxHelper$20$1$1;-><init>(Lqrfix/SettingsToolboxHelper$20$1;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
