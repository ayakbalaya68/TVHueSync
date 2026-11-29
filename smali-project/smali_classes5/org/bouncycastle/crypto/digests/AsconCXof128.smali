.class public Lorg/bouncycastle/crypto/digests/AsconCXof128;
.super Lorg/bouncycastle/crypto/digests/AsconBaseDigest;

# interfaces
.implements Lorg/bouncycastle/crypto/Xof;


# instance fields
.field private m_squeezing:Z

.field private final z0:J

.field private final z1:J

.field private final z2:J

.field private final z3:J

.field private final z4:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    invoke-direct {p0, v1, v0, v0}, Lorg/bouncycastle/crypto/digests/AsconCXof128;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lorg/bouncycastle/crypto/digests/AsconCXof128;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .locals 2

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_1

    const/16 v0, 0x100

    if-gt p3, v0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->initState([BII)V

    iget-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x0:J

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z0:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x1:J

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z1:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x2:J

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z2:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x3:J

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z3:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x4:J

    iput-wide p1, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z4:J

    return-void

    :cond_0
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "customized string is too long"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private initState([BII)V
    .locals 4

    const-wide v0, 0x675527c2a0e8de03L    # 5.89110484625156E189

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x0:J

    const-wide v0, 0x43d12d7dc0377bbcL    # 4.951134948459213E18

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x1:J

    const-wide v0, -0x166fe213bd917e4bL    # -3.084169735771006E200

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x2:J

    const-wide v0, 0x2ab14907720780b6L    # 4.82344860909032E-103

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x3:J

    const-wide v0, -0x70c0e2fd2bcd43baL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x4:J

    int-to-long v0, p3

    const/4 v2, 0x3

    shl-long/2addr v0, v2

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_buf:[B

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->p(I)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->update([BII)V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->padAndAbsorb()V

    iput-boolean v3, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    return-void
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

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->doFinal([BI)I

    move-result p1

    return p1
.end method

.method public doFinal([BII)I
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->doOutput([BII)I

    move-result p1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->reset()V

    return p1
.end method

.method public doOutput([BII)I
    .locals 2

    add-int/lit8 v0, p2, 0x20

    array-length v1, p1

    if-gt v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->padAndAbsorb()V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconCXof128;->squeeze([BII)V

    return p3

    :cond_0
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer is too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .locals 1

    const-string v0, "Ascon-CXOF128"

    return-object v0
.end method

.method public bridge synthetic getByteLength()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->getByteLength()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getDigestSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->getDigestSize()I

    move-result v0

    return v0
.end method

.method protected loadBytes([BI)J
    .locals 0

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide p1

    return-wide p1
.end method

.method protected loadBytes([BII)J
    .locals 0

    invoke-static {p1, p2, p3}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BII)J

    move-result-wide p1

    return-wide p1
.end method

.method protected pad(I)J
    .locals 2

    shl-int/lit8 p1, p1, 0x3

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p1

    return-wide v0
.end method

.method protected padAndAbsorb()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->padAndAbsorb()V

    return-void
.end method

.method public reset()V
    .locals 2

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->reset()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z0:J

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x0:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z1:J

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x1:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z2:J

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x2:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z3:J

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x3:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->z4:J

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->x4:J

    return-void
.end method

.method protected setBytes(J[BI)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    return-void
.end method

.method protected setBytes(J[BII)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p5}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BII)V

    return-void
.end method

.method public update(B)V
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->update(B)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "attempt to absorb while squeezing"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public update([BII)V
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconCXof128;->m_squeezing:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->update([BII)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "attempt to absorb while squeezing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
