.class final Lorg/bouncycastle/jsse/provider/ContextData;
.super Ljava/lang/Object;


# static fields
.field private static final TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/bouncycastle/jsse/java/security/BCCryptoPrimitive;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final clientSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

.field private final crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

.field private final defaultCipherSuitesClient:[Ljava/lang/String;

.field private final defaultCipherSuitesServer:[Ljava/lang/String;

.field private final defaultProtocolsClient:[Ljava/lang/String;

.field private final defaultProtocolsServer:[Ljava/lang/String;

.field private final fipsMode:Z

.field private final namedGroups:Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

.field private final serverSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

.field private final signatureSchemes:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

.field private final supportedCipherSuites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/bouncycastle/jsse/provider/CipherSuiteInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final supportedProtocols:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/bouncycastle/tls/ProtocolVersion;",
            ">;"
        }
    .end annotation
.end field

.field private final x509KeyManager:Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;

.field private final x509TrustManager:Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lorg/bouncycastle/jsse/provider/JsseUtils;->KEY_AGREEMENT_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    sput-object v0, Lorg/bouncycastle/jsse/provider/ContextData;->TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(ZLorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;",
            "Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;",
            "Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/bouncycastle/jsse/provider/CipherSuiteInfo;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/bouncycastle/tls/ProtocolVersion;",
            ">;[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->fipsMode:Z

    iput-object p2, p0, Lorg/bouncycastle/jsse/provider/ContextData;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    iput-object p3, p0, Lorg/bouncycastle/jsse/provider/ContextData;->x509KeyManager:Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;

    iput-object p4, p0, Lorg/bouncycastle/jsse/provider/ContextData;->x509TrustManager:Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;

    iput-object p5, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedCipherSuites:Ljava/util/Map;

    iput-object p6, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedProtocols:Ljava/util/Map;

    iput-object p7, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultCipherSuitesClient:[Ljava/lang/String;

    iput-object p8, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultCipherSuitesServer:[Ljava/lang/String;

    iput-object p9, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultProtocolsClient:[Ljava/lang/String;

    iput-object p10, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultProtocolsServer:[Ljava/lang/String;

    new-instance p3, Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    invoke-direct {p3, p0}, Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;-><init>(Lorg/bouncycastle/jsse/provider/ContextData;)V

    iput-object p3, p0, Lorg/bouncycastle/jsse/provider/ContextData;->clientSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    new-instance p3, Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    invoke-direct {p3, p0}, Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;-><init>(Lorg/bouncycastle/jsse/provider/ContextData;)V

    iput-object p3, p0, Lorg/bouncycastle/jsse/provider/ContextData;->serverSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    invoke-static {p1, p2}, Lorg/bouncycastle/jsse/provider/NamedGroupInfo;->createPerContext(ZLorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;)Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

    move-result-object p3

    iput-object p3, p0, Lorg/bouncycastle/jsse/provider/ContextData;->namedGroups:Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

    iget-object p3, p0, Lorg/bouncycastle/jsse/provider/ContextData;->namedGroups:Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

    invoke-static {p1, p2, p3}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;->createPerContext(ZLorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->signatureSchemes:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

    return-void
.end method

.method private implGetDefaultCipherSuites(Z)[Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultCipherSuitesClient:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultCipherSuitesServer:[Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method private implGetDefaultProtocols(Z)[Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultProtocolsClient:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->defaultProtocolsServer:[Ljava/lang/String;

    :goto_0
    return-object p1
.end method


# virtual methods
.method getActiveCipherSuites(Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;Lorg/bouncycastle/jsse/provider/ProvSSLParameters;[Lorg/bouncycastle/tls/ProtocolVersion;)[I
    .locals 12

    invoke-virtual {p2}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getCipherSuitesArray()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getAlgorithmConstraints()Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;

    move-result-object p2

    invoke-static {p3}, Lorg/bouncycastle/tls/ProtocolVersion;->getLatestTLS([Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/tls/ProtocolVersion;

    move-result-object v1

    invoke-static {p3}, Lorg/bouncycastle/tls/ProtocolVersion;->getEarliestTLS([Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/tls/ProtocolVersion;

    move-result-object p3

    invoke-static {v1}, Lorg/bouncycastle/tls/TlsUtils;->isTLSv13(Lorg/bouncycastle/tls/ProtocolVersion;)Z

    move-result v1

    invoke-static {p3}, Lorg/bouncycastle/tls/TlsUtils;->isTLSv13(Lorg/bouncycastle/tls/ProtocolVersion;)Z

    move-result p3

    const/4 v2, 0x1

    xor-int/2addr p3, v2

    array-length v3, v0

    new-array v3, v3, [I

    array-length v4, v0

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v6, v4, :cond_4

    aget-object v8, v0, v6

    iget-object v9, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedCipherSuites:Ljava/util/Map;

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/bouncycastle/jsse/provider/CipherSuiteInfo;

    if-nez v9, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v9}, Lorg/bouncycastle/jsse/provider/CipherSuiteInfo;->isTLSv13()Z

    move-result v10

    if-eqz v10, :cond_1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_1
    if-nez p3, :cond_2

    goto :goto_1

    :cond_2
    sget-object v10, Lorg/bouncycastle/jsse/provider/ContextData;->TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    const/4 v11, 0x0

    invoke-interface {p2, v10, v8, v11}, Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;->permits(Ljava/util/Set;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v9}, Lorg/bouncycastle/jsse/provider/CipherSuiteInfo;->getCipherSuite()I

    move-result v9

    aput v9, v3, v7

    move v7, v8

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    invoke-static {p1, v3, v5, v7}, Lorg/bouncycastle/tls/TlsUtils;->getSupportedCipherSuites(Lorg/bouncycastle/tls/crypto/TlsCrypto;[III)[I

    move-result-object p1

    array-length p2, p1

    if-lt p2, v2, :cond_5

    return-object p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No usable cipher suites enabled"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method getActiveProtocolVersions(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;)[Lorg/bouncycastle/tls/ProtocolVersion;
    .locals 8

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getProtocolsArray()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getAlgorithmConstraints()Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;

    move-result-object p1

    new-instance v1, Ljava/util/TreeSet;

    new-instance v2, Lorg/bouncycastle/jsse/provider/ContextData$1;

    invoke-direct {v2, p0}, Lorg/bouncycastle/jsse/provider/ContextData$1;-><init>(Lorg/bouncycastle/jsse/provider/ContextData;)V

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    iget-object v5, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedProtocols:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/bouncycastle/tls/ProtocolVersion;

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    sget-object v6, Lorg/bouncycastle/jsse/provider/ContextData;->TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    const/4 v7, 0x0

    invoke-interface {p1, v6, v4, v7}, Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;->permits(Ljava/util/Set;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v1, v5}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/SortedSet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-interface {v1}, Ljava/util/SortedSet;->size()I

    move-result p1

    new-array p1, p1, [Lorg/bouncycastle/tls/ProtocolVersion;

    invoke-interface {v1, p1}, Ljava/util/SortedSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/bouncycastle/tls/ProtocolVersion;

    return-object p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No usable protocols enabled"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method getClientSessionContext()Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->clientSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    return-object v0
.end method

.method getCrypto()Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    return-object v0
.end method

.method getDefaultCipherSuites(Z)[Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultCipherSuites(Z)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method getDefaultProtocols(Z)[Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultProtocols(Z)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method getDefaultSSLParameters(Z)Lorg/bouncycastle/jsse/provider/ProvSSLParameters;
    .locals 2

    new-instance v0, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;

    invoke-direct {p0, p1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultCipherSuites(Z)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultProtocols(Z)[Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, v1, p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;-><init>(Lorg/bouncycastle/jsse/provider/ContextData;[Ljava/lang/String;[Ljava/lang/String;)V

    return-object v0
.end method

.method getNamedGroupsClient(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;[Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->namedGroups:Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

    invoke-static {v0, p1, p2}, Lorg/bouncycastle/jsse/provider/NamedGroupInfo;->createPerConnectionClient(Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;Lorg/bouncycastle/jsse/provider/ProvSSLParameters;[Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;

    move-result-object p1

    return-object p1
.end method

.method getNamedGroupsServer(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->namedGroups:Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;

    invoke-static {v0, p1, p2}, Lorg/bouncycastle/jsse/provider/NamedGroupInfo;->createPerConnectionServer(Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerContext;Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Lorg/bouncycastle/tls/ProtocolVersion;)Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;

    move-result-object p1

    return-object p1
.end method

.method getServerSessionContext()Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->serverSessionContext:Lorg/bouncycastle/jsse/provider/ProvSSLSessionContext;

    return-object v0
.end method

.method getSignatureSchemes(Ljava/util/Vector;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->signatureSchemes:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

    invoke-static {v0, p1}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;->getSignatureSchemes(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;Ljava/util/Vector;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method getSignatureSchemesClient(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;[Lorg/bouncycastle/tls/ProtocolVersion;Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerConnection;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->signatureSchemes:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

    invoke-static {v0, p1, p2, p3}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;->createPerConnectionClient(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;Lorg/bouncycastle/jsse/provider/ProvSSLParameters;[Lorg/bouncycastle/tls/ProtocolVersion;Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerConnection;

    move-result-object p1

    return-object p1
.end method

.method getSignatureSchemesServer(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Lorg/bouncycastle/tls/ProtocolVersion;Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerConnection;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->signatureSchemes:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;

    invoke-static {v0, p1, p2, p3}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;->createPerConnectionServer(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerContext;Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Lorg/bouncycastle/tls/ProtocolVersion;Lorg/bouncycastle/jsse/provider/NamedGroupInfo$PerConnection;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$PerConnection;

    move-result-object p1

    return-object p1
.end method

.method getSupportedCipherSuites()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedCipherSuites:Ljava/util/Map;

    invoke-static {v0}, Lorg/bouncycastle/jsse/provider/JsseUtils;->getKeysArray(Ljava/util/Map;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getSupportedCipherSuites([Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    invoke-static {v3}, Lorg/bouncycastle/tls/TlsUtils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedCipherSuites:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\'cipherSuites\' cannot contain null or empty string elements"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {v0}, Lorg/bouncycastle/jsse/provider/JsseUtils;->getArray(Ljava/util/Collection;)[Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "\'cipherSuites\' cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method getSupportedProtocols()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedProtocols:Ljava/util/Map;

    invoke-static {v0}, Lorg/bouncycastle/jsse/provider/JsseUtils;->getKeysArray(Ljava/util/Map;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getSupportedSSLParameters(Z)Lorg/bouncycastle/jsse/provider/ProvSSLParameters;
    .locals 2

    new-instance p1, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;

    invoke-virtual {p0}, Lorg/bouncycastle/jsse/provider/ContextData;->getSupportedCipherSuites()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/bouncycastle/jsse/provider/ContextData;->getSupportedProtocols()[Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, p0, v0, v1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;-><init>(Lorg/bouncycastle/jsse/provider/ContextData;[Ljava/lang/String;[Ljava/lang/String;)V

    return-object p1
.end method

.method getX509KeyManager()Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->x509KeyManager:Lorg/bouncycastle/jsse/BCX509ExtendedKeyManager;

    return-object v0
.end method

.method getX509TrustManager()Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->x509TrustManager:Lorg/bouncycastle/jsse/BCX509ExtendedTrustManager;

    return-object v0
.end method

.method isFipsMode()Z
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/jsse/provider/ContextData;->fipsMode:Z

    return v0
.end method

.method isSupportedProtocols([Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    if-eqz v3, :cond_2

    iget-object v4, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedProtocols:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method updateDefaultSSLParameters(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Z)V
    .locals 2

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getCipherSuitesArray()[Ljava/lang/String;

    move-result-object v0

    xor-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultCipherSuites(Z)[Ljava/lang/String;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p2}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultCipherSuites(Z)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->setCipherSuitesArray([Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getProtocolsArray()[Ljava/lang/String;

    move-result-object v0

    xor-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v1}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultProtocols(Z)[Ljava/lang/String;

    move-result-object v1

    if-ne v0, v1, :cond_1

    invoke-direct {p0, p2}, Lorg/bouncycastle/jsse/provider/ContextData;->implGetDefaultProtocols(Z)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->setProtocolsArray([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method validateNegotiatedCipherSuite(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;I)Ljava/lang/String;
    .locals 3

    invoke-static {p2}, Lorg/bouncycastle/jsse/provider/ProvSSLContextSpi;->getCipherSuiteName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getCipherSuitesArray()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/bouncycastle/jsse/provider/JsseUtils;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getAlgorithmConstraints()Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;

    move-result-object p1

    sget-object v1, Lorg/bouncycastle/jsse/provider/ContextData;->TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    const/4 v2, 0x0

    invoke-interface {p1, v1, v0, v2}, Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;->permits(Ljava/util/Set;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedCipherSuites:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SSL connection negotiated unsupported ciphersuite: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method validateNegotiatedProtocol(Lorg/bouncycastle/jsse/provider/ProvSSLParameters;Lorg/bouncycastle/tls/ProtocolVersion;)Ljava/lang/String;
    .locals 3

    invoke-static {p2}, Lorg/bouncycastle/jsse/provider/ProvSSLContextSpi;->getProtocolVersionName(Lorg/bouncycastle/tls/ProtocolVersion;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getProtocolsArray()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/bouncycastle/jsse/provider/JsseUtils;->contains([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lorg/bouncycastle/jsse/provider/ProvSSLParameters;->getAlgorithmConstraints()Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;

    move-result-object p1

    sget-object v1, Lorg/bouncycastle/jsse/provider/ContextData;->TLS_CRYPTO_PRIMITIVES_BC:Ljava/util/Set;

    const/4 v2, 0x0

    invoke-interface {p1, v1, v0, v2}, Lorg/bouncycastle/jsse/java/security/BCAlgorithmConstraints;->permits(Ljava/util/Set;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/bouncycastle/jsse/provider/ContextData;->supportedProtocols:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SSL connection negotiated unsupported protocol: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
