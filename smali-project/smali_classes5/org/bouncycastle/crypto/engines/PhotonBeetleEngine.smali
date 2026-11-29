.class public Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;
    }
.end annotation


# instance fields
.field private final D:I

.field private K:[B

.field private final LAST_THREE_BITS_OFFSET:I

.field private final MixColMatrix:[[B

.field private N:[B

.field private final RATE_INBYTES_HALF:I

.field private final RC:[[B

.field private final STATE_INBYTES:I

.field private aadLen:I

.field private input_empty:Z

.field private messageLen:I

.field private final sbox:[B

.field private state:[B

.field private state_2d:[[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;)V
    .locals 10

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;-><init>()V

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->D:I

    const/16 v1, 0xc

    new-array v2, v1, [B

    fill-array-data v2, :array_0

    new-array v3, v1, [B

    fill-array-data v3, :array_1

    new-array v4, v1, [B

    fill-array-data v4, :array_2

    new-array v5, v1, [B

    fill-array-data v5, :array_3

    new-array v6, v1, [B

    fill-array-data v6, :array_4

    new-array v7, v1, [B

    fill-array-data v7, :array_5

    new-array v8, v1, [B

    fill-array-data v8, :array_6

    new-array v9, v1, [B

    fill-array-data v9, :array_7

    filled-new-array/range {v2 .. v9}, [[B

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RC:[[B

    new-array v2, v0, [B

    fill-array-data v2, :array_8

    new-array v3, v0, [B

    fill-array-data v3, :array_9

    new-array v4, v0, [B

    fill-array-data v4, :array_a

    new-array v5, v0, [B

    fill-array-data v5, :array_b

    new-array v6, v0, [B

    fill-array-data v6, :array_c

    new-array v7, v0, [B

    fill-array-data v7, :array_d

    new-array v8, v0, [B

    fill-array-data v8, :array_e

    new-array v9, v0, [B

    fill-array-data v9, :array_f

    filled-new-array/range {v2 .. v9}, [[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MixColMatrix:[[B

    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_10

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->sbox:[B

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->KEY_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->ordinal()I

    move-result p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    move p1, v0

    :goto_0
    move v1, p1

    goto :goto_1

    :pswitch_0
    const/16 p1, 0x80

    goto :goto_0

    :pswitch_1
    const/16 p1, 0x20

    const/16 v1, 0xe0

    :goto_1
    add-int/lit8 v2, p1, 0x7

    ushr-int/lit8 v2, v2, 0x3

    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->AADBufferSize:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    ushr-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/2addr p1, v1

    add-int/lit8 v1, p1, 0x7

    ushr-int/lit8 v1, v1, 0x3

    iput v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    add-int/lit8 v1, v1, -0x1

    shl-int/lit8 v1, v1, 0x3

    sub-int/2addr p1, v1

    add-int/lit8 p1, p1, -0x3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->initialised:Z

    const-string p1, "Photon-Beetle AEAD"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->algorithmName:Ljava/lang/String;

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->AADBufferSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aad:[B

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 1
        0x1t
        0x3t
        0x7t
        0xet
        0xdt
        0xbt
        0x6t
        0xct
        0x9t
        0x2t
        0x5t
        0xat
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x2t
        0x6t
        0xft
        0xct
        0xat
        0x7t
        0xdt
        0x8t
        0x3t
        0x4t
        0xbt
    .end array-data

    :array_2
    .array-data 1
        0x2t
        0x0t
        0x4t
        0xdt
        0xet
        0x8t
        0x5t
        0xft
        0xat
        0x1t
        0x6t
        0x9t
    .end array-data

    :array_3
    .array-data 1
        0x6t
        0x4t
        0x0t
        0x9t
        0xat
        0xct
        0x1t
        0xbt
        0xet
        0x5t
        0x2t
        0xdt
    .end array-data

    :array_4
    .array-data 1
        0xet
        0xct
        0x8t
        0x1t
        0x2t
        0x4t
        0x9t
        0x3t
        0x6t
        0xdt
        0xat
        0x5t
    .end array-data

    :array_5
    .array-data 1
        0xft
        0xdt
        0x9t
        0x0t
        0x3t
        0x5t
        0x8t
        0x2t
        0x7t
        0xct
        0xbt
        0x4t
    .end array-data

    :array_6
    .array-data 1
        0xdt
        0xft
        0xbt
        0x2t
        0x1t
        0x7t
        0xat
        0x0t
        0x5t
        0xet
        0x9t
        0x6t
    .end array-data

    :array_7
    .array-data 1
        0x9t
        0xbt
        0xft
        0x6t
        0x5t
        0x3t
        0xet
        0x4t
        0x1t
        0xat
        0xdt
        0x2t
    .end array-data

    :array_8
    .array-data 1
        0x2t
        0x4t
        0x2t
        0xbt
        0x2t
        0x8t
        0x5t
        0x6t
    .end array-data

    :array_9
    .array-data 1
        0xct
        0x9t
        0x8t
        0xdt
        0x7t
        0x7t
        0x5t
        0x2t
    .end array-data

    :array_a
    .array-data 1
        0x4t
        0x4t
        0xdt
        0xdt
        0x9t
        0x4t
        0xdt
        0x9t
    .end array-data

    :array_b
    .array-data 1
        0x1t
        0x6t
        0x5t
        0x1t
        0xct
        0xdt
        0xft
        0xet
    .end array-data

    :array_c
    .array-data 1
        0xft
        0xct
        0x9t
        0xdt
        0xet
        0x5t
        0xet
        0xdt
    .end array-data

    :array_d
    .array-data 1
        0x9t
        0xet
        0x5t
        0xft
        0x4t
        0xct
        0x9t
        0x6t
    .end array-data

    :array_e
    .array-data 1
        0xct
        0x2t
        0x2t
        0xat
        0x3t
        0x1t
        0x1t
        0xet
    .end array-data

    :array_f
    .array-data 1
        0xft
        0x1t
        0xdt
        0xat
        0x5t
        0xat
        0x2t
        0x3t
    .end array-data

    :array_10
    .array-data 1
        0xct
        0x5t
        0x6t
        0xbt
        0x9t
        0x0t
        0xat
        0xdt
        0x3t
        0xet
        0xft
        0x8t
        0x4t
        0x7t
        0x1t
        0x2t
    .end array-data
.end method

.method private PHOTON_Permutation()V
    .locals 12

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x40

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    ushr-int/lit8 v3, v1, 0x3

    aget-object v2, v2, v3

    and-int/lit8 v3, v1, 0x7

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    shr-int/lit8 v5, v1, 0x1

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v1, 0x1

    mul-int/lit8 v5, v5, 0x4

    ushr-int/2addr v4, v5

    and-int/lit8 v4, v4, 0xf

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_1
    const/16 v3, 0xc

    if-ge v1, v3, :cond_9

    move v3, v0

    :goto_2
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v4, v4, v3

    aget-byte v5, v4, v0

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RC:[[B

    aget-object v6, v6, v3

    aget-byte v6, v6, v1

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v4, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    move v3, v0

    :goto_3
    if-ge v3, v4, :cond_3

    move v5, v0

    :goto_4
    if-ge v5, v4, :cond_2

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v6, v6, v3

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->sbox:[B

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v8, v8, v3

    aget-byte v8, v8, v5

    aget-byte v7, v7, v8

    aput-byte v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    const/4 v3, 0x1

    move v5, v3

    :goto_5
    if-ge v5, v4, :cond_4

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v6, v6, v5

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v6, v0, v7, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v7, v7, v5

    rsub-int/lit8 v8, v5, 0x8

    invoke-static {v6, v5, v7, v0, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v7, v7, v5

    invoke-static {v6, v0, v7, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_4
    move v5, v0

    :goto_6
    if-ge v5, v4, :cond_8

    move v6, v0

    :goto_7
    if-ge v6, v4, :cond_6

    move v7, v0

    move v8, v7

    :goto_8
    if-ge v7, v4, :cond_5

    iget-object v9, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MixColMatrix:[[B

    aget-object v9, v9, v6

    aget-byte v9, v9, v7

    iget-object v10, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v10, v10, v7

    aget-byte v10, v10, v5

    and-int/lit8 v11, v10, 0x1

    mul-int/2addr v11, v9

    xor-int/2addr v8, v11

    and-int/lit8 v11, v10, 0x2

    mul-int/2addr v11, v9

    xor-int/2addr v8, v11

    and-int/lit8 v11, v10, 0x4

    mul-int/2addr v11, v9

    xor-int/2addr v8, v11

    and-int/2addr v10, v4

    mul-int/2addr v9, v10

    xor-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    :cond_5
    ushr-int/lit8 v7, v8, 0x4

    and-int/lit8 v8, v8, 0xf

    xor-int/2addr v8, v7

    shl-int/2addr v7, v3

    xor-int/2addr v7, v8

    ushr-int/lit8 v8, v7, 0x4

    and-int/lit8 v7, v7, 0xf

    xor-int/2addr v7, v8

    shl-int/2addr v8, v3

    xor-int/2addr v7, v8

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    int-to-byte v7, v7

    aput-byte v7, v8, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_6
    move v6, v0

    :goto_9
    if-ge v6, v4, :cond_7

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v7, v7, v6

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v8, v8, v6

    aput-byte v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :cond_9
    :goto_a
    if-ge v0, v2, :cond_a

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    ushr-int/lit8 v3, v0, 0x1

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    ushr-int/lit8 v5, v0, 0x3

    aget-object v4, v4, v5

    and-int/lit8 v6, v0, 0x7

    aget-byte v4, v4, v6

    and-int/lit8 v4, v4, 0xf

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    aget-object v5, v6, v5

    add-int/lit8 v6, v0, 0x1

    and-int/lit8 v6, v6, 0x7

    aget-byte v5, v5, v6

    and-int/lit8 v5, v5, 0xf

    shl-int/lit8 v5, v5, 0x4

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v0, v0, 0x2

    goto :goto_a

    :cond_a
    return-void
.end method

.method private XOR([BII)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v2, v1, v0

    add-int/lit8 v3, p2, 0x1

    aget-byte p2, p1, p2

    xor-int/2addr p2, v2

    int-to-byte p2, p2

    aput-byte p2, v1, v0

    add-int/lit8 v0, v0, 0x1

    move p2, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private rhoohr([BI[BII)V
    .locals 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    invoke-static {p5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v3, v1

    :goto_0
    iget v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_0

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v4, v4, v3

    and-int/lit16 v4, v4, 0xff

    ushr-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    add-int/lit8 v6, v3, 0x1

    aget-byte v5, v5, v6

    and-int/lit8 v5, v5, 0x1

    shl-int/lit8 v5, v5, 0x7

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    move v3, v6

    goto :goto_0

    :cond_0
    iget v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/lit8 v4, v4, -0x1

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v3, v5, v3

    and-int/lit16 v3, v3, 0xff

    ushr-int/lit8 v3, v3, 0x1

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v5, v5, v1

    and-int/lit8 v5, v5, 0x1

    shl-int/lit8 v5, v5, 0x7

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v0, v4

    :goto_1
    if-ge v1, v2, :cond_1

    add-int v3, v1, p2

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/2addr v5, v1

    aget-byte v4, v4, v5

    add-int/lit8 v5, v1, 0x1

    add-int/2addr v1, p4

    aget-byte v1, p3, v1

    xor-int/2addr v1, v4

    int-to-byte v1, v1

    aput-byte v1, p1, v3

    move v1, v5

    goto :goto_1

    :cond_1
    :goto_2
    if-ge v1, p5, :cond_2

    add-int v2, v1, p2

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    sub-int v3, v1, v3

    aget-byte v3, v0, v3

    add-int/lit8 v4, v1, 0x1

    add-int/2addr v1, p4

    aget-byte v1, p3, v1

    xor-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p1, v2

    move v1, v4

    goto :goto_2

    :cond_2
    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    if-eqz v0, :cond_3

    invoke-direct {p0, p3, p4, p5}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->XOR([BII)V

    goto :goto_3

    :cond_3
    invoke-direct {p0, p1, p2, p5}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->XOR([BII)V

    :goto_3
    return-void
.end method

.method private select(ZZBB)B
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x2

    return p1

    :cond_1
    if-eqz p2, :cond_2

    return p3

    :cond_2
    return p4
.end method


# virtual methods
.method public bridge synthetic doFinal([BI)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->doFinal([BI)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getBlockSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getBlockSize()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getIVBytesSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getIVBytesSize()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getKeyBytesSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getKeyBytesSize()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getMac()[B
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getMac()[B

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOutputSize(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getOutputSize(I)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getUpdateOutputSize(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getUpdateOutputSize(I)I

    move-result p1

    return p1
.end method

.method public bridge synthetic init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected init([B[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->N:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 p2, 0x1

    const/16 v0, 0x8

    aput v0, p1, p2

    const/4 v1, 0x0

    aput v0, p1, v1

    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state_2d:[[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->mac:[B

    iput-boolean p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->initialised:Z

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iget-boolean p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    iget p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    :goto_0
    add-int/2addr p1, p2

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_buf:[B

    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    if-eqz p1, :cond_1

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->EncInit:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    goto :goto_1

    :cond_1
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->DecInit:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    :goto_1
    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {p0, v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->reset(Z)V

    return-void
.end method

.method public processAADByte(B)V
    .locals 1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processAADByte(B)V

    return-void
.end method

.method public processAADBytes([BII)V
    .locals 1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    add-int/2addr v0, p3

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processAADBytes([BII)V

    return-void
.end method

.method protected processBuffer([BI[BI)V
    .locals 6

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->PHOTON_Permutation()V

    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->rhoohr([BI[BII)V

    return-void
.end method

.method protected processBufferAAD([BI)V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->PHOTON_Permutation()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    invoke-direct {p0, p1, p2, v0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->XOR([BII)V

    return-void
.end method

.method public bridge synthetic processByte(B[BI)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processByte(B[BI)I

    move-result p1

    return p1
.end method

.method public processBytes([BII[BI)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->messageLen:I

    add-int/2addr v0, p3

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->messageLen:I

    invoke-super/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBytes([BII[BI)I

    move-result p1

    return p1
.end method

.method protected processFinalAAD()V
    .locals 9

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadFinished:Z

    if-nez v0, :cond_5

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->PHOTON_Permutation()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aad:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    invoke-direct {p0, v0, v2, v3}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->XOR([BII)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    if-ge v0, v3, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    aget-byte v4, v0, v3

    xor-int/2addr v4, v1

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    :cond_0
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr v3, v1

    aget-byte v4, v0, v3

    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->messageLen:I

    iget-boolean v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    if-eqz v6, :cond_1

    move v6, v2

    goto :goto_0

    :cond_1
    iget v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    :goto_0
    sub-int/2addr v5, v6

    if-lez v5, :cond_2

    move v5, v1

    goto :goto_1

    :cond_2
    move v5, v2

    :goto_1
    iget v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    iget v7, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    rem-int/2addr v6, v7

    if-nez v6, :cond_3

    move v6, v1

    goto :goto_2

    :cond_3
    move v6, v2

    :goto_2
    const/4 v7, 0x3

    const/4 v8, 0x4

    invoke-direct {p0, v5, v6, v7, v8}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->select(ZZBB)B

    move-result v5

    iget v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int/2addr v5, v6

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    :cond_4
    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadFinished:Z

    :cond_5
    return-void
.end method

.method protected processFinalBlock([BI)V
    .locals 11

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->messageLen:I

    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    :goto_0
    sub-int/2addr v0, v1

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    if-nez v3, :cond_1

    if-eqz v0, :cond_2

    :cond_1
    iput-boolean v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    :cond_2
    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    const/4 v9, 0x1

    if-eqz v3, :cond_3

    move v3, v9

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    iget v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    rem-int v4, v0, v4

    if-nez v4, :cond_4

    move v4, v9

    goto :goto_2

    :cond_4
    move v4, v2

    :goto_2
    const/4 v5, 0x5

    const/4 v6, 0x6

    invoke-direct {p0, v3, v4, v5, v6}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->select(ZZBB)B

    move-result v10

    if-eqz v0, :cond_6

    if-eqz v1, :cond_5

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->PHOTON_Permutation()V

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_buf:[B

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v8, v1

    invoke-direct/range {v3 .. v8}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->rhoohr([BI[BII)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    if-ge v1, p1, :cond_5

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte p2, p1, v1

    xor-int/2addr p2, v9

    int-to-byte p2, p2

    aput-byte p2, p1, v1

    :cond_5
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr p2, v9

    aget-byte v0, p1, p2

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int v1, v10, v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    :cond_6
    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr p2, v9

    aget-byte v0, p1, p2

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int v1, v9, v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    :cond_7
    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->PHOTON_Permutation()V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->mac:[B

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->mac:[B

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    invoke-static {p1, v2, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public bridge synthetic reset()V
    .locals 0

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .locals 5

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->initialised:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->bufferReset()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadLen:I

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadFinished:Z

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->messageLen:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    array-length v3, v3

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->N:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    array-length v3, v3

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->N:[B

    array-length v4, v4

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->reset(Z)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Need call init function before encryption/decryption"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
