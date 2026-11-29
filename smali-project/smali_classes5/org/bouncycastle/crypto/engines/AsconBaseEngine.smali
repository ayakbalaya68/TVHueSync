.class abstract Lorg/bouncycastle/crypto/engines/AsconBaseEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;
    }
.end annotation


# instance fields
.field protected ASCON_AEAD_RATE:I

.field protected ASCON_IV:J

.field protected K0:J

.field protected K1:J

.field protected N0:J

.field protected N1:J

.field protected dsep:J

.field protected m_buf:[B

.field protected m_bufPos:I

.field protected m_bufferSizeDecrypt:I

.field protected m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

.field protected nr:I

.field protected x0:J

.field protected x1:J

.field protected x2:J

.field protected x3:J

.field protected x4:J


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->Uninitialized:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return-void
.end method

.method private finishAAD(Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;)V
    .locals 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processFinalAadBlock()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->nr:I

    invoke-virtual {p0, v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->p(I)V

    :goto_0
    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->dsep:J

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_0
        0x6 -> :sswitch_0
    .end sparse-switch
.end method

.method private round(J)V
    .locals 12

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    xor-long/2addr v0, v2

    xor-long/2addr v0, p1

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    and-long/2addr v2, v4

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v2, v4

    xor-long/2addr v2, p1

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    xor-long/2addr v6, v8

    and-long/2addr v4, v6

    xor-long/2addr v2, v4

    iget-wide v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v4, v6

    xor-long/2addr v4, p1

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    and-long/2addr v6, v8

    xor-long/2addr v4, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    xor-long/2addr v6, v8

    xor-long/2addr p1, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    not-long v6, v6

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-wide v10, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v8, v10

    and-long/2addr v6, v8

    xor-long/2addr p1, v6

    iget-wide v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v10, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    xor-long/2addr v8, v10

    iget-wide v10, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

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

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    const/16 v0, 0x27

    invoke-static {v2, v3, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, v2

    const/16 v8, 0x3d

    invoke-static {v2, v3, v8}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    const/4 v0, 0x1

    invoke-static {v4, v5, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, v4

    const/4 v2, 0x6

    invoke-static {v4, v5, v2}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    not-long v0, v0

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x2:J

    const/16 v0, 0xa

    invoke-static {p1, p2, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr v0, p1

    const/16 v2, 0x11

    invoke-static {p1, p2, v2}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide p1

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    const/4 p1, 0x7

    invoke-static {v6, v7, p1}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide p1

    xor-long/2addr p1, v6

    const/16 v0, 0x29

    invoke-static {v6, v7, v0}, Lorg/bouncycastle/util/Longs;->rotateRight(JI)J

    move-result-wide v0

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    return-void
.end method


# virtual methods
.method protected abstract ascon_aeadinit()V
.end method

.method protected checkAAD()V
    .locals 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " needs to be initialized"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->DecAad:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    goto :goto_0

    :pswitch_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cannot be reused for encryption"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3
    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->EncAad:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    :goto_0
    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    :pswitch_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_4
    .end packed-switch
.end method

.method protected checkData()Z
    .locals 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " needs to be initialized"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    return v1

    :pswitch_1
    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->DecData:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->finishAAD(Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;)V

    return v1

    :pswitch_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cannot be reused for encryption"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3
    return v2

    :pswitch_4
    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->EncData:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->finishAAD(Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;)V

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public doFinal([BI)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;,
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->checkData()Z

    move-result v0

    const-string v1, "output buffer too short"

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    add-int/2addr v0, v3

    add-int v3, p2, v0

    array-length v4, p1

    if-gt v3, v4, :cond_0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-virtual {p0, v1, v3, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processFinalEncrypt([BI[BI)V

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    new-array v1, v1, [B

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->mac:[B

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->mac:[B

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v4, v1, v5}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->mac:[B

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->mac:[B

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    invoke-static {v1, v5, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0, v5}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->reset(Z)V

    goto :goto_0

    :cond_0
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    invoke-direct {p1, v1}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    if-lt v0, v3, :cond_4

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    sub-int/2addr v0, v3

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int v3, p2, v0

    array-length v4, p1

    if-gt v3, v4, :cond_3

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-virtual {p0, v1, v3, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processFinalDecrypt([BI[BI)V

    iget-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-virtual {p0, v1, v3}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide v3

    xor-long/2addr p1, v3

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr v3, v2

    invoke-virtual {p0, v1, v3}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide v1

    xor-long/2addr p1, v1

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x3:J

    iget-wide v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x4:J

    or-long/2addr p1, v1

    const-wide/16 v1, 0x0

    cmp-long p1, p1, v1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->reset(Z)V

    :goto_0
    return v0

    :cond_2
    new-instance p1, Lorg/bouncycastle/crypto/InvalidCipherTextException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mac check in "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " failed"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/InvalidCipherTextException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    invoke-direct {p1, v1}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Lorg/bouncycastle/crypto/InvalidCipherTextException;

    const-string p2, "data too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/InvalidCipherTextException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract getAlgorithmVersion()Ljava/lang/String;
.end method

.method public getOutputSize(I)I
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    add-int/2addr p1, v0

    return p1

    :pswitch_0
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, v1

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :pswitch_1
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :pswitch_2
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, v0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    add-int/2addr p1, v0

    return p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public getUpdateOutputSize(I)I
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, v1

    :pswitch_1
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :pswitch_2
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, v0

    :goto_0
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    rem-int v0, p1, v0

    sub-int/2addr p1, v0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected abstract loadBytes([BI)J
.end method

.method protected p(I)V
    .locals 2

    const/16 v0, 0xc

    if-ne p1, v0, :cond_0

    const-wide/16 v0, 0xf0

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0xe1

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0xd2

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0xc3

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    :cond_0
    const/16 v0, 0x8

    if-lt p1, v0, :cond_1

    const-wide/16 v0, 0xb4

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0xa5

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    :cond_1
    const-wide/16 v0, 0x96

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0x87

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0x78

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0x69

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0x5a

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    const-wide/16 v0, 0x4b

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->round(J)V

    return-void
.end method

.method protected abstract pad(I)J
.end method

.method public processAADByte(B)V
    .locals 2

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->checkAAD()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    aput-byte p1, v0, v1

    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferAAD([BI)V

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    :cond_0
    return-void
.end method

.method public processAADBytes([BII)V
    .locals 4

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_4

    if-gtz p3, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->checkAAD()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    const/4 v1, 0x0

    if-lez v0, :cond_2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v2

    if-ge p3, v0, :cond_1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return-void

    :cond_1
    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferAAD([BI)V

    :cond_2
    :goto_0
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    if-lt p3, v0, :cond_3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferAAD([BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr p2, v0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    sub-int/2addr p3, v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return-void

    :cond_4
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected processBufferAAD([BI)V
    .locals 4

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    add-int/lit8 p2, p2, 0x8

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide p1

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    :cond_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->nr:I

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->p(I)V

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .locals 4

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v0, p4

    array-length v1, p3

    if-gt v0, v1, :cond_1

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide v0

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    xor-long/2addr v2, v0

    invoke-virtual {p0, v2, v3, p3, p4}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    add-int/lit8 p2, p2, 0x8

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide p1

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    xor-long/2addr v0, p1

    add-int/lit8 p4, p4, 0x8

    invoke-virtual {p0, v0, v1, p3, p4}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    :cond_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->nr:I

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->p(I)V

    return-void

    :cond_1
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected processBufferEncrypt([BI[BI)V
    .locals 4

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v0, p4

    array-length v1, p3

    if-gt v0, v1, :cond_1

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide v2

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x0:J

    invoke-virtual {p0, v0, v1, p3, p4}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    add-int/lit8 p2, p2, 0x8

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->loadBytes([BI)J

    move-result-wide p1

    xor-long/2addr p1, v0

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    iget-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->x1:J

    add-int/lit8 p4, p4, 0x8

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->setBytes(J[BI)V

    :cond_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->nr:I

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->p(I)V

    return-void

    :cond_1
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public processBytes([BII[BI)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_7

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->checkData()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    if-lez v0, :cond_1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v2

    if-ge p3, v0, :cond_0

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return v1

    :cond_0
    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    invoke-virtual {p0, v0, v1, p4, p5}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferEncrypt([BI[BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    if-lt p3, v2, :cond_6

    add-int v2, p5, v0

    invoke-virtual {p0, p1, p2, p4, v2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferEncrypt([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    sub-int/2addr p3, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v0, v2

    goto :goto_1

    :cond_2
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufferSizeDecrypt:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v2

    if-ge p3, v0, :cond_3

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_3
    move v2, v1

    :cond_4
    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    if-lt v3, v4, :cond_5

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    add-int v4, p5, v2

    invoke-virtual {p0, v3, v1, p4, v4}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferDecrypt([BI[BI)V

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    sub-int/2addr v3, v4

    iput v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v6, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {v3, v4, v5, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v2, v3

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v0, v3

    if-ge p3, v0, :cond_4

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return v2

    :cond_5
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v3

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    add-int v3, p5, v2

    invoke-virtual {p0, v0, v1, p4, v3}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferDecrypt([BI[BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v2, v0

    move v0, v2

    :goto_2
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufferSizeDecrypt:I

    if-lt p3, v2, :cond_6

    add-int v2, p5, v0

    invoke-virtual {p0, p1, p2, p4, v2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBufferDecrypt([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    sub-int/2addr p3, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ASCON_AEAD_RATE:I

    add-int/2addr v0, v2

    goto :goto_2

    :cond_6
    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    invoke-static {p1, p2, p4, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    return v0

    :cond_7
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract processFinalAadBlock()V
.end method

.method protected abstract processFinalDecrypt([BI[BI)V
.end method

.method protected abstract processFinalEncrypt([BI[BI)V
.end method

.method protected reset(Z)V
    .locals 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_buf:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_bufPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " needs to be initialized"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    sget-object v0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->DecInit:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    goto :goto_0

    :pswitch_1
    sget-object p1, Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;->EncFinal:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AsconBaseEngine$State;

    return-void

    :goto_0
    :pswitch_2
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->ascon_aeadinit()V

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected abstract setBytes(J[BI)V
.end method
