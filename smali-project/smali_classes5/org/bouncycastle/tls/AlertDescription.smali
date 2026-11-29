.class public Lorg/bouncycastle/tls/AlertDescription;
.super Ljava/lang/Object;


# static fields
.field public static final access_denied:S = 0x31s

.field public static final bad_certificate:S = 0x2as

.field public static final bad_certificate_hash_value:S = 0x72s

.field public static final bad_certificate_status_response:S = 0x71s

.field public static final bad_record_mac:S = 0x14s

.field public static final certificate_expired:S = 0x2ds

.field public static final certificate_required:S = 0x74s

.field public static final certificate_revoked:S = 0x2cs

.field public static final certificate_unknown:S = 0x2es

.field public static final certificate_unobtainable:S = 0x6fs

.field public static final close_notify:S = 0x0s

.field public static final decode_error:S = 0x32s

.field public static final decompression_failure:S = 0x1es

.field public static final decrypt_error:S = 0x33s

.field public static final decryption_failed:S = 0x15s

.field public static final export_restriction:S = 0x3cs

.field public static final handshake_failure:S = 0x28s

.field public static final illegal_parameter:S = 0x2fs

.field public static final inappropriate_fallback:S = 0x56s

.field public static final insufficient_security:S = 0x47s

.field public static final internal_error:S = 0x50s

.field public static final missing_extension:S = 0x6ds

.field public static final no_application_protocol:S = 0x78s

.field public static final no_certificate:S = 0x29s

.field public static final no_renegotiation:S = 0x64s

.field public static final protocol_version:S = 0x46s

.field public static final record_overflow:S = 0x16s

.field public static final unexpected_message:S = 0xas

.field public static final unknown_ca:S = 0x30s

.field public static final unknown_psk_identity:S = 0x73s

.field public static final unrecognized_name:S = 0x70s

.field public static final unsupported_certificate:S = 0x2bs

.field public static final unsupported_extension:S = 0x6es

.field public static final user_canceled:S = 0x5as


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
    const-string p0, "no_application_protocol"

    return-object p0

    :sswitch_1
    const-string p0, "certificate_required"

    return-object p0

    :sswitch_2
    const-string p0, "unknown_psk_identity"

    return-object p0

    :sswitch_3
    const-string p0, "bad_certificate_hash_value"

    return-object p0

    :sswitch_4
    const-string p0, "bad_certificate_status_response"

    return-object p0

    :sswitch_5
    const-string p0, "unrecognized_name"

    return-object p0

    :sswitch_6
    const-string p0, "certificate_unobtainable"

    return-object p0

    :sswitch_7
    const-string p0, "unsupported_extension"

    return-object p0

    :sswitch_8
    const-string p0, "missing_extension"

    return-object p0

    :sswitch_9
    const-string p0, "no_renegotiation"

    return-object p0

    :sswitch_a
    const-string p0, "user_canceled"

    return-object p0

    :sswitch_b
    const-string p0, "inappropriate_fallback"

    return-object p0

    :sswitch_c
    const-string p0, "internal_error"

    return-object p0

    :sswitch_d
    const-string p0, "insufficient_security"

    return-object p0

    :sswitch_e
    const-string p0, "protocol_version"

    return-object p0

    :sswitch_f
    const-string p0, "export_restriction"

    return-object p0

    :sswitch_10
    const-string p0, "decrypt_error"

    return-object p0

    :sswitch_11
    const-string p0, "decode_error"

    return-object p0

    :sswitch_12
    const-string p0, "access_denied"

    return-object p0

    :sswitch_13
    const-string p0, "unknown_ca"

    return-object p0

    :sswitch_14
    const-string p0, "illegal_parameter"

    return-object p0

    :sswitch_15
    const-string p0, "certificate_unknown"

    return-object p0

    :sswitch_16
    const-string p0, "certificate_expired"

    return-object p0

    :sswitch_17
    const-string p0, "certificate_revoked"

    return-object p0

    :sswitch_18
    const-string p0, "unsupported_certificate"

    return-object p0

    :sswitch_19
    const-string p0, "bad_certificate"

    return-object p0

    :sswitch_1a
    const-string p0, "no_certificate"

    return-object p0

    :sswitch_1b
    const-string p0, "handshake_failure"

    return-object p0

    :sswitch_1c
    const-string p0, "decompression_failure"

    return-object p0

    :sswitch_1d
    const-string p0, "record_overflow"

    return-object p0

    :sswitch_1e
    const-string p0, "decryption_failed"

    return-object p0

    :sswitch_1f
    const-string p0, "bad_record_mac"

    return-object p0

    :sswitch_20
    const-string p0, "unexpected_message"

    return-object p0

    :sswitch_21
    const-string p0, "close_notify"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_21
        0xa -> :sswitch_20
        0x14 -> :sswitch_1f
        0x15 -> :sswitch_1e
        0x16 -> :sswitch_1d
        0x1e -> :sswitch_1c
        0x28 -> :sswitch_1b
        0x29 -> :sswitch_1a
        0x2a -> :sswitch_19
        0x2b -> :sswitch_18
        0x2c -> :sswitch_17
        0x2d -> :sswitch_16
        0x2e -> :sswitch_15
        0x2f -> :sswitch_14
        0x30 -> :sswitch_13
        0x31 -> :sswitch_12
        0x32 -> :sswitch_11
        0x33 -> :sswitch_10
        0x3c -> :sswitch_f
        0x46 -> :sswitch_e
        0x47 -> :sswitch_d
        0x50 -> :sswitch_c
        0x56 -> :sswitch_b
        0x5a -> :sswitch_a
        0x64 -> :sswitch_9
        0x6d -> :sswitch_8
        0x6e -> :sswitch_7
        0x6f -> :sswitch_6
        0x70 -> :sswitch_5
        0x71 -> :sswitch_4
        0x72 -> :sswitch_3
        0x73 -> :sswitch_2
        0x74 -> :sswitch_1
        0x78 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getText(S)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/AlertDescription;->getName(S)Ljava/lang/String;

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
