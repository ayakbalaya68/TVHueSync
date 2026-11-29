.class abstract Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;
    }
.end annotation


# instance fields
.field protected AADBufferSize:I

.field protected BlockSize:I

.field protected aadFinished:Z

.field protected initialised:Z

.field protected m_aad:[B

.field protected m_aadPos:I

.field protected m_buf:[B

.field protected m_bufPos:I

.field protected m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->initialised:Z

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->Uninitialized:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    return-void
.end method

.method private finishAAD(Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;)V
    .locals 1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processFinalAAD()V

    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_0
        0x6 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method protected bufferReset()V
    .locals 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iput v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iput v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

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
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->DecInit:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    goto :goto_0

    :pswitch_1
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->EncFinal:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    :goto_0
    :pswitch_2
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

.method protected checkAAD()V
    .locals 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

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
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->DecAad:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    goto :goto_0

    :pswitch_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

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
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->EncAad:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    :goto_0
    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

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

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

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
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->DecData:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->finishAAD(Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;)V

    return v1

    :pswitch_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->getAlgorithmName()Ljava/lang/String;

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
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->EncData:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->finishAAD(Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;)V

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
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->checkData()Z

    move-result v0

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    if-eqz v0, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    if-lt v1, v2, :cond_4

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    :goto_0
    array-length v2, p1

    sub-int/2addr v2, v1

    if-gt p2, v2, :cond_3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processFinalBlock([BI)V

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->mac:[B

    add-int/2addr p2, v1

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    sub-int/2addr p2, v4

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    invoke-static {v3, v2, p1, p2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_1
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->mac:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v2, v3, v4}, Lorg/bouncycastle/util/Arrays;->constantTimeAreEqual(I[BI[BI)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_1
    xor-int/lit8 p1, v0, 0x1

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->reset(Z)V

    return v1

    :cond_2
    new-instance p1, Lorg/bouncycastle/crypto/InvalidCipherTextException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " mac does not match"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/InvalidCipherTextException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Lorg/bouncycastle/crypto/InvalidCipherTextException;

    const-string p2, "data too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/InvalidCipherTextException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBlockSize()I
    .locals 1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    return v0
.end method

.method public getOutputSize(I)I
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    add-int/2addr p1, v0

    return p1

    :pswitch_0
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, v1

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :pswitch_1
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :pswitch_2
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, v0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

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

    add-int/lit8 p1, p1, -0x1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, v1

    :pswitch_1
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    sub-int/2addr p1, v1

    goto :goto_0

    :pswitch_2
    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, v1

    :goto_0
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_1
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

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

.method public processAADByte(B)V
    .locals 3

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->checkAAD()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->AADBufferSize:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBufferAAD([BI)V

    iput v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    :cond_0
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public processAADBytes([BII)V
    .locals 3

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_4

    if-gtz p3, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->checkAAD()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    if-lez v0, :cond_2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->AADBufferSize:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    sub-int/2addr v0, v1

    if-gt p3, v0, :cond_1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    return-void

    :cond_1
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBufferAAD([BI)V

    iput v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    :cond_2
    :goto_1
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->AADBufferSize:I

    if-le p3, v0, :cond_3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBufferAAD([BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->AADBufferSize:I

    add-int/2addr p2, v0

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->AADBufferSize:I

    sub-int/2addr p3, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_aadPos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_4
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract processBuffer([BI[BI)V
.end method

.method protected abstract processBufferAAD([BI)V
.end method

.method public processBytes([BII[BI)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_b

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->checkData()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    if-lez v0, :cond_1

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v2

    if-gt p3, v0, :cond_0

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    iget p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    return v1

    :cond_0
    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    invoke-virtual {p0, v0, v1, p4, p5}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    if-le p3, v2, :cond_a

    add-int v2, p5, v0

    invoke-virtual {p0, p1, p2, p4, v2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    sub-int/2addr p3, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v0, v2

    goto :goto_1

    :cond_2
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    add-int/2addr v0, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v2

    if-gt p3, v0, :cond_3

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_3
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    if-lt v2, v3, :cond_6

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    if-le v2, v3, :cond_4

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    invoke-virtual {p0, v2, v1, p4, p5}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    sub-int/2addr v2, v3

    iput v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v5, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {v2, v3, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v0, v3

    if-gt p3, v0, :cond_5

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    return v2

    :cond_4
    move v2, v1

    :cond_5
    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    sub-int/2addr v0, v3

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    add-int v3, p5, v2

    invoke-virtual {p0, v0, v1, p4, v3}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v2, v0

    move v0, v2

    goto :goto_3

    :cond_6
    move v0, v1

    :goto_2
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    if-le v2, v3, :cond_7

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr v2, p3

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    add-int/2addr v3, v4

    if-le v2, v3, :cond_7

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    add-int v3, p5, v0

    invoke-virtual {p0, v2, v0, p4, v3}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    sub-int/2addr v2, v3

    iput v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v0, v2

    goto :goto_2

    :cond_7
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    if-eqz v2, :cond_9

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {v2, v0, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr v2, p3

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    add-int/2addr v3, v4

    if-le v2, v3, :cond_8

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    sub-int/2addr v2, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v2

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    add-int v4, p5, v0

    invoke-virtual {p0, v3, v1, p4, v4}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v0, v3

    sub-int/2addr p3, v2

    goto :goto_3

    :cond_8
    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    iget p5, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    invoke-static {p1, p2, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    return v0

    :cond_9
    :goto_3
    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->MAC_SIZE:I

    add-int/2addr v2, v3

    if-le p3, v2, :cond_a

    add-int v2, p5, v0

    invoke-virtual {p0, p1, p2, p4, v2}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->validateAndProcessBuffer([BI[BI)V

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr p2, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    sub-int/2addr p3, v2

    iget v2, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    add-int/2addr v0, v2

    goto :goto_3

    :cond_a
    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_buf:[B

    invoke-static {p1, p2, p4, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->m_bufPos:I

    return v0

    :cond_b
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected abstract processFinalAAD()V
.end method

.method protected abstract processFinalBlock([BI)V
.end method

.method protected validateAndProcessBuffer([BI[BI)V
    .locals 2

    array-length v0, p3

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->BlockSize:I

    sub-int/2addr v0, v1

    if-gt p4, v0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBuffer([BI[BI)V

    return-void

    :cond_0
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
