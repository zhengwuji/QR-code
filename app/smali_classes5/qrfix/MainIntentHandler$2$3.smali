.class Lqrfix/MainIntentHandler$2$3;
.super Ljava/lang/Object;
.source "MainIntentHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lqrfix/MainIntentHandler$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lqrfix/MainIntentHandler$2;

.field final synthetic val$fmt:Ljava/lang/String;

.field final synthetic val$res:Lqrfix/EnhancedDecoder$DecodedResult;


# direct methods
.method constructor <init>(Lqrfix/MainIntentHandler$2;Lqrfix/EnhancedDecoder$DecodedResult;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lqrfix/MainIntentHandler$2$3;->this$0:Lqrfix/MainIntentHandler$2;

    iput-object p2, p0, Lqrfix/MainIntentHandler$2$3;->val$res:Lqrfix/EnhancedDecoder$DecodedResult;

    iput-object p3, p0, Lqrfix/MainIntentHandler$2$3;->val$fmt:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lqrfix/MainIntentHandler$2$3;->this$0:Lqrfix/MainIntentHandler$2;

    iget-object v0, v0, Lqrfix/MainIntentHandler$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lqrfix/MainIntentHandler$2$3;->val$res:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v1, v1, Lqrfix/EnhancedDecoder$DecodedResult;->text:Ljava/lang/String;

    iget-object v2, p0, Lqrfix/MainIntentHandler$2$3;->val$fmt:Ljava/lang/String;

    iget-object v3, p0, Lqrfix/MainIntentHandler$2$3;->val$res:Lqrfix/EnhancedDecoder$DecodedResult;

    iget-object v3, v3, Lqrfix/EnhancedDecoder$DecodedResult;->method:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lqrfix/MainIntentHandler;->access$000(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
