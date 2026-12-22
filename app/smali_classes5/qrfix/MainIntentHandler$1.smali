.class Lqrfix/MainIntentHandler$1;
.super Ljava/lang/Object;
.source "MainIntentHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/MainIntentHandler;->handleIntent(Landroid/app/Activity;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actRef:Landroid/app/Activity;

.field final synthetic val$days:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/MainIntentHandler$1;->val$actRef:Landroid/app/Activity;

    iput p2, p0, Lqrfix/MainIntentHandler$1;->val$days:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lqrfix/MainIntentHandler$1;->val$actRef:Landroid/app/Activity;

    iget v1, p0, Lqrfix/MainIntentHandler$1;->val$days:I

    invoke-static {v0, v1}, Lqrfix/HostBridge;->pruneOldHistory(Landroid/content/Context;I)I

    return-void
.end method
