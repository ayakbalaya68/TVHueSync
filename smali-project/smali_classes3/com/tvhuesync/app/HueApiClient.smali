.class public final Lcom/tvhuesync/app/HueApiClient;
.super Ljava/lang/Object;
.source "HueApiClient.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;,
        Lcom/tvhuesync/app/HueApiClient$EntertainmentChannel;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHueApiClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HueApiClient.kt\ncom/tvhuesync/app/HueApiClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,148:1\n1#2:149\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002$%B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\u0086@\u00a2\u0006\u0002\u0010\tJ$\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u000fJ:\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\r2\u0014\u0008\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u0014H\u0086@\u00a2\u0006\u0002\u0010\u0015J.\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\r2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0002J\u0008\u0010\u001a\u001a\u00020\u001bH\u0002J\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0006\u0010\u000c\u001a\u00020\rH\u0086@\u00a2\u0006\u0002\u0010\u001eJ.\u0010\u001f\u001a\u00020 2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010!\u001a\u00020\r2\u0006\u0010\"\u001a\u00020 H\u0086@\u00a2\u0006\u0002\u0010#R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
    }
    d2 = {
        "Lcom/tvhuesync/app/HueApiClient;",
        "",
        "()V",
        "CONNECT_TIMEOUT_MS",
        "",
        "READ_TIMEOUT_MS",
        "discoverBridges",
        "",
        "Lcom/tvhuesync/app/HueBridge;",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getEntertainmentAreas",
        "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
        "bridgeIp",
        "",
        "applicationKey",
        "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getLights",
        "Lcom/tvhuesync/app/HueLight;",
        "username",
        "fallbackName",
        "Lkotlin/Function1;",
        "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "httpRequest",
        "urlString",
        "method",
        "body",
        "insecureSocketFactory",
        "Ljavax/net/ssl/SSLSocketFactory;",
        "registerUser",
        "Lcom/tvhuesync/app/HuePairing;",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "startEntertainment",
        "",
        "areaId",
        "start",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "EntertainmentArea",
        "EntertainmentChannel",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final CONNECT_TIMEOUT_MS:I = 0xfa0

.field public static final INSTANCE:Lcom/tvhuesync/app/HueApiClient;

.field private static final READ_TIMEOUT_MS:I = 0x1388


# direct methods
.method public static synthetic $r8$lambda$DuO8Q1pkDYSQoOS59oeT65IsjYA(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/tvhuesync/app/HueApiClient;->httpRequest$lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tvhuesync/app/HueApiClient;

    invoke-direct {v0}, Lcom/tvhuesync/app/HueApiClient;-><init>()V

    sput-object v0, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$httpRequest(Lcom/tvhuesync/app/HueApiClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/HueApiClient;
    .param p1, "urlString"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "body"    # Ljava/lang/String;
    .param p4, "applicationKey"    # Ljava/lang/String;

    .line 22
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tvhuesync/app/HueApiClient;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getLights$default(Lcom/tvhuesync/app/HueApiClient;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    .line 56
    sget-object p3, Lcom/tvhuesync/app/HueApiClient$getLights$2;->INSTANCE:Lcom/tvhuesync/app/HueApiClient$getLights$2;

    check-cast p3, Lkotlin/jvm/functions/Function1;

    .line 53
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/tvhuesync/app/HueApiClient;->getLights(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 16
    .param p1, "urlString"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "body"    # Ljava/lang/String;
    .param p4, "applicationKey"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v0

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 113
    .local v4, "conn":Ljava/net/HttpURLConnection;
    instance-of v0, v4, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v7, "192.168."

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v8, 0x2

    invoke-static {v0, v7, v6, v8, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    move-object v0, v4

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct/range {p0 .. p0}, Lcom/tvhuesync/app/HueApiClient;->insecureSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 115
    move-object v0, v4

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    new-instance v7, Lcom/tvhuesync/app/HueApiClient$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/tvhuesync/app/HueApiClient$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v7}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 117
    :cond_0
    move-object/from16 v7, p2

    invoke-virtual {v4, v7}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 118
    const/16 v0, 0xfa0

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 119
    const/16 v0, 0x1388

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 120
    const-string v0, "Accept"

    const-string v8, "application/json"

    invoke-virtual {v4, v0, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v6

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v9

    :goto_1
    if-nez v0, :cond_3

    const-string v0, "hue-application-key"

    invoke-virtual {v4, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_3
    if-eqz v2, :cond_4

    .line 123
    invoke-virtual {v4, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 124
    const-string v0, "Content-Type"

    invoke-virtual {v4, v0, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v8

    check-cast v0, Ljava/io/OutputStreamWriter;

    .line 149
    .local v0, "it":Ljava/io/OutputStreamWriter;
    const/4 v10, 0x0

    .line 125
    .local v10, "$i$a$-use-HueApiClient$httpRequest$2":I
    invoke-virtual {v0, v2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .end local v0    # "it":Ljava/io/OutputStreamWriter;
    .end local v10    # "$i$a$-use-HueApiClient$httpRequest$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v4    # "conn":Ljava/net/HttpURLConnection;
    .end local p1    # "urlString":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/String;
    .end local p4    # "applicationKey":Ljava/lang/String;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v4    # "conn":Ljava/net/HttpURLConnection;
    .restart local p1    # "urlString":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/String;
    .restart local p4    # "applicationKey":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6

    .line 127
    :cond_4
    :goto_2
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    .line 128
    .local v8, "code":I
    const/16 v0, 0x12c

    const/16 v10, 0xc8

    if-gt v10, v8, :cond_5

    if-ge v8, v0, :cond_5

    move v11, v9

    goto :goto_3

    :cond_5
    move v11, v6

    :goto_3
    if-eqz v11, :cond_6

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    goto :goto_4

    :cond_6
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v11

    .line 129
    .local v11, "stream":Ljava/io/InputStream;
    :goto_4
    new-instance v12, Ljava/io/BufferedReader;

    new-instance v13, Ljava/io/InputStreamReader;

    if-nez v11, :cond_7

    const-string v0, ""

    return-object v0

    :cond_7
    invoke-direct {v13, v11}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v13, Ljava/io/Reader;

    invoke-direct {v12, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v12, Ljava/io/Closeable;

    :try_start_2
    move-object v13, v12

    check-cast v13, Ljava/io/BufferedReader;

    .line 149
    .local v13, "it":Ljava/io/BufferedReader;
    const/4 v14, 0x0

    .line 129
    .local v14, "$i$a$-use-HueApiClient$httpRequest$result$1":I
    move-object v15, v13

    check-cast v15, Ljava/io/Reader;

    invoke-static {v15}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v13    # "it":Ljava/io/BufferedReader;
    .end local v14    # "$i$a$-use-HueApiClient$httpRequest$result$1":I
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v5, v15

    .line 130
    .local v5, "result":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 131
    if-gt v10, v8, :cond_8

    if-ge v8, v0, :cond_8

    move v6, v9

    :cond_8
    if-eqz v6, :cond_9

    .line 134
    return-object v5

    .line 132
    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "HTTP "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ": "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 129
    .end local v5    # "result":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v5, v0

    .end local v4    # "conn":Ljava/net/HttpURLConnection;
    .end local v8    # "code":I
    .end local v11    # "stream":Ljava/io/InputStream;
    .end local p1    # "urlString":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "body":Ljava/lang/String;
    .end local p4    # "applicationKey":Ljava/lang/String;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .restart local v4    # "conn":Ljava/net/HttpURLConnection;
    .restart local v8    # "code":I
    .restart local v11    # "stream":Ljava/io/InputStream;
    .restart local p1    # "urlString":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "body":Ljava/lang/String;
    .restart local p4    # "applicationKey":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v6, v0

    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
.end method

.method static synthetic httpRequest$default(Lcom/tvhuesync/app/HueApiClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tvhuesync/app/HueApiClient;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final httpRequest$lambda$0(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 0

    .line 115
    const/4 p0, 0x1

    return p0
.end method

.method private final insecureSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 4

    .line 138
    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    new-instance v1, Lcom/tvhuesync/app/HueApiClient$insecureSocketFactory$trustAll$1;

    invoke-direct {v1}, Lcom/tvhuesync/app/HueApiClient$insecureSocketFactory$trustAll$1;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 143
    .local v0, "trustAll":[Ljavax/net/ssl/TrustManager;
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 144
    .local v1, "context":Ljavax/net/ssl/SSLContext;
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 145
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    const-string v3, "getSocketFactory(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2
.end method


# virtual methods
.method public final discoverBridges(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/tvhuesync/app/HueBridge;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 26
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/tvhuesync/app/HueApiClient$discoverBridges$2;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/tvhuesync/app/HueApiClient$discoverBridges$2;-><init>(Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    return-object v0
.end method

.method public final getEntertainmentAreas(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "bridgeIp"    # Ljava/lang/String;
    .param p2, "applicationKey"    # Ljava/lang/String;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 71
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Lcom/tvhuesync/app/HueApiClient$getEntertainmentAreas$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 97
    return-object v0
.end method

.method public final getLights(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "bridgeIp"    # Ljava/lang/String;
    .param p2, "username"    # Ljava/lang/String;
    .param p3, "fallbackName"    # Lkotlin/jvm/functions/Function1;
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/tvhuesync/app/HueLight;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 57
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/tvhuesync/app/HueApiClient$getLights$3;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p3, v2}, Lcom/tvhuesync/app/HueApiClient$getLights$3;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 64
    return-object v0
.end method

.method public final registerUser(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "bridgeIp"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/tvhuesync/app/HuePairing;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 38
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/tvhuesync/app/HueApiClient$registerUser$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/tvhuesync/app/HueApiClient$registerUser$2;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 51
    return-object v0
.end method

.method public final startEntertainment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "bridgeIp"    # Ljava/lang/String;
    .param p2, "applicationKey"    # Ljava/lang/String;
    .param p3, "areaId"    # Ljava/lang/String;
    .param p4, "start"    # Z
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 99
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/tvhuesync/app/HueApiClient$startEntertainment$2;

    const/4 v6, 0x0

    move-object v1, v7

    move v2, p4

    move-object v3, p1

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/tvhuesync/app/HueApiClient$startEntertainment$2;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v7, p5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 108
    return-object v0
.end method
