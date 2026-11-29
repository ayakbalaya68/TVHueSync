.class public final Lcom/tvhuesync/app/HueEntertainmentClient;
.super Ljava/lang/Object;
.source "HueEntertainmentClient.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHueEntertainmentClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HueEntertainmentClient.kt\ncom/tvhuesync/app/HueEntertainmentClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,82:1\n1#2:83\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\u0012\u001a\u00020\u0011J\u0019\u0010\u0013\u001a\u00020\u00112\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0015\u00a2\u0006\u0002\u0010\u0016J\u000c\u0010\u0017\u001a\u00020\u0018*\u00020\u0003H\u0002R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/tvhuesync/app/HueEntertainmentClient;",
        "",
        "bridgeIp",
        "",
        "username",
        "clientKeyHex",
        "areaId",
        "channelIds",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)V",
        "dtls",
        "Lorg/bouncycastle/tls/DTLSTransport;",
        "sequence",
        "",
        "socket",
        "Ljava/net/DatagramSocket;",
        "close",
        "",
        "connectAndStart",
        "send",
        "colors",
        "",
        "([[I)V",
        "hexToBytes",
        "",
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


# instance fields
.field private final areaId:Ljava/lang/String;

.field private final bridgeIp:Ljava/lang/String;

.field private final channelIds:[I

.field private final clientKeyHex:Ljava/lang/String;

.field private dtls:Lorg/bouncycastle/tls/DTLSTransport;

.field private sequence:I

.field private socket:Ljava/net/DatagramSocket;

.field private final username:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)V
    .locals 1
    .param p1, "bridgeIp"    # Ljava/lang/String;
    .param p2, "username"    # Ljava/lang/String;
    .param p3, "clientKeyHex"    # Ljava/lang/String;
    .param p4, "areaId"    # Ljava/lang/String;
    .param p5, "channelIds"    # [I

    const-string v0, "bridgeIp"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "username"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clientKeyHex"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "areaId"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelIds"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->bridgeIp:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->username:Ljava/lang/String;

    .line 13
    iput-object p3, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->clientKeyHex:Ljava/lang/String;

    .line 14
    iput-object p4, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->areaId:Ljava/lang/String;

    .line 15
    iput-object p5, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->channelIds:[I

    .line 10
    return-void
.end method

.method private final hexToBytes(Ljava/lang/String;)[B
    .locals 6
    .param p1, "$this$hexToBytes"    # Ljava/lang/String;

    .line 77
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 78
    .local v0, "clean":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    new-array v3, v1, [B

    :goto_1
    if-ge v2, v1, :cond_1

    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v5, v4, 0x2

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v5, "substring(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v5, 0x10

    invoke-static {v5}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-object v3

    .line 78
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Failed requirement."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final close()V
    .locals 4

    .line 70
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/tvhuesync/app/HueEntertainmentClient;

    .line 83
    .local v1, "$this$close_u24lambda_u241":Lcom/tvhuesync/app/HueEntertainmentClient;
    const/4 v2, 0x0

    .line 70
    .local v2, "$i$a$-runCatching-HueEntertainmentClient$close$1":I
    iget-object v3, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->dtls:Lorg/bouncycastle/tls/DTLSTransport;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lorg/bouncycastle/tls/DTLSTransport;->close()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_0
    move-object v3, v0

    .end local v1    # "$this$close_u24lambda_u241":Lcom/tvhuesync/app/HueEntertainmentClient;
    .end local v2    # "$i$a$-runCatching-HueEntertainmentClient$close$1":I
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    :goto_1
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/tvhuesync/app/HueEntertainmentClient;

    .line 83
    .local v1, "$this$close_u24lambda_u242":Lcom/tvhuesync/app/HueEntertainmentClient;
    const/4 v2, 0x0

    .line 71
    .local v2, "$i$a$-runCatching-HueEntertainmentClient$close$2":I
    iget-object v3, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->socket:Ljava/net/DatagramSocket;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/net/DatagramSocket;->close()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    :cond_1
    move-object v3, v0

    .end local v1    # "$this$close_u24lambda_u242":Lcom/tvhuesync/app/HueEntertainmentClient;
    .end local v2    # "$i$a$-runCatching-HueEntertainmentClient$close$2":I
    :goto_2
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :goto_3
    iput-object v0, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->dtls:Lorg/bouncycastle/tls/DTLSTransport;

    .line 73
    iput-object v0, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->socket:Ljava/net/DatagramSocket;

    .line 74
    return-void
.end method

.method public final connectAndStart()V
    .locals 9

    .line 22
    iget-object v0, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->clientKeyHex:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/tvhuesync/app/HueEntertainmentClient;->hexToBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 23
    .local v0, "psk":[B
    array-length v1, v0

    const/16 v2, 0x10

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 24
    new-instance v1, Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-direct {v1, v2}, Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;-><init>(Ljava/security/SecureRandom;)V

    .line 25
    .local v1, "crypto":Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;
    new-instance v2, Lorg/bouncycastle/tls/BasicTlsPSKIdentity;

    iget-object v3, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->username:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lorg/bouncycastle/tls/BasicTlsPSKIdentity;-><init>(Ljava/lang/String;[B)V

    .line 26
    .local v2, "identity":Lorg/bouncycastle/tls/BasicTlsPSKIdentity;
    new-instance v3, Lcom/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1;

    invoke-direct {v3, v1, v2}, Lcom/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1;-><init>(Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;Lorg/bouncycastle/tls/BasicTlsPSKIdentity;)V

    .line 31
    .local v3, "client":Lcom/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1;
    new-instance v4, Ljava/net/DatagramSocket;

    invoke-direct {v4}, Ljava/net/DatagramSocket;-><init>()V

    .line 32
    .local v4, "s":Ljava/net/DatagramSocket;
    iget-object v5, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->bridgeIp:Ljava/lang/String;

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    const/16 v6, 0x834

    invoke-virtual {v4, v5, v6}, Ljava/net/DatagramSocket;->connect(Ljava/net/InetAddress;I)V

    .line 33
    const/16 v5, 0x1388

    invoke-virtual {v4, v5}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 34
    iput-object v4, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->socket:Ljava/net/DatagramSocket;

    .line 35
    new-instance v5, Lorg/bouncycastle/tls/UDPTransport;

    const/16 v6, 0x5dc

    invoke-direct {v5, v4, v6}, Lorg/bouncycastle/tls/UDPTransport;-><init>(Ljava/net/DatagramSocket;I)V

    .line 36
    .local v5, "transport":Lorg/bouncycastle/tls/UDPTransport;
    new-instance v6, Lorg/bouncycastle/tls/DTLSClientProtocol;

    invoke-direct {v6}, Lorg/bouncycastle/tls/DTLSClientProtocol;-><init>()V

    move-object v7, v3

    check-cast v7, Lorg/bouncycastle/tls/TlsClient;

    move-object v8, v5

    check-cast v8, Lorg/bouncycastle/tls/DatagramTransport;

    invoke-virtual {v6, v7, v8}, Lorg/bouncycastle/tls/DTLSClientProtocol;->connect(Lorg/bouncycastle/tls/TlsClient;Lorg/bouncycastle/tls/DatagramTransport;)Lorg/bouncycastle/tls/DTLSTransport;

    move-result-object v6

    iput-object v6, p0, Lcom/tvhuesync/app/HueEntertainmentClient;->dtls:Lorg/bouncycastle/tls/DTLSTransport;

    .line 37
    return-void

    .line 83
    .end local v1    # "crypto":Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;
    .end local v2    # "identity":Lorg/bouncycastle/tls/BasicTlsPSKIdentity;
    .end local v3    # "client":Lcom/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1;
    .end local v4    # "s":Ljava/net/DatagramSocket;
    .end local v5    # "transport":Lorg/bouncycastle/tls/UDPTransport;
    :cond_1
    const/4 v1, 0x0

    .line 23
    .local v1, "$i$a$-require-HueEntertainmentClient$connectAndStart$1":I
    nop

    .end local v1    # "$i$a$-require-HueEntertainmentClient$connectAndStart$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Hue clientkey 16 byte olmali"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final declared-synchronized send([[I)V
    .locals 17
    .param p1, "colors"    # [[I

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    :try_start_0
    const-string v2, "colors"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v2, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->dtls:Lorg/bouncycastle/tls/DTLSTransport;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit p0

    return-void

    .line 41
    .local v2, "t":Lorg/bouncycastle/tls/DTLSTransport;
    :cond_0
    :try_start_1
    iget-object v3, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->areaId:Ljava/lang/String;

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-string v4, "getBytes(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    .local v3, "area":[B
    array-length v4, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v5, 0x24

    if-eq v4, v5, :cond_1

    monitor-exit p0

    return-void

    .line 43
    :cond_1
    :try_start_2
    iget-object v4, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->channelIds:[I

    array-length v4, v4

    move-object v6, v0

    check-cast v6, [Ljava/lang/Object;

    array-length v6, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 44
    .local v4, "count":I
    mul-int/lit8 v6, v4, 0x7

    add-int/lit8 v6, v6, 0x34

    new-array v6, v6, [B

    .line 45
    .local v6, "packet":[B
    const-string v7, "HueStream"

    sget-object v8, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v8, "getBytes(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .local v7, "header":[B
    const/16 v8, 0x9

    const/4 v9, 0x0

    invoke-static {v7, v9, v6, v9, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    const/4 v10, 0x2

    aput-byte v10, v6, v8

    .line 48
    const/16 v8, 0xa

    aput-byte v9, v6, v8

    .line 49
    iget v8, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->sequence:I

    add-int/lit8 v11, v8, 0x1

    iput v11, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->sequence:I

    const/16 v11, 0xff

    and-int/2addr v8, v11

    int-to-byte v8, v8

    const/16 v12, 0xb

    aput-byte v8, v6, v12

    .line 50
    const/16 v8, 0xc

    aput-byte v9, v6, v8

    .line 51
    const/16 v8, 0xd

    aput-byte v9, v6, v8

    .line 52
    const/16 v8, 0xe

    aput-byte v9, v6, v8

    .line 53
    const/16 v8, 0xf

    aput-byte v9, v6, v8

    .line 54
    const/16 v8, 0x10

    invoke-static {v3, v9, v6, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    const/16 v5, 0x34

    .line 56
    .local v5, "off":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-ge v8, v4, :cond_2

    .line 57
    add-int/lit8 v12, v5, 0x1

    .end local v5    # "off":I
    .local v12, "off":I
    iget-object v13, v1, Lcom/tvhuesync/app/HueEntertainmentClient;->channelIds:[I

    aget v13, v13, v8

    and-int/2addr v13, v11

    int-to-byte v13, v13

    aput-byte v13, v6, v5

    .line 58
    aget-object v5, v0, v8

    .line 59
    .local v5, "c":[I
    aget v13, v5, v9

    invoke-static {v13, v9, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v13

    mul-int/lit16 v13, v13, 0x101

    .line 60
    .local v13, "r":I
    const/4 v14, 0x1

    aget v14, v5, v14

    invoke-static {v14, v9, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    mul-int/lit16 v14, v14, 0x101

    .line 61
    .local v14, "g":I
    aget v15, v5, v10

    invoke-static {v15, v9, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v15

    mul-int/lit16 v15, v15, 0x101

    .line 62
    .local v15, "b":I
    add-int/lit8 v16, v12, 0x1

    .end local v12    # "off":I
    .local v16, "off":I
    ushr-int/lit8 v10, v13, 0x8

    int-to-byte v10, v10

    aput-byte v10, v6, v12

    add-int/lit8 v10, v16, 0x1

    .end local v16    # "off":I
    .local v10, "off":I
    int-to-byte v12, v13

    aput-byte v12, v6, v16

    .line 63
    add-int/lit8 v12, v10, 0x1

    .end local v10    # "off":I
    .restart local v12    # "off":I
    ushr-int/lit8 v11, v14, 0x8

    int-to-byte v11, v11

    aput-byte v11, v6, v10

    add-int/lit8 v10, v12, 0x1

    .end local v12    # "off":I
    .restart local v10    # "off":I
    int-to-byte v11, v14

    aput-byte v11, v6, v12

    .line 64
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "off":I
    .local v11, "off":I
    ushr-int/lit8 v12, v15, 0x8

    int-to-byte v12, v12

    aput-byte v12, v6, v10

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "off":I
    .restart local v10    # "off":I
    int-to-byte v12, v15

    aput-byte v12, v6, v11

    .line 56
    .end local v5    # "c":[I
    .end local v13    # "r":I
    .end local v14    # "g":I
    .end local v15    # "b":I
    add-int/lit8 v8, v8, 0x1

    move v5, v10

    const/4 v10, 0x2

    const/16 v11, 0xff

    goto :goto_0

    .line 66
    .end local v8    # "i":I
    .end local v10    # "off":I
    .end local p0    # "this":Lcom/tvhuesync/app/HueEntertainmentClient;
    .local v5, "off":I
    :cond_2
    array-length v8, v6

    invoke-virtual {v2, v6, v9, v8}, Lorg/bouncycastle/tls/DTLSTransport;->send([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    .line 39
    .end local v2    # "t":Lorg/bouncycastle/tls/DTLSTransport;
    .end local v3    # "area":[B
    .end local v4    # "count":I
    .end local v5    # "off":I
    .end local v6    # "packet":[B
    .end local v7    # "header":[B
    .end local p1    # "colors":[[I
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
