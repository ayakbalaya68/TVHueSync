.class public Lorg/bouncycastle/tls/SignatureAlgorithm;
.super Ljava/lang/Object;


# static fields
.field public static final anonymous:S = 0x0s

.field public static final dsa:S = 0x2s

.field public static final ecdsa:S = 0x3s

.field public static final ecdsa_brainpoolP256r1tls13_sha256:S = 0x1as

.field public static final ecdsa_brainpoolP384r1tls13_sha384:S = 0x1bs

.field public static final ecdsa_brainpoolP512r1tls13_sha512:S = 0x1cs

.field public static final ed25519:S = 0x7s

.field public static final ed448:S = 0x8s

.field public static final gostr34102012_256:S = 0x40s

.field public static final gostr34102012_512:S = 0x41s

.field public static final rsa:S = 0x1s

.field public static final rsa_pss_pss_sha256:S = 0x9s

.field public static final rsa_pss_pss_sha384:S = 0xas

.field public static final rsa_pss_pss_sha512:S = 0xbs

.field public static final rsa_pss_rsae_sha256:S = 0x4s

.field public static final rsa_pss_rsae_sha384:S = 0x5s

.field public static final rsa_pss_rsae_sha512:S = 0x6s


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getClientCertificateType(S)S
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, -0x1

    return p0

    :sswitch_0
    const/16 p0, 0x44

    return p0

    :sswitch_1
    const/16 p0, 0x43

    return p0

    :sswitch_2
    const/16 p0, 0x40

    return p0

    :sswitch_3
    const/4 p0, 0x2

    return p0

    :sswitch_4
    const/4 p0, 0x1

    return p0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_4
        0x2 -> :sswitch_3
        0x3 -> :sswitch_2
        0x4 -> :sswitch_4
        0x5 -> :sswitch_4
        0x6 -> :sswitch_4
        0x7 -> :sswitch_2
        0x8 -> :sswitch_2
        0x9 -> :sswitch_4
        0xa -> :sswitch_4
        0xb -> :sswitch_4
        0x40 -> :sswitch_1
        0x41 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getName(S)Ljava/lang/String;
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const-string p0, "UNKNOWN"

    return-object p0

    :sswitch_0
    const-string p0, "gostr34102012_512"

    return-object p0

    :sswitch_1
    const-string p0, "gostr34102012_256"

    return-object p0

    :sswitch_2
    const-string p0, "ecdsa_brainpoolP512r1tls13_sha512"

    return-object p0

    :sswitch_3
    const-string p0, "ecdsa_brainpoolP384r1tls13_sha384"

    return-object p0

    :sswitch_4
    const-string p0, "ecdsa_brainpoolP256r1tls13_sha256"

    return-object p0

    :sswitch_5
    const-string p0, "rsa_pss_pss_sha512"

    return-object p0

    :sswitch_6
    const-string p0, "rsa_pss_pss_sha384"

    return-object p0

    :sswitch_7
    const-string p0, "rsa_pss_pss_sha256"

    return-object p0

    :sswitch_8
    const-string p0, "ed448"

    return-object p0

    :sswitch_9
    const-string p0, "ed25519"

    return-object p0

    :sswitch_a
    const-string p0, "rsa_pss_rsae_sha512"

    return-object p0

    :sswitch_b
    const-string p0, "rsa_pss_rsae_sha384"

    return-object p0

    :sswitch_c
    const-string p0, "rsa_pss_rsae_sha256"

    return-object p0

    :sswitch_d
    const-string p0, "ecdsa"

    return-object p0

    :sswitch_e
    const-string p0, "dsa"

    return-object p0

    :sswitch_f
    const-string p0, "rsa"

    return-object p0

    :sswitch_10
    const-string p0, "anonymous"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_10
        0x1 -> :sswitch_f
        0x2 -> :sswitch_e
        0x3 -> :sswitch_d
        0x4 -> :sswitch_c
        0x5 -> :sswitch_b
        0x6 -> :sswitch_a
        0x7 -> :sswitch_9
        0x8 -> :sswitch_8
        0x9 -> :sswitch_7
        0xa -> :sswitch_6
        0xb -> :sswitch_5
        0x1a -> :sswitch_4
        0x1b -> :sswitch_3
        0x1c -> :sswitch_2
        0x40 -> :sswitch_1
        0x41 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getText(S)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/SignatureAlgorithm;->getName(S)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isRecognized(S)Z
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, 0x0

    return p0

    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x1 -> :sswitch_0
        0x2 -> :sswitch_0
        0x3 -> :sswitch_0
        0x4 -> :sswitch_0
        0x5 -> :sswitch_0
        0x6 -> :sswitch_0
        0x7 -> :sswitch_0
        0x8 -> :sswitch_0
        0x9 -> :sswitch_0
        0xa -> :sswitch_0
        0xb -> :sswitch_0
        0x1a -> :sswitch_0
        0x1b -> :sswitch_0
        0x1c -> :sswitch_0
        0x40 -> :sswitch_0
        0x41 -> :sswitch_0
    .end sparse-switch
.end method
