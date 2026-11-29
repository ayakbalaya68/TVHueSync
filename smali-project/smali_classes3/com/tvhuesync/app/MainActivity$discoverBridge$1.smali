.class final Lcom/tvhuesync/app/MainActivity$discoverBridge$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/MainActivity;->discoverBridge()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.tvhuesync.app.MainActivity$discoverBridge$1"
    f = "MainActivity.kt"
    i = {}
    l = {
        0x7e
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/tvhuesync/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/tvhuesync/app/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tvhuesync/app/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/tvhuesync/app/MainActivity$discoverBridge$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;

    iget-object v1, p0, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-direct {v0, v1, p2}, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;-><init>(Lcom/tvhuesync/app/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 125
    iget v1, p0, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/tvhuesync/app/MainActivity$discoverBridge$1;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v0

    move-object v0, p1

    goto :goto_0

    .end local v0    # "this":Lcom/tvhuesync/app/MainActivity$discoverBridge$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 126
    .local v1, "this":Lcom/tvhuesync/app/MainActivity$discoverBridge$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    sget-object v2, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x1

    iput v4, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->label:I

    invoke-virtual {v2, v3}, Lcom/tvhuesync/app/HueApiClient;->discoverBridges(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    .line 125
    return-object v0

    .line 126
    :cond_0
    move-object v0, p1

    move-object p1, v2

    .line 125
    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 127
    .local p1, "bridges":Ljava/util/List;
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v3, "getString(...)"

    if-eqz v2, :cond_1

    .line 128
    .end local p1    # "bridges":Ljava/util/List;
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v4, Lcom/tvhuesync/app/R$string;->toast_bridge_not_found:I

    invoke-virtual {v2, v4}, Lcom/tvhuesync/app/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lcom/tvhuesync/app/MainActivity;->access$toast(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    goto :goto_1

    .line 130
    .restart local p1    # "bridges":Ljava/util/List;
    :cond_1
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tvhuesync/app/HueBridge;

    invoke-virtual {v4}, Lcom/tvhuesync/app/HueBridge;->getIp()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/tvhuesync/app/MainActivity;->access$setBridgeIp$p(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 131
    .end local p1    # "bridges":Ljava/util/List;
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {p1}, Lcom/tvhuesync/app/MainActivity;->access$getEditBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p1, "editBridgeIp"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_2
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v4, Lcom/tvhuesync/app/R$string;->toast_bridge_found:I

    iget-object v5, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v5}, Lcom/tvhuesync/app/MainActivity;->access$getBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/tvhuesync/app/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lcom/tvhuesync/app/MainActivity;->access$toast(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 134
    :goto_1
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$discoverBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {p1}, Lcom/tvhuesync/app/MainActivity;->access$updateStatus(Lcom/tvhuesync/app/MainActivity;)V

    .line 135
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
