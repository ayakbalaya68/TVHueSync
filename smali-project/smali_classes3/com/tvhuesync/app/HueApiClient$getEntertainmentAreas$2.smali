.class final Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HueApiClient.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/HueApiClient;->getEntertainmentAreas(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHueApiClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HueApiClient.kt\ncom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,148:1\n1045#2:149\n*S KotlinDebug\n*F\n+ 1 HueApiClient.kt\ncom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2\n*L\n90#1:149\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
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
    c = "com.tvhuesync.app.HueApiClient$getEntertainmentAreas$2"
    f = "HueApiClient.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $applicationKey:Ljava/lang/String;

.field final synthetic $bridgeIp:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$bridgeIp:Ljava/lang/String;

    iput-object p2, p0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$applicationKey:Ljava/lang/String;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;

    iget-object v1, p0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$bridgeIp:Ljava/lang/String;

    iget-object v2, p0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$applicationKey:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p2}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    const-string v0, "optString(...)"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 71
    move-object/from16 v1, p0

    iget v2, v1, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .local v2, "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    move-object/from16 v3, p1

    .line 72
    .local v3, "$result":Ljava/lang/Object;
    nop

    .line 73
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    sget-object v5, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    .line 74
    iget-object v6, v2, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$bridgeIp:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https://"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/clip/v2/resource/entertainment_configuration"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 75
    const-string v7, "GET"

    iget-object v8, v2, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;->$applicationKey:Ljava/lang/String;

    .line 73
    const/4 v9, 0x0

    invoke-static {v5, v6, v7, v9, v8}, Lcom/tvhuesync/app/HueApiClient;->access$httpRequest(Lcom/tvhuesync/app/HueApiClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 77
    .local v4, "obj":Lorg/json/JSONObject;
    const-string v5, "data"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .end local v4    # "obj":Lorg/json/JSONObject;
    if-nez v5, :cond_0

    :try_start_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 96
    :catch_0
    move-exception v0

    move-object/from16 v17, v2

    move-object/from16 p1, v3

    goto/16 :goto_4

    .line 77
    :cond_0
    move-object v4, v5

    .line 78
    .local v4, "data":Lorg/json/JSONArray;
    :try_start_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$invokeSuspend_u24lambda_u242":Ljava/util/List;
    const/4 v7, 0x0

    .line 79
    .local v7, "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1":I
    const/4 v8, 0x0

    .local v8, "i":I
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    :goto_0
    if-ge v8, v9, :cond_5

    .line 80
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 81
    .local v10, "area":Lorg/json/JSONObject;
    const-string v11, "channels"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    if-nez v11, :cond_1

    :try_start_3
    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :cond_1
    :try_start_4
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 82
    .local v11, "channels":Lorg/json/JSONArray;
    :goto_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12

    move-object v13, v12

    .local v13, "$this$invokeSuspend_u24lambda_u242_u24lambda_u240":Ljava/util/List;
    const/4 v14, 0x0

    .line 83
    .local v14, "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1$parsed$1":I
    const/4 v15, 0x0

    .local v15, "j":I
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_2
    if-ge v15, v1, :cond_3

    .line 84
    invoke-virtual {v11, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v16

    move-object/from16 p1, v16

    .line 85
    .local p1, "ch":Lorg/json/JSONObject;
    move/from16 v16, v1

    const-string v1, "channel_id"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    move-object/from16 v17, v2

    move-object/from16 v2, p1

    .end local p1    # "ch":Lorg/json/JSONObject;
    .local v2, "ch":Lorg/json/JSONObject;
    .local v17, "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    :try_start_5
    invoke-virtual {v2, v1, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 86
    .local v1, "id":I
    move-object/from16 p1, v3

    .end local v3    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    :try_start_6
    const-string v3, "position"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    move-object v2, v3

    .line 87
    .local v2, "pos":Lorg/json/JSONObject;
    if-eqz v2, :cond_2

    const-string v3, "x"

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    .end local v4    # "data":Lorg/json/JSONArray;
    .local v18, "data":Lorg/json/JSONArray;
    int-to-double v4, v15

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    goto :goto_3

    .end local v18    # "data":Lorg/json/JSONArray;
    .restart local v4    # "data":Lorg/json/JSONArray;
    :cond_2
    move-object/from16 v18, v4

    move-object/from16 v19, v5

    .end local v2    # "pos":Lorg/json/JSONObject;
    .end local v4    # "data":Lorg/json/JSONArray;
    .restart local v18    # "data":Lorg/json/JSONArray;
    int-to-double v3, v15

    :goto_3
    move-wide v2, v3

    .line 88
    .local v2, "x":D
    new-instance v4, Lcom/tvhuesync/app/HueApiClient$EntertainmentChannel;

    invoke-direct {v4, v1, v2, v3}, Lcom/tvhuesync/app/HueApiClient$EntertainmentChannel;-><init>(ID)V

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    nop

    .end local v1    # "id":I
    .end local v2    # "x":D
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, p1

    move/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    goto :goto_2

    .line 96
    .end local v6    # "$this$invokeSuspend_u24lambda_u242":Ljava/util/List;
    .end local v7    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1":I
    .end local v8    # "i":I
    .end local v10    # "area":Lorg/json/JSONObject;
    .end local v11    # "channels":Lorg/json/JSONArray;
    .end local v13    # "$this$invokeSuspend_u24lambda_u242_u24lambda_u240":Ljava/util/List;
    .end local v14    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1$parsed$1":I
    .end local v15    # "j":I
    .end local v18    # "data":Lorg/json/JSONArray;
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catch_1
    move-exception v0

    move-object/from16 p1, v3

    .end local v3    # "$result":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    goto/16 :goto_4

    .line 83
    .end local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v4    # "data":Lorg/json/JSONArray;
    .restart local v6    # "$this$invokeSuspend_u24lambda_u242":Ljava/util/List;
    .restart local v7    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1":I
    .restart local v8    # "i":I
    .restart local v10    # "area":Lorg/json/JSONObject;
    .restart local v11    # "channels":Lorg/json/JSONArray;
    .restart local v13    # "$this$invokeSuspend_u24lambda_u242_u24lambda_u240":Ljava/util/List;
    .restart local v14    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1$parsed$1":I
    .restart local v15    # "j":I
    :cond_3
    move-object/from16 v17, v2

    move-object/from16 p1, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    .line 90
    .end local v2    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "data":Lorg/json/JSONArray;
    .end local v11    # "channels":Lorg/json/JSONArray;
    .end local v15    # "j":I
    .restart local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local v18    # "data":Lorg/json/JSONArray;
    .restart local p1    # "$result":Ljava/lang/Object;
    nop

    .line 82
    .end local v13    # "$this$invokeSuspend_u24lambda_u242_u24lambda_u240":Ljava/util/List;
    .end local v14    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1$parsed$1":I
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 90
    .local v1, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 149
    .local v2, "$i$f$sortedBy":I
    new-instance v3, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2$invokeSuspend$lambda$2$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2$invokeSuspend$lambda$2$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    .line 90
    .end local v1    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedBy":I
    nop

    .line 82
    move-object v1, v3

    .line 91
    .local v1, "parsed":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_4

    .line 92
    new-instance v2, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    const-string v3, "id"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "name"

    const-string v5, "Entertainment"

    invoke-virtual {v10, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3, v4, v1}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 91
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    .end local v1    # "parsed":Ljava/util/List;
    .end local v10    # "area":Lorg/json/JSONObject;
    :cond_4
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    goto/16 :goto_0

    .end local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local v18    # "data":Lorg/json/JSONArray;
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    .restart local v4    # "data":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v17, v2

    move-object/from16 p1, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    .line 95
    .end local v2    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .end local v4    # "data":Lorg/json/JSONArray;
    .end local v8    # "i":I
    .restart local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local v18    # "data":Lorg/json/JSONArray;
    .restart local p1    # "$result":Ljava/lang/Object;
    nop

    .line 78
    .end local v6    # "$this$invokeSuspend_u24lambda_u242":Ljava/util/List;
    .end local v7    # "$i$a$-buildList-HueApiClient$getEntertainmentAreas$2$1":I
    invoke-static/range {v19 .. v19}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .end local v18    # "data":Lorg/json/JSONArray;
    goto :goto_5

    .line 96
    :catch_2
    move-exception v0

    goto :goto_4

    .end local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v2    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local v3    # "$result":Ljava/lang/Object;
    :catch_3
    move-exception v0

    move-object/from16 v17, v2

    move-object/from16 p1, v3

    .end local v2    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .end local v3    # "$result":Ljava/lang/Object;
    .restart local v17    # "this":Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    :goto_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 72
    :goto_5
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
