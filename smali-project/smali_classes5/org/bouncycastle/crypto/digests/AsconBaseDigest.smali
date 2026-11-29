.class abstract Lorg/bouncycastle/crypto/digests/AsconBaseDigest;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/ExtendedDigest;


# instance fields
.field protected final ASCON_HASH_RATE:I

.field protected ASCON_PB_ROUNDS:I

.field protected final CRYPTO_BYTES:I

.field protected final m_buf:[B

.field protected m_bufPos:I

.field protected x0:J

.field protected x1:J

.field protected x2:J

.field protected x3:J

.field protected x4:J


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->CRYPTO_BYTES:I

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_HASH_RATE:I

    const/16 v1, 0xc

    iput v1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_PB_ROUNDS:I

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    return-void
.end method

.method private round(J)V
    .locals 12

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    xor-long/2addr v0, v2

    xor-long/2addr v0, p1

    iget-wide v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    and-long/2addr v2, v4

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v2, v4

    xor-long/2addr v2, p1

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    xor-long/2addr v6, v8

    and-long/2addr v4, v6

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    and-long/2addr v6, v8

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    xor-long/2addr v6, v8

    xor-long/2addr p1, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    not-long v6, v6

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    iget-wide v10, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v8, v10

    and-long/2addr v6, v8

    xor-long/2addr p1, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v10, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    xor-long/2addr v8, v10

    iget-wide v10, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    and-long/2addr v8, v10

    xor-long/2addr v6, v8

    const/16 v8, 0x13

    invoke-static {v0, v1, v8}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v8

    xor-long/2addr v8, v0

    const/16 v10, 0x1c

    invoke-static {v0, v1, v10}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, v8

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    const/16 v0, 0x27

    invoke-static {v2, v3, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, v2

    const/16 v8, 0x3d

    invoke-static {v2, v3, v8}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x1:J

    const/4 v0, 0x1

    invoke-static {v4, v5, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, v4

    const/4 v2, 0x6

    invoke-static {v4, v5, v2}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    not-long v0, v0

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x2:J

    const/16 v0, 0xa

    invoke-static {p1, p2, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, p1

    const/16 v2, 0x11

    invoke-static {p1, p2, v2}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide p1

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x3:J

    const/4 p1, 0x7

    invoke-static {v6, v7, p1}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide p1

    xor-long/2addr p1, v6

    const/16 v0, 0x29

    invoke-static {v6, v7, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x4:J

    return-void
.end method


# virtual methods
.method public doFinal([BI)I
    .locals 1

    const/16 v0, 0x20

    invoke-virtual {p0, p1, p2, v0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->hash([BII)I

    move-result p1

    return p1
.end method

.method public getByteLength()I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method

.method public getDigestSize()I
    .locals 1

    const/16 v0, 0x20

    return v0
.end method

.method protected hash([BII)I
    .locals 2

    add-int/lit8 v0, p2, 0x20

    array-length v1, p1

    if-gt v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->padAndAbsorb()V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->squeeze([BII)V

    return p3

    :cond_0
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer is too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract loadBytes([BI)J
.end method

.method protected abstract loadBytes([BII)J
.end method

.method protected p(I)V
    .locals 2

    const/16 v0, 0xc

    if-ne p1, v0, :cond_0

    const-wide/16 v0, 0xf0

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0xe1

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0xd2

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0xc3

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    :cond_0
    const/16 v0, 0x8

    if-lt p1, v0, :cond_1

    const-wide/16 v0, 0xb4

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0xa5

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    :cond_1
    const-wide/16 v0, 0x96

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0x87

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0x78

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0x69

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0x5a

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    const-wide/16 v0, 0x4b

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->round(J)V

    return-void
.end method

.method protected abstract pad(I)J
.end method

.method protected padAndAbsorb()V
    .locals 5

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    const/4 v3, 0x0

    iget v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    invoke-virtual {p0, v2, v3, v4}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->loadBytes([BII)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    invoke-virtual {p0, v2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->pad(I)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->p(I)V

    return-void
.end method

.method public reset()V
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    return-void
.end method

.method protected abstract setBytes(J[BI)V
.end method

.method protected abstract setBytes(J[BII)V
.end method

.method protected squeeze([BII)V
    .locals 6

    move v4, p2

    move v5, p3

    :goto_0
    const/16 p2, 0x8

    if-le v5, p2, :cond_0

    iget-wide p2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    invoke-virtual {p0, p2, p3, p1, v4}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->setBytes(J[BI)V

    iget p2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_PB_ROUNDS:I

    invoke-virtual {p0, p2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->p(I)V

    add-int/lit8 v4, v4, 0x8

    add-int/lit8 v5, v5, -0x8

    goto :goto_0

    :cond_0
    iget-wide v1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    move-object v0, p0

    move-object v3, p1

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->setBytes(J[BII)V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->reset()V

    return-void
.end method

.method public update(B)V
    .locals 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    aput-byte p1, v0, v1

    iget p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->loadBytes([BI)J

    move-result-wide v3

    xor-long/2addr v0, v3

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_PB_ROUNDS:I

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->p(I)V

    iput v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    :cond_0
    return-void
.end method

.method public update([BII)V
    .locals 8

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_3

    iget v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    const/16 v1, 0x8

    rsub-int/lit8 v0, v0, 0x8

    if-ge p3, v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    return-void

    :cond_0
    iget v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    const/4 v3, 0x0

    if-lez v2, :cond_1

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    invoke-static {p1, p2, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v0, v3

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    invoke-virtual {p0, v2, v3}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->loadBytes([BI)J

    move-result-wide v6

    xor-long/2addr v4, v6

    iput-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_PB_ROUNDS:I

    invoke-virtual {p0, v2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->p(I)V

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    sub-int v2, p3, v0

    if-lt v2, v1, :cond_2

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    add-int v2, p2, v0

    invoke-virtual {p0, p1, v2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->loadBytes([BI)J

    move-result-wide v6

    xor-long/2addr v4, v6

    iput-wide v4, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->x0:J

    iget v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->ASCON_PB_ROUNDS:I

    invoke-virtual {p0, v2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->p(I)V

    add-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_2
    add-int/2addr p2, v0

    iget-object p3, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_buf:[B

    invoke-static {p1, p2, p3, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v2, p0, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->m_bufPos:I

    return-void

    :cond_3
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
