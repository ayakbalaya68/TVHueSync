package com.tvhuesync.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.graphics.Bitmap;
import android.hardware.display.DisplayManager;
import android.hardware.display.VirtualDisplay;
import android.media.Image;
import android.media.ImageReader;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.WindowManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import org.bouncycastle.tls.SignatureScheme;

/* JADX INFO: compiled from: ScreenCaptureService.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000¡\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u0015\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r*\u0001\u000b\u0018\u0000 O2\u00020\u0001:\u0001OB\u0005¢\u0006\u0002\u0010\u0002J\u000e\u00103\u001a\u000204H\u0082@¢\u0006\u0002\u00105J\u001a\u00106\u001a\u0002042\u0006\u00107\u001a\u00020 2\b\b\u0002\u00108\u001a\u00020\u0004H\u0002J\u001a\u00109\u001a\u0002042\u0006\u0010:\u001a\u00020\u00042\b\b\u0002\u00108\u001a\u00020\u0004H\u0002J\b\u0010;\u001a\u00020<H\u0002J\b\u0010=\u001a\u000204H\u0002J\b\u0010>\u001a\u000204H\u0002J\u0010\u0010?\u001a\u00020\t2\u0006\u00107\u001a\u00020 H\u0002J\u0014\u0010@\u001a\u0004\u0018\u00010A2\b\u0010B\u001a\u0004\u0018\u00010CH\u0016J\b\u0010D\u001a\u000204H\u0016J\"\u0010E\u001a\u00020\t2\b\u0010B\u001a\u0004\u0018\u00010C2\u0006\u0010F\u001a\u00020\t2\u0006\u0010G\u001a\u00020\tH\u0016J\u000e\u0010H\u001a\u000204H\u0082@¢\u0006\u0002\u00105J\b\u0010I\u001a\u000204H\u0002J\u0010\u0010J\u001a\u0002042\u0006\u0010K\u001a\u00020\u0004H\u0002J\b\u0010L\u001a\u000204H\u0002J\b\u0010M\u001a\u000204H\u0002J\b\u0010N\u001a\u000204H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\fR\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010\u001e\u001a\n\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX\u0082\u000e¢\u0006\u0004\n\u0002\u0010!R\u0014\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u00040#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010+X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006P"}, d2 = {"Lcom/tvhuesync/app/ScreenCaptureService;", "Landroid/app/Service;", "()V", "bridgeIp", "", "captureJob", "Lkotlinx/coroutines/Job;", "clientKey", "consecutiveBlackFrames", "", "displayListener", "com/tvhuesync/app/ScreenCaptureService$displayListener$1", "Lcom/tvhuesync/app/ScreenCaptureService$displayListener$1;", "displayManager", "Landroid/hardware/display/DisplayManager;", "entertainment", "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;", "fpsWindowStart", "", "frameCount", "frameLogCounter", "imageReader", "Landroid/media/ImageReader;", "lastNullImageLogMs", "lastPeriodicCheckMs", "lastRecreateAtMs", "lastUsedHeight", "lastUsedRefreshRate", "", "lastUsedWidth", "latestZones", "", "", "[[I", "lightIds", "", "mainHandler", "Landroid/os/Handler;", "mediaProjection", "Landroid/media/projection/MediaProjection;", "serviceScope", "Lkotlinx/coroutines/CoroutineScope;", "smoothedRgb", "", "stream", "Lcom/tvhuesync/app/HueEntertainmentClient;", "streamJob", "testRedUntilMs", "username", "virtualDisplay", "Landroid/hardware/display/VirtualDisplay;", "beginStreamingAndCapture", "", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "broadcastCaptureStatus", "rgb", "state", "broadcastDiagnostic", "message", "buildNotification", "Landroid/app/Notification;", "checkForDisplayModeDriftPeriodically", "createVirtualDisplayInternal", "max3", "onBind", "Landroid/os/IBinder;", "intent", "Landroid/content/Intent;", "onDestroy", "onStartCommand", "flags", "startId", "processLatestFrame", "recreateVirtualDisplay", "scheduleRecreateCapture", "reason", "startCapture", "startStreamLoop", "stopCaptureResources", "Companion", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ScreenCaptureService extends Service {
    public static final String ACTION_CAPTURE_STATUS = "com.tvhuesync.app.CAPTURE_STATUS";
    public static final String ACTION_PAUSE_CAPTURE = "com.tvhuesync.app.PAUSE_CAPTURE";
    public static final String ACTION_RESUME_CAPTURE = "com.tvhuesync.app.RESUME_CAPTURE";
    public static final String ACTION_TEST_RED = "com.tvhuesync.app.TEST_RED";
    private static final long CAPTURE_INTERVAL_MS = 50;
    private static final String CHANNEL_ID = "tvhuesync_channel";

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final String EXTRA_B = "capture_b";
    public static final String EXTRA_BRIDGE_IP = "extra_bridge_ip";
    public static final String EXTRA_CAPTURE_OK = "capture_ok";
    public static final String EXTRA_CLIENT_KEY = "extra_client_key";
    public static final String EXTRA_G = "capture_g";
    public static final String EXTRA_LIGHT_IDS = "extra_light_ids";
    public static final String EXTRA_MESSAGE = "diagnostic_message";
    public static final String EXTRA_R = "capture_r";
    public static final String EXTRA_RESULT_CODE = "extra_result_code";
    public static final String EXTRA_RESULT_DATA = "extra_result_data";
    public static final String EXTRA_USERNAME = "extra_username";
    private static final int NOTIF_ID = 1001;
    private static final long PERIODIC_MODE_CHECK_MS = 2000;
    private static final long RECREATE_COOLDOWN_MS = 2000;
    private static final long RECREATE_DELAY_MS = 300;
    private static final int SAMPLE_HEIGHT = 540;
    private static final int SAMPLE_WIDTH = 960;
    private static final int SUSTAINED_BLACK_FRAMES_BEFORE_HINT = 40;
    private static volatile boolean hasActiveProjection;
    private Job captureJob;
    private int consecutiveBlackFrames;
    private DisplayManager displayManager;
    private HueApiClient.EntertainmentArea entertainment;
    private long fpsWindowStart;
    private int frameCount;
    private int frameLogCounter;
    private ImageReader imageReader;
    private long lastNullImageLogMs;
    private long lastPeriodicCheckMs;
    private long lastRecreateAtMs;
    private int lastUsedHeight;
    private float lastUsedRefreshRate;
    private int lastUsedWidth;
    private volatile int[][] latestZones;
    private MediaProjection mediaProjection;
    private double[] smoothedRgb;
    private HueEntertainmentClient stream;
    private Job streamJob;
    private volatile long testRedUntilMs;
    private VirtualDisplay virtualDisplay;
    private final CoroutineScope serviceScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault().plus(JobKt__JobKt.Job$default((Job) null, 1, (Object) null)));
    private String bridgeIp = "";
    private String username = "";
    private List<String> lightIds = CollectionsKt.emptyList();
    private String clientKey = "";
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final ScreenCaptureService$displayListener$1 displayListener = new DisplayManager.DisplayListener() { // from class: com.tvhuesync.app.ScreenCaptureService$displayListener$1
        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayAdded(int displayId) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayRemoved(int displayId) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayChanged(int displayId) {
            Log.d("TvHueSync", "DISPLAY: onDisplayChanged tetiklendi (displayId=" + displayId + ", default=0)");
            if (displayId == 0) {
                ScreenCaptureService screenCaptureService = this.this$0;
                String string = this.this$0.getString(R.string.reason_display_mode_changed);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                screenCaptureService.scheduleRecreateCapture(string);
            }
        }
    };

    /* JADX INFO: renamed from: com.tvhuesync.app.ScreenCaptureService$beginStreamingAndCapture$1, reason: invalid class name */
    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService", f = "ScreenCaptureService.kt", i = {0, 1, 1}, l = {ItemTouchHelper.Callback.DEFAULT_SWIPE_ANIMATION_DURATION, 257}, m = "beginStreamingAndCapture", n = {"this", "this", "area"}, s = {"L$0", "L$0", "L$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ScreenCaptureService.this.beginStreamingAndCapture(this);
        }
    }

    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\r\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u001e\u0010 \u001a\u00020\u001f2\u0006\u0010\u001e\u001a\u00020\u001f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"¨\u0006#"}, d2 = {"Lcom/tvhuesync/app/ScreenCaptureService$Companion;", "", "()V", "ACTION_CAPTURE_STATUS", "", "ACTION_PAUSE_CAPTURE", "ACTION_RESUME_CAPTURE", "ACTION_TEST_RED", "CAPTURE_INTERVAL_MS", "", "CHANNEL_ID", "EXTRA_B", "EXTRA_BRIDGE_IP", "EXTRA_CAPTURE_OK", "EXTRA_CLIENT_KEY", "EXTRA_G", "EXTRA_LIGHT_IDS", "EXTRA_MESSAGE", "EXTRA_R", "EXTRA_RESULT_CODE", "EXTRA_RESULT_DATA", "EXTRA_USERNAME", "NOTIF_ID", "", "PERIODIC_MODE_CHECK_MS", "RECREATE_COOLDOWN_MS", "RECREATE_DELAY_MS", "SAMPLE_HEIGHT", "SAMPLE_WIDTH", "SUSTAINED_BLACK_FRAMES_BEFORE_HINT", "<set-?>", "", "hasActiveProjection", "getHasActiveProjection", "()Z", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean getHasActiveProjection() {
            return ScreenCaptureService.hasActiveProjection;
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent == null) {
            stopSelf();
            return 2;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(1001, buildNotification(), 32);
        } else {
            startForeground(1001, buildNotification());
        }
        if (Intrinsics.areEqual(intent.getAction(), ACTION_TEST_RED)) {
            if (this.stream != null) {
                this.testRedUntilMs = System.currentTimeMillis() + 3000;
                String string = getString(R.string.diag_test_red_sending);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                broadcastDiagnostic(string, "TEST_RED");
            } else {
                String string2 = getString(R.string.diag_dtls_not_connected_start_sync);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                broadcastDiagnostic(string2, "HUE_ERROR");
            }
            return 1;
        }
        if (Intrinsics.areEqual(intent.getAction(), ACTION_PAUSE_CAPTURE)) {
            stopCaptureResources();
            String string3 = getString(R.string.diag_sync_paused_permission_kept);
            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            broadcastDiagnostic(string3, "PAUSED");
            return 1;
        }
        if (Intrinsics.areEqual(intent.getAction(), ACTION_RESUME_CAPTURE)) {
            MediaProjection projection = this.mediaProjection;
            if (projection != null) {
                BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new C00431(null), 3, null);
                return 1;
            }
            hasActiveProjection = false;
            String string4 = getString(R.string.diag_permission_invalid);
            Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
            broadcastDiagnostic(string4, "NEEDS_PERMISSION");
            stopSelf();
            return 2;
        }
        int resultCode = intent.getIntExtra(EXTRA_RESULT_CODE, -1);
        Intent resultData = (Intent) intent.getParcelableExtra(EXTRA_RESULT_DATA);
        String stringExtra = intent.getStringExtra(EXTRA_BRIDGE_IP);
        if (stringExtra == null) {
            stringExtra = "";
        }
        this.bridgeIp = stringExtra;
        String stringExtra2 = intent.getStringExtra(EXTRA_USERNAME);
        if (stringExtra2 == null) {
            stringExtra2 = "";
        }
        this.username = stringExtra2;
        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(EXTRA_LIGHT_IDS);
        this.lightIds = stringArrayListExtra == null ? CollectionsKt.emptyList() : stringArrayListExtra;
        String stringExtra3 = intent.getStringExtra(EXTRA_CLIENT_KEY);
        this.clientKey = stringExtra3 != null ? stringExtra3 : "";
        if (resultData != null) {
            if (!(this.bridgeIp.length() == 0)) {
                if (!(this.username.length() == 0)) {
                    if (!(this.clientKey.length() == 0)) {
                        Object systemService = getSystemService("media_projection");
                        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.media.projection.MediaProjectionManager");
                        MediaProjectionManager projectionManager = (MediaProjectionManager) systemService;
                        this.mediaProjection = projectionManager.getMediaProjection(resultCode, resultData);
                        MediaProjection mediaProjection = this.mediaProjection;
                        if (mediaProjection != null) {
                            mediaProjection.registerCallback(new MediaProjection.Callback() { // from class: com.tvhuesync.app.ScreenCaptureService.onStartCommand.2
                                @Override // android.media.projection.MediaProjection.Callback
                                public void onStop() {
                                    Companion companion = ScreenCaptureService.INSTANCE;
                                    ScreenCaptureService.hasActiveProjection = false;
                                    ScreenCaptureService.this.stopCaptureResources();
                                    ScreenCaptureService.this.stopSelf();
                                }
                            }, this.mainHandler);
                        }
                        hasActiveProjection = true;
                        BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new AnonymousClass3(null), 3, null);
                        return 1;
                    }
                }
            }
        }
        String string5 = getString(R.string.diag_capture_error_missing_info);
        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
        broadcastDiagnostic(string5, "CAPTURE_ERROR");
        stopSelf();
        return 2;
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.ScreenCaptureService$onStartCommand$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService$onStartCommand$1", f = "ScreenCaptureService.kt", i = {}, l = {210}, m = "invokeSuspend", n = {}, s = {})
    static final class C00431 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C00431(Continuation<? super C00431> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ScreenCaptureService.this.new C00431(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00431) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    if (ScreenCaptureService.this.beginStreamingAndCapture(this) == obj) {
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

    /* JADX INFO: renamed from: com.tvhuesync.app.ScreenCaptureService$onStartCommand$3, reason: invalid class name */
    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService$onStartCommand$3", f = "ScreenCaptureService.kt", i = {}, l = {238}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ScreenCaptureService.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    if (ScreenCaptureService.this.beginStreamingAndCapture(this) == obj) {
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

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x0088  */
    /* JADX WARN: Code duplicated, block: B:21:0x008a  */
    /* JADX WARN: Code duplicated, block: B:24:0x0095  */
    /* JADX WARN: Code duplicated, block: B:27:0x00af  */
    /* JADX WARN: Code duplicated, block: B:32:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:33:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:35:0x010c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x010d  */
    /* JADX WARN: Code duplicated, block: B:46:0x0181  */
    /* JADX WARN: Code duplicated, block: B:49:0x0191  */
    /* JADX WARN: Code duplicated, block: B:52:0x0117 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object beginStreamingAndCapture(Continuation<? super Unit> continuation) {
        AnonymousClass1 anonymousClass1;
        Object entertainmentAreas;
        ScreenCaptureService screenCaptureService;
        Iterator iterator$iv;
        Object maxElem$iv;
        int maxValue$iv;
        Object e$iv;
        int v$iv;
        HueApiClient.EntertainmentArea area;
        Object objStartEntertainment;
        HueApiClient.EntertainmentArea area2;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object $result = anonymousClass1.result;
        Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (anonymousClass1.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                String string = getString(R.string.diag_searching_entertainment_areas);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                broadcastDiagnostic(string, "STARTING");
                HueApiClient hueApiClient = HueApiClient.INSTANCE;
                String str = this.bridgeIp;
                String str2 = this.username;
                anonymousClass1.L$0 = this;
                anonymousClass1.label = 1;
                entertainmentAreas = hueApiClient.getEntertainmentAreas(str, str2, anonymousClass1);
                if (entertainmentAreas == obj) {
                    return obj;
                }
                screenCaptureService = this;
                Iterable areas = (List) entertainmentAreas;
                Iterable $this$maxByOrNull$iv = areas;
                iterator$iv = $this$maxByOrNull$iv.iterator();
                if (iterator$iv.hasNext()) {
                    maxElem$iv = iterator$iv.next();
                    if (iterator$iv.hasNext()) {
                        HueApiClient.EntertainmentArea it = (HueApiClient.EntertainmentArea) maxElem$iv;
                        maxValue$iv = it.getChannelIds().length;
                        do {
                            e$iv = iterator$iv.next();
                            HueApiClient.EntertainmentArea it2 = (HueApiClient.EntertainmentArea) e$iv;
                            v$iv = it2.getChannelIds().length;
                            if (maxValue$iv < v$iv) {
                                maxElem$iv = e$iv;
                                maxValue$iv = v$iv;
                            }
                        } while (iterator$iv.hasNext());
                    }
                } else {
                    maxElem$iv = null;
                }
                screenCaptureService.entertainment = (HueApiClient.EntertainmentArea) maxElem$iv;
                if (screenCaptureService.entertainment == null) {
                    area = screenCaptureService.entertainment;
                    Intrinsics.checkNotNull(area);
                    String string2 = screenCaptureService.getString(R.string.diag_area_starting, new Object[]{area.getName(), Boxing.boxInt(area.getChannelIds().length)});
                    Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string2, "AREA_OK");
                    HueApiClient hueApiClient2 = HueApiClient.INSTANCE;
                    String str3 = screenCaptureService.bridgeIp;
                    String str4 = screenCaptureService.username;
                    String id = area.getId();
                    anonymousClass1.L$0 = screenCaptureService;
                    anonymousClass1.L$1 = area;
                    anonymousClass1.label = 2;
                    objStartEntertainment = hueApiClient2.startEntertainment(str3, str4, id, true, anonymousClass1);
                    if (objStartEntertainment == obj) {
                        return obj;
                    }
                    area2 = area;
                    if (((Boolean) objStartEntertainment).booleanValue()) {
                        try {
                            HueEntertainmentClient it3 = new HueEntertainmentClient(screenCaptureService.bridgeIp, screenCaptureService.username, screenCaptureService.clientKey, area2.getId(), area2.getChannelIds());
                            it3.connectAndStart();
                            screenCaptureService.stream = it3;
                            String string3 = screenCaptureService.getString(R.string.diag_dtls_connected, new Object[]{area2.getName(), Boxing.boxInt(area2.getChannelIds().length)});
                            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                            screenCaptureService.broadcastDiagnostic(string3, "DTLS_OK");
                            screenCaptureService.startStreamLoop();
                        } catch (Exception e) {
                            Log.e("TvHueSync", "DTLS baglanti hatasi", e);
                            int r3 = R.string.diag_dtls_error;
                            String message = e.getMessage();
                            if (message == null) {
                                message = e.getClass().getSimpleName();
                            }
                            String string4 = screenCaptureService.getString(r3, new Object[]{message});
                            Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                            screenCaptureService.broadcastDiagnostic(string4, "HUE_ERROR");
                        }
                    } else {
                        String string5 = screenCaptureService.getString(R.string.diag_entertainment_start_rejected);
                        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
                        screenCaptureService.broadcastDiagnostic(string5, "HUE_ERROR");
                    }
                    break;
                } else {
                    String string6 = screenCaptureService.getString(R.string.diag_no_entertainment_area);
                    Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string6, "HUE_ERROR");
                }
                if (screenCaptureService.stream == null) {
                    String string7 = screenCaptureService.getString(R.string.diag_stream_not_connected_capture_only);
                    Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string7, "CAPTURE_ONLY");
                }
                screenCaptureService.startCapture();
                return Unit.INSTANCE;
            case 1:
                ScreenCaptureService screenCaptureService2 = (ScreenCaptureService) anonymousClass1.L$0;
                ResultKt.throwOnFailure($result);
                screenCaptureService = screenCaptureService2;
                entertainmentAreas = $result;
                Iterable areas2 = (List) entertainmentAreas;
                Iterable $this$maxByOrNull$iv2 = areas2;
                iterator$iv = $this$maxByOrNull$iv2.iterator();
                if (iterator$iv.hasNext()) {
                    maxElem$iv = null;
                } else {
                    maxElem$iv = iterator$iv.next();
                    if (iterator$iv.hasNext()) {
                        HueApiClient.EntertainmentArea it4 = (HueApiClient.EntertainmentArea) maxElem$iv;
                        maxValue$iv = it4.getChannelIds().length;
                        do {
                            e$iv = iterator$iv.next();
                            HueApiClient.EntertainmentArea it5 = (HueApiClient.EntertainmentArea) e$iv;
                            v$iv = it5.getChannelIds().length;
                            if (maxValue$iv < v$iv) {
                                maxElem$iv = e$iv;
                                maxValue$iv = v$iv;
                            }
                        } while (iterator$iv.hasNext());
                    }
                }
                screenCaptureService.entertainment = (HueApiClient.EntertainmentArea) maxElem$iv;
                if (screenCaptureService.entertainment == null) {
                    area = screenCaptureService.entertainment;
                    Intrinsics.checkNotNull(area);
                    String string8 = screenCaptureService.getString(R.string.diag_area_starting, new Object[]{area.getName(), Boxing.boxInt(area.getChannelIds().length)});
                    Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string8, "AREA_OK");
                    HueApiClient hueApiClient3 = HueApiClient.INSTANCE;
                    String str5 = screenCaptureService.bridgeIp;
                    String str6 = screenCaptureService.username;
                    String id2 = area.getId();
                    anonymousClass1.L$0 = screenCaptureService;
                    anonymousClass1.L$1 = area;
                    anonymousClass1.label = 2;
                    objStartEntertainment = hueApiClient3.startEntertainment(str5, str6, id2, true, anonymousClass1);
                    if (objStartEntertainment == obj) {
                        return obj;
                    }
                    area2 = area;
                    if (((Boolean) objStartEntertainment).booleanValue()) {
                        HueEntertainmentClient it6 = new HueEntertainmentClient(screenCaptureService.bridgeIp, screenCaptureService.username, screenCaptureService.clientKey, area2.getId(), area2.getChannelIds());
                        it6.connectAndStart();
                        screenCaptureService.stream = it6;
                        String string9 = screenCaptureService.getString(R.string.diag_dtls_connected, new Object[]{area2.getName(), Boxing.boxInt(area2.getChannelIds().length)});
                        Intrinsics.checkNotNullExpressionValue(string9, "getString(...)");
                        screenCaptureService.broadcastDiagnostic(string9, "DTLS_OK");
                        screenCaptureService.startStreamLoop();
                    } else {
                        String string10 = screenCaptureService.getString(R.string.diag_entertainment_start_rejected);
                        Intrinsics.checkNotNullExpressionValue(string10, "getString(...)");
                        screenCaptureService.broadcastDiagnostic(string10, "HUE_ERROR");
                    }
                    break;
                } else {
                    String string11 = screenCaptureService.getString(R.string.diag_no_entertainment_area);
                    Intrinsics.checkNotNullExpressionValue(string11, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string11, "HUE_ERROR");
                }
                if (screenCaptureService.stream == null) {
                    String string12 = screenCaptureService.getString(R.string.diag_stream_not_connected_capture_only);
                    Intrinsics.checkNotNullExpressionValue(string12, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string12, "CAPTURE_ONLY");
                }
                screenCaptureService.startCapture();
                return Unit.INSTANCE;
            case 2:
                area2 = (HueApiClient.EntertainmentArea) anonymousClass1.L$1;
                ScreenCaptureService screenCaptureService3 = (ScreenCaptureService) anonymousClass1.L$0;
                ResultKt.throwOnFailure($result);
                screenCaptureService = screenCaptureService3;
                objStartEntertainment = $result;
                if (((Boolean) objStartEntertainment).booleanValue()) {
                    HueEntertainmentClient it7 = new HueEntertainmentClient(screenCaptureService.bridgeIp, screenCaptureService.username, screenCaptureService.clientKey, area2.getId(), area2.getChannelIds());
                    it7.connectAndStart();
                    screenCaptureService.stream = it7;
                    String string13 = screenCaptureService.getString(R.string.diag_dtls_connected, new Object[]{area2.getName(), Boxing.boxInt(area2.getChannelIds().length)});
                    Intrinsics.checkNotNullExpressionValue(string13, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string13, "DTLS_OK");
                    screenCaptureService.startStreamLoop();
                    break;
                } else {
                    String string14 = screenCaptureService.getString(R.string.diag_entertainment_start_rejected);
                    Intrinsics.checkNotNullExpressionValue(string14, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string14, "HUE_ERROR");
                }
                if (screenCaptureService.stream == null) {
                    String string15 = screenCaptureService.getString(R.string.diag_stream_not_connected_capture_only);
                    Intrinsics.checkNotNullExpressionValue(string15, "getString(...)");
                    screenCaptureService.broadcastDiagnostic(string15, "CAPTURE_ONLY");
                }
                screenCaptureService.startCapture();
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    private final void createVirtualDisplayInternal() {
        Object systemService = getSystemService("window");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        WindowManager windowManager = (WindowManager) systemService;
        DisplayMetrics displayMetrics = new DisplayMetrics();
        windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
        float refreshRate = windowManager.getDefaultDisplay().getRefreshRate();
        this.lastUsedWidth = displayMetrics.widthPixels;
        this.lastUsedHeight = displayMetrics.heightPixels;
        this.lastUsedRefreshRate = refreshRate;
        this.imageReader = ImageReader.newInstance(SAMPLE_WIDTH, SAMPLE_HEIGHT, 1, 4);
        MediaProjection mediaProjection = this.mediaProjection;
        VirtualDisplay virtualDisplayCreateVirtualDisplay = null;
        if (mediaProjection != null) {
            int r8 = displayMetrics.densityDpi;
            ImageReader imageReader = this.imageReader;
            virtualDisplayCreateVirtualDisplay = mediaProjection.createVirtualDisplay("TvHueSyncCapture", SAMPLE_WIDTH, SAMPLE_HEIGHT, r8, 17, imageReader != null ? imageReader.getSurface() : null, null, this.mainHandler);
        }
        this.virtualDisplay = virtualDisplayCreateVirtualDisplay;
    }

    private final void startCapture() {
        Object systemService = getSystemService("display");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
        this.displayManager = (DisplayManager) systemService;
        DisplayManager displayManager = this.displayManager;
        if (displayManager != null) {
            displayManager.registerDisplayListener(this.displayListener, this.mainHandler);
        }
        createVirtualDisplayInternal();
        this.captureJob = BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new C00441(null), 3, null);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.ScreenCaptureService$startCapture$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService$startCapture$1", f = "ScreenCaptureService.kt", i = {}, l = {316, 321}, m = "invokeSuspend", n = {}, s = {})
    static final class C00441 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C00441(Continuation<? super C00441> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ScreenCaptureService.this.new C00441(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00441) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:16:0x0031 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:20:0x0045 A[RETURN] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x0043 -> B:14:0x0023). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:12:0x001d
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
            /*
                r5 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r5.label
                switch(r1) {
                    case 0: goto L1d;
                    case 1: goto L16;
                    case 2: goto L11;
                    default: goto L9;
                }
            L9:
                java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r6.<init>(r0)
                throw r6
            L11:
                r1 = r5
                kotlin.ResultKt.throwOnFailure(r6)
                goto L46
            L16:
                r1 = r5
                kotlin.ResultKt.throwOnFailure(r6)     // Catch: java.lang.Exception -> L1b
                goto L32
            L1b:
                r2 = move-exception
                goto L37
            L1d:
                kotlin.ResultKt.throwOnFailure(r6)
                r1 = r5
            L21:
                com.tvhuesync.app.ScreenCaptureService r2 = com.tvhuesync.app.ScreenCaptureService.this     // Catch: java.lang.Exception -> L1b
                r3 = r1
                kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3     // Catch: java.lang.Exception -> L1b
                r4 = 1
                r1.label = r4     // Catch: java.lang.Exception -> L1b
                java.lang.Object r2 = com.tvhuesync.app.ScreenCaptureService.access$processLatestFrame(r2, r3)     // Catch: java.lang.Exception -> L1b
                if (r2 != r0) goto L32
                return r0
            L32:
                com.tvhuesync.app.ScreenCaptureService r2 = com.tvhuesync.app.ScreenCaptureService.this     // Catch: java.lang.Exception -> L1b
                com.tvhuesync.app.ScreenCaptureService.access$checkForDisplayModeDriftPeriodically(r2)     // Catch: java.lang.Exception -> L1b
            L37:
                r2 = r1
                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                r3 = 2
                r1.label = r3
                r3 = 50
                java.lang.Object r2 = kotlinx.coroutines.DelayKt.delay(r3, r2)
                if (r2 != r0) goto L46
                return r0
            L46:
                goto L21
            */
            throw new UnsupportedOperationException("Method not decompiled: com.tvhuesync.app.ScreenCaptureService.C00441.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void checkForDisplayModeDriftPeriodically() {
        long now = System.currentTimeMillis();
        if (now - this.lastPeriodicCheckMs < 2000) {
            return;
        }
        this.lastPeriodicCheckMs = now;
        Object systemService = getSystemService("window");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        WindowManager wm = (WindowManager) systemService;
        DisplayMetrics metrics = new DisplayMetrics();
        wm.getDefaultDisplay().getRealMetrics(metrics);
        float refreshRate = wm.getDefaultDisplay().getRefreshRate();
        boolean widthChanged = metrics.widthPixels != this.lastUsedWidth;
        boolean heightChanged = metrics.heightPixels != this.lastUsedHeight;
        boolean refreshChanged = Math.abs(refreshRate - this.lastUsedRefreshRate) > 0.5f;
        if (widthChanged || heightChanged || refreshChanged) {
            String string = getString(R.string.reason_periodic_mode_check, new Object[]{Integer.valueOf(this.lastUsedWidth), Integer.valueOf(this.lastUsedHeight), Float.valueOf(this.lastUsedRefreshRate), Integer.valueOf(metrics.widthPixels), Integer.valueOf(metrics.heightPixels), Float.valueOf(refreshRate)});
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            scheduleRecreateCapture(string);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void scheduleRecreateCapture(String reason) {
        long now = System.currentTimeMillis();
        if (now - this.lastRecreateAtMs < 2000) {
            return;
        }
        this.lastRecreateAtMs = now;
        String string = getString(R.string.diag_capture_recreating, new Object[]{reason});
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        broadcastDiagnostic(string, "CAPTURE_RECREATING");
        this.mainHandler.postDelayed(new Runnable() { // from class: com.tvhuesync.app.ScreenCaptureService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ScreenCaptureService.scheduleRecreateCapture$lambda$2(this.f$0);
            }
        }, RECREATE_DELAY_MS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleRecreateCapture$lambda$2(ScreenCaptureService this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.recreateVirtualDisplay();
    }

    private final void recreateVirtualDisplay() {
        try {
            VirtualDisplay virtualDisplay = this.virtualDisplay;
            if (virtualDisplay != null) {
                virtualDisplay.release();
            }
        } catch (Exception e) {
            Log.w("TvHueSync", "virtualDisplay release hatasi (yok sayiliyor)", e);
        }
        this.virtualDisplay = null;
        try {
            ImageReader imageReader = this.imageReader;
            if (imageReader != null) {
                imageReader.close();
            }
        } catch (Exception e2) {
            Log.w("TvHueSync", "imageReader close hatasi (yok sayiliyor)", e2);
        }
        this.imageReader = null;
        createVirtualDisplayInternal();
        this.consecutiveBlackFrames = 0;
        String string = getString(R.string.diag_capture_recreated, new Object[]{Integer.valueOf(this.lastUsedWidth), Integer.valueOf(this.lastUsedHeight), Float.valueOf(this.lastUsedRefreshRate)});
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        broadcastDiagnostic(string, "CAPTURE_RECREATED");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object processLatestFrame(Continuation<? super Unit> continuation) {
        Bitmap bitmapCreateBitmap;
        String state;
        ImageReader imageReader = this.imageReader;
        if (imageReader == null) {
            Log.d("TvHueSync", "FRAME: imageReader NULL (capture henuz kurulmamis / release edilmis)");
            return Unit.INSTANCE;
        }
        Image image = imageReader.acquireLatestImage();
        if (image == null) {
            long now = System.currentTimeMillis();
            if (now - this.lastNullImageLogMs > 500) {
                this.lastNullImageLogMs = now;
                Log.d("TvHueSync", "FRAME: acquireLatestImage=NULL -> YENI KARE GELMEDI (isik donuk kalacak)");
            }
            return Unit.INSTANCE;
        }
        try {
            Image.Plane plane = image.getPlanes()[0];
            ByteBuffer buffer = plane.getBuffer();
            int pixelStride = plane.getPixelStride();
            int rowStride = plane.getRowStride();
            int rowPadding = RangesKt.coerceAtLeast(rowStride - (image.getWidth() * pixelStride), 0);
            int paddedWidth = image.getWidth() + (rowPadding / pixelStride);
            Bitmap padded = Bitmap.createBitmap(paddedWidth, image.getHeight(), Bitmap.Config.ARGB_8888);
            Intrinsics.checkNotNullExpressionValue(padded, "createBitmap(...)");
            buffer.rewind();
            padded.copyPixelsFromBuffer(buffer);
            if (paddedWidth == image.getWidth()) {
                bitmapCreateBitmap = padded;
            } else {
                bitmapCreateBitmap = Bitmap.createBitmap(padded, 0, 0, image.getWidth(), image.getHeight());
                padded.recycle();
                Intrinsics.checkNotNull(bitmapCreateBitmap);
            }
            Bitmap bitmap = bitmapCreateBitmap;
            image.close();
            int[] rawRgb = ColorUtils.INSTANCE.averageColor(bitmap);
            int maxChannel = Math.max(rawRgb[0], Math.max(rawRgb[1], rawRgb[2]));
            if (maxChannel < 8) {
                this.consecutiveBlackFrames++;
                if (this.consecutiveBlackFrames == 5) {
                    String string = getString(R.string.reason_black_frames);
                    Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                    scheduleRecreateCapture(string);
                }
                if (this.consecutiveBlackFrames >= 40) {
                    state = "CAPTURE_BLACK_OR_PROTECTED";
                } else {
                    state = "CAPTURE_BLACK_TRANSIENT";
                }
                if (this.consecutiveBlackFrames % 20 == 1) {
                    Log.d("TvHueSync", "FRAME: SIYAH maxCh=" + maxChannel + " ardisik=" + this.consecutiveBlackFrames + " state=" + state);
                }
                broadcastCaptureStatus(new int[]{0, 0, 0}, state);
                bitmap.recycle();
                return Unit.INSTANCE;
            }
            if (this.consecutiveBlackFrames > 0) {
                Log.d("TvHueSync", "FRAME: SIYAHTAN DONDU, " + this.consecutiveBlackFrames + " siyah kareden sonra gercek goruntu geldi");
            }
            this.consecutiveBlackFrames = 0;
            this.frameLogCounter++;
            if (this.frameLogCounter % 20 == 1) {
                Log.d("TvHueSync", "FRAME: OK rgb=(" + rawRgb[0] + "," + rawRgb[1] + "," + rawRgb[2] + ") maxCh=" + maxChannel);
            }
            int[] rgb = ColorUtils.INSTANCE.normalizeToFullBrightness(rawRgb);
            broadcastCaptureStatus(rgb, "CAPTURE_OK");
            HueApiClient.EntertainmentArea area = this.entertainment;
            if (area != null && this.stream != null) {
                this.latestZones = ColorUtils.INSTANCE.sampleHorizontalZones(bitmap, area.getChannelIds().length);
            }
            this.frameCount++;
            long now2 = System.currentTimeMillis();
            if (this.fpsWindowStart == 0) {
                this.fpsWindowStart = now2;
            }
            if (now2 - this.fpsWindowStart >= 1000) {
                double fps = (((double) this.frameCount) * 1000.0d) / (now2 - this.fpsWindowStart);
                String string2 = getString(R.string.diag_capture_fps, new Object[]{Boxing.boxDouble(fps)});
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                broadcastDiagnostic(string2, "FPS");
                this.frameCount = 0;
                this.fpsWindowStart = now2;
            }
            bitmap.recycle();
            return Unit.INSTANCE;
        } catch (Throwable th) {
            image.close();
            throw th;
        }
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.ScreenCaptureService$startStreamLoop$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ScreenCaptureService.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.ScreenCaptureService$startStreamLoop$1", f = "ScreenCaptureService.kt", i = {0, 0}, l = {SignatureScheme.ecdsa_sha1}, m = "invokeSuspend", n = {"sent", "lastReport"}, s = {"J$0", "J$1"})
    static final class C00451 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        long J$0;
        long J$1;
        int label;

        C00451(Continuation<? super C00451> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return ScreenCaptureService.this.new C00451(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00451) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            long lastReport;
            long sent;
            C00451 c00451;
            int[][] r12;
            int[] channelIds;
            int[] channelIds2;
            Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    lastReport = System.currentTimeMillis();
                    sent = 0;
                    c00451 = this;
                    break;
                case 1:
                    long lastReport2 = this.J$1;
                    long sent2 = this.J$0;
                    ResultKt.throwOnFailure($result);
                    c00451 = this;
                    sent = sent2;
                    lastReport = lastReport2;
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            while (ScreenCaptureService.this.stream != null) {
                try {
                    HueEntertainmentClient streamer = ScreenCaptureService.this.stream;
                    if (streamer != null) {
                        if (System.currentTimeMillis() < ScreenCaptureService.this.testRedUntilMs) {
                            HueApiClient.EntertainmentArea entertainmentArea = ScreenCaptureService.this.entertainment;
                            int count = (entertainmentArea == null || (channelIds2 = entertainmentArea.getChannelIds()) == null) ? 0 : channelIds2.length;
                            r12 = new int[count][];
                            for (int r13 = 0; r13 < count; r13++) {
                                r12[r13] = new int[]{255, 0, 0};
                            }
                        } else {
                            r12 = ScreenCaptureService.this.latestZones;
                        }
                        int[][] test = r12;
                        if (test != null) {
                            streamer.send(test);
                            sent++;
                        }
                        long now = System.currentTimeMillis();
                        if (now - lastReport >= 1000) {
                            ScreenCaptureService screenCaptureService = ScreenCaptureService.this;
                            ScreenCaptureService screenCaptureService2 = ScreenCaptureService.this;
                            int r14 = R.string.diag_stream_connected;
                            Long lBoxLong = Boxing.boxLong(sent);
                            HueApiClient.EntertainmentArea entertainmentArea2 = ScreenCaptureService.this.entertainment;
                            String string = screenCaptureService2.getString(r14, new Object[]{lBoxLong, Boxing.boxInt((entertainmentArea2 == null || (channelIds = entertainmentArea2.getChannelIds()) == null) ? 0 : channelIds.length)});
                            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                            screenCaptureService.broadcastDiagnostic(string, "STREAM_OK");
                            sent = 0;
                            lastReport = now;
                        }
                        c00451.J$0 = sent;
                        c00451.J$1 = lastReport;
                        c00451.label = 1;
                        if (DelayKt.delay(20L, c00451) == obj) {
                            return obj;
                        }
                    } else {
                        return Unit.INSTANCE;
                    }
                } catch (Exception e) {
                    Log.e("TvHueSync", "Stream gonderme hatasi", e);
                    ScreenCaptureService screenCaptureService3 = ScreenCaptureService.this;
                    ScreenCaptureService screenCaptureService4 = ScreenCaptureService.this;
                    int r15 = R.string.diag_stream_error;
                    String message = e.getMessage();
                    if (message == null) {
                        message = e.getClass().getSimpleName();
                    }
                    String string2 = screenCaptureService4.getString(r15, new Object[]{message});
                    Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                    screenCaptureService3.broadcastDiagnostic(string2, "HUE_ERROR");
                }
            }
            return Unit.INSTANCE;
        }
    }

    private final void startStreamLoop() {
        Job job = this.streamJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.streamJob = BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new C00451(null), 3, null);
    }

    static /* synthetic */ void broadcastCaptureStatus$default(ScreenCaptureService screenCaptureService, int[] r1, String str, int r3, Object obj) {
        if ((r3 & 2) != 0) {
            str = "CAPTURE_OK";
        }
        screenCaptureService.broadcastCaptureStatus(r1, str);
    }

    private final void broadcastCaptureStatus(int[] rgb, String state) {
        Intent $this$broadcastCaptureStatus_u24lambda_u245 = new Intent(ACTION_CAPTURE_STATUS);
        $this$broadcastCaptureStatus_u24lambda_u245.putExtra(EXTRA_CAPTURE_OK, Intrinsics.areEqual(state, "CAPTURE_OK"));
        $this$broadcastCaptureStatus_u24lambda_u245.putExtra("capture_state", state);
        $this$broadcastCaptureStatus_u24lambda_u245.putExtra(EXTRA_R, rgb[0]);
        $this$broadcastCaptureStatus_u24lambda_u245.putExtra(EXTRA_G, rgb[1]);
        $this$broadcastCaptureStatus_u24lambda_u245.putExtra(EXTRA_B, rgb[2]);
        sendBroadcast($this$broadcastCaptureStatus_u24lambda_u245);
    }

    static /* synthetic */ void broadcastDiagnostic$default(ScreenCaptureService screenCaptureService, String str, String str2, int r3, Object obj) {
        if ((r3 & 2) != 0) {
            str2 = "DIAGNOSTIC";
        }
        screenCaptureService.broadcastDiagnostic(str, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void broadcastDiagnostic(String message, String state) {
        Intent $this$broadcastDiagnostic_u24lambda_u246 = new Intent(ACTION_CAPTURE_STATUS);
        $this$broadcastDiagnostic_u24lambda_u246.putExtra("capture_state", state);
        $this$broadcastDiagnostic_u24lambda_u246.putExtra(EXTRA_MESSAGE, message);
        $this$broadcastDiagnostic_u24lambda_u246.putExtra(EXTRA_R, 0);
        $this$broadcastDiagnostic_u24lambda_u246.putExtra(EXTRA_G, 0);
        $this$broadcastDiagnostic_u24lambda_u246.putExtra(EXTRA_B, 0);
        sendBroadcast($this$broadcastDiagnostic_u24lambda_u246);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void stopCaptureResources() {
        Job job = this.captureJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Job job2 = this.streamJob;
        if (job2 != null) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        HueEntertainmentClient hueEntertainmentClient = this.stream;
        if (hueEntertainmentClient != null) {
            hueEntertainmentClient.close();
        }
        this.stream = null;
        HueApiClient.EntertainmentArea area = this.entertainment;
        if (area != null) {
            BuildersKt__Builders_commonKt.launch$default(this.serviceScope, null, null, new ScreenCaptureService$stopCaptureResources$1$1(this, area, null), 3, null);
        }
        this.entertainment = null;
        this.captureJob = null;
        this.streamJob = null;
        this.latestZones = null;
        try {
            DisplayManager displayManager = this.displayManager;
            if (displayManager != null) {
                displayManager.unregisterDisplayListener(this.displayListener);
            }
        } catch (Exception e) {
            Log.w("TvHueSync", "displayListener unregister hatasi (yok sayiliyor)", e);
        }
        this.displayManager = null;
        VirtualDisplay virtualDisplay = this.virtualDisplay;
        if (virtualDisplay != null) {
            virtualDisplay.release();
        }
        this.virtualDisplay = null;
        ImageReader imageReader = this.imageReader;
        if (imageReader != null) {
            imageReader.close();
        }
        this.imageReader = null;
    }

    private final int max3(int[] rgb) {
        return Math.max(rgb[0], Math.max(rgb[1], rgb[2]));
    }

    private final Notification buildNotification() {
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel channel = new NotificationChannel(CHANNEL_ID, getString(R.string.notif_channel_name), 2);
            NotificationManager nm = (NotificationManager) getSystemService(NotificationManager.class);
            nm.createNotificationChannel(channel);
        }
        Intent stopIntent = new Intent(this, (Class<?>) MainActivity.class);
        PendingIntent pendingIntent = PendingIntent.getActivity(this, 0, stopIntent, 201326592);
        Notification notificationBuild = new Notification.Builder(this, CHANNEL_ID).setContentTitle(getString(R.string.notif_title)).setContentText(getString(R.string.notif_text)).setSmallIcon(android.R.drawable.ic_menu_view).setContentIntent(pendingIntent).setOngoing(true).build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        return notificationBuild;
    }

    @Override // android.app.Service
    public void onDestroy() {
        hasActiveProjection = false;
        Job job = this.captureJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        try {
            DisplayManager displayManager = this.displayManager;
            if (displayManager != null) {
                displayManager.unregisterDisplayListener(this.displayListener);
            }
        } catch (Exception e) {
            Log.w("TvHueSync", "displayListener unregister hatasi (yok sayiliyor)", e);
        }
        VirtualDisplay virtualDisplay = this.virtualDisplay;
        if (virtualDisplay != null) {
            virtualDisplay.release();
        }
        ImageReader imageReader = this.imageReader;
        if (imageReader != null) {
            imageReader.close();
        }
        stopCaptureResources();
        MediaProjection mediaProjection = this.mediaProjection;
        if (mediaProjection != null) {
            mediaProjection.stop();
        }
        super.onDestroy();
    }
}
