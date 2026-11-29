.class public Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;
    }
.end annotation


# static fields
.field private static final STATE_SIZE:I = 0x4


# instance fields
.field private final aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

.field private aadFinished:Z

.field private authAcc:[I

.field private authSr:[I

.field private initialised:Z

.field private lfsr:[I

.field private nfsr:[I

.field private workingIV:[B

.field private workingKey:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initialised:Z

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    new-instance v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-direct {v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;-><init>()V

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    const-string v0, "Grain-128AEAD"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->algorithmName:Ljava/lang/String;

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->KEY_SIZE:I

    const/16 v0, 0xc

    iput v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->IV_SIZE:I

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->MAC_SIZE:I

    return-void
.end method

.method private accumulate()V
    .locals 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v3, v3, v1

    xor-int/2addr v2, v3

    aput v2, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    const/4 v1, 0x1

    aget v2, v0, v1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v3, v3, v1

    xor-int/2addr v2, v3

    aput v2, v0, v1

    return-void
.end method

.method private authShift(I)V
    .locals 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const/4 v3, 0x1

    ushr-int/2addr v1, v3

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v4, v4, v3

    shl-int/lit8 v4, v4, 0x1f

    or-int/2addr v1, v4

    aput v1, v0, v2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v1, v1, v3

    ushr-int/2addr v1, v3

    shl-int/lit8 p1, p1, 0x1f

    or-int/2addr p1, v1

    aput p1, v0, v3

    return-void
.end method

.method private doProcessAADBytes([BI)V
    .locals 8

    const/16 v0, 0x80

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ge p2, v0, :cond_0

    add-int/lit8 v0, p2, 0x1

    new-array v0, v0, [B

    int-to-byte v3, p2

    aput-byte v3, v0, v2

    move v3, v2

    goto :goto_1

    :cond_0
    invoke-static {p2}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->len_length(I)I

    move-result v0

    add-int/lit8 v3, v0, 0x1

    add-int/2addr v3, p2

    new-array v3, v3, [B

    or-int/lit16 v4, v0, 0x80

    int-to-byte v4, v4

    aput-byte v4, v3, v2

    move v5, p2

    move v4, v2

    :goto_0
    if-ge v4, v0, :cond_1

    add-int/lit8 v4, v4, 0x1

    int-to-byte v6, v5

    aput-byte v6, v3, v4

    ushr-int/2addr v5, v1

    goto :goto_0

    :cond_1
    move-object v7, v3

    move v3, v0

    move-object v0, v7

    :goto_1
    move v4, v2

    :goto_2
    if-ge v4, p2, :cond_2

    add-int/lit8 v5, v3, 0x1

    add-int/2addr v5, v4

    aget-byte v6, p1, v4

    aput-byte v6, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    move p1, v2

    :goto_3
    array-length p2, v0

    if-ge p1, p2, :cond_4

    aget-byte p2, v0, p1

    move v3, v2

    :goto_4
    if-ge v3, v1, :cond_3

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v6, v6, v2

    xor-int/2addr v5, v6

    and-int/lit8 v5, v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v4

    iput-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v4

    iput-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    shr-int v4, p2, v3

    and-int/lit8 v4, v4, 0x1

    invoke-direct {p0, v4}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->updateInternalState(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private getKeyStream([BII[BI)V
    .locals 9

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p3, :cond_1

    add-int v2, p2, v1

    aget-byte v2, p1, v2

    move v3, v0

    move v4, v3

    :goto_1
    const/16 v5, 0x8

    if-ge v3, v5, :cond_0

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutput()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v7

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v8, v8, v0

    xor-int/2addr v7, v8

    and-int/lit8 v7, v7, 0x1

    invoke-direct {p0, v6, v7}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v6

    iput-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v7

    and-int/lit8 v7, v7, 0x1

    invoke-direct {p0, v6, v7}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v6

    iput-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    shr-int v6, v2, v3

    and-int/lit8 v6, v6, 0x1

    xor-int/2addr v5, v6

    shl-int/2addr v5, v3

    or-int/2addr v4, v5

    int-to-byte v4, v4

    invoke-direct {p0, v6}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->updateInternalState(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int v2, p5, v1

    aput-byte v4, p4, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getOutput()I
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const/4 v3, 0x2

    ushr-int/2addr v1, v3

    iget-object v4, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v4, v4, v2

    ushr-int/lit8 v4, v4, 0xc

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v5, v5, v2

    ushr-int/lit8 v5, v5, 0xf

    iget-object v6, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    ushr-int/lit8 v6, v6, 0x4

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v8, v8, v7

    ushr-int/lit8 v8, v8, 0xd

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v3

    iget-object v10, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v10, v10, v3

    ushr-int/lit8 v10, v10, 0x9

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v11, v11, v3

    ushr-int/lit8 v11, v11, 0x19

    iget-object v12, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v12, v12, v3

    ushr-int/lit8 v12, v12, 0x1f

    iget-object v13, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v13, v13, v2

    ushr-int/lit8 v13, v13, 0x8

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v14, v14, v2

    ushr-int/lit8 v14, v14, 0xd

    iget-object v15, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v2, v15, v2

    ushr-int/lit8 v2, v2, 0x14

    iget-object v15, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v15, v15, v7

    ushr-int/lit8 v15, v15, 0xa

    iget-object v3, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v3, v3, v7

    ushr-int/lit8 v3, v3, 0x1c

    iget-object v7, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    const/16 v16, 0x2

    aget v7, v7, v16

    ushr-int/lit8 v7, v7, 0xf

    move/from16 v17, v11

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v11, v11, v16

    ushr-int/lit8 v11, v11, 0x1d

    move/from16 v18, v10

    iget-object v10, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v10, v10, v16

    ushr-int/lit8 v10, v10, 0x1e

    and-int/2addr v13, v4

    and-int/2addr v2, v14

    xor-int/2addr v2, v13

    and-int v13, v12, v15

    xor-int/2addr v2, v13

    and-int/2addr v3, v7

    xor-int/2addr v2, v3

    and-int v3, v4, v12

    and-int/2addr v3, v10

    xor-int/2addr v2, v3

    xor-int/2addr v2, v11

    xor-int/2addr v1, v2

    xor-int/2addr v1, v5

    xor-int/2addr v1, v6

    xor-int/2addr v1, v8

    xor-int/2addr v1, v9

    xor-int v1, v1, v18

    xor-int v1, v1, v17

    const/4 v2, 0x1

    and-int/2addr v1, v2

    return v1
.end method

.method private getOutputLFSR()I
    .locals 8

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v1, v2, v1

    ushr-int/lit8 v1, v1, 0x7

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    ushr-int/lit8 v2, v2, 0x6

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    ushr-int/lit8 v4, v4, 0x6

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v5, v6, v5

    ushr-int/lit8 v5, v5, 0x11

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    const/4 v7, 0x3

    aget v6, v6, v7

    xor-int/2addr v0, v1

    xor-int/2addr v0, v2

    xor-int/2addr v0, v4

    xor-int/2addr v0, v5

    xor-int/2addr v0, v6

    and-int/2addr v0, v3

    return v0
.end method

.method private getOutputNFSR()I
    .locals 32

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v3, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v3, v3, v2

    const/4 v4, 0x3

    ushr-int/2addr v3, v4

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v5, v5, v2

    ushr-int/lit8 v5, v5, 0xb

    iget-object v6, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v6, v6, v2

    ushr-int/lit8 v6, v6, 0xd

    iget-object v7, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v7, v7, v2

    ushr-int/lit8 v7, v7, 0x11

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v8, v8, v2

    ushr-int/lit8 v8, v8, 0x12

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v2

    ushr-int/lit8 v9, v9, 0x16

    iget-object v10, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v10, v10, v2

    ushr-int/lit8 v10, v10, 0x18

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v11, v11, v2

    ushr-int/lit8 v11, v11, 0x19

    iget-object v12, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v12, v12, v2

    ushr-int/lit8 v12, v12, 0x1a

    iget-object v13, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v2, v13, v2

    ushr-int/lit8 v2, v2, 0x1b

    iget-object v13, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 v14, 0x1

    aget v13, v13, v14

    ushr-int/lit8 v13, v13, 0x8

    iget-object v15, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v15, v15, v14

    ushr-int/lit8 v15, v15, 0x10

    iget-object v4, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v4, v4, v14

    ushr-int/lit8 v4, v4, 0x18

    move/from16 v17, v11

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v11, v11, v14

    ushr-int/lit8 v11, v11, 0x1b

    move/from16 v18, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v14

    ushr-int/lit8 v9, v9, 0x1d

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/16 v20, 0x2

    aget v14, v14, v20

    const/16 v19, 0x1

    ushr-int/lit8 v14, v14, 0x1

    move/from16 v21, v10

    iget-object v10, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v10, v10, v20

    const/16 v16, 0x3

    ushr-int/lit8 v10, v10, 0x3

    move/from16 v22, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x4

    move/from16 v23, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x6

    move/from16 v24, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0xe

    move/from16 v25, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x12

    move/from16 v26, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x14

    move/from16 v27, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x18

    move/from16 v28, v9

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v9, v9, v20

    ushr-int/lit8 v9, v9, 0x1b

    move/from16 v29, v14

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v14, v14, v20

    ushr-int/lit8 v14, v14, 0x1c

    move/from16 v30, v14

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v14, v14, v20

    ushr-int/lit8 v14, v14, 0x1d

    move/from16 v31, v14

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    aget v14, v14, v20

    ushr-int/lit8 v14, v14, 0x1f

    move/from16 v20, v14

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/16 v16, 0x3

    aget v14, v14, v16

    xor-int/2addr v1, v12

    xor-int/2addr v1, v4

    xor-int/2addr v1, v9

    xor-int/2addr v1, v14

    and-int/2addr v3, v10

    xor-int/2addr v1, v3

    and-int v3, v5, v6

    xor-int/2addr v1, v3

    and-int v3, v7, v8

    xor-int/2addr v1, v3

    and-int/2addr v2, v11

    xor-int/2addr v1, v2

    and-int v2, v13, v15

    xor-int/2addr v1, v2

    and-int v2, v22, v29

    xor-int/2addr v1, v2

    and-int v2, v23, v27

    xor-int/2addr v1, v2

    and-int v2, v18, v21

    and-int v2, v2, v17

    xor-int/2addr v1, v2

    and-int v2, v24, v25

    and-int v2, v2, v26

    xor-int/2addr v1, v2

    and-int v2, v28, v30

    and-int v2, v2, v31

    and-int v2, v2, v20

    xor-int/2addr v1, v2

    const/4 v2, 0x1

    and-int/2addr v1, v2

    return v1
.end method

.method private initGrain()V
    .locals 9

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x140

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutput()I

    move-result v2

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v6, v6, v0

    xor-int/2addr v5, v6

    xor-int/2addr v5, v2

    and-int/2addr v5, v3

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v4

    iput-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v5

    xor-int/2addr v2, v5

    and-int/2addr v2, v3

    invoke-direct {p0, v4, v2}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v2

    iput-object v2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_1
    const/16 v2, 0x8

    if-ge v1, v2, :cond_2

    move v4, v0

    :goto_2
    if-ge v4, v2, :cond_1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutput()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v7

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v8, v8, v0

    xor-int/2addr v7, v8

    xor-int/2addr v7, v5

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    aget-byte v8, v8, v1

    shr-int/2addr v8, v4

    xor-int/2addr v7, v8

    and-int/2addr v7, v3

    invoke-direct {p0, v6, v7}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v6

    iput-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v7

    xor-int/2addr v5, v7

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    add-int/lit8 v8, v1, 0x8

    aget-byte v7, v7, v8

    shr-int/2addr v7, v4

    xor-int/2addr v5, v7

    and-int/2addr v5, v3

    invoke-direct {p0, v6, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v5

    iput-object v5, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initGrain([I)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initGrain([I)V

    iput-boolean v3, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initialised:Z

    return-void
.end method

.method private initGrain([I)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    move v2, v0

    :goto_1
    const/16 v3, 0x20

    if-ge v2, v3, :cond_0

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutput()I

    move-result v3

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v6, v6, v0

    xor-int/2addr v5, v6

    and-int/lit8 v5, v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v4

    iput-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object v4

    iput-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v4, p1, v1

    shl-int/2addr v3, v2

    or-int/2addr v3, v4

    aput v3, p1, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static len_length(I)I
    .locals 1

    and-int/lit16 v0, p0, 0xff

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0xffff

    and-int/2addr v0, p0

    if-ne v0, p0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const v0, 0xffffff

    and-int/2addr v0, p0

    if-ne v0, p0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x4

    return p0
.end method

.method private setKey([B[B)V
    .locals 2

    const/16 v0, 0xc

    const/4 v1, -0x1

    aput-byte v1, p2, v0

    const/16 v0, 0xd

    aput-byte v1, p2, v0

    const/16 v0, 0xe

    aput-byte v1, p2, v0

    const/16 v0, 0xf

    const/16 v1, 0x7f

    aput-byte v1, p2, v0

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingIV:[B

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI[I)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingIV:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-static {p1, v0, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI[I)V

    return-void
.end method

.method private shift([II)[I
    .locals 5

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    ushr-int/2addr v1, v2

    aget v3, p1, v2

    shl-int/lit8 v3, v3, 0x1f

    or-int/2addr v1, v3

    aput v1, p1, v0

    aget v0, p1, v2

    ushr-int/2addr v0, v2

    const/4 v1, 0x2

    aget v3, p1, v1

    shl-int/lit8 v3, v3, 0x1f

    or-int/2addr v0, v3

    aput v0, p1, v2

    aget v0, p1, v1

    ushr-int/2addr v0, v2

    const/4 v3, 0x3

    aget v4, p1, v3

    shl-int/lit8 v4, v4, 0x1f

    or-int/2addr v0, v4

    aput v0, p1, v1

    aget v0, p1, v3

    ushr-int/2addr v0, v2

    shl-int/lit8 p2, p2, 0x1f

    or-int/2addr p2, v0

    aput p2, p1, v3

    return-object p1
.end method

.method private updateInternalState(I)V
    .locals 5

    neg-int p1, p1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v3, v3, v1

    and-int/2addr v3, p1

    xor-int/2addr v2, v3

    aput v2, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    const/4 v2, 0x1

    aget v3, v0, v2

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    aget v4, v4, v2

    and-int/2addr p1, v4

    xor-int/2addr p1, v3

    aput p1, v0, v2

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutput()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authShift(I)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputNFSR()I

    move-result v0

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    aget v1, v3, v1

    xor-int/2addr v0, v1

    and-int/2addr v0, v2

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getOutputLFSR()I

    move-result v0

    and-int/2addr v0, v2

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->shift([II)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    return-void
.end method


# virtual methods
.method public doFinal([BI)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->getBuf()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->size()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->doProcessAADBytes([BI)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    :cond_0
    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->accumulate()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    invoke-static {v0}, Lorg/bouncycastle/util/Pack;->intToLittleEndian([I)[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->mac:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->mac:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->mac:[B

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0, v2}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->reset(Z)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->mac:[B

    array-length p1, p1

    return p1
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getIVBytesSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getIVBytesSize()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getKeyBytesSize()I
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getKeyBytesSize()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getMac()[B
    .locals 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getMac()[B

    move-result-object v0

    return-object v0
.end method

.method public getOutputSize(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x8

    return p1
.end method

.method public getUpdateOutputSize(I)I
    .locals 0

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

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected init([B[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingIV:[B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    const/4 p1, 0x4

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->lfsr:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->nfsr:[I

    const/4 p1, 0x2

    new-array v0, p1, [I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authAcc:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->authSr:[I

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingIV:[B

    iget v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->IV_SIZE:I

    const/4 v1, 0x0

    invoke-static {p2, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->reset()V

    return-void
.end method

.method public processAADByte(B)V
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->write(I)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "associated data must be added before plaintext/ciphertext"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public processAADBytes([BII)V
    .locals 1

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->write([BII)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "associated data must be added before plaintext/ciphertext"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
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

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processByte(B[BI)I

    move-result p1

    return p1
.end method

.method public processBytes([BII[BI)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initialised:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->getBuf()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->size()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->doProcessAADBytes([BI)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    :cond_0
    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_2

    add-int v0, p5, p3

    array-length v1, p4

    if-gt v0, v1, :cond_1

    invoke-direct/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getKeyStream([BII[BI)V

    return p3

    :cond_1
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " not initialised"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic reset()V
    .locals 0

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .locals 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadData:Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine$ErasableOutputStream;->reset()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->aadFinished:Z

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingKey:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->workingIV:[B

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->setKey([B[B)V

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/Grain128AEADEngine;->initGrain()V

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    return-void
.end method
