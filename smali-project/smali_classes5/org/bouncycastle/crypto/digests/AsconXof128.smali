.class public Lorg/bouncycastle/crypto/digests/AsconXof128;
.super Lorg/bouncycastle/crypto/digests/AsconBaseDigest;

# interfaces
.implements Lorg/bouncycastle/crypto/Xof;


# instance fields
.field private m_squeezing:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->m_squeezing:Z

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconXof128;->reset()V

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

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconXof128;->doOutput([BII)I

    move-result p1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconXof128;->reset()V

    return p1
.end method

.method public doOutput([BII)I
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconXof128;->hash([BII)I

    move-result p1

    return p1
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .locals 1

    const-string v0, "Ascon-XOF-128"

    return-object v0
.end method

.method public getByteLength()I
    .locals 1

    const/16 v0, 0x8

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

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->m_squeezing:Z

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->padAndAbsorb()V

    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->m_squeezing:Z

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->reset()V

    const-wide v0, -0x257d3189726bb815L    # -1.0184414615485609E128

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->x0:J

    const-wide v0, -0x33831938a0e10697L    # -2.9026804509358688E60

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->x1:J

    const-wide v0, -0x18af70287ff7a9cfL    # -4.6119752952151E189

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->x2:J

    const-wide v0, 0xee0ea53416b58ccL    # 5.195339944817046E-237

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->x3:J

    const-wide v0, -0x1fab8adb2490f422L    # -1.0971659452402832E156

    iput-wide v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->x4:J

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

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->m_squeezing:Z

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

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof128;->m_squeezing:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconBaseDigest;->update([BII)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "attempt to absorb while squeezing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
