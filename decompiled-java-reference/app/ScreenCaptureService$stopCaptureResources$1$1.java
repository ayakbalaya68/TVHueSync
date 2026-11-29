package com.tvhuesync.app;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ScreenCaptureService.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
@DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService$stopCaptureResources$1$1", f = "ScreenCaptureService.kt", i = {}, l = {545}, m = "invokeSuspend", n = {}, s = {})
final class ScreenCaptureService$stopCaptureResources$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ HueApiClient.EntertainmentArea $area;
    int label;
    final /* synthetic */ ScreenCaptureService this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ScreenCaptureService$stopCaptureResources$1$1(ScreenCaptureService screenCaptureService, HueApiClient.EntertainmentArea entertainmentArea, Continuation<? super ScreenCaptureService$stopCaptureResources$1$1> continuation) {
        super(2, continuation);
        this.this$0 = screenCaptureService;
        this.$area = entertainmentArea;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ScreenCaptureService$stopCaptureResources$1$1(this.this$0, this.$area, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((ScreenCaptureService$stopCaptureResources$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object $result) {
        Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                this.label = 1;
                if (HueApiClient.INSTANCE.startEntertainment(this.this$0.bridgeIp, this.this$0.username, this.$area.getId(), false, this) == obj) {
                    return obj;
                }
                break;
            case 1:
                ResultKt.throwOnFailure($result);
                break;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        return Unit.INSTANCE;
    }
}
