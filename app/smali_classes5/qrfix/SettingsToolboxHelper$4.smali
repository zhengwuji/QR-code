.class Lqrfix/SettingsToolboxHelper$4;
.super Ljava/lang/Object;
.source "SettingsToolboxHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/SettingsToolboxHelper;->attachToSettings(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$tvRetVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/SettingsToolboxHelper$4;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lqrfix/SettingsToolboxHelper$4;->val$tvRetVal:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lqrfix/SettingsToolboxHelper$4;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lqrfix/SettingsToolboxHelper$4;->val$tvRetVal:Landroid/widget/TextView;

    invoke-static {p1, v0}, Lqrfix/SettingsToolboxHelper;->access$000(Landroid/content/Context;Landroid/widget/TextView;)V

    return-void
.end method
