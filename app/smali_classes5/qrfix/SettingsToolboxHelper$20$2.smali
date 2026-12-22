.class Lqrfix/SettingsToolboxHelper$20$2;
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

.field final synthetic val$days:I


# direct methods
.method constructor <init>(Lqrfix/SettingsToolboxHelper$20;I)V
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

    iput-object p1, p0, Lqrfix/SettingsToolboxHelper$20$2;->this$0:Lqrfix/SettingsToolboxHelper$20;

    iput p2, p0, Lqrfix/SettingsToolboxHelper$20$2;->val$days:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lqrfix/SettingsToolboxHelper$20$2;->this$0:Lqrfix/SettingsToolboxHelper$20;

    iget-object v0, v0, Lqrfix/SettingsToolboxHelper$20;->val$ctx:Landroid/content/Context;

    iget v1, p0, Lqrfix/SettingsToolboxHelper$20$2;->val$days:I

    invoke-static {v0, v1}, Lqrfix/HostBridge;->pruneOldHistory(Landroid/content/Context;I)I

    return-void
.end method
