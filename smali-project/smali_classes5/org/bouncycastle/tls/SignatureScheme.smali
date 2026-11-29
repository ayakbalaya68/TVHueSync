.class public Lorg/bouncycastle/tls/SignatureScheme;
.super Ljava/lang/Object;


# static fields
.field public static final ecdsa_brainpoolP256r1tls13_sha256:I = 0x81a

.field public static final ecdsa_brainpoolP384r1tls13_sha384:I = 0x81b

.field public static final ecdsa_brainpoolP512r1tls13_sha512:I = 0x81c

.field public static final ecdsa_secp256r1_sha256:I = 0x403

.field public static final ecdsa_secp384r1_sha384:I = 0x503

.field public static final ecdsa_secp521r1_sha512:I = 0x603

.field public static final ecdsa_sha1:I = 0x203

.field public static final ed25519:I = 0x807

.field public static final ed448:I = 0x808

.field public static final rsa_pkcs1_sha1:I = 0x201

.field public static final rsa_pkcs1_sha256:I = 0x401

.field public static final rsa_pkcs1_sha384:I = 0x501

.field public static final rsa_pkcs1_sha512:I = 0x601

.field public static final rsa_pss_pss_sha256:I = 0x809

.field public static final rsa_pss_pss_sha384:I = 0x80a

.field public static final rsa_pss_pss_sha512:I = 0x80b

.field public static final rsa_pss_rsae_sha256:I = 0x804

.field public static final rsa_pss_rsae_sha384:I = 0x805

.field public static final rsa_pss_rsae_sha512:I = 0x806

.field public static final sm2sig_sm3:I = 0x708


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;)I
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;->getHash()S

    move-result v0

    invoke-virtual {p0}, Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;->getSignature()S

    move-result p0

    invoke-static {v0, p0}, Lorg/bouncycastle/tls/SignatureScheme;->from(SS)I

    move-result p0

    return p0

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    throw p0
.end method

.method public static from(SS)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static getCryptoHashAlgorithm(I)I
    .locals 2

    const/4 v0, -0x1

    sparse-switch p0, :sswitch_data_0

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getHashAlgorithm(I)S

    move-result p0

    const/16 v1, 0x8

    if-eq v1, p0, :cond_1

    invoke-static {p0}, Lorg/bouncycastle/tls/HashAlgorithm;->isRecognized(S)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :sswitch_0
    return v0

    :sswitch_1
    const/4 p0, 0x6

    return p0

    :sswitch_2
    const/4 p0, 0x5

    return p0

    :sswitch_3
    const/4 p0, 0x4

    return p0

    :sswitch_4
    const/4 p0, 0x7

    return p0

    :cond_0
    invoke-static {p0}, Lorg/bouncycastle/tls/crypto/TlsCryptoUtils;->getHash(S)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    return v0

    :sswitch_data_0
    .sparse-switch
        0x708 -> :sswitch_4
        0x804 -> :sswitch_3
        0x805 -> :sswitch_2
        0x806 -> :sswitch_1
        0x807 -> :sswitch_0
        0x808 -> :sswitch_0
        0x809 -> :sswitch_3
        0x80a -> :sswitch_2
        0x80b -> :sswitch_1
        0x81a -> :sswitch_3
        0x81b -> :sswitch_2
        0x81c -> :sswitch_1
    .end sparse-switch
.end method

.method public static getCryptoHashAlgorithm(Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;)I
    .locals 0

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->from(Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;)I

    move-result p0

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getCryptoHashAlgorithm(I)I

    move-result p0

    return p0
.end method

.method public static getHashAlgorithm(I)S
    .locals 0

    ushr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    return p0
.end method

.method public static getName(I)Ljava/lang/String;
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const-string p0, "UNKNOWN"

    return-object p0

    :sswitch_0
    const-string p0, "ecdsa_brainpoolP512r1tls13_sha512"

    return-object p0

    :sswitch_1
    const-string p0, "ecdsa_brainpoolP384r1tls13_sha384"

    return-object p0

    :sswitch_2
    const-string p0, "ecdsa_brainpoolP256r1tls13_sha256"

    return-object p0

    :sswitch_3
    const-string p0, "rsa_pss_pss_sha512"

    return-object p0

    :sswitch_4
    const-string p0, "rsa_pss_pss_sha384"

    return-object p0

    :sswitch_5
    const-string p0, "rsa_pss_pss_sha256"

    return-object p0

    :sswitch_6
    const-string p0, "ed448"

    return-object p0

    :sswitch_7
    const-string p0, "ed25519"

    return-object p0

    :sswitch_8
    const-string p0, "rsa_pss_rsae_sha512"

    return-object p0

    :sswitch_9
    const-string p0, "rsa_pss_rsae_sha384"

    return-object p0

    :sswitch_a
    const-string p0, "rsa_pss_rsae_sha256"

    return-object p0

    :sswitch_b
    const-string p0, "sm2sig_sm3"

    return-object p0

    :sswitch_c
    const-string p0, "ecdsa_secp521r1_sha512"

    return-object p0

    :sswitch_d
    const-string p0, "rsa_pkcs1_sha512"

    return-object p0

    :sswitch_e
    const-string p0, "ecdsa_secp384r1_sha384"

    return-object p0

    :sswitch_f
    const-string p0, "rsa_pkcs1_sha384"

    return-object p0

    :sswitch_10
    const-string p0, "ecdsa_secp256r1_sha256"

    return-object p0

    :sswitch_11
    const-string p0, "rsa_pkcs1_sha256"

    return-object p0

    :sswitch_12
    const-string p0, "ecdsa_sha1"

    return-object p0

    :sswitch_13
    const-string p0, "rsa_pkcs1_sha1"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x201 -> :sswitch_13
        0x203 -> :sswitch_12
        0x401 -> :sswitch_11
        0x403 -> :sswitch_10
        0x501 -> :sswitch_f
        0x503 -> :sswitch_e
        0x601 -> :sswitch_d
        0x603 -> :sswitch_c
        0x708 -> :sswitch_b
        0x804 -> :sswitch_a
        0x805 -> :sswitch_9
        0x806 -> :sswitch_8
        0x807 -> :sswitch_7
        0x808 -> :sswitch_6
        0x809 -> :sswitch_5
        0x80a -> :sswitch_4
        0x80b -> :sswitch_3
        0x81a -> :sswitch_2
        0x81b -> :sswitch_1
        0x81c -> :sswitch_0
    .end sparse-switch
.end method

.method public static getNamedGroup(I)I
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, -0x1

    return p0

    :sswitch_0
    const/16 p0, 0x21

    return p0

    :sswitch_1
    const/16 p0, 0x20

    return p0

    :sswitch_2
    const/16 p0, 0x1f

    return p0

    :sswitch_3
    const/16 p0, 0x29

    return p0

    :sswitch_4
    const/16 p0, 0x19

    return p0

    :sswitch_5
    const/16 p0, 0x18

    return p0

    :sswitch_6
    const/16 p0, 0x17

    return p0

    :sswitch_data_0
    .sparse-switch
        0x403 -> :sswitch_6
        0x503 -> :sswitch_5
        0x603 -> :sswitch_4
        0x708 -> :sswitch_3
        0x81a -> :sswitch_2
        0x81b -> :sswitch_1
        0x81c -> :sswitch_0
    .end sparse-switch
.end method

.method public static getRSAPSSCryptoHashAlgorithm(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, -0x1

    return p0

    :pswitch_1
    const/4 p0, 0x6

    return p0

    :pswitch_2
    const/4 p0, 0x5

    return p0

    :pswitch_3
    const/4 p0, 0x4

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x804
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static getSignatureAlgorithm(I)S
    .locals 0

    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    return p0
.end method

.method public static getSignatureAndHashAlgorithm(I)Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getHashAlgorithm(I)S

    move-result v0

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getSignatureAlgorithm(I)S

    move-result p0

    invoke-static {v0, p0}, Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;->getInstance(SS)Lorg/bouncycastle/tls/SignatureAndHashAlgorithm;

    move-result-object p0

    return-object p0
.end method

.method public static getText(I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isECDSA(I)Z
    .locals 2

    const/4 v0, 0x1

    packed-switch p0, :pswitch_data_0

    const/4 v1, 0x3

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureScheme;->getSignatureAlgorithm(I)S

    move-result p0

    if-ne v1, p0, :cond_0

    goto :goto_0

    :pswitch_0
    return v0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x81a
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isPrivate(I)Z
    .locals 1

    ushr-int/lit8 p0, p0, 0x9

    const/16 v0, 0xfe

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isRSAPSS(I)Z
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    :pswitch_1
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x804
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method
