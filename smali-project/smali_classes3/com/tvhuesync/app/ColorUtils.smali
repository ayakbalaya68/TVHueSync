.class public final Lcom/tvhuesync/app/ColorUtils;
.super Ljava/lang/Object;
.source "ColorUtils.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0013\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0008\u0008\u0002\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u0004J\u001e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\nJ!\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00122\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0013\u001a\u00020\n\u00a2\u0006\u0002\u0010\u0014\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/tvhuesync/app/ColorUtils;",
        "",
        "()V",
        "averageColor",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "boostDarkColor",
        "rgb",
        "minChannel",
        "",
        "normalizeToFullBrightness",
        "rgbToXy",
        "",
        "r255",
        "g255",
        "b255",
        "sampleHorizontalZones",
        "",
        "zoneCount",
        "(Landroid/graphics/Bitmap;I)[[I",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/tvhuesync/app/ColorUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tvhuesync/app/ColorUtils;

    invoke-direct {v0}, Lcom/tvhuesync/app/ColorUtils;-><init>()V

    sput-object v0, Lcom/tvhuesync/app/ColorUtils;->INSTANCE:Lcom/tvhuesync/app/ColorUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic boostDarkColor$default(Lcom/tvhuesync/app/ColorUtils;[IIILjava/lang/Object;)[I
    .locals 0

    .line 93
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/16 p2, 0xc

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tvhuesync/app/ColorUtils;->boostDarkColor([II)[I

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final averageColor(Landroid/graphics/Bitmap;)[I
    .locals 19
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    move-object/from16 v0, p1

    const-string v1, "bitmap"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 37
    .local v1, "w":I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 38
    .local v2, "h":I
    const-wide/16 v3, 0x0

    .local v3, "rSum":J
    const-wide/16 v5, 0x0

    .local v5, "gSum":J
    const-wide/16 v7, 0x0

    .line 39
    .local v7, "bSum":J
    const-wide/16 v9, 0x0

    .line 42
    .local v9, "count":J
    div-int/lit8 v11, v1, 0x20

    const/4 v12, 0x1

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 43
    .local v11, "stepX":I
    div-int/lit8 v13, v2, 0x20

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 45
    .local v12, "stepY":I
    const/4 v13, 0x0

    .line 46
    .local v13, "y":I
    :goto_0
    if-ge v13, v2, :cond_1

    .line 47
    const/4 v15, 0x0

    .line 48
    .local v15, "x":I
    :goto_1
    if-ge v15, v1, :cond_0

    .line 49
    invoke-virtual {v0, v15, v13}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v14

    .line 50
    .local v14, "pixel":I
    shr-int/lit8 v0, v14, 0x10

    move/from16 v17, v1

    const/16 v1, 0xff

    .end local v1    # "w":I
    .local v17, "w":I
    and-int/2addr v0, v1

    move/from16 v18, v2

    .end local v2    # "h":I
    .local v18, "h":I
    int-to-long v1, v0

    add-long/2addr v3, v1

    .line 51
    shr-int/lit8 v0, v14, 0x8

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v5, v0

    .line 52
    and-int/lit16 v0, v14, 0xff

    int-to-long v0, v0

    add-long/2addr v7, v0

    .line 53
    const-wide/16 v0, 0x1

    add-long/2addr v9, v0

    .line 54
    add-int/2addr v15, v11

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    .end local v14    # "pixel":I
    goto :goto_1

    .line 56
    .end local v17    # "w":I
    .end local v18    # "h":I
    .restart local v1    # "w":I
    .restart local v2    # "h":I
    :cond_0
    move/from16 v17, v1

    move/from16 v18, v2

    .end local v1    # "w":I
    .end local v2    # "h":I
    .restart local v17    # "w":I
    .restart local v18    # "h":I
    add-int/2addr v13, v12

    move-object/from16 v0, p1

    .end local v15    # "x":I
    goto :goto_0

    .line 58
    .end local v17    # "w":I
    .end local v18    # "h":I
    .restart local v1    # "w":I
    .restart local v2    # "h":I
    :cond_1
    move/from16 v17, v1

    move/from16 v18, v2

    .end local v1    # "w":I
    .end local v2    # "h":I
    .restart local v17    # "w":I
    .restart local v18    # "h":I
    const-wide/16 v0, 0x0

    cmp-long v0, v9, v0

    if-nez v0, :cond_2

    const/16 v0, 0xff

    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    return-object v0

    .line 61
    :cond_2
    const/16 v0, 0xff

    div-long v1, v3, v9

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 62
    div-long v14, v5, v9

    long-to-int v14, v14

    invoke-static {v14, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    .line 61
    nop

    .line 63
    move-wide v15, v3

    .end local v3    # "rSum":J
    .local v15, "rSum":J
    div-long v3, v7, v9

    long-to-int v3, v3

    invoke-static {v3, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    filled-new-array {v1, v14, v0}, [I

    move-result-object v0

    .line 61
    nop

    .line 60
    return-object v0
.end method

.method public final boostDarkColor([II)[I
    .locals 4
    .param p1, "rgb"    # [I
    .param p2, "minChannel"    # I

    const-string v0, "rgb"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget v1, p1, v1

    const/4 v2, 0x2

    aget v2, p1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 95
    .local v0, "maxC":I
    if-lt v0, p2, :cond_0

    return-object p1

    .line 96
    :cond_0
    const/16 v1, 0xff

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    filled-new-array {v2, v3, v1}, [I

    move-result-object v1

    return-object v1
.end method

.method public final normalizeToFullBrightness([I)[I
    .locals 12
    .param p1, "rgb"    # [I

    const-string v0, "rgb"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget v3, p1, v2

    const/4 v4, 0x2

    aget v5, p1, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 109
    .local v1, "maxC":I
    const/16 v3, 0xff

    if-gtz v1, :cond_0

    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    return-object v0

    .line 110
    :cond_0
    if-lt v1, v3, :cond_1

    return-object p1

    .line 111
    :cond_1
    const-wide v5, 0x406fe00000000000L    # 255.0

    int-to-double v7, v1

    div-double/2addr v5, v7

    const-wide v10, 0x3ff999999999999aL    # 1.6 max gain

    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    .line 113
    .local v5, "scale":D
    aget v7, p1, v0

    int-to-double v7, v7

    mul-double/2addr v7, v5

    double-to-int v7, v7

    invoke-static {v7, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 114
    aget v2, p1, v2

    int-to-double v8, v2

    mul-double/2addr v8, v5

    double-to-int v2, v8

    invoke-static {v2, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    .line 113
    nop

    .line 115
    aget v4, p1, v4

    int-to-double v8, v4

    mul-double/2addr v8, v5

    double-to-int v4, v8

    invoke-static {v4, v0, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    filled-new-array {v7, v2, v0}, [I

    move-result-object v0

    .line 113
    nop

    .line 112
    return-object v0
.end method

.method public final rgbToXy(III)[D
    .locals 25
    .param p1, "r255"    # I
    .param p2, "g255"    # I
    .param p3, "b255"    # I

    .line 14
    move/from16 v0, p1

    int-to-double v1, v0

    const-wide v3, 0x406fe00000000000L    # 255.0

    div-double/2addr v1, v3

    .line 15
    .local v1, "r":D
    move/from16 v5, p2

    int-to-double v6, v5

    div-double/2addr v6, v3

    .line 16
    .local v6, "g":D
    move/from16 v8, p3

    int-to-double v9, v8

    div-double/2addr v9, v3

    .line 18
    .local v9, "b":D
    const-wide v3, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpl-double v11, v1, v3

    const-wide v12, 0x4003333333333333L    # 2.4

    const-wide v14, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v16, 0x3fac28f5c28f5c29L    # 0.055

    const-wide v18, 0x4029d70a3d70a3d7L    # 12.92

    if-lez v11, :cond_0

    add-double v20, v1, v16

    div-double v3, v20, v14

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    goto :goto_0

    :cond_0
    div-double v3, v1, v18

    :goto_0
    move-wide v1, v3

    .line 19
    const-wide v3, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpl-double v11, v6, v3

    if-lez v11, :cond_1

    add-double v3, v6, v16

    div-double/2addr v3, v14

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    goto :goto_1

    :cond_1
    div-double v3, v6, v18

    .line 20
    .end local v6    # "g":D
    .local v3, "g":D
    :goto_1
    const-wide v6, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpl-double v6, v9, v6

    if-lez v6, :cond_2

    add-double v16, v9, v16

    div-double v6, v16, v14

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    goto :goto_2

    :cond_2
    div-double v6, v9, v18

    .line 22
    .end local v9    # "b":D
    .local v6, "b":D
    :goto_2
    const-wide v9, 0x3fe4cc319c5a3e3aL    # 0.649926

    mul-double/2addr v9, v1

    const-wide v11, 0x3fba7c06e19b90ebL    # 0.103455

    mul-double/2addr v11, v3

    add-double/2addr v9, v11

    const-wide v11, 0x3fc93ade225fa659L    # 0.197109

    mul-double/2addr v11, v6

    add-double/2addr v9, v11

    .line 23
    .local v9, "X":D
    const-wide v11, 0x3fcdfe6d58c8eef2L    # 0.234327

    mul-double/2addr v11, v1

    const-wide v13, 0x3fe7c74538ef34d7L    # 0.743075

    mul-double/2addr v13, v3

    add-double/2addr v11, v13

    const-wide v13, 0x3f9723ee1bd1ed9eL    # 0.022598

    mul-double/2addr v13, v6

    add-double/2addr v11, v13

    .line 24
    .local v11, "Y":D
    const-wide/16 v13, 0x0

    mul-double v15, v1, v13

    const-wide v17, 0x3fab2ce89656eefaL    # 0.053077

    mul-double v17, v17, v3

    add-double v15, v15, v17

    const-wide v17, 0x3ff0927c39368273L    # 1.035763

    mul-double v17, v17, v6

    add-double v15, v15, v17

    .line 26
    .local v15, "Z":D
    add-double v17, v9, v11

    add-double v17, v17, v15

    .line 27
    .local v17, "sum":D
    cmpg-double v13, v17, v13

    const/16 v19, 0x0

    if-nez v13, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    move/from16 v13, v19

    :goto_3
    const/4 v14, 0x2

    if-eqz v13, :cond_4

    new-array v13, v14, [D

    fill-array-data v13, :array_0

    return-object v13

    .line 29
    :cond_4
    div-double v21, v9, v17

    .line 30
    .local v21, "x":D
    div-double v23, v11, v17

    .line 31
    .local v23, "y":D
    new-array v13, v14, [D

    aput-wide v21, v13, v19

    const/4 v14, 0x1

    aput-wide v23, v13, v14

    return-object v13

    :array_0
    .array-data 8
        0x3fd40346dc5d6388L    # 0.3127
        0x3fd50e5604189375L    # 0.329
    .end array-data
.end method

.method public final sampleHorizontalZones(Landroid/graphics/Bitmap;I)[[I
    .locals 28
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "zoneCount"    # I

    move-object/from16 v0, p1

    const-string v1, "bitmap"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    const/4 v1, 0x1

    const/16 v2, 0xa

    move/from16 v3, p2

    invoke-static {v3, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 69
    .local v4, "n":I
    new-array v5, v4, [[I

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v4, :cond_0

    filled-new-array {v6, v6, v6}, [I

    move-result-object v8

    aput-object v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 70
    .local v5, "out":[[I
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    .local v6, "w":I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 71
    .local v7, "h":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v4, :cond_4

    .line 72
    mul-int v9, v8, v6

    div-int/2addr v9, v4

    .line 73
    .local v9, "left":I
    add-int/lit8 v10, v8, 0x1

    mul-int/2addr v10, v6

    div-int/2addr v10, v4

    invoke-static {v10, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v10

    .line 74
    .local v10, "right":I
    const-wide/16 v11, 0x0

    .local v11, "rs":J
    const-wide/16 v13, 0x0

    .local v13, "gs":J
    const-wide/16 v15, 0x0

    .local v15, "bs":J
    const-wide/16 v17, 0x0

    .line 75
    .local v17, "count":J
    div-int/lit8 v19, v7, 0xa

    .local v19, "y0":I
    div-int/lit8 v20, v7, 0xa

    sub-int v1, v7, v20

    .line 76
    .local v1, "y1":I
    sub-int v20, v10, v9

    div-int/lit8 v3, v20, 0xa

    const/4 v2, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .local v3, "stepX":I
    sub-int v21, v1, v19

    move/from16 v22, v4

    const/16 v20, 0xa

    .end local v4    # "n":I
    .local v22, "n":I
    div-int/lit8 v4, v21, 0xa

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 77
    .local v4, "stepY":I
    move/from16 v21, v19

    move/from16 v2, v21

    .line 78
    .local v2, "y":I
    :goto_2
    if-ge v2, v1, :cond_2

    .line 79
    move/from16 v23, v9

    move/from16 v27, v23

    move/from16 v23, v1

    move/from16 v1, v27

    .line 80
    .local v1, "x":I
    .local v23, "y1":I
    :goto_3
    if-ge v1, v10, :cond_1

    .line 81
    move/from16 v24, v6

    .end local v6    # "w":I
    .local v24, "w":I
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 82
    .local v6, "px":I
    shr-int/lit8 v0, v6, 0x10

    and-int/lit16 v0, v0, 0xff

    move/from16 v25, v9

    move/from16 v26, v10

    .end local v9    # "left":I
    .end local v10    # "right":I
    .local v25, "left":I
    .local v26, "right":I
    int-to-long v9, v0

    add-long/2addr v11, v9

    shr-int/lit8 v0, v6, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-long v9, v0

    add-long/2addr v13, v9

    and-int/lit16 v0, v6, 0xff

    int-to-long v9, v0

    add-long/2addr v15, v9

    const-wide/16 v9, 0x1

    add-long v17, v17, v9

    .line 83
    add-int/2addr v1, v3

    move-object/from16 v0, p1

    move/from16 v6, v24

    move/from16 v9, v25

    move/from16 v10, v26

    .end local v6    # "px":I
    goto :goto_3

    .line 85
    .end local v24    # "w":I
    .end local v25    # "left":I
    .end local v26    # "right":I
    .local v6, "w":I
    .restart local v9    # "left":I
    .restart local v10    # "right":I
    :cond_1
    move/from16 v24, v6

    move/from16 v25, v9

    move/from16 v26, v10

    .end local v6    # "w":I
    .end local v9    # "left":I
    .end local v10    # "right":I
    .restart local v24    # "w":I
    .restart local v25    # "left":I
    .restart local v26    # "right":I
    add-int/2addr v2, v4

    move-object/from16 v0, p1

    move/from16 v1, v23

    .end local v1    # "x":I
    goto :goto_2

    .line 87
    .end local v23    # "y1":I
    .end local v24    # "w":I
    .end local v25    # "left":I
    .end local v26    # "right":I
    .local v1, "y1":I
    .restart local v6    # "w":I
    .restart local v9    # "left":I
    .restart local v10    # "right":I
    :cond_2
    move/from16 v23, v1

    move/from16 v24, v6

    move/from16 v25, v9

    move/from16 v26, v10

    .end local v1    # "y1":I
    .end local v6    # "w":I
    .end local v9    # "left":I
    .end local v10    # "right":I
    .restart local v23    # "y1":I
    .restart local v24    # "w":I
    .restart local v25    # "left":I
    .restart local v26    # "right":I
    const-wide/16 v0, 0x0

    cmp-long v0, v17, v0

    if-lez v0, :cond_3

    div-long v0, v11, v17

    long-to-int v0, v0

    div-long v9, v13, v17

    long-to-int v1, v9

    div-long v9, v15, v17

    long-to-int v6, v9

    filled-new-array {v0, v1, v6}, [I

    move-result-object v0

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Lcom/tvhuesync/app/ColorUtils;->normalizeToFullBrightness([I)[I

    move-result-object v0

    aput-object v0, v5, v8

    goto :goto_4

    :cond_3
    move-object/from16 v1, p0

    .line 71
    .end local v2    # "y":I
    .end local v3    # "stepX":I
    .end local v4    # "stepY":I
    .end local v11    # "rs":J
    .end local v13    # "gs":J
    .end local v15    # "bs":J
    .end local v17    # "count":J
    .end local v19    # "y0":I
    .end local v23    # "y1":I
    .end local v25    # "left":I
    .end local v26    # "right":I
    :goto_4
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p1

    move/from16 v3, p2

    move/from16 v2, v20

    move/from16 v4, v22

    move/from16 v6, v24

    const/4 v1, 0x1

    goto/16 :goto_1

    .line 89
    .end local v8    # "i":I
    .end local v22    # "n":I
    .end local v24    # "w":I
    .local v4, "n":I
    .restart local v6    # "w":I
    :cond_4
    return-object v5
.end method
