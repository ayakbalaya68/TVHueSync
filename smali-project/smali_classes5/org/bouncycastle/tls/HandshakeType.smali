.class public Lorg/bouncycastle/tls/HandshakeType;
.super Ljava/lang/Object;


# static fields
.field public static final certificate:S = 0xbs

.field public static final certificate_request:S = 0xds

.field public static final certificate_status:S = 0x16s

.field public static final certificate_url:S = 0x15s

.field public static final certificate_verify:S = 0xfs

.field public static final client_hello:S = 0x1s

.field public static final client_key_exchange:S = 0x10s

.field public static final compressed_certificate:S = 0x19s

.field public static final encrypted_extensions:S = 0x8s

.field public static final end_of_early_data:S = 0x5s

.field public static final finished:S = 0x14s

.field public static final hello_request:S = 0x0s

.field public static final hello_retry_request:S = 0x6s

.field public static final hello_verify_request:S = 0x3s

.field public static final key_update:S = 0x18s

.field public static final message_hash:S = 0xfes

.field public static final new_session_ticket:S = 0x4s

.field public static final server_hello:S = 0x2s

.field public static final server_hello_done:S = 0xes

.field public static final server_key_exchange:S = 0xcs

.field public static final supplemental_data:S = 0x17s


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
    const-string p0, "message_hash"

    return-object p0

    :sswitch_1
    const-string p0, "compressed_certificate"

    return-object p0

    :sswitch_2
    const-string p0, "key_update"

    return-object p0

    :sswitch_3
    const-string p0, "supplemental_data"

    return-object p0

    :sswitch_4
    const-string p0, "certificate_status"

    return-object p0

    :sswitch_5
    const-string p0, "certificate_url"

    return-object p0

    :sswitch_6
    const-string p0, "finished"

    return-object p0

    :sswitch_7
    const-string p0, "client_key_exchange"

    return-object p0

    :sswitch_8
    const-string p0, "certificate_verify"

    return-object p0

    :sswitch_9
    const-string p0, "server_hello_done"

    return-object p0

    :sswitch_a
    const-string p0, "certificate_request"

    return-object p0

    :sswitch_b
    const-string p0, "server_key_exchange"

    return-object p0

    :sswitch_c
    const-string p0, "certificate"

    return-object p0

    :sswitch_d
    const-string p0, "encrypted_extensions"

    return-object p0

    :sswitch_e
    const-string p0, "hello_retry_request"

    return-object p0

    :sswitch_f
    const-string p0, "end_of_early_data"

    return-object p0

    :sswitch_10
    const-string p0, "new_session_ticket"

    return-object p0

    :sswitch_11
    const-string p0, "hello_verify_request"

    return-object p0

    :sswitch_12
    const-string p0, "server_hello"

    return-object p0

    :sswitch_13
    const-string p0, "client_hello"

    return-object p0

    :sswitch_14
    const-string p0, "hello_request"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_14
        0x1 -> :sswitch_13
        0x2 -> :sswitch_12
        0x3 -> :sswitch_11
        0x4 -> :sswitch_10
        0x5 -> :sswitch_f
        0x6 -> :sswitch_e
        0x8 -> :sswitch_d
        0xb -> :sswitch_c
        0xc -> :sswitch_b
        0xd -> :sswitch_a
        0xe -> :sswitch_9
        0xf -> :sswitch_8
        0x10 -> :sswitch_7
        0x14 -> :sswitch_6
        0x15 -> :sswitch_5
        0x16 -> :sswitch_4
        0x17 -> :sswitch_3
        0x18 -> :sswitch_2
        0x19 -> :sswitch_1
        0xfe -> :sswitch_0
    .end sparse-switch
.end method

.method public static getText(S)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lorg/bouncycastle/tls/HandshakeType;->getName(S)Ljava/lang/String;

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
        0x8 -> :sswitch_0
        0xb -> :sswitch_0
        0xc -> :sswitch_0
        0xd -> :sswitch_0
        0xe -> :sswitch_0
        0xf -> :sswitch_0
        0x10 -> :sswitch_0
        0x14 -> :sswitch_0
        0x15 -> :sswitch_0
        0x16 -> :sswitch_0
        0x17 -> :sswitch_0
        0x18 -> :sswitch_0
        0x19 -> :sswitch_0
        0xfe -> :sswitch_0
    .end sparse-switch
.end method
