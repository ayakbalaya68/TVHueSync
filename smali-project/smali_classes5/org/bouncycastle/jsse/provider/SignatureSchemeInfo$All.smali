.class final enum Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "All"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum dsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum dsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum dsa_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_brainpoolP256r1tls13_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_brainpoolP384r1tls13_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_brainpoolP512r1tls13_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_secp256r1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_secp384r1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_secp521r1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ecdsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ed25519:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum ed448:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_md5:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pkcs1_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pkcs1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pkcs1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pkcs1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_pss_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_pss_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_pss_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_rsae_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_rsae_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_pss_rsae_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum rsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

.field public static final enum sm2sig_sm3:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;


# instance fields
.field private final jcaSignatureAlgorithm:Ljava/lang/String;

.field private final jcaSignatureAlgorithmBC:Ljava/lang/String;

.field private final keyAlgorithm:Ljava/lang/String;

.field private final keyType13:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final namedGroup13:I

.field private final signatureScheme:I

.field private final supportedCerts13:Z

.field private final supportedPost13:Z

.field private final supportedPre13:Z

.field private final text:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;
    .locals 26

    sget-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ed25519:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v1, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ed448:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v2, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp256r1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v3, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp384r1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v4, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp521r1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v5, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP256r1tls13_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v6, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP384r1tls13_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v7, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP512r1tls13_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v8, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v9, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v10, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v11, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v12, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v13, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v14, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v15, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v16, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v17, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->sm2sig_sm3:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v18, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v19, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v20, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v21, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v22, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v23, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v24, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    sget-object v25, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_md5:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    filled-new-array/range {v0 .. v25}, [Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    new-instance v6, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v4, "Ed25519"

    const-string v5, "Ed25519"

    const-string v1, "ed25519"

    const/4 v2, 0x0

    const/16 v3, 0x807

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ed25519:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "Ed448"

    const-string v12, "Ed448"

    const-string v8, "ed448"

    const/4 v9, 0x1

    const/16 v10, 0x808

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ed448:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA256withECDSA"

    const-string v6, "EC"

    const-string v2, "ecdsa_secp256r1_sha256"

    const/4 v3, 0x2

    const/16 v4, 0x403

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp256r1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA384withECDSA"

    const-string v12, "EC"

    const-string v8, "ecdsa_secp384r1_sha384"

    const/4 v9, 0x3

    const/16 v10, 0x503

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp384r1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA512withECDSA"

    const-string v6, "EC"

    const-string v2, "ecdsa_secp521r1_sha512"

    const/4 v3, 0x4

    const/16 v4, 0x603

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_secp521r1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA256withECDSA"

    const-string v12, "EC"

    const-string v8, "ecdsa_brainpoolP256r1tls13_sha256"

    const/4 v9, 0x5

    const/16 v10, 0x81a

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP256r1tls13_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA384withECDSA"

    const-string v6, "EC"

    const-string v2, "ecdsa_brainpoolP384r1tls13_sha384"

    const/4 v3, 0x6

    const/16 v4, 0x81b

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP384r1tls13_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA512withECDSA"

    const-string v12, "EC"

    const-string v8, "ecdsa_brainpoolP512r1tls13_sha512"

    const/4 v9, 0x7

    const/16 v10, 0x81c

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_brainpoolP512r1tls13_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA256withRSAandMGF1"

    const-string v6, "RSASSA-PSS"

    const-string v2, "rsa_pss_pss_sha256"

    const/16 v3, 0x8

    const/16 v4, 0x809

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA384withRSAandMGF1"

    const-string v12, "RSASSA-PSS"

    const-string v8, "rsa_pss_pss_sha384"

    const/16 v9, 0x9

    const/16 v10, 0x80a

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA512withRSAandMGF1"

    const-string v6, "RSASSA-PSS"

    const-string v2, "rsa_pss_pss_sha512"

    const/16 v3, 0xa

    const/16 v4, 0x80b

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_pss_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA256withRSAandMGF1"

    const-string v12, "RSA"

    const-string v8, "rsa_pss_rsae_sha256"

    const/16 v9, 0xb

    const/16 v10, 0x804

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v5, "SHA384withRSAandMGF1"

    const-string v6, "RSA"

    const-string v2, "rsa_pss_rsae_sha384"

    const/16 v3, 0xc

    const/16 v4, 0x805

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v11, "SHA512withRSAandMGF1"

    const-string v12, "RSA"

    const-string v8, "rsa_pss_rsae_sha512"

    const/16 v9, 0xd

    const/16 v10, 0x806

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pss_rsae_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "RSA"

    const/4 v7, 0x1

    const-string v2, "rsa_pkcs1_sha256"

    const/16 v3, 0xe

    const/16 v4, 0x401

    const-string v5, "SHA256withRSA"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v13, "RSA"

    const/4 v14, 0x1

    const-string v9, "rsa_pkcs1_sha384"

    const/16 v10, 0xf

    const/16 v11, 0x501

    const-string v12, "SHA384withRSA"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha384:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "RSA"

    const-string v2, "rsa_pkcs1_sha512"

    const/16 v3, 0x10

    const/16 v4, 0x601

    const-string v5, "SHA512withRSA"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha512:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v12, "SM3withSM2"

    const-string v13, "EC"

    const-string v9, "sm2sig_sm3"

    const/16 v10, 0x11

    const/16 v11, 0x708

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->sm2sig_sm3:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "SHA256withDSA"

    const-string v7, "DSA"

    const-string v2, "dsa_sha256"

    const/16 v3, 0x12

    const/16 v4, 0x402

    const-string v5, "dsa_sha256"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha256:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v13, "SHA224withECDSA"

    const-string v14, "EC"

    const-string v9, "ecdsa_sha224"

    const/16 v10, 0x13

    const/16 v11, 0x303

    const-string v12, "ecdsa_sha224"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "SHA224withRSA"

    const-string v7, "RSA"

    const-string v2, "rsa_sha224"

    const/16 v3, 0x14

    const/16 v4, 0x301

    const-string v5, "rsa_sha224"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v13, "SHA224withDSA"

    const-string v14, "DSA"

    const-string v9, "dsa_sha224"

    const/16 v10, 0x15

    const/16 v11, 0x302

    const-string v12, "dsa_sha224"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha224:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "EC"

    const/4 v7, 0x1

    const-string v2, "ecdsa_sha1"

    const/16 v3, 0x16

    const/16 v4, 0x203

    const-string v5, "SHA1withECDSA"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->ecdsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v13, "RSA"

    const/4 v14, 0x1

    const-string v9, "rsa_pkcs1_sha1"

    const/16 v10, 0x17

    const/16 v11, 0x201

    const-string v12, "SHA1withRSA"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_pkcs1_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v6, "SHA1withDSA"

    const-string v7, "DSA"

    const-string v2, "dsa_sha1"

    const/16 v3, 0x18

    const/16 v4, 0x202

    const-string v5, "dsa_sha1"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->dsa_sha1:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    new-instance v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    const-string v13, "MD5withRSA"

    const-string v14, "RSA"

    const-string v9, "rsa_md5"

    const/16 v10, 0x19

    const/16 v11, 0x101

    const-string v12, "rsa_md5"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->rsa_md5:Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    invoke-static {}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->$values()[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->$VALUES:[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v7, 0x1

    invoke-static {p3}, Lorg/bouncycastle/tls/SignatureScheme;->getNamedGroup(I)I

    move-result v8

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v8}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZI)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v9}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZI)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    invoke-static {p6, p9}, Lorg/bouncycastle/jsse/provider/JsseUtils;->getKeyType13(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p5, p6}, Lorg/bouncycastle/jsse/provider/JsseUtils;->getJcaSignatureAlgorithmBC(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput p3, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->signatureScheme:I

    iput-object p4, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "(0x"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, ")"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->text:Ljava/lang/String;

    iput-object p5, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->jcaSignatureAlgorithm:Ljava/lang/String;

    iput-object p2, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->jcaSignatureAlgorithmBC:Ljava/lang/String;

    iput-object p6, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->keyAlgorithm:Ljava/lang/String;

    iput-object p1, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->keyType13:Ljava/lang/String;

    iput-boolean p7, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedPost13:Z

    if-ltz p9, :cond_1

    sget-object p1, Lorg/bouncycastle/tls/ProtocolVersion;->TLSv12:Lorg/bouncycastle/tls/ProtocolVersion;

    invoke-static {p9, p1}, Lorg/bouncycastle/tls/NamedGroup;->canBeNegotiated(ILorg/bouncycastle/tls/ProtocolVersion;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedPre13:Z

    iput-boolean p8, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedCerts13:Z

    iput p9, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->namedGroup13:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    const/4 v6, 0x0

    const/4 v8, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move v7, p6

    invoke-direct/range {v0 .. v8}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZI)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZZI)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZI)V"
        }
    .end annotation

    invoke-static {p3}, Lorg/bouncycastle/tls/SignatureScheme;->getName(I)Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V

    return-void
.end method

.method static synthetic access$1000(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->jcaSignatureAlgorithm:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->jcaSignatureAlgorithmBC:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->keyAlgorithm:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->keyType13:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1500(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedPost13:Z

    return p0
.end method

.method static synthetic access$1600(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedPre13:Z

    return p0
.end method

.method static synthetic access$1700(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->supportedCerts13:Z

    return p0
.end method

.method static synthetic access$1800(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->text:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)I
    .locals 0

    iget p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->signatureScheme:I

    return p0
.end method

.method static synthetic access$900(Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;)I
    .locals 0

    iget p0, p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->namedGroup13:I

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;
    .locals 1

    sget-object v0, Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->$VALUES:[Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    invoke-virtual {v0}, [Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/jsse/provider/SignatureSchemeInfo$All;

    return-object v0
.end method
