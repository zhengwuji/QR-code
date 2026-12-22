.class Lqrfix/SettingsToolboxHelper$20$1$1;
.super Ljava/lang/Object;
.source "SettingsToolboxHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/SettingsToolboxHelper$20$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lqrfix/SettingsToolboxHelper$20$1;

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lqrfix/SettingsToolboxHelper$20$1;I)V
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

    iput-object p1, p0, Lqrfix/SettingsToolboxHelper$20$1$1;->this$1:Lqrfix/SettingsToolboxHelper$20$1;

    iput p2, p0, Lqrfix/SettingsToolboxHelper$20$1$1;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lqrfix/SettingsToolboxHelper$20$1$1;->this$1:Lqrfix/SettingsToolboxHelper$20$1;

    iget-object v0, v0, Lqrfix/SettingsToolboxHelper$20$1;->this$0:Lqrfix/SettingsToolboxHelper$20;

    iget-object v0, v0, Lqrfix/SettingsToolboxHelper$20;->val$ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u6e05\u7406 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lqrfix/SettingsToolboxHelper$20$1$1;->val$n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u6761\u65e7\u8bb0\u5f55"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
