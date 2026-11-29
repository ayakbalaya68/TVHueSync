.class public Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/tls/crypto/TlsKemDomain;


# instance fields
.field protected final config:Lorg/bouncycastle/tls/crypto/TlsKemConfig;

.field protected final crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

.field protected final domainParameters:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

.field protected final isServer:Z


# direct methods
.method public constructor <init>(Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;Lorg/bouncycastle/tls/crypto/TlsKemConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    iput-object p2, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->config:Lorg/bouncycastle/tls/crypto/TlsKemConfig;

    invoke-static {p2}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->getDomainParameters(Lorg/bouncycastle/tls/crypto/TlsKemConfig;)Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->domainParameters:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    invoke-virtual {p2}, Lorg/bouncycastle/tls/crypto/TlsKemConfig;->isServer()Z

    move-result p1

    iput-boolean p1, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->isServer:Z

    return-void
.end method

.method public static getDomainParameters(Lorg/bouncycastle/tls/crypto/TlsKemConfig;)Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;
    .locals 1

    invoke-virtual {p0}, Lorg/bouncycastle/tls/crypto/TlsKemConfig;->getNamedGroup()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No ML-KEM configuration provided"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :sswitch_0
    sget-object p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->ml_kem_1024:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    return-object p0

    :sswitch_1
    sget-object p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->ml_kem_768:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    return-object p0

    :sswitch_2
    sget-object p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->ml_kem_512:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x247 -> :sswitch_2
        0x248 -> :sswitch_1
        0x249 -> :sswitch_0
        0x512 -> :sswitch_2
        0x768 -> :sswitch_1
        0x1024 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public adoptLocalSecret([B)Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsSecret;
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;->adoptLocalSecret([B)Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsSecret;

    move-result-object p1

    return-object p1
.end method

.method public createKem()Lorg/bouncycastle/tls/crypto/TlsAgreement;
    .locals 1

    new-instance v0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKem;

    invoke-direct {v0, p0}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKem;-><init>(Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;)V

    return-object v0
.end method

.method public decapsulate(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;[B)Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsSecret;
    .locals 1

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;

    invoke-direct {v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;)V

    invoke-virtual {v0, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->extractSecret([B)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->adoptLocalSecret([B)Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsSecret;

    move-result-object p1

    return-object p1
.end method

.method public decodePublicKey([B)Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;
    .locals 2

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;

    iget-object v1, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->domainParameters:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    invoke-direct {v0, v1, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;[B)V

    return-object v0
.end method

.method public encapsulate(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;)Lorg/bouncycastle/crypto/SecretWithEncapsulation;
    .locals 2

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;

    iget-object v1, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    invoke-virtual {v1}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;-><init>(Ljava/security/SecureRandom;)V

    invoke-virtual {v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;->generateEncapsulated(Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;)Lorg/bouncycastle/crypto/SecretWithEncapsulation;

    move-result-object p1

    return-object p1
.end method

.method public encodePublicKey(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;)[B
    .locals 0

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;->getEncoded()[B

    move-result-object p1

    return-object p1
.end method

.method public generateKeyPair()Lorg/bouncycastle/crypto/AsymmetricCipherKeyPair;
    .locals 4

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyPairGenerator;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyPairGenerator;-><init>()V

    new-instance v1, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyGenerationParameters;

    iget-object v2, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->crypto:Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;

    invoke-virtual {v2}, Lorg/bouncycastle/tls/crypto/impl/jcajce/JcaTlsCrypto;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object v2

    iget-object v3, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->domainParameters:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyGenerationParameters;-><init>(Ljava/security/SecureRandom;Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;)V

    invoke-virtual {v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyPairGenerator;->init(Lorg/bouncycastle/crypto/KeyGenerationParameters;)V

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyPairGenerator;->generateKeyPair()Lorg/bouncycastle/crypto/AsymmetricCipherKeyPair;

    move-result-object v0

    return-object v0
.end method

.method public isServer()Z
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/tls/crypto/impl/jcajce/JceTlsMLKemDomain;->isServer:Z

    return v0
.end method
