.class public Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;
.super Ljava/lang/Object;


# static fields
.field public static final NIST_P256:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

.field public static final NIST_P384:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

.field public static final NIST_P521:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "P-256"

    invoke-static {v0}, Lorg/bouncycastle/asn1/nist/NISTNamedCurves;->getByName(Ljava/lang/String;)Lorg/bouncycastle/asn1/x9/X9ECParameters;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->fromX9ECParameters(Lorg/bouncycastle/asn1/x9/X9ECParameters;)Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->NIST_P256:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    const-string v0, "P-384"

    invoke-static {v0}, Lorg/bouncycastle/asn1/nist/NISTNamedCurves;->getByName(Ljava/lang/String;)Lorg/bouncycastle/asn1/x9/X9ECParameters;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->fromX9ECParameters(Lorg/bouncycastle/asn1/x9/X9ECParameters;)Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->NIST_P384:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    const-string v0, "P-521"

    invoke-static {v0}, Lorg/bouncycastle/asn1/nist/NISTNamedCurves;->getByName(Ljava/lang/String;)Lorg/bouncycastle/asn1/x9/X9ECParameters;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->fromX9ECParameters(Lorg/bouncycastle/asn1/x9/X9ECParameters;)Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurves;->NIST_P521:Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fromX9ECParameters(Lorg/bouncycastle/asn1/x9/X9ECParameters;)Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;
    .locals 2

    new-instance v0, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v1

    check-cast v1, Lorg/bouncycastle/math/ec/ECCurve$Fp;

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/x9/X9ECParameters;->getG()Lorg/bouncycastle/math/ec/ECPoint;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/bouncycastle/crypto/agreement/ecjpake/ECJPAKECurve;-><init>(Lorg/bouncycastle/math/ec/ECCurve$Fp;Lorg/bouncycastle/math/ec/ECPoint;)V

    return-object v0
.end method
