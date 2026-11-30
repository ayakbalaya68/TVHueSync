.class public final Lcom/tvhuesync/app/ScreenCaptureService;
.super Landroid/app/Service;
.source "ScreenCaptureService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tvhuesync/app/ScreenCaptureService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScreenCaptureService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ScreenCaptureService.kt\ncom/tvhuesync/app/ScreenCaptureService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,603:1\n1963#2,14:604\n1#3:618\n*S KotlinDebug\n*F\n+ 1 ScreenCaptureService.kt\ncom/tvhuesync/app/ScreenCaptureService\n*L\n251#1:604,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a1\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r*\u0001\u000b\u0018\u0000 O2\u00020\u0001:\u0001OB\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u00103\u001a\u000204H\u0082@\u00a2\u0006\u0002\u00105J\u001a\u00106\u001a\u0002042\u0006\u00107\u001a\u00020 2\u0008\u0008\u0002\u00108\u001a\u00020\u0004H\u0002J\u001a\u00109\u001a\u0002042\u0006\u0010:\u001a\u00020\u00042\u0008\u0008\u0002\u00108\u001a\u00020\u0004H\u0002J\u0008\u0010;\u001a\u00020<H\u0002J\u0008\u0010=\u001a\u000204H\u0002J\u0008\u0010>\u001a\u000204H\u0002J\u0010\u0010?\u001a\u00020\t2\u0006\u00107\u001a\u00020 H\u0002J\u0014\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0010B\u001a\u0004\u0018\u00010CH\u0016J\u0008\u0010D\u001a\u000204H\u0016J\"\u0010E\u001a\u00020\t2\u0008\u0010B\u001a\u0004\u0018\u00010C2\u0006\u0010F\u001a\u00020\t2\u0006\u0010G\u001a\u00020\tH\u0016J\u000e\u0010H\u001a\u000204H\u0082@\u00a2\u0006\u0002\u00105J\u0008\u0010I\u001a\u000204H\u0002J\u0010\u0010J\u001a\u0002042\u0006\u0010K\u001a\u00020\u0004H\u0002J\u0008\u0010L\u001a\u000204H\u0002J\u0008\u0010M\u001a\u000204H\u0002J\u0008\u0010N\u001a\u000204H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u001e\u001a\n\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010!R\u0014\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\u00040#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006P"
    }
    d2 = {
        "Lcom/tvhuesync/app/ScreenCaptureService;",
        "Landroid/app/Service;",
        "()V",
        "bridgeIp",
        "",
        "captureJob",
        "Lkotlinx/coroutines/Job;",
        "clientKey",
        "consecutiveBlackFrames",
        "",
        "displayListener",
        "com/tvhuesync/app/ScreenCaptureService$displayListener$1",
        "Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;",
        "displayManager",
        "Landroid/hardware/display/DisplayManager;",
        "entertainment",
        "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;",
        "fpsWindowStart",
        "",
        "frameCount",
        "frameLogCounter",
        "imageReader",
        "Landroid/media/ImageReader;",
        "lastNullImageLogMs",
        "lastPeriodicCheckMs",
        "lastRecreateAtMs",
        "lastUsedHeight",
        "lastUsedRefreshRate",
        "",
        "lastUsedWidth",
        "latestZones",
        "",
        "",
        "[[I",
        "lightIds",
        "",
        "mainHandler",
        "Landroid/os/Handler;",
        "mediaProjection",
        "Landroid/media/projection/MediaProjection;",
        "serviceScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "smoothedRgb",
        "",
        "stream",
        "Lcom/tvhuesync/app/HueEntertainmentClient;",
        "streamJob",
        "testRedUntilMs",
        "username",
        "virtualDisplay",
        "Landroid/hardware/display/VirtualDisplay;",
        "beginStreamingAndCapture",
        "",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "broadcastCaptureStatus",
        "rgb",
        "state",
        "broadcastDiagnostic",
        "message",
        "buildNotification",
        "Landroid/app/Notification;",
        "checkForDisplayModeDriftPeriodically",
        "createVirtualDisplayInternal",
        "max3",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onDestroy",
        "onStartCommand",
        "flags",
        "startId",
        "processLatestFrame",
        "recreateVirtualDisplay",
        "scheduleRecreateCapture",
        "reason",
        "startCapture",
        "startStreamLoop",
        "stopCaptureResources",
        "Companion",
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
.field public static final ACTION_CAPTURE_STATUS:Ljava/lang/String; = "com.tvhuesync.app.CAPTURE_STATUS"

.field public static final ACTION_PAUSE_CAPTURE:Ljava/lang/String; = "com.tvhuesync.app.PAUSE_CAPTURE"

.field public static final ACTION_RESUME_CAPTURE:Ljava/lang/String; = "com.tvhuesync.app.RESUME_CAPTURE"

.field public static final ACTION_TEST_RED:Ljava/lang/String; = "com.tvhuesync.app.TEST_RED"

.field private static final CAPTURE_INTERVAL_MS:J = 0x32L

.field private static final CHANNEL_ID:Ljava/lang/String; = "tvhuesync_channel"

.field public static final Companion:Lcom/tvhuesync/app/ScreenCaptureService$Companion;

.field public static final EXTRA_B:Ljava/lang/String; = "capture_b"

.field public static final EXTRA_BRIDGE_IP:Ljava/lang/String; = "extra_bridge_ip"

.field public static final EXTRA_CAPTURE_OK:Ljava/lang/String; = "capture_ok"

.field public static final EXTRA_CLIENT_KEY:Ljava/lang/String; = "extra_client_key"

.field public static final EXTRA_G:Ljava/lang/String; = "capture_g"

.field public static final EXTRA_LIGHT_IDS:Ljava/lang/String; = "extra_light_ids"

.field public static final EXTRA_MESSAGE:Ljava/lang/String; = "diagnostic_message"

.field public static final EXTRA_R:Ljava/lang/String; = "capture_r"

.field public static final EXTRA_RESULT_CODE:Ljava/lang/String; = "extra_result_code"

.field public static final EXTRA_RESULT_DATA:Ljava/lang/String; = "extra_result_data"

.field public static final EXTRA_USERNAME:Ljava/lang/String; = "extra_username"

.field private static final NOTIF_ID:I = 0x3e9

.field private static final PERIODIC_MODE_CHECK_MS:J = 0x7d0L

.field private static final RECREATE_COOLDOWN_MS:J = 0x7d0L

.field private static final RECREATE_DELAY_MS:J = 0x12cL

.field private static final SAMPLE_HEIGHT:I = 0x21c

.field private static final SAMPLE_WIDTH:I = 0x3c0

.field private static final SUSTAINED_BLACK_FRAMES_BEFORE_HINT:I = 0x28

.field private static volatile hasActiveProjection:Z


# instance fields
.field private bridgeIp:Ljava/lang/String;

.field private captureJob:Lkotlinx/coroutines/Job;

.field private clientKey:Ljava/lang/String;

.field private consecutiveBlackFrames:I

.field private final displayListener:Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

.field private displayManager:Landroid/hardware/display/DisplayManager;

.field private entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

.field private fpsWindowStart:J

.field private frameCount:I

.field private frameLogCounter:I

.field private imageReader:Landroid/media/ImageReader;

.field private lastNullImageLogMs:J

.field private lastPeriodicCheckMs:J

.field private lastRecreateAtMs:J

.field private lastUsedHeight:I

.field private lastUsedRefreshRate:F

.field private lastUsedWidth:I

.field private volatile latestZones:[[I

.field private lightIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mainHandler:Landroid/os/Handler;

.field private mediaProjection:Landroid/media/projection/MediaProjection;

.field private final serviceScope:Lkotlinx/coroutines/CoroutineScope;

.field private smoothedRgb:[D

.field private stream:Lcom/tvhuesync/app/HueEntertainmentClient;

.field private streamJob:Lkotlinx/coroutines/Job;

.field private volatile testRedUntilMs:J

.field private username:Ljava/lang/String;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;


# direct methods
.method public static synthetic $r8$lambda$9pJTNXjpBepPIFVudsVR5rfQ8Jc(Lcom/tvhuesync/app/ScreenCaptureService;)V
    .locals 0

    invoke-static {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->scheduleRecreateCapture$lambda$2(Lcom/tvhuesync/app/ScreenCaptureService;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tvhuesync/app/ScreenCaptureService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tvhuesync/app/ScreenCaptureService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tvhuesync/app/ScreenCaptureService;->Companion:Lcom/tvhuesync/app/ScreenCaptureService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 58
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 124
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v2, v1}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    .line 127
    const-string v0, ""

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    .line 129
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lightIds:Ljava/util/List;

    .line 130
    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->clientKey:Ljava/lang/String;

    .line 150
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mainHandler:Landroid/os/Handler;

    .line 152
    new-instance v0, Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

    invoke-direct {v0, p0}, Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;)V

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayListener:Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

    .line 58
    return-void
.end method

.method public static final synthetic access$beginStreamingAndCapture(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 58
    invoke-direct {p0, p1}, Lcom/tvhuesync/app/ScreenCaptureService;->beginStreamingAndCapture(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$broadcastDiagnostic(Lcom/tvhuesync/app/ScreenCaptureService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "state"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$checkForDisplayModeDriftPeriodically(Lcom/tvhuesync/app/ScreenCaptureService;)V
    .locals 0
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->checkForDisplayModeDriftPeriodically()V

    return-void
.end method

.method public static final synthetic access$getBridgeIp$p(Lcom/tvhuesync/app/ScreenCaptureService;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getEntertainment$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    return-object v0
.end method

.method public static final synthetic access$getHasActiveProjection$cp()Z
    .locals 1

    .line 58
    sget-boolean v0, Lcom/tvhuesync/app/ScreenCaptureService;->hasActiveProjection:Z

    return v0
.end method

.method public static final synthetic access$getLatestZones$p(Lcom/tvhuesync/app/ScreenCaptureService;)[[I
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->latestZones:[[I

    return-object v0
.end method

.method public static final synthetic access$getStream$p(Lcom/tvhuesync/app/ScreenCaptureService;)Lcom/tvhuesync/app/HueEntertainmentClient;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    return-object v0
.end method

.method public static final synthetic access$getTestRedUntilMs$p(Lcom/tvhuesync/app/ScreenCaptureService;)J
    .locals 2
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-wide v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->testRedUntilMs:J

    return-wide v0
.end method

.method public static final synthetic access$getUsername$p(Lcom/tvhuesync/app/ScreenCaptureService;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$processLatestFrame(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 58
    invoke-direct {p0, p1}, Lcom/tvhuesync/app/ScreenCaptureService;->processLatestFrame(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$scheduleRecreateCapture(Lcom/tvhuesync/app/ScreenCaptureService;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;
    .param p1, "reason"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0, p1}, Lcom/tvhuesync/app/ScreenCaptureService;->scheduleRecreateCapture(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$setHasActiveProjection$cp(Z)V
    .locals 0
    .param p0, "<set-?>"    # Z

    .line 58
    sput-boolean p0, Lcom/tvhuesync/app/ScreenCaptureService;->hasActiveProjection:Z

    return-void
.end method

.method public static final synthetic access$stopCaptureResources(Lcom/tvhuesync/app/ScreenCaptureService;)V
    .locals 0
    .param p0, "$this"    # Lcom/tvhuesync/app/ScreenCaptureService;

    .line 58
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopCaptureResources()V

    return-void
.end method

.method private final beginStreamingAndCapture(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;

    iget v2, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v9, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->result:Ljava/lang/Object;

    .local v9, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 248
    iget v3, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    const-string v10, "HUE_ERROR"

    const-string v11, "getString(...)"

    packed-switch v3, :pswitch_data_0

    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v9    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v9    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v0, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .local v0, "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    iget-object v3, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/tvhuesync/app/ScreenCaptureService;

    .local v3, "this":Lcom/tvhuesync/app/ScreenCaptureService;
    invoke-static {v9}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v3

    move-object v3, v9

    goto/16 :goto_3

    .end local v0    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .end local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService;
    :pswitch_1
    iget-object v3, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/tvhuesync/app/ScreenCaptureService;

    .restart local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService;
    invoke-static {v9}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v3

    move-object v4, v9

    goto :goto_1

    .end local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService;
    :pswitch_2
    invoke-static {v9}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    .line 249
    .restart local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService;
    sget v4, Lcom/tvhuesync/app/R$string;->diag_searching_entertainment_areas:I

    invoke-virtual {v3, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "STARTING"

    invoke-direct {v3, v4, v5}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    sget-object v4, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    iget-object v5, v3, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    iget-object v6, v3, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    iput-object v3, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    invoke-virtual {v4, v5, v6, v1}, Lcom/tvhuesync/app/HueApiClient;->getEntertainmentAreas(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_1

    .line 248
    return-object v0

    .line 250
    :cond_1
    move-object v12, v3

    .line 248
    .end local v3    # "this":Lcom/tvhuesync/app/ScreenCaptureService;
    .local v12, "this":Lcom/tvhuesync/app/ScreenCaptureService;
    :goto_1
    move-object v3, v4

    check-cast v3, Ljava/util/List;

    .line 251
    .local v3, "areas":Ljava/util/List;
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .end local v3    # "areas":Ljava/util/List;
    .local v4, "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 604
    .local v3, "$i$f$maxByOrNull":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 605
    .local v4, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x0

    goto :goto_2

    .line 606
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 607
    .local v5, "maxElem$iv":Ljava/lang/Object;
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_2

    .line 608
    :cond_3
    move-object v6, v5

    check-cast v6, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .local v6, "it":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    const/4 v7, 0x0

    .line 251
    .local v7, "$i$a$-maxByOrNull-ScreenCaptureService$beginStreamingAndCapture$2":I
    invoke-virtual {v6}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v8

    array-length v6, v8

    .line 608
    .end local v6    # "it":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .end local v7    # "$i$a$-maxByOrNull-ScreenCaptureService$beginStreamingAndCapture$2":I
    nop

    .line 610
    .local v6, "maxValue$iv":I
    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 611
    .local v7, "e$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .local v8, "it":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    const/4 v13, 0x0

    .line 251
    .local v13, "$i$a$-maxByOrNull-ScreenCaptureService$beginStreamingAndCapture$2":I
    invoke-virtual {v8}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v14

    array-length v8, v14

    .line 611
    .end local v8    # "it":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .end local v13    # "$i$a$-maxByOrNull-ScreenCaptureService$beginStreamingAndCapture$2":I
    nop

    .line 612
    .local v8, "v$iv":I
    if-ge v6, v8, :cond_5

    .line 613
    .end local v5    # "maxElem$iv":Ljava/lang/Object;
    .end local v6    # "maxValue$iv":I
    move-object v5, v7

    .line 614
    .restart local v5    # "maxElem$iv":Ljava/lang/Object;
    move v6, v8

    .line 616
    .end local v7    # "e$iv":Ljava/lang/Object;
    .end local v8    # "v$iv":I
    .restart local v6    # "maxValue$iv":I
    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_4

    .line 617
    nop

    .end local v3    # "$i$f$maxByOrNull":I
    .end local v4    # "iterator$iv":Ljava/util/Iterator;
    .end local v5    # "maxElem$iv":Ljava/lang/Object;
    .end local v6    # "maxValue$iv":I
    :goto_2
    check-cast v5, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .line 251
    iput-object v5, v12, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .line 252
    iget-object v3, v12, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    if-nez v3, :cond_6

    .line 253
    sget v0, Lcom/tvhuesync/app/R$string;->diag_no_entertainment_area:I

    invoke-virtual {v12, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v12, v0, v10}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 255
    :cond_6
    iget-object v3, v12, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v3

    .line 256
    .local v13, "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    sget v3, Lcom/tvhuesync/app/R$string;->diag_area_starting:I

    invoke-virtual {v13}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v5

    array-length v5, v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v12, v3, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "AREA_OK"

    invoke-direct {v12, v3, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    sget-object v3, Lcom/tvhuesync/app/HueApiClient;->INSTANCE:Lcom/tvhuesync/app/HueApiClient;

    iget-object v4, v12, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    iget-object v5, v12, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    invoke-virtual {v13}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getId()Ljava/lang/String;

    move-result-object v6

    iput-object v12, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$0:Ljava/lang/Object;

    iput-object v13, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->L$1:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v1, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    const/4 v7, 0x1

    move-object v8, v1

    invoke-virtual/range {v3 .. v8}, Lcom/tvhuesync/app/HueApiClient;->startEntertainment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_7

    .line 248
    return-object v0

    .line 257
    :cond_7
    move-object v0, v13

    .end local v13    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .restart local v0    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    :goto_3
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 258
    nop

    .line 259
    :try_start_0
    new-instance v3, Lcom/tvhuesync/app/HueEntertainmentClient;

    iget-object v14, v12, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    iget-object v15, v12, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    iget-object v4, v12, Lcom/tvhuesync/app/ScreenCaptureService;->clientKey:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getId()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v0}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v18

    move-object v13, v3

    move-object/from16 v16, v4

    invoke-direct/range {v13 .. v18}, Lcom/tvhuesync/app/HueEntertainmentClient;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)V

    move-object v4, v3

    .line 618
    .local v4, "it":Lcom/tvhuesync/app/HueEntertainmentClient;
    const/4 v5, 0x0

    .line 259
    .local v5, "$i$a$-also-ScreenCaptureService$beginStreamingAndCapture$3":I
    invoke-virtual {v4}, Lcom/tvhuesync/app/HueEntertainmentClient;->connectAndStart()V

    .end local v4    # "it":Lcom/tvhuesync/app/HueEntertainmentClient;
    .end local v5    # "$i$a$-also-ScreenCaptureService$beginStreamingAndCapture$3":I
    iput-object v3, v12, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    .line 260
    sget v3, Lcom/tvhuesync/app/R$string;->diag_dtls_connected:I

    invoke-virtual {v0}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v5

    array-length v5, v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .end local v0    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    invoke-virtual {v12, v3, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "DTLS_OK"

    invoke-direct {v12, v0, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    invoke-direct {v12}, Lcom/tvhuesync/app/ScreenCaptureService;->startStreamLoop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 262
    :catch_0
    move-exception v0

    .line 263
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "DTLS baglanti hatasi"

    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    const-string v5, "TvHueSync"

    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 264
    sget v3, Lcom/tvhuesync/app/R$string;->diag_dtls_error:I

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    .end local v0    # "e":Ljava/lang/Exception;
    :cond_8
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v12, v3, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v12, v0, v10}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 267
    :cond_9
    sget v0, Lcom/tvhuesync/app/R$string;->diag_entertainment_start_rejected:I

    invoke-virtual {v12, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v12, v0, v10}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    :goto_4
    iget-object v0, v12, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    if-nez v0, :cond_a

    .line 271
    sget v0, Lcom/tvhuesync/app/R$string;->diag_stream_not_connected_capture_only:I

    invoke-virtual {v12, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "CAPTURE_ONLY"

    invoke-direct {v12, v0, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    :cond_a
    invoke-direct {v12}, Lcom/tvhuesync/app/ScreenCaptureService;->startCapture()V

    .line 274
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final broadcastCaptureStatus([ILjava/lang/String;)V
    .locals 5
    .param p1, "rgb"    # [I
    .param p2, "state"    # Ljava/lang/String;

    .line 521
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.tvhuesync.app.CAPTURE_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .local v1, "$this$broadcastCaptureStatus_u24lambda_u245":Landroid/content/Intent;
    const/4 v2, 0x0

    .line 522
    .local v2, "$i$a$-apply-ScreenCaptureService$broadcastCaptureStatus$1":I
    const-string v3, "CAPTURE_OK"

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "capture_ok"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 523
    const-string v3, "capture_state"

    invoke-virtual {v1, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 524
    const/4 v3, 0x0

    aget v3, p1, v3

    const-string v4, "capture_r"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 525
    const/4 v3, 0x1

    aget v3, p1, v3

    const-string v4, "capture_g"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 526
    const/4 v3, 0x2

    aget v3, p1, v3

    const-string v4, "capture_b"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 527
    nop

    .line 521
    .end local v1    # "$this$broadcastCaptureStatus_u24lambda_u245":Landroid/content/Intent;
    .end local v2    # "$i$a$-apply-ScreenCaptureService$broadcastCaptureStatus$1":I
    invoke-virtual {p0, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->sendBroadcast(Landroid/content/Intent;)V

    .line 528
    return-void
.end method

.method static synthetic broadcastCaptureStatus$default(Lcom/tvhuesync/app/ScreenCaptureService;[ILjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 520
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const-string p2, "CAPTURE_OK"

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastCaptureStatus([ILjava/lang/String;)V

    return-void
.end method

.method private final broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "state"    # Ljava/lang/String;

    const-string v0, "TvHueSync"

    invoke-static {p2, p1}, Lcom/tvhuesync/app/FrameLock;->diag(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.tvhuesync.app.CAPTURE_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .local v1, "$this$broadcastDiagnostic_u24lambda_u246":Landroid/content/Intent;
    const/4 v2, 0x0

    .line 532
    .local v2, "$i$a$-apply-ScreenCaptureService$broadcastDiagnostic$1":I
    const-string v3, "capture_state"

    invoke-virtual {v1, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 533
    const-string v3, "diagnostic_message"

    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 534
    const-string v3, "capture_r"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 535
    const-string v3, "capture_g"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 536
    const-string v3, "capture_b"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 537
    nop

    .line 531
    .end local v1    # "$this$broadcastDiagnostic_u24lambda_u246":Landroid/content/Intent;
    .end local v2    # "$i$a$-apply-ScreenCaptureService$broadcastDiagnostic$1":I
    invoke-virtual {p0, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->sendBroadcast(Landroid/content/Intent;)V

    .line 538
    return-void
.end method

.method static synthetic broadcastDiagnostic$default(Lcom/tvhuesync/app/ScreenCaptureService;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 530
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const-string p2, "DIAGNOSTIC"

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final buildNotification()Landroid/app/Notification;
    .locals 5

    .line 565
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const-string v2, "tvhuesync_channel"

    if-lt v0, v1, :cond_0

    .line 566
    new-instance v0, Landroid/app/NotificationChannel;

    .line 567
    sget v1, Lcom/tvhuesync/app/R$string;->notif_channel_name:I

    invoke-virtual {p0, v1}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 566
    const/4 v3, 0x2

    invoke-direct {v0, v2, v1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 569
    .local v0, "channel":Landroid/app/NotificationChannel;
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/tvhuesync/app/ScreenCaptureService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 570
    .local v1, "nm":Landroid/app/NotificationManager;
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 573
    .end local v0    # "channel":Landroid/app/NotificationChannel;
    .end local v1    # "nm":Landroid/app/NotificationManager;
    :cond_0
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v3, Lcom/tvhuesync/app/MainActivity;

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 575
    .local v0, "stopIntent":Landroid/content/Intent;
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 576
    nop

    .line 574
    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    invoke-static {v1, v3, v0, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 579
    .local v1, "pendingIntent":Landroid/app/PendingIntent;
    new-instance v3, Landroid/app/Notification$Builder;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 580
    sget v2, Lcom/tvhuesync/app/R$string;->notif_title:I

    invoke-virtual {p0, v2}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 581
    sget v3, Lcom/tvhuesync/app/R$string;->notif_text:I

    invoke-virtual {p0, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 582
    const v3, 0x1080057

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 583
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 584
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 585
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    const-string v3, "build(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 579
    return-object v2
.end method

.method private final checkForDisplayModeDriftPeriodically()V
    .locals 17

    .line 332
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 333
    .local v1, "now":J
    iget-wide v3, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastPeriodicCheckMs:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 334
    :cond_0
    iput-wide v1, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastPeriodicCheckMs:J

    .line 336
    const-string v3, "window"

    invoke-virtual {v0, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/WindowManager;

    .line 337
    .local v3, "wm":Landroid/view/WindowManager;
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    .line 339
    .local v4, "metrics":Landroid/util/DisplayMetrics;
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 341
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Display;->getRefreshRate()F

    move-result v5

    .line 343
    .local v5, "refreshRate":F
    iget v6, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v7, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedWidth:I

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v6, v7, :cond_1

    move v6, v8

    goto :goto_0

    :cond_1
    move v6, v9

    .line 344
    .local v6, "widthChanged":Z
    :goto_0
    iget v7, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedHeight:I

    if-eq v7, v10, :cond_2

    move v7, v8

    goto :goto_1

    :cond_2
    move v7, v9

    .line 345
    .local v7, "heightChanged":Z
    :goto_1
    iget v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedRefreshRate:F

    sub-float v10, v5, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v11, 0x3f000000    # 0.5f

    cmpl-float v10, v10, v11

    if-lez v10, :cond_3

    goto :goto_2

    :cond_3
    move v8, v9

    .line 347
    .local v8, "refreshChanged":Z
    :goto_2
    if-nez v6, :cond_4

    if-nez v7, :cond_4

    if-eqz v8, :cond_5

    .line 348
    :cond_4
    nop

    .line 349
    sget v9, Lcom/tvhuesync/app/R$string;->reason_periodic_mode_check:I

    .line 350
    iget v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedWidth:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedHeight:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedRefreshRate:F

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    .line 351
    iget v10, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 350
    nop

    .line 351
    iget v10, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 350
    nop

    .line 351
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    filled-new-array/range {v11 .. v16}, [Ljava/lang/Object;

    move-result-object v10

    .line 350
    nop

    .line 348
    invoke-virtual {v0, v9, v10}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "getString(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v9}, Lcom/tvhuesync/app/ScreenCaptureService;->scheduleRecreateCapture(Ljava/lang/String;)V

    .line 354
    :cond_5
    return-void
.end method

.method private final createVirtualDisplayInternal()V
    .locals 13

    .line 282
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    .line 283
    .local v0, "wm":Landroid/view/WindowManager;
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 285
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 287
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    .line 289
    .local v2, "refreshRate":F
    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedWidth:I

    .line 290
    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedHeight:I

    .line 291
    iput v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedRefreshRate:F

    .line 293
    const/4 v3, 0x1

    const/4 v4, 0x4

    const/16 v5, 0x3c0

    const/16 v6, 0x21c

    invoke-static {v5, v6, v3, v4}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v3

    iput-object v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    .line 298
    iget-object v4, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mediaProjection:Landroid/media/projection/MediaProjection;

    const/4 v3, 0x0

    if-eqz v4, :cond_1

    .line 299
    nop

    .line 300
    iget v8, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 301
    nop

    .line 303
    iget-object v5, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    :cond_0
    move-object v10, v3

    iget-object v12, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mainHandler:Landroid/os/Handler;

    .line 298
    const-string v5, "TvHueSyncCapture"

    const/16 v6, 0x3c0

    const/16 v7, 0x21c

    const/16 v9, 0x11

    const/4 v11, 0x0

    invoke-virtual/range {v4 .. v12}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v3

    :cond_1
    iput-object v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 305
    return-void
.end method

.method private final max3([I)I
    .locals 3
    .param p1, "rgb"    # [I

    .line 562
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

    return v0
.end method

.method private final processLatestFrame(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 389
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    const-string v2, "TvHueSync"

    if-nez v0, :cond_0

    move-object v0, v1

    check-cast v0, Lcom/tvhuesync/app/ScreenCaptureService;

    .local v0, "$this$processLatestFrame_u24lambda_u243":Lcom/tvhuesync/app/ScreenCaptureService;
    const/4 v3, 0x0

    .line 390
    .local v3, "$i$a$-run-ScreenCaptureService$processLatestFrame$reader$1":I
    const-string v4, "FRAME: imageReader NULL (capture henuz kurulmamis / release edilmis)"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .end local v0    # "$this$processLatestFrame_u24lambda_u243":Lcom/tvhuesync/app/ScreenCaptureService;
    .end local v3    # "$i$a$-run-ScreenCaptureService$processLatestFrame$reader$1":I
    :cond_0
    move-object v3, v0

    .line 393
    .local v3, "reader":Landroid/media/ImageReader;
    invoke-virtual {v3}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v4

    .line 394
    .local v4, "image":Landroid/media/Image;
    if-nez v4, :cond_2

    .line 398
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 399
    .local v5, "now":J
    iget-wide v7, v1, Lcom/tvhuesync/app/ScreenCaptureService;->lastNullImageLogMs:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0x1f4

    cmp-long v0, v7, v9

    if-lez v0, :cond_1

    .line 400
    iput-wide v5, v1, Lcom/tvhuesync/app/ScreenCaptureService;->lastNullImageLogMs:J

    .line 401
    const-string v0, "FRAME: acquireLatestImage=NULL -> YENI KARE GELMEDI (isik donuk kalacak)"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 406
    .end local v5    # "now":J
    :cond_2
    const/4 v5, 0x0

    .line 407
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    nop

    .line 408
    :try_start_0
    invoke-virtual {v4}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v6, 0x0

    aget-object v0, v0, v6

    .line 409
    .local v0, "plane":Landroid/media/Image$Plane;
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 410
    .local v7, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v8

    .line 411
    .local v8, "pixelStride":I
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    .line 412
    .local v9, "rowStride":I
    invoke-virtual {v4}, Landroid/media/Image;->getWidth()I

    move-result v10

    mul-int/2addr v10, v8

    sub-int v10, v9, v10

    invoke-static {v10, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    .line 413
    .local v10, "rowPadding":I
    invoke-virtual {v4}, Landroid/media/Image;->getWidth()I

    move-result v11

    div-int v12, v10, v8

    add-int/2addr v11, v12

    .line 416
    .local v11, "paddedWidth":I
    invoke-virtual {v4}, Landroid/media/Image;->getHeight()I

    move-result v12

    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 415
    invoke-static {v11, v12, v13}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12

    const-string v13, "createBitmap(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 418
    .local v12, "padded":Landroid/graphics/Bitmap;
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 419
    move-object v13, v7

    check-cast v13, Ljava/nio/Buffer;

    invoke-virtual {v12, v13}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 420
    invoke-virtual {v4}, Landroid/media/Image;->getWidth()I

    move-result v13

    if-ne v11, v13, :cond_3

    move-object v13, v12

    goto :goto_0

    .line 421
    :cond_3
    invoke-virtual {v4}, Landroid/media/Image;->getWidth()I

    move-result v13

    invoke-virtual {v4}, Landroid/media/Image;->getHeight()I

    move-result v14

    invoke-static {v12, v6, v6, v13, v14}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v13

    move-object v14, v13

    .local v14, "it":Landroid/graphics/Bitmap;
    const/4 v15, 0x0

    .line 422
    .local v15, "$i$a$-also-ScreenCaptureService$processLatestFrame$2":I
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 423
    nop

    .line 421
    .end local v14    # "it":Landroid/graphics/Bitmap;
    .end local v15    # "$i$a$-also-ScreenCaptureService$processLatestFrame$2":I
    nop

    .line 420
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    move-object v0, v13

    .line 426
    .end local v5    # "bitmap":Landroid/graphics/Bitmap;
    .end local v7    # "buffer":Ljava/nio/ByteBuffer;
    .end local v8    # "pixelStride":I
    .end local v9    # "rowStride":I
    .end local v10    # "rowPadding":I
    .end local v11    # "paddedWidth":I
    .end local v12    # "padded":Landroid/graphics/Bitmap;
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v4}, Landroid/media/Image;->close()V

    .line 427
    nop

    .line 429
    sget-object v5, Lcom/tvhuesync/app/ColorUtils;->INSTANCE:Lcom/tvhuesync/app/ColorUtils;

    invoke-virtual {v5, v0}, Lcom/tvhuesync/app/ColorUtils;->averageColor(Landroid/graphics/Bitmap;)[I

    move-result-object v5

    .line 430
    .local v5, "rawRgb":[I
    aget v7, v5, v6

    const/4 v8, 0x1

    aget v9, v5, v8

    const/4 v10, 0x2

    aget v11, v5, v10

    invoke-static {v9, v11}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 434
    .local v7, "maxChannel":I
    const/16 v9, 0x8

    const-string v11, "getString(...)"

    if-ge v7, v9, :cond_7

    .line 435
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    add-int/2addr v9, v8

    iput v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    .line 442
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    const/4 v10, 0x5

    if-ne v9, v10, :cond_4

    .line 443
    sget v9, Lcom/tvhuesync/app/R$string;->reason_black_frames:I

    invoke-virtual {v1, v9}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v9}, Lcom/tvhuesync/app/ScreenCaptureService;->scheduleRecreateCapture(Ljava/lang/String;)V

    .line 445
    :cond_4
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    const/16 v10, 0x28

    if-lt v9, v10, :cond_5

    .line 446
    const-string v9, "CAPTURE_BLACK_OR_PROTECTED"

    goto :goto_1

    .line 448
    :cond_5
    const-string v9, "CAPTURE_BLACK_TRANSIENT"

    .line 445
    :goto_1
    nop

    .line 450
    .local v9, "state":Ljava/lang/String;
    iget v10, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    rem-int/lit8 v10, v10, 0x14

    if-ne v10, v8, :cond_6

    .line 451
    iget v8, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "FRAME: SIYAH maxCh="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " ardisik="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " state="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    :cond_6
    filled-new-array {v6, v6, v6}, [I

    move-result-object v2

    invoke-direct {v1, v2, v9}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastCaptureStatus([ILjava/lang/String;)V

    .line 454
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 455
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 457
    .end local v9    # "state":Ljava/lang/String;
    :cond_7
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    if-lez v9, :cond_8

    .line 458
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "FRAME: SIYAHTAN DONDU, "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " siyah kareden sonra gercek goruntu geldi"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    :cond_8
    iput v6, v1, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    .line 461
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameLogCounter:I

    add-int/2addr v9, v8

    iput v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameLogCounter:I

    .line 462
    iget v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameLogCounter:I

    rem-int/lit8 v9, v9, 0x14

    if-ne v9, v8, :cond_9

    .line 463
    aget v9, v5, v6

    aget v12, v5, v8

    aget v10, v5, v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "FRAME: OK rgb=("

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, ","

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") maxCh="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    :cond_9
    sget-object v2, Lcom/tvhuesync/app/ColorUtils;->INSTANCE:Lcom/tvhuesync/app/ColorUtils;

    invoke-virtual {v2, v5}, Lcom/tvhuesync/app/ColorUtils;->normalizeToFullBrightness([I)[I

    move-result-object v2

    .line 469
    .local v2, "rgb":[I
    const-string v9, "CAPTURE_OK"

    invoke-direct {v1, v2, v9}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastCaptureStatus([ILjava/lang/String;)V

    .line 471
    iget-object v9, v1, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .line 472
    .local v9, "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    if-eqz v9, :cond_a

    iget-object v10, v1, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    if-eqz v10, :cond_a

    .line 473
    sget-object v10, Lcom/tvhuesync/app/ColorUtils;->INSTANCE:Lcom/tvhuesync/app/ColorUtils;

    invoke-virtual {v9}, Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;->getChannelIds()[I

    move-result-object v12

    array-length v12, v12

    invoke-virtual {v10, v0, v12}, Lcom/tvhuesync/app/ColorUtils;->sampleHorizontalZones(Landroid/graphics/Bitmap;I)[[I

    move-result-object v10

    iput-object v10, v1, Lcom/tvhuesync/app/ScreenCaptureService;->latestZones:[[I

    .line 475
    :cond_a
    iget v10, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameCount:I

    add-int/2addr v10, v8

    iput v10, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameCount:I

    .line 476
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 477
    .local v12, "now":J
    iget-wide v14, v1, Lcom/tvhuesync/app/ScreenCaptureService;->fpsWindowStart:J

    const-wide/16 v16, 0x0

    cmp-long v8, v14, v16

    if-nez v8, :cond_b

    iput-wide v12, v1, Lcom/tvhuesync/app/ScreenCaptureService;->fpsWindowStart:J

    .line 478
    :cond_b
    iget-wide v14, v1, Lcom/tvhuesync/app/ScreenCaptureService;->fpsWindowStart:J

    sub-long v14, v12, v14

    const-wide/16 v16, 0x3e8

    cmp-long v8, v14, v16

    if-ltz v8, :cond_c

    .line 479
    iget v8, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameCount:I

    int-to-double v14, v8

    const-wide v16, 0x408f400000000000L    # 1000.0

    mul-double v14, v14, v16

    move v8, v7

    .end local v7    # "maxChannel":I
    .local v8, "maxChannel":I
    iget-wide v6, v1, Lcom/tvhuesync/app/ScreenCaptureService;->fpsWindowStart:J

    sub-long v6, v12, v6

    long-to-double v6, v6

    div-double/2addr v14, v6

    .line 480
    .local v14, "fps":D
    sget v6, Lcom/tvhuesync/app/R$string;->diag_capture_fps:I

    invoke-static {v14, v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "FPS"

    invoke-direct {v1, v6, v7}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    const/4 v6, 0x0

    iput v6, v1, Lcom/tvhuesync/app/ScreenCaptureService;->frameCount:I

    .line 482
    iput-wide v12, v1, Lcom/tvhuesync/app/ScreenCaptureService;->fpsWindowStart:J

    goto :goto_2

    .line 478
    .end local v8    # "maxChannel":I
    .end local v14    # "fps":D
    .restart local v7    # "maxChannel":I
    :cond_c
    move v8, v7

    .line 484
    .end local v7    # "maxChannel":I
    .restart local v8    # "maxChannel":I
    :goto_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 485
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v6

    .line 426
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v2    # "rgb":[I
    .end local v8    # "maxChannel":I
    .end local v9    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .end local v12    # "now":J
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    invoke-virtual {v4}, Landroid/media/Image;->close()V

    throw v0
.end method

.method private final recreateVirtualDisplay()V
    .locals 5

    .line 365
    const-string v0, "TvHueSync"

    .line 366
    :try_start_0
    iget-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 367
    :catch_0
    move-exception v1

    .line 368
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "virtualDisplay release hatasi (yok sayiliyor)"

    move-object v3, v1

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v0, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 370
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 371
    nop

    .line 372
    :try_start_1
    iget-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    if-eqz v2, :cond_1

    invoke-static {v2}, Lcom/tvhuesync/app/FrameLock;->close(Landroid/media/ImageReader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 373
    :catch_1
    move-exception v2

    .line 374
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "imageReader close hatasi (yok sayiliyor)"

    move-object v4, v2

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v0, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 376
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_1
    iput-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    .line 378
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->createVirtualDisplayInternal()V

    .line 379
    const/4 v0, 0x0

    iput v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->consecutiveBlackFrames:I

    .line 380
    sget v0, Lcom/tvhuesync/app/R$string;->diag_capture_recreated:I

    iget v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastUsedRefreshRate:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "CAPTURE_RECREATED"

    invoke-direct {p0, v0, v1}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    return-void
.end method

.method private final scheduleRecreateCapture(Ljava/lang/String;)V
    .locals 6
    .param p1, "reason"    # Ljava/lang/String;

    .line 357
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 358
    .local v0, "now":J
    iget-wide v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastRecreateAtMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 359
    :cond_0
    iput-wide v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->lastRecreateAtMs:J

    .line 360
    sget v2, Lcom/tvhuesync/app/R$string;->diag_capture_recreating:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "CAPTURE_RECREATING"

    invoke-direct {p0, v2, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    iget-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/tvhuesync/app/ScreenCaptureService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/tvhuesync/app/ScreenCaptureService$$ExternalSyntheticLambda0;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;)V

    const-wide/16 v4, 0x12c

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 362
    return-void
.end method

.method private static final scheduleRecreateCapture$lambda$2(Lcom/tvhuesync/app/ScreenCaptureService;)V
    .locals 1
    .param p0, "this$0"    # Lcom/tvhuesync/app/ScreenCaptureService;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 361
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->recreateVirtualDisplay()V

    return-void
.end method

.method private final startCapture()V
    .locals 9

    .line 308
    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/tvhuesync/app/ScreenCaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.hardware.display.DisplayManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 309
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayListener:Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

    check-cast v1, Landroid/hardware/display/DisplayManager$DisplayListener;

    iget-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 311
    :cond_0
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->createVirtualDisplayInternal()V

    .line 313
    iget-object v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/tvhuesync/app/ScreenCaptureService$startCapture$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/tvhuesync/app/ScreenCaptureService$startCapture$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->captureJob:Lkotlinx/coroutines/Job;

    .line 324
    return-void
.end method

.method private final startStreamLoop()V
    .locals 9

    .line 488
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->streamJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 489
    :cond_0
    iget-object v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;

    invoke-direct {v0, p0, v1}, Lcom/tvhuesync/app/ScreenCaptureService$startStreamLoop$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->streamJob:Lkotlinx/coroutines/Job;

    .line 518
    return-void
.end method

.method private final stopCaptureResources()V
    .locals 9

    .line 541
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->captureJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 542
    :cond_0
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->streamJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_1

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 543
    :cond_1
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/tvhuesync/app/HueEntertainmentClient;->close()V

    .line 544
    :cond_2
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    .line 545
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    if-eqz v0, :cond_3

    .line 618
    .local v0, "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    const/4 v1, 0x0

    .line 545
    .local v1, "$i$a$-let-ScreenCaptureService$stopCaptureResources$1":I
    iget-object v3, p0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/tvhuesync/app/ScreenCaptureService$stopCaptureResources$1$1;

    invoke-direct {v4, p0, v0, v2}, Lcom/tvhuesync/app/ScreenCaptureService$stopCaptureResources$1$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;Lkotlin/coroutines/Continuation;)V

    move-object v6, v4

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 546
    .end local v0    # "area":Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;
    .end local v1    # "$i$a$-let-ScreenCaptureService$stopCaptureResources$1":I
    :cond_3
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->entertainment:Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;

    .line 547
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->captureJob:Lkotlinx/coroutines/Job;

    .line 548
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->streamJob:Lkotlinx/coroutines/Job;

    .line 549
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->latestZones:[[I

    .line 550
    nop

    .line 551
    :try_start_0
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayListener:Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

    check-cast v1, Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 552
    :catch_0
    move-exception v0

    .line 553
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "displayListener unregister hatasi (yok sayiliyor)"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    const-string v4, "TvHueSync"

    invoke-static {v4, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 555
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_4
    :goto_0
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 556
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 557
    :cond_5
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 558
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_6

    invoke-static {v0}, Lcom/tvhuesync/app/FrameLock;->close(Landroid/media/ImageReader;)V

    .line 559
    :cond_6
    iput-object v2, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    .line 560
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 163
    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .locals 4

    .line 589
    const/4 v0, 0x0

    sput-boolean v0, Lcom/tvhuesync/app/ScreenCaptureService;->hasActiveProjection:Z

    .line 590
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->captureJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 591
    :cond_0
    nop

    .line 592
    :try_start_0
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/tvhuesync/app/ScreenCaptureService;->displayListener:Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;

    check-cast v1, Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 593
    :catch_0
    move-exception v0

    .line 594
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "displayListener unregister hatasi (yok sayiliyor)"

    move-object v2, v0

    check-cast v2, Ljava/lang/Throwable;

    const-string v3, "TvHueSync"

    invoke-static {v3, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 596
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 597
    :cond_2
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/tvhuesync/app/FrameLock;->close(Landroid/media/ImageReader;)V

    .line 598
    :cond_3
    invoke-direct {p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopCaptureResources()V

    .line 599
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    .line 600
    :cond_4
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 601
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 16
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 166
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x2

    if-nez v1, :cond_0

    .line 167
    invoke-virtual/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopSelf()V

    .line 168
    return v2

    .line 171
    :cond_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    const/16 v5, 0x3e9

    if-lt v3, v4, :cond_1

    .line 172
    nop

    .line 173
    nop

    .line 174
    invoke-direct/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->buildNotification()Landroid/app/Notification;

    move-result-object v3

    .line 175
    nop

    .line 172
    const/16 v4, 0xa0

    invoke-virtual {v0, v5, v3, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 178
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->buildNotification()Landroid/app/Notification;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->startForeground(ILandroid/app/Notification;)V

    .line 181
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.tvhuesync.app.TEST_RED"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "getString(...)"

    const/4 v5, 0x1

    if-eqz v3, :cond_3

    .line 182
    iget-object v2, v0, Lcom/tvhuesync/app/ScreenCaptureService;->stream:Lcom/tvhuesync/app/HueEntertainmentClient;

    if-eqz v2, :cond_2

    .line 183
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v6, 0xbb8

    add-long/2addr v2, v6

    iput-wide v2, v0, Lcom/tvhuesync/app/ScreenCaptureService;->testRedUntilMs:J

    .line 184
    sget v2, Lcom/tvhuesync/app/R$string;->diag_test_red_sending:I

    invoke-virtual {v0, v2}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "TEST_RED"

    invoke-direct {v0, v2, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 186
    :cond_2
    sget v2, Lcom/tvhuesync/app/R$string;->diag_dtls_not_connected_start_sync:I

    invoke-virtual {v0, v2}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "HUE_ERROR"

    invoke-direct {v0, v2, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    :goto_1
    return v5

    .line 191
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v6, "com.tvhuesync.app.PAUSE_CAPTURE"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 194
    invoke-direct/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopCaptureResources()V

    .line 195
    sget v2, Lcom/tvhuesync/app/R$string;->diag_sync_paused_permission_kept:I

    invoke-virtual {v0, v2}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "PAUSED"

    invoke-direct {v0, v2, v3}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    return v5

    .line 199
    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v6, "com.tvhuesync.app.RESUME_CAPTURE"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v3, :cond_6

    .line 200
    iget-object v3, v0, Lcom/tvhuesync/app/ScreenCaptureService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 201
    .local v3, "projection":Landroid/media/projection/MediaProjection;
    if-nez v3, :cond_5

    .line 205
    sput-boolean v7, Lcom/tvhuesync/app/ScreenCaptureService;->hasActiveProjection:Z

    .line 206
    sget v5, Lcom/tvhuesync/app/R$string;->diag_permission_invalid:I

    invoke-virtual {v0, v5}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "NEEDS_PERMISSION"

    invoke-direct {v0, v5, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopSelf()V

    .line 208
    return v2

    .line 210
    :cond_5
    iget-object v2, v0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$1;

    invoke-direct {v4, v0, v6}, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$1;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    move-object v9, v4

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v2

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 211
    return v5

    .line 214
    .end local v3    # "projection":Landroid/media/projection/MediaProjection;
    :cond_6
    const-string v3, "extra_result_code"

    const/4 v8, -0x1

    invoke-virtual {v1, v3, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 215
    .local v3, "resultCode":I
    const-string v8, "extra_result_data"

    invoke-virtual {v1, v8}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v8

    check-cast v8, Landroid/content/Intent;

    .line 216
    .local v8, "resultData":Landroid/content/Intent;
    const-string v9, "extra_bridge_ip"

    invoke-virtual {v1, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    if-nez v9, :cond_7

    move-object v9, v10

    :cond_7
    iput-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    .line 217
    const-string v9, "extra_username"

    invoke-virtual {v1, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_8

    move-object v9, v10

    :cond_8
    iput-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    .line 218
    const-string v9, "extra_light_ids"

    invoke-virtual {v1, v9}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    if-nez v9, :cond_9

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9

    goto :goto_2

    :cond_9
    check-cast v9, Ljava/util/List;

    :goto_2
    iput-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->lightIds:Ljava/util/List;

    .line 219
    const-string v9, "extra_client_key"

    invoke-virtual {v1, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_a

    goto :goto_3

    :cond_a
    move-object v10, v9

    :goto_3
    iput-object v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->clientKey:Ljava/lang/String;

    .line 221
    if-eqz v8, :cond_10

    iget-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->bridgeIp:Ljava/lang/String;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_b

    move v9, v5

    goto :goto_4

    :cond_b
    move v9, v7

    :goto_4
    if-nez v9, :cond_10

    iget-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->username:Ljava/lang/String;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_c

    move v9, v5

    goto :goto_5

    :cond_c
    move v9, v7

    :goto_5
    if-nez v9, :cond_10

    iget-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->clientKey:Ljava/lang/String;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_d

    move v7, v5

    :cond_d
    if-eqz v7, :cond_e

    goto :goto_6

    .line 227
    :cond_e
    const-string v2, "media_projection"

    invoke-virtual {v0, v2}, Lcom/tvhuesync/app/ScreenCaptureService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type android.media.projection.MediaProjectionManager"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/media/projection/MediaProjectionManager;

    .line 228
    .local v2, "projectionManager":Landroid/media/projection/MediaProjectionManager;
    invoke-static {v2, v3, v8}, Lcom/tvhuesync/app/ProjectionHelper;->get(Landroid/media/projection/MediaProjectionManager;ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object v4

    iput-object v4, v0, Lcom/tvhuesync/app/ScreenCaptureService;->mediaProjection:Landroid/media/projection/MediaProjection;

    .line 229
    iget-object v4, v0, Lcom/tvhuesync/app/ScreenCaptureService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v4, :cond_f

    new-instance v7, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;

    invoke-direct {v7, v0}, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;)V

    check-cast v7, Landroid/media/projection/MediaProjection$Callback;

    .line 235
    iget-object v9, v0, Lcom/tvhuesync/app/ScreenCaptureService;->mainHandler:Landroid/os/Handler;

    .line 229
    invoke-virtual {v4, v7, v9}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 236
    :cond_f
    sput-boolean v5, Lcom/tvhuesync/app/ScreenCaptureService;->hasActiveProjection:Z

    .line 238
    iget-object v10, v0, Lcom/tvhuesync/app/ScreenCaptureService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$3;

    invoke-direct {v4, v0, v6}, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$3;-><init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V

    move-object v13, v4

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 239
    return v5

    .line 222
    .end local v2    # "projectionManager":Landroid/media/projection/MediaProjectionManager;
    :cond_10
    :goto_6
    sget v5, Lcom/tvhuesync/app/R$string;->diag_capture_error_missing_info:I

    invoke-virtual {v0, v5}, Lcom/tvhuesync/app/ScreenCaptureService;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "CAPTURE_ERROR"

    invoke-direct {v0, v5, v4}, Lcom/tvhuesync/app/ScreenCaptureService;->broadcastDiagnostic(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    invoke-virtual/range {p0 .. p0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopSelf()V

    .line 224
    return v2
.end method
