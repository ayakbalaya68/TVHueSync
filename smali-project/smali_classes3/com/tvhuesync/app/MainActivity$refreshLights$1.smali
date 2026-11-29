.class final Lcom/tvhuesync/app/MainActivity$refreshLights$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/MainActivity;->refreshLights()V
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
    c = "com.tvhuesync.app.MainActivity$refreshLights$1"
    f = "MainActivity.kt"
    i = {}
    l = {
        0xb6
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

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
            "Lcom/tvhuesync/app/MainActivity$refreshLights$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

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

    new-instance v0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;

    iget-object v1, p0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-direct {v0, v1, p2}, Lcom/tvhuesync/app/MainActivity$refreshLights$1;-><init>(Lcom/tvhuesync/app/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 181
    iget v1, p0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v0, p0

    .local v0, "this":Lcom/tvhuesync/app/MainActivity$refreshLights$1;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v1, v0, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/tvhuesync/app/MainActivity;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, v0

    move-object v0, p1

    goto :goto_0

    .end local v0    # "this":Lcom/tvhuesync/app/MainActivity$refreshLights$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 182
    .local v1, "this":Lcom/tvhuesync/app/MainActivity$refreshLights$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget-object v3, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    iget-object v4, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v4}, Lcom/tvhuesync/app/MainActivity;->access$getBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v5}, Lcom/tvhuesync/app/MainActivity;->access$getUsername$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/tvhuesync/app/MainActivity$refreshLights$1$1;

    iget-object v7, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-direct {v6, v7}, Lcom/tvhuesync/app/MainActivity$refreshLights$1$1;-><init>(Lcom/tvhuesync/app/MainActivity;)V

    check-cast v6, Lkotlin/jvm/functions/Function1;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->L$0:Ljava/lang/Object;

    const/4 v8, 0x1

    iput v8, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->label:I

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/tvhuesync/app/HueApiClient;->getLights(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_0

    .line 181
    return-object v0

    .line 182
    :cond_0
    move-object v0, p1

    move-object p1, v3

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    check-cast p1, Ljava/util/List;

    invoke-static {v2, p1}, Lcom/tvhuesync/app/MainActivity;->access$setLights$p(Lcom/tvhuesync/app/MainActivity;Ljava/util/List;)V

    .line 183
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {p1}, Lcom/tvhuesync/app/MainActivity;->access$renderLightCheckboxes(Lcom/tvhuesync/app/MainActivity;)V

    .line 184
    iget-object p1, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v3, Lcom/tvhuesync/app/R$string;->toast_lights_found:I

    iget-object v4, v1, Lcom/tvhuesync/app/MainActivity$refreshLights$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v4}, Lcom/tvhuesync/app/MainActivity;->access$getLights$p(Lcom/tvhuesync/app/MainActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/tvhuesync/app/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lcom/tvhuesync/app/MainActivity;->access$toast(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 185
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
