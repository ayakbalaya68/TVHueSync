.class final Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/MainActivity;->pairWithBridge()V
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
    c = "com.tvhuesync.app.MainActivity$pairWithBridge$1"
    f = "MainActivity.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0x98,
        0x9a
    }
    m = "invokeSuspend"
    n = {
        "attempts",
        "result",
        "attempts"
    }
    s = {
        "I$0",
        "L$0",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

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
            "Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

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

    new-instance v0, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;

    iget-object v1, p0, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-direct {v0, v1, p2}, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;-><init>(Lcom/tvhuesync/app/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 147
    iget v1, p0, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->label:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    move-object v1, p0

    .local v1, "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .local p1, "$result":Ljava/lang/Object;
    iget v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->I$0:I

    .local v3, "attempts":I
    iget-object v4, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/tvhuesync/app/HuePairing;

    .local v4, "result":Lcom/tvhuesync/app/HuePairing;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    .end local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .end local v3    # "attempts":I
    .end local v4    # "result":Lcom/tvhuesync/app/HuePairing;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object v1, p0

    .restart local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    iget v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->I$0:I

    .restart local v3    # "attempts":I
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v4, v3

    move-object v3, v1

    move-object v1, v0

    move-object v0, p1

    goto :goto_1

    .end local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .end local v3    # "attempts":I
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 149
    .restart local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 150
    .local v3, "result":Lcom/tvhuesync/app/HuePairing;
    const/4 v4, 0x0

    .line 151
    .local v4, "attempts":I
    :goto_0
    if-nez v3, :cond_3

    const/16 v5, 0xf

    if-ge v4, v5, :cond_3

    .line 152
    .end local v3    # "result":Lcom/tvhuesync/app/HuePairing;
    sget-object v3, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    iget-object v5, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v5}, Lcom/tvhuesync/app/MainActivity;->access$getBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x0

    iput-object v7, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->L$0:Ljava/lang/Object;

    iput v4, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->I$0:I

    iput v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->label:I

    invoke-virtual {v3, v5, v6}, Lcom/tvhuesync/app/HueApiClient;->registerUser(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_0

    .line 147
    return-object v0

    .line 152
    :cond_0
    move-object v8, v0

    move-object v0, p1

    move-object p1, v3

    move-object v3, v1

    move-object v1, v8

    .line 147
    .end local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    .local v3, "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    :goto_1
    check-cast p1, Lcom/tvhuesync/app/HuePairing;

    .line 153
    .local p1, "result":Lcom/tvhuesync/app/HuePairing;
    if-nez p1, :cond_2

    .line 154
    move-object v5, v3

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object p1, v3, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->L$0:Ljava/lang/Object;

    iput v4, v3, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->I$0:I

    const/4 v6, 0x2

    iput v6, v3, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->label:I

    const-wide/16 v6, 0x7d0

    invoke-static {v6, v7, v5}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_1

    .line 147
    return-object v1

    .line 154
    :cond_1
    move v8, v4

    move-object v4, p1

    move-object p1, v0

    move-object v0, v1

    move-object v1, v3

    move v3, v8

    .line 155
    .end local v0    # "$result":Ljava/lang/Object;
    .restart local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .local v3, "attempts":I
    .local v4, "result":Lcom/tvhuesync/app/HuePairing;
    .local p1, "$result":Ljava/lang/Object;
    :goto_2
    add-int/2addr v3, v2

    move-object v8, v4

    move v4, v3

    move-object v3, v8

    goto :goto_0

    .line 153
    .end local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .restart local v0    # "$result":Ljava/lang/Object;
    .local v3, "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .local v4, "attempts":I
    .local p1, "result":Lcom/tvhuesync/app/HuePairing;
    :cond_2
    move-object v8, v3

    move-object v3, p1

    move-object p1, v0

    move-object v0, v1

    move-object v1, v8

    goto :goto_0

    .line 159
    .end local v0    # "$result":Ljava/lang/Object;
    .end local v4    # "attempts":I
    .restart local v1    # "this":Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;
    .local v3, "result":Lcom/tvhuesync/app/HuePairing;
    .local p1, "$result":Ljava/lang/Object;
    :cond_3
    const-string v0, "getString(...)"

    if-eqz v3, :cond_4

    .line 160
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-virtual {v3}, Lcom/tvhuesync/app/HuePairing;->getUsername()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/tvhuesync/app/MainActivity;->access$setUsername$p(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 161
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-virtual {v3}, Lcom/tvhuesync/app/HuePairing;->getClientKey()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/tvhuesync/app/MainActivity;->access$setClientKey$p(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 162
    .end local v3    # "result":Lcom/tvhuesync/app/HuePairing;
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getPrefs(Lcom/tvhuesync/app/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 163
    iget-object v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v3}, Lcom/tvhuesync/app/MainActivity;->access$getBridgeIp$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "bridge_ip"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 164
    iget-object v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v3}, Lcom/tvhuesync/app/MainActivity;->access$getUsername$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "username"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 165
    iget-object v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v3}, Lcom/tvhuesync/app/MainActivity;->access$getClientKey$p(Lcom/tvhuesync/app/MainActivity;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "client_key"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 166
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 167
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    iget-object v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v4, Lcom/tvhuesync/app/R$string;->toast_pairing_success:I

    invoke-virtual {v3, v4}, Lcom/tvhuesync/app/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/tvhuesync/app/MainActivity;->access$toast(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 168
    iget-object v0, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v0}, Lcom/tvhuesync/app/MainActivity;->access$refreshLights(Lcom/tvhuesync/app/MainActivity;)V

    goto :goto_3

    .line 170
    :cond_4
    iget-object v2, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    iget-object v3, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v4, Lcom/tvhuesync/app/R$string;->toast_pairing_failed:I

    invoke-virtual {v3, v4}, Lcom/tvhuesync/app/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/tvhuesync/app/MainActivity;->access$toast(Lcom/tvhuesync/app/MainActivity;Ljava/lang/String;)V

    .line 172
    :goto_3
    iget-object v0, v1, Lcom/tvhuesync/app/MainActivity$pairWithBridge$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v0}, Lcom/tvhuesync/app/MainActivity;->access$updateStatus(Lcom/tvhuesync/app/MainActivity;)V

    .line 173
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
