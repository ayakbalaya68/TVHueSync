.class public Lorg/bouncycastle/crypto/engines/XoodyakEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;
    }
.end annotation


# instance fields
.field private K:[B

.field private final PhaseUp:I

.field private final RC:[I

.field private aadcd:B

.field private encrypted:Z

.field private final f_bPrime_1:I

.field private iv:[B

.field private mode:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

.field private phase:I

.field private state:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;-><init>()V

    const/16 v0, 0x2f

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->f_bPrime_1:I

    const/4 v0, 0x2

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->PhaseUp:I

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->RC:[I

    const-string v0, "Xoodyak AEAD"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->algorithmName:Ljava/lang/String;

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->KEY_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->MAC_SIZE:I

    const/16 v0, 0x18

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    const/16 v0, 0x2c

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AADBufferSize:I

    iget v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AADBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aad:[B

    return-void

    :array_0
    .array-data 4
        0x58
        0x38
        0x3c0
        0xd0
        0x120
        0x14
        0x60
        0x2c
        0x380
        0xf0
        0x1a0
        0x12
    .end array-data
.end method

.method private AbsorbAny([BIII)V
    .locals 3

    :goto_0
    iget v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->phase:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0, v2, v2}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Up([BII)V

    :cond_0
    iget v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AADBufferSize:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, p1, p2, v0, p4}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Down([BIII)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    if-nez p3, :cond_1

    return-void

    :cond_1
    move p4, v2

    goto :goto_0
.end method

.method private Up([BII)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mode:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    sget-object v3, Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;->ModeHash:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    if-eq v2, v3, :cond_0

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v3, 0x2f

    aget-byte v4, v2, v3

    xor-int v4, v4, p3

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    :cond_0
    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v2

    iget-object v4, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/4 v5, 0x4

    invoke-static {v4, v5}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v4

    iget-object v6, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v7, 0x8

    invoke-static {v6, v7}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v6

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v9, 0xc

    invoke-static {v8, v9}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v8

    iget-object v10, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v11, 0x10

    invoke-static {v10, v11}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v10

    iget-object v12, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v13, 0x14

    invoke-static {v12, v13}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v12

    iget-object v14, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v15, 0x18

    invoke-static {v14, v15}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v14

    iget-object v15, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v13, 0x1c

    invoke-static {v15, v13}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v15

    iget-object v13, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v11, 0x20

    invoke-static {v13, v11}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v13

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v5, 0x24

    invoke-static {v11, v5}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v11

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v3, 0x28

    invoke-static {v5, v3}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v5

    iget-object v3, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v7, 0x2c

    invoke-static {v3, v7}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v3

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v9, :cond_1

    xor-int v16, v2, v10

    xor-int v9, v16, v13

    xor-int v16, v4, v12

    xor-int v1, v16, v11

    xor-int v16, v6, v14

    move/from16 v17, v7

    xor-int v7, v16, v5

    xor-int v16, v8, v15

    xor-int v0, v16, v3

    move/from16 v16, v3

    const/4 v3, 0x5

    invoke-static {v0, v3}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v18

    const/16 v3, 0xe

    invoke-static {v0, v3}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v0

    xor-int v0, v18, v0

    move/from16 v18, v15

    const/4 v15, 0x5

    invoke-static {v9, v15}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v19

    invoke-static {v9, v3}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v9

    xor-int v9, v19, v9

    invoke-static {v1, v15}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v19

    invoke-static {v1, v3}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v1

    xor-int v1, v19, v1

    invoke-static {v7, v15}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v15

    invoke-static {v7, v3}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v3

    xor-int/2addr v3, v15

    xor-int/2addr v2, v0

    xor-int v7, v10, v0

    xor-int/2addr v0, v13

    xor-int/2addr v4, v9

    xor-int v10, v12, v9

    xor-int/2addr v9, v11

    xor-int/2addr v6, v1

    xor-int v11, v14, v1

    xor-int/2addr v1, v5

    xor-int v5, v8, v3

    xor-int v8, v18, v3

    xor-int v3, v16, v3

    const/16 v12, 0xb

    invoke-static {v0, v12}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v0

    invoke-static {v9, v12}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v9

    invoke-static {v1, v12}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v1

    invoke-static {v3, v12}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v3

    move-object/from16 v15, p0

    iget-object v12, v15, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->RC:[I

    aget v12, v12, v17

    xor-int/2addr v2, v12

    not-int v12, v8

    and-int/2addr v12, v0

    xor-int/2addr v12, v2

    not-int v13, v7

    and-int/2addr v13, v9

    xor-int/2addr v13, v4

    not-int v14, v10

    and-int/2addr v14, v1

    xor-int/2addr v14, v6

    move/from16 v16, v12

    not-int v12, v11

    and-int/2addr v12, v3

    xor-int/2addr v12, v5

    move/from16 v18, v12

    not-int v12, v0

    and-int/2addr v12, v2

    xor-int/2addr v12, v8

    move/from16 v19, v13

    not-int v13, v9

    and-int/2addr v13, v4

    xor-int/2addr v13, v7

    move/from16 v20, v14

    not-int v14, v1

    and-int/2addr v14, v6

    xor-int/2addr v14, v10

    not-int v15, v3

    and-int/2addr v15, v5

    xor-int/2addr v15, v11

    not-int v2, v2

    and-int/2addr v2, v8

    xor-int/2addr v0, v2

    not-int v2, v4

    and-int/2addr v2, v7

    xor-int/2addr v2, v9

    not-int v4, v6

    and-int/2addr v4, v10

    xor-int/2addr v1, v4

    not-int v4, v5

    and-int/2addr v4, v11

    xor-int/2addr v3, v4

    const/4 v4, 0x1

    invoke-static {v12, v4}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v10

    invoke-static {v13, v4}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v12

    invoke-static {v14, v4}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v14

    invoke-static {v15, v4}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v15

    const/16 v7, 0x8

    invoke-static {v1, v7}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v13

    invoke-static {v3, v7}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v11

    invoke-static {v0, v7}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v5

    invoke-static {v2, v7}, Lorg/bouncycastle/util/Integers;->rotateLeft(II)I

    move-result v3

    add-int/lit8 v0, v17, 0x1

    move-object/from16 v1, p1

    move v7, v0

    move/from16 v2, v16

    move/from16 v8, v18

    move/from16 v4, v19

    move/from16 v6, v20

    const/16 v9, 0xc

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_1
    move/from16 v16, v3

    move/from16 v18, v15

    const/16 v7, 0x8

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/4 v2, 0x4

    invoke-static {v4, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    invoke-static {v6, v1, v7}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0xc

    invoke-static {v8, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x10

    invoke-static {v10, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x14

    invoke-static {v12, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x18

    invoke-static {v14, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x1c

    invoke-static {v15, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x20

    invoke-static {v13, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x24

    invoke-static {v11, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 v2, 0x28

    invoke-static {v5, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    move/from16 v3, v16

    const/16 v2, 0x2c

    invoke-static {v3, v1, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    const/4 v1, 0x2

    iput v1, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->phase:I

    move-object/from16 v1, p1

    if-eqz v1, :cond_2

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    move/from16 v3, p2

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2
    return-void
.end method

.method private encrypt([BII[BI)V
    .locals 7

    iget v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    new-array v0, v0, [B

    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypted:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_4

    :cond_0
    const/16 v1, 0x80

    :goto_0
    if-nez p3, :cond_2

    iget-boolean v3, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypted:Z

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    iget v3, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-boolean v4, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->forEncryption:Z

    if-eqz v4, :cond_3

    invoke-static {p1, p2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_3
    const/4 v4, 0x0

    invoke-direct {p0, v4, v2, v1}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Up([BII)V

    move v1, v2

    :goto_2
    if-ge v1, v3, :cond_4

    add-int v4, p5, v1

    add-int/lit8 v5, p2, 0x1

    aget-byte p2, p1, p2

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    aget-byte v6, v6, v1

    xor-int/2addr p2, v6

    int-to-byte p2, p2

    aput-byte p2, p4, v4

    add-int/lit8 v1, v1, 0x1

    move p2, v5

    goto :goto_2

    :cond_4
    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->forEncryption:Z

    if-eqz v1, :cond_5

    invoke-virtual {p0, v0, v2, v3, v2}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Down([BIII)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, p4, p5, v3, v2}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Down([BIII)V

    :goto_3
    add-int/2addr p5, v3

    sub-int/2addr p3, v3

    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypted:Z

    :goto_4
    move v1, v2

    goto :goto_0
.end method


# virtual methods
.method Down([BIII)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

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
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    aget-byte p2, p1, p3

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    int-to-byte p2, p2

    aput-byte p2, p1, p3

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/16 p2, 0x2f

    aget-byte p3, p1, p2

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mode:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    sget-object v2, Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;->ModeHash:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    if-ne v1, v2, :cond_1

    and-int/lit8 p4, p4, 0x1

    :cond_1
    xor-int/2addr p3, p4

    int-to-byte p3, p3

    aput-byte p3, p1, p2

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->phase:I

    return-void
.end method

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

.method public init([B[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->K:[B

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->iv:[B

    const/16 p1, 0x30

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->MAC_SIZE:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mac:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    iget-boolean p2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->forEncryption:Z

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget p2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->MAC_SIZE:I

    :goto_0
    add-int/2addr p1, p2

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_buf:[B

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->initialised:Z

    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->forEncryption:Z

    if-eqz p1, :cond_1

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->EncInit:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    goto :goto_1

    :cond_1
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;->DecInit:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    :goto_1
    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine$State;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->reset()V

    return-void
.end method

.method public bridge synthetic processAADByte(B)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processAADByte(B)V

    return-void
.end method

.method public bridge synthetic processAADBytes([BII)V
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

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processAADBytes([BII)V

    return-void
.end method

.method protected processBuffer([BI[BI)V
    .locals 6

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->processFinalAAD()V

    iget v3, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypt([BII[BI)V

    return-void
.end method

.method protected processBufferAAD([BI)V
    .locals 2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AADBufferSize:I

    iget-byte v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadcd:B

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AbsorbAny([BIII)V

    const/4 p1, 0x0

    iput-byte p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadcd:B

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

.method public bridge synthetic processBytes([BII[BI)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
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

    invoke-super/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->processBytes([BII[BI)I

    move-result p1

    return p1
.end method

.method protected processFinalAAD()V
    .locals 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mode:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    sget-object v1, Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;->ModeKeyed:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadFinished:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aadPos:I

    iget-byte v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadcd:B

    const/4 v3, 0x0

    invoke-direct {p0, v0, v3, v1, v2}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AbsorbAny([BIII)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadFinished:Z

    iput v3, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aadPos:I

    :cond_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Xoodyak has not been initialised"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected processFinalBlock([BI)V
    .locals 10

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->processFinalAAD()V

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->forEncryption:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_bufPos:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->BlockSize:I

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    :cond_0
    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_buf:[B

    const/4 v6, 0x0

    iget v7, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_bufPos:I

    move-object v4, p0

    move-object v8, p1

    move v9, p2

    invoke-direct/range {v4 .. v9}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypt([BII[BI)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->MAC_SIZE:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mac:[B

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mac:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->MAC_SIZE:I

    const/16 v0, 0x40

    invoke-direct {p0, p1, p2, v0}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->Up([BII)V

    return-void
.end method

.method public bridge synthetic reset()V
    .locals 0

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .locals 6

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->initialised:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->state:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadFinished:Z

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->encrypted:Z

    const/4 v0, 0x2

    iput v0, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->phase:I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_buf:[B

    invoke-static {v2, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aad:[B

    invoke-static {v2, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iput v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_bufPos:I

    iput v1, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->m_aadPos:I

    const/4 v2, 0x3

    iput-byte v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->aadcd:B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->K:[B

    array-length v2, v2

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->iv:[B

    array-length v3, v3

    iget v4, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AADBufferSize:I

    new-array v4, v4, [B

    sget-object v5, Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;->ModeKeyed:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    iput-object v5, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->mode:Lorg/bouncycastle/crypto/engines/XoodyakEngine$MODE;

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->K:[B

    invoke-static {v5, v1, v4, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->iv:[B

    invoke-static {v5, v1, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v3

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p0, v4, v1, v2, v0}, Lorg/bouncycastle/crypto/engines/XoodyakEngine;->AbsorbAny([BIII)V

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBufferBaseEngine;->reset(Z)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Need call init function before encryption/decryption"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
