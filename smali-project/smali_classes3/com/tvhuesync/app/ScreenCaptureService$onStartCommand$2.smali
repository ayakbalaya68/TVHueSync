.class public final Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenCaptureService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/ScreenCaptureService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/tvhuesync/app/ScreenCaptureService$onStartCommand$2",
        "Landroid/media/projection/MediaProjection$Callback;",
        "onStop",
        "",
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


# instance fields
.field final synthetic this$0:Lcom/tvhuesync/app/ScreenCaptureService;


# direct methods
.method constructor <init>(Lcom/tvhuesync/app/ScreenCaptureService;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/tvhuesync/app/ScreenCaptureService;

    iput-object p1, p0, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    .line 229
    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 1

    .line 231
    sget-object v0, Lcom/tvhuesync/app/ScreenCaptureService;->Companion:Lcom/tvhuesync/app/ScreenCaptureService$Companion;

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/tvhuesync/app/ScreenCaptureService;->access$setHasActiveProjection$cp(Z)V

    .line 232
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-static {v0}, Lcom/tvhuesync/app/ScreenCaptureService;->access$stopCaptureResources(Lcom/tvhuesync/app/ScreenCaptureService;)V

    .line 233
    iget-object v0, p0, Lcom/tvhuesync/app/ScreenCaptureService$onStartCommand$2;->this$0:Lcom/tvhuesync/app/ScreenCaptureService;

    invoke-virtual {v0}, Lcom/tvhuesync/app/ScreenCaptureService;->stopSelf()V

    .line 234
    return-void
.end method
