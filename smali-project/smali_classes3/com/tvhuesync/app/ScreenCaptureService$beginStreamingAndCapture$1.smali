.class final Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ScreenCaptureService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/ScreenCaptureService;->beginStreamingAndCapture(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.tvhuesync.app.ScreenCaptureService"
    f = "ScreenCaptureService.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0xfa,
        0x101
    }
    m = "beginStreamingAndCapture"
    n = {
        "this",
        "this",
        "area"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/tvhuesync/app/ScreenCaptureService;


# direct methods
.method constructor <init>(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tvhuesync/app/ScreenCaptureService;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->label:I

    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService$beginStreamingAndCapture$1;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v0, v1}, Lcom/tvhuesync/app/ScreenCaptureService;->access$beginStreamingAndCapture(Lcom/tvhuesync/app/ScreenCaptureService;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
