.class final Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ScreenCaptureService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/ScreenCaptureService;->startStreamLoop()V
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
    c = "com.tvhuesync.app.ScreenCaptureService$startStreamLoop$1"
    f = "ScreenCaptureService.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x203
    }
    m = "invokeSuspend"
    n = {
        "sent",
        "lastReport"
    }
    s = {
        "J$0",
        "J$1"
    }
.end annotation


# instance fields
.field J$0:J

.field J$1:J

.field label:I

.field final synthetic this$0:Lcom/tvhuesync/app/ScreenCaptureService;


# direct methods
.method constructor <init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tvhuesync/app/ScreenCaptureService;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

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

    new-instance v0, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;

    iget-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-direct {v0, v1, p2}, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    const-string v1, "getString(...)"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 489
    move-object/from16 v2, p0

    iget v3, v2, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->label:I

    packed-switch v3, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v3, p0

    .local v3, "this":Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
    move-object/from16 v4, p1

    .local v4, "$result":Ljava/lang/Object;
    iget-wide v5, v3, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->J$1:J

    .local v5, "lastReport":J
    iget-wide v7, v3, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->J$0:J

    .local v7, "sent":J
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object v3, v0

    move-object/from16 v19, v4

    move-object/from16 v4, v18

    move-wide/from16 v20, v5

    move-object/from16 v5, v19

    move-wide v6, v7

    move-wide/from16 v8, v20

    goto/16 :goto_6

    .end local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v5    # "lastReport":J
    .end local v7    # "sent":J
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    .restart local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
    move-object/from16 v4, p1

    .line 490
    .restart local v4    # "$result":Ljava/lang/Object;
    const-wide/16 v5, 0x0

    .line 491
    .local v5, "sent":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-wide v8, v7

    move-wide v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v0

    .line 492
    .end local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
    .local v4, "this":Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;
    .local v5, "$result":Ljava/lang/Object;
    .local v6, "sent":J
    .local v8, "lastReport":J
    :goto_0
    iget-object v0, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v0}, Lcom/tvhuesync/app/ScreenCaptureService;->access$getStream$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueEntertainmentClient;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 493
    nop

    .line 494
    :try_start_0
    iget-object v0, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v0}, Lcom/tvhuesync/app/ScreenCaptureService;->access$getStream$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueEntertainmentClient;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 495
    .local v0, "streamer":Lcom/tvhuesync/app/HueEntertainmentClient;
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-object v12, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v12}, Lcom/tvhuesync/app/ScreenCaptureService;->access$getTestRedUntilMs$p(Lcom/tvhuesync/app/ScreenCaptureService;)J

    move-result-wide v12

    cmp-long v10, v10, v12

    const/4 v11, 0x0

    if-gez v10, :cond_3

    .line 496
    iget-object v10, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v10}, Lcom/tvhuesync/app/ScreenCaptureService;->access$getEntertainment$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    move-result-object v10

    if-eqz v10, :cond_1

    invoke-virtual {v10}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v10

    if-eqz v10, :cond_1

    array-length v10, v10

    goto :goto_1

    :cond_1
    move v10, v11

    .line 497
    .local v10, "count":I
    :goto_1
    new-array v12, v10, [[I

    move v13, v11

    :goto_2
    if-ge v13, v10, :cond_2

    const/16 v14, 0xff

    filled-new-array {v14, v11, v11}, [I

    move-result-object v14

    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .end local v10    # "count":I
    :cond_2
    goto :goto_3

    .line 499
    :cond_3
    iget-object v10, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v10}, Lcom/tvhuesync/app/AudioReactive;->zones(Ljava/lang/Object;)[[I

    move-result-object v12

    .line 495
    :goto_3
    move-object v10, v12

    .line 501
    .local v10, "test":[[I
    if-eqz v10, :cond_4

    .line 502
    invoke-virtual {v0, v10}, Lcom/tvhuesync/app/HueEntertainmentClient;->send([[I)V

    .line 503
    .end local v0    # "streamer":Lcom/tvhuesync/app/HueEntertainmentClient;
    .end local v10    # "test":[[I
    const-wide/16 v12, 0x1

    add-long/2addr v6, v12

    .line 505
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 506
    .local v12, "now":J
    sub-long v14, v12, v8

    const-wide/16 v16, 0x3e8

    cmp-long v0, v14, v16

    if-ltz v0, :cond_7

    .line 507
    iget-object v0, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    iget-object v10, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    sget v14, Lcom/tvhuesync/app/R$string;->diag_stream_connected:I

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v15

    iget-object v11, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v11}, Lcom/tvhuesync/app/ScreenCaptureService;->access$getEntertainment$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    move-result-object v11

    if-eqz v11, :cond_5

    invoke-virtual {v11}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v11

    if-eqz v11, :cond_5

    array-length v11, v11

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    :goto_4
    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v15, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v14, v11}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "STREAM_OK"

    invoke-static {v0, v10, v11}, Lcom/tvhuesync/app/ScreenCaptureService;->access$broadcastDiagnostic(Lcom/tvhuesync/app/ScreenCaptureService;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 508
    const-wide/16 v6, 0x0

    .line 509
    move-wide v8, v12

    .end local v12    # "now":J
    goto :goto_5

    .line 511
    :catch_0
    move-exception v0

    .line 512
    .local v0, "e":Ljava/lang/Exception;
    const-string v10, "Stream gonderme hatasi"

    move-object v11, v0

    check-cast v11, Ljava/lang/Throwable;

    const-string v12, "TvHueSync"

    invoke-static {v12, v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 513
    iget-object v10, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    iget-object v11, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    sget v12, Lcom/tvhuesync/app/R$string;->diag_stream_error:I

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v13

    .end local v0    # "e":Ljava/lang/Exception;
    :cond_6
    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v11, v12, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "HUE_ERROR"

    invoke-static {v10, v0, v11}, Lcom/tvhuesync/app/ScreenCaptureService;->access$broadcastDiagnostic(Lcom/tvhuesync/app/ScreenCaptureService;Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    :cond_7
    :goto_5
    move-object v0, v4

    check-cast v0, Lkotlin/coroutines/Continuation;

    iput-wide v6, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->J$0:J

    iput-wide v8, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->J$1:J

    const/4 v10, 0x1

    iput v10, v4, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;->label:I

    const-wide/16 v10, 0x14

    invoke-static {v10, v11, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_8

    .line 489
    return-object v3

    .line 515
    :cond_8
    :goto_6
    goto/16 :goto_0

    .line 517
    .end local v6    # "sent":J
    .end local v8    # "lastReport":J
    :cond_9
    :goto_7
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
