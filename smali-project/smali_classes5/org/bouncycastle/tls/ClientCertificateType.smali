.class public Lorg/bouncycastle/tls/ClientCertificateType;
.super Ljava/lang/Object;


# static fields
.field public static final dss_ephemeral_dh_RESERVED:S = 0x6s

.field public static final dss_fixed_dh:S = 0x4s

.field public static final dss_sign:S = 0x2s

.field public static final ecdsa_fixed_ecdh:S = 0x42s

.field public static final ecdsa_sign:S = 0x40s

.field public static final fortezza_dms_RESERVED:S = 0x14s

.field public static final gost_sign256:S = 0x43s

.field public static final gost_sign512:S = 0x44s

.field public static final rsa_ephemeral_dh_RESERVED:S = 0x5s

.field public static final rsa_fixed_dh:S = 0x3s

.field public static final rsa_fixed_ecdh:S = 0x41s

.field public static final rsa_sign:S = 0x1s


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getName(S)Ljava/lang/String;
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const-string p0, "UNKNOWN"

    return-object p0

    :sswitch_0
    const-string p0, "gost_sign512"

    return-object p0

    :sswitch_1
    const-string p0, "gost_sign256"

    return-object p0

    :sswitch_2
    const-string p0, "ecdsa_fixed_ecdh"

    return-object p0

    :sswitch_3
    const-string p0, "rsa_fixed_ecdh"

    return-object p0

    :sswitch_4
    const-string p0, "ecdsa_sign"

    return-object p0

    :sswitch_5
    const-string p0, "fortezza_dms_RESERVED"

    return-object p0

    :sswitch_6
    const-string p0, "dss_ephemeral_dh_RESERVED"

    return-object p0

    :sswitch_7
    const-string p0, "rsa_ephemeral_dh_RESERVED"

    return-object p0

    :sswitch_8
    const-string p0, "dss_fixed_dh"

    return-object p0

    :sswitch_9
    const-string p0, "rsa_fixed_dh"

    return-object p0

    :sswitch_a
    const-string p0, "dss_sign"

    return-object p0

    :sswitch_b
    const-string p0, "rsa_sign"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_b
        0x2 -> :sswitch_a
        0x3 -> :sswitch_9
        0x4 -> :sswitch_8
        0x5 -> :sswitch_7
        0x6 -> :sswitch_6
        0x14 -> :sswitch_5
        0x40 -> :sswitch_4
        0x41 -> :sswitch_3
        0x42 -> :sswitch_2
        0x43 -> :sswitch_1
        0x44 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getText(S)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/ClientCertificateType;->getName(S)Ljava/lang/String;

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
