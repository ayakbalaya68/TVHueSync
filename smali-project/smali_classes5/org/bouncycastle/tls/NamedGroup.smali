.class public Lorg/bouncycastle/tls/NamedGroup;
.super Ljava/lang/Object;


# static fields
.field private static final CURVE_NAMES:[Ljava/lang/String;

.field private static final FINITE_FIELD_NAMES:[Ljava/lang/String;

.field public static final GC256A:I = 0x22

.field public static final GC256B:I = 0x23

.field public static final GC256C:I = 0x24

.field public static final GC256D:I = 0x25

.field public static final GC512A:I = 0x26

.field public static final GC512B:I = 0x27

.field public static final GC512C:I = 0x28

.field public static final MLKEM1024:I = 0x1024

.field public static final MLKEM512:I = 0x512

.field public static final MLKEM768:I = 0x768

.field public static final OQS_mlkem1024:I = 0x249

.field public static final OQS_mlkem512:I = 0x247

.field public static final OQS_mlkem768:I = 0x248

.field public static final arbitrary_explicit_char2_curves:I = 0xff02

.field public static final arbitrary_explicit_prime_curves:I = 0xff01

.field public static final brainpoolP256r1:I = 0x1a

.field public static final brainpoolP256r1tls13:I = 0x1f

.field public static final brainpoolP384r1:I = 0x1b

.field public static final brainpoolP384r1tls13:I = 0x20

.field public static final brainpoolP512r1:I = 0x1c

.field public static final brainpoolP512r1tls13:I = 0x21

.field public static final curveSM2:I = 0x29

.field public static final ffdhe2048:I = 0x100

.field public static final ffdhe3072:I = 0x101

.field public static final ffdhe4096:I = 0x102

.field public static final ffdhe6144:I = 0x103

.field public static final ffdhe8192:I = 0x104

.field public static final secp160k1:I = 0xf

.field public static final secp160r1:I = 0x10

.field public static final secp160r2:I = 0x11

.field public static final secp192k1:I = 0x12

.field public static final secp192r1:I = 0x13

.field public static final secp224k1:I = 0x14

.field public static final secp224r1:I = 0x15

.field public static final secp256k1:I = 0x16

.field public static final secp256r1:I = 0x17

.field public static final secp384r1:I = 0x18

.field public static final secp521r1:I = 0x19

.field public static final sect163k1:I = 0x1

.field public static final sect163r1:I = 0x2

.field public static final sect163r2:I = 0x3

.field public static final sect193r1:I = 0x4

.field public static final sect193r2:I = 0x5

.field public static final sect233k1:I = 0x6

.field public static final sect233r1:I = 0x7

.field public static final sect239k1:I = 0x8

.field public static final sect283k1:I = 0x9

.field public static final sect283r1:I = 0xa

.field public static final sect409k1:I = 0xb

.field public static final sect409r1:I = 0xc

.field public static final sect571k1:I = 0xd

.field public static final sect571r1:I = 0xe

.field public static final x25519:I = 0x1d

.field public static final x448:I = 0x1e


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v0, 0x29

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "sect163k1"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "sect163r1"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "sect163r2"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "sect193r1"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "sect193r2"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const-string v1, "sect233k1"

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const/4 v1, 0x6

    const-string v8, "sect233r1"

    aput-object v8, v0, v1

    const/4 v1, 0x7

    const-string v8, "sect239k1"

    aput-object v8, v0, v1

    const/16 v1, 0x8

    const-string v8, "sect283k1"

    aput-object v8, v0, v1

    const/16 v1, 0x9

    const-string v8, "sect283r1"

    aput-object v8, v0, v1

    const/16 v1, 0xa

    const-string v8, "sect409k1"

    aput-object v8, v0, v1

    const/16 v1, 0xb

    const-string v8, "sect409r1"

    aput-object v8, v0, v1

    const/16 v1, 0xc

    const-string v8, "sect571k1"

    aput-object v8, v0, v1

    const/16 v1, 0xd

    const-string v8, "sect571r1"

    aput-object v8, v0, v1

    const/16 v1, 0xe

    const-string v8, "secp160k1"

    aput-object v8, v0, v1

    const/16 v1, 0xf

    const-string v8, "secp160r1"

    aput-object v8, v0, v1

    const/16 v1, 0x10

    const-string v8, "secp160r2"

    aput-object v8, v0, v1

    const/16 v1, 0x11

    const-string v8, "secp192k1"

    aput-object v8, v0, v1

    const/16 v1, 0x12

    const-string v8, "secp192r1"

    aput-object v8, v0, v1

    const/16 v1, 0x13

    const-string v8, "secp224k1"

    aput-object v8, v0, v1

    const/16 v1, 0x14

    const-string v8, "secp224r1"

    aput-object v8, v0, v1

    const/16 v1, 0x15

    const-string v8, "secp256k1"

    aput-object v8, v0, v1

    const/16 v1, 0x16

    const-string v8, "secp256r1"

    aput-object v8, v0, v1

    const/16 v1, 0x17

    const-string v8, "secp384r1"

    aput-object v8, v0, v1

    const/16 v1, 0x18

    const-string v8, "secp521r1"

    aput-object v8, v0, v1

    const/16 v1, 0x19

    const-string v8, "brainpoolP256r1"

    aput-object v8, v0, v1

    const/16 v1, 0x1a

    const-string v9, "brainpoolP384r1"

    aput-object v9, v0, v1

    const/16 v1, 0x1b

    const-string v10, "brainpoolP512r1"

    aput-object v10, v0, v1

    const/16 v1, 0x1c

    const-string v11, "X25519"

    aput-object v11, v0, v1

    const/16 v1, 0x1d

    const-string v11, "X448"

    aput-object v11, v0, v1

    const/16 v1, 0x1e

    aput-object v8, v0, v1

    const/16 v1, 0x1f

    aput-object v9, v0, v1

    const/16 v1, 0x20

    aput-object v10, v0, v1

    const/16 v1, 0x21

    const-string v8, "Tc26-Gost-3410-12-256-paramSetA"

    aput-object v8, v0, v1

    const/16 v1, 0x22

    const-string v8, "GostR3410-2001-CryptoPro-A"

    aput-object v8, v0, v1

    const/16 v1, 0x23

    const-string v8, "GostR3410-2001-CryptoPro-B"

    aput-object v8, v0, v1

    const/16 v1, 0x24

    const-string v8, "GostR3410-2001-CryptoPro-C"

    aput-object v8, v0, v1

    const/16 v1, 0x25

    const-string v8, "Tc26-Gost-3410-12-512-paramSetA"

    aput-object v8, v0, v1

    const/16 v1, 0x26

    const-string v8, "Tc26-Gost-3410-12-512-paramSetB"

    aput-object v8, v0, v1

    const/16 v1, 0x27

    const-string v8, "Tc26-Gost-3410-12-512-paramSetC"

    aput-object v8, v0, v1

    const/16 v1, 0x28

    const-string v8, "sm2p256v1"

    aput-object v8, v0, v1

    sput-object v0, Lorg/bouncycastle/tls/NamedGroup;->CURVE_NAMES:[Ljava/lang/String;

    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "ffdhe2048"

    aput-object v1, v0, v2

    const-string v1, "ffdhe3072"

    aput-object v1, v0, v3

    const-string v1, "ffdhe4096"

    aput-object v1, v0, v4

    const-string v1, "ffdhe6144"

    aput-object v1, v0, v5

    const-string v1, "ffdhe8192"

    aput-object v1, v0, v6

    sput-object v0, Lorg/bouncycastle/tls/NamedGroup;->FINITE_FIELD_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canBeNegotiated(ILorg/bouncycastle/tls/ProtocolVersion;)Z
    .locals 2

    const/4 v0, 0x1

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificFiniteField(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :pswitch_1
    return v0

    :cond_0
    invoke-static {p1}, Lorg/bouncycastle/tls/TlsUtils;->isTLSv13(Lorg/bouncycastle/tls/ProtocolVersion;)Z

    move-result p1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificCurve(I)Z

    move-result v1

    if-eqz v1, :cond_1

    sparse-switch p0, :sswitch_data_0

    xor-int/lit8 p0, p1, 0x1

    return p0

    :sswitch_0
    return p1

    :cond_1
    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificKem(I)Z

    move-result v1

    if-eqz v1, :cond_2

    return p1

    :cond_2
    const v1, 0xff01

    if-lt p0, v1, :cond_3

    const v1, 0xff02

    if-gt p0, v1, :cond_3

    xor-int/lit8 p0, p1, 0x1

    return p0

    :cond_3
    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->isPrivate(I)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x1f -> :sswitch_0
        0x20 -> :sswitch_0
        0x21 -> :sswitch_0
        0x29 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getCurveBits(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/16 p0, 0x1be

    return p0

    :pswitch_1
    const/16 p0, 0xfc

    return p0

    :pswitch_2
    const/16 p0, 0x200

    return p0

    :pswitch_3
    const/16 p0, 0x209

    return p0

    :pswitch_4
    const/16 p0, 0x180

    return p0

    :pswitch_5
    const/16 p0, 0x100

    return p0

    :pswitch_6
    const/16 p0, 0xe0

    return p0

    :pswitch_7
    const/16 p0, 0xc0

    return p0

    :pswitch_8
    const/16 p0, 0xa0

    return p0

    :pswitch_9
    const/16 p0, 0x23b

    return p0

    :pswitch_a
    const/16 p0, 0x199

    return p0

    :pswitch_b
    const/16 p0, 0x11b

    return p0

    :pswitch_c
    const/16 p0, 0xef

    return p0

    :pswitch_d
    const/16 p0, 0xe9

    return p0

    :pswitch_e
    const/16 p0, 0xc1

    return p0

    :pswitch_f
    const/16 p0, 0xa3

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_5
    .end packed-switch
.end method

.method public static getCurveName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificCurve(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/bouncycastle/tls/NamedGroup;->CURVE_NAMES:[Ljava/lang/String;

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFiniteFieldBits(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/16 p0, 0x2000

    return p0

    :pswitch_1
    const/16 p0, 0x1800

    return p0

    :pswitch_2
    const/16 p0, 0x1000

    return p0

    :pswitch_3
    const/16 p0, 0xc00

    return p0

    :pswitch_4
    const/16 p0, 0x800

    return p0

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getFiniteFieldName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificFiniteField(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/bouncycastle/tls/NamedGroup;->FINITE_FIELD_NAMES:[Ljava/lang/String;

    add-int/lit16 p0, p0, -0x100

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getKemName(I)Ljava/lang/String;
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :sswitch_0
    const-string p0, "ML-KEM-1024"

    return-object p0

    :sswitch_1
    const-string p0, "ML-KEM-768"

    return-object p0

    :sswitch_2
    const-string p0, "ML-KEM-512"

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

.method public static getMaximumChar2CurveBits()I
    .locals 1

    const/16 v0, 0x23b

    return v0
.end method

.method public static getMaximumCurveBits()I
    .locals 1

    const/16 v0, 0x23b

    return v0
.end method

.method public static getMaximumFiniteFieldBits()I
    .locals 1

    const/16 v0, 0x2000

    return v0
.end method

.method public static getMaximumPrimeCurveBits()I
    .locals 1

    const/16 v0, 0x209

    return v0
.end method

.method public static getName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->isPrivate(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "PRIVATE"

    return-object p0

    :cond_0
    sparse-switch p0, :sswitch_data_0

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->getStandardName(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    :sswitch_0
    const-string p0, "arbitrary_explicit_char2_curves"

    return-object p0

    :sswitch_1
    const-string p0, "arbitrary_explicit_prime_curves"

    return-object p0

    :sswitch_2
    const-string p0, "MLKEM1024"

    return-object p0

    :sswitch_3
    const-string p0, "MLKEM768"

    return-object p0

    :sswitch_4
    const-string p0, "MLKEM512"

    return-object p0

    :sswitch_5
    const-string p0, "OQS_mlkem1024"

    return-object p0

    :sswitch_6
    const-string p0, "OQS_mlkem768"

    return-object p0

    :sswitch_7
    const-string p0, "OQS_mlkem512"

    return-object p0

    :sswitch_8
    const-string p0, "curveSM2"

    return-object p0

    :sswitch_9
    const-string p0, "GC512C"

    return-object p0

    :sswitch_a
    const-string p0, "GC512B"

    return-object p0

    :sswitch_b
    const-string p0, "GC512A"

    return-object p0

    :sswitch_c
    const-string p0, "GC256D"

    return-object p0

    :sswitch_d
    const-string p0, "GC256C"

    return-object p0

    :sswitch_e
    const-string p0, "GC256B"

    return-object p0

    :sswitch_f
    const-string p0, "GC256A"

    return-object p0

    :sswitch_10
    const-string p0, "brainpoolP512r1tls13"

    return-object p0

    :sswitch_11
    const-string p0, "brainpoolP384r1tls13"

    return-object p0

    :sswitch_12
    const-string p0, "brainpoolP256r1tls13"

    return-object p0

    :sswitch_13
    const-string p0, "x448"

    return-object p0

    :sswitch_14
    const-string p0, "x25519"

    return-object p0

    :cond_1
    const-string p0, "UNKNOWN"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1d -> :sswitch_14
        0x1e -> :sswitch_13
        0x1f -> :sswitch_12
        0x20 -> :sswitch_11
        0x21 -> :sswitch_10
        0x22 -> :sswitch_f
        0x23 -> :sswitch_e
        0x24 -> :sswitch_d
        0x25 -> :sswitch_c
        0x26 -> :sswitch_b
        0x27 -> :sswitch_a
        0x28 -> :sswitch_9
        0x29 -> :sswitch_8
        0x247 -> :sswitch_7
        0x248 -> :sswitch_6
        0x249 -> :sswitch_5
        0x512 -> :sswitch_4
        0x768 -> :sswitch_3
        0x1024 -> :sswitch_2
        0xff01 -> :sswitch_1
        0xff02 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getStandardName(I)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->getCurveName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->getFiniteFieldName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->getKemName(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getText(I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->getName(I)Ljava/lang/String;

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

.method public static isChar2Curve(I)Z
    .locals 2

    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v1, 0xe

    if-le p0, v1, :cond_2

    :cond_0
    const v1, 0xff02

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0
.end method

.method public static isFiniteField(I)Z
    .locals 1

    and-int/lit16 p0, p0, -0x100

    const/16 v0, 0x100

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isPrimeCurve(I)Z
    .locals 1

    const/16 v0, 0xf

    if-lt p0, v0, :cond_0

    const/16 v0, 0x29

    if-le p0, v0, :cond_1

    :cond_0
    const v0, 0xff01

    if-ne p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isPrivate(I)Z
    .locals 2

    ushr-int/lit8 v0, p0, 0x2

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_1

    ushr-int/lit8 p0, p0, 0x8

    const/16 v0, 0xfe

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isValid(I)Z
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificGroup(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->isPrivate(I)Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0xff01

    if-lt p0, v0, :cond_0

    const v0, 0xff02

    if-gt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static refersToASpecificCurve(I)Z
    .locals 2

    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v1, 0x29

    if-gt p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static refersToASpecificFiniteField(I)Z
    .locals 1

    const/16 v0, 0x100

    if-lt p0, v0, :cond_0

    const/16 v0, 0x104

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static refersToASpecificGroup(I)Z
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificCurve(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificFiniteField(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificKem(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static refersToASpecificKem(I)Z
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
        0x247 -> :sswitch_0
        0x248 -> :sswitch_0
        0x249 -> :sswitch_0
        0x512 -> :sswitch_0
        0x768 -> :sswitch_0
        0x1024 -> :sswitch_0
    .end sparse-switch
.end method

.method public static refersToAnECDHCurve(I)Z
    .locals 0

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificCurve(I)Z

    move-result p0

    return p0
.end method

.method public static refersToAnECDSACurve(I)Z
    .locals 1

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToASpecificCurve(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lorg/bouncycastle/tls/NamedGroup;->refersToAnXDHCurve(I)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static refersToAnXDHCurve(I)Z
    .locals 1

    const/16 v0, 0x1d

    if-lt p0, v0, :cond_0

    const/16 v0, 0x1e

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
