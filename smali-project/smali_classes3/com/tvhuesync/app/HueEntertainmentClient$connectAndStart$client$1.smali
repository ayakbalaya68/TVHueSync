.class public final Lcom/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1;
.super Lorg/bouncycastle/tls/PSKTlsClient;
.source "HueEntertainmentClient.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/HueEntertainmentClient;->connectAndStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0014J\u0013\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0014\u00a2\u0006\u0002\u0010\u0007J\u0008\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
    }
    d2 = {
        "com/tvhuesync/app/HueEntertainmentClient$connectAndStart$client$1",
        "Lorg/bouncycastle/tls/PSKTlsClient;",
        "getSupportedCipherSuites",
        "",
        "getSupportedVersions",
        "",
        "Lorg/bouncycastle/tls/ProtocolVersion;",
        "()[Lorg/bouncycastle/tls/ProtocolVersion;",
        "requiresExtendedMasterSecret",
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


# direct methods
.method constructor <init>(Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;Lorg/bouncycastle/tls/BasicTlsPSKIdentity;)V
    .locals 2
    .param p1, "$crypto"    # Lorg/bouncycastle/tls/crypto/impl/bc/BcTlsCrypto;
    .param p2, "$identity"    # Lorg/bouncycastle/tls/BasicTlsPSKIdentity;

    .line 26
    move-object v0, p1

    check-cast v0, Lorg/bouncycastle/tls/crypto/TlsCrypto;

    move-object v1, p2

    check-cast v1, Lorg/bouncycastle/tls/TlsPSKIdentity;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/tls/PSKTlsClient;-><init>(Lorg/bouncycastle/tls/crypto/TlsCrypto;Lorg/bouncycastle/tls/TlsPSKIdentity;)V

    return-void
.end method


# virtual methods
.method protected getSupportedCipherSuites()[I
    .locals 1

    .line 27
    const/16 v0, 0xa8

    filled-new-array {v0}, [I

    move-result-object v0

    return-object v0
.end method

.method protected getSupportedVersions()[Lorg/bouncycastle/tls/ProtocolVersion;
    .locals 3

    .line 28
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/bouncycastle/tls/ProtocolVersion;

    sget-object v1, Lorg/bouncycastle/tls/ProtocolVersion;->DTLSv12:Lorg/bouncycastle/tls/ProtocolVersion;

    const-string v2, "DTLSv12"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method

.method public requiresExtendedMasterSecret()Z
    .locals 1

    .line 29
    const/4 v0, 0x0

    return v0
.end method
