package com.tvhuesync.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.media.projection.MediaProjectionConfig;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import androidx.lifecycle.LifecycleOwnerKt;
import com.google.android.material.chip.Chip;
import com.google.android.material.chip.ChipGroup;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import org.bouncycastle.tls.CipherSuite;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000o\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0010*\u0001\b\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u001f\u001a\u00020 H\u0002J\u0010\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0016J\b\u0010%\u001a\u00020 H\u0002J\u0018\u0010&\u001a\u00020 2\u0006\u0010'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u0015H\u0002J\u0012\u0010*\u001a\u00020 2\b\u0010+\u001a\u0004\u0018\u00010,H\u0014J\b\u0010-\u001a\u00020 H\u0014J\b\u0010.\u001a\u00020 H\u0002J\b\u0010/\u001a\u00020 H\u0002J\b\u00100\u001a\u00020 H\u0002J\b\u00101\u001a\u00020 H\u0002J\b\u00102\u001a\u00020 H\u0002J\b\u00103\u001a\u00020 H\u0002J\b\u00104\u001a\u00020 H\u0002J\u0010\u00105\u001a\u00020 2\u0006\u00106\u001a\u00020\u0004H\u0002J\b\u00107\u001a\u00020 H\u0002J\b\u00108\u001a\u00020 H\u0002J\u0010\u00109\u001a\u00020 2\u0006\u0010:\u001a\u00020\u0004H\u0002J\b\u0010;\u001a\u00020 H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\tR\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.¢\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00040\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u0017\u001a\u00020\u00188BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\u001c\u001a\u0004\b\u0019\u0010\u001aR\u000e\u0010\u001d\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006<"}, d2 = {"Lcom/tvhuesync/app/MainActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "()V", "bridgeIp", "", "captureDiagnostic", "Landroid/widget/TextView;", "captureReceiver", "com/tvhuesync/app/MainActivity$captureReceiver$1", "Lcom/tvhuesync/app/MainActivity$captureReceiver$1;", "clientKey", "editBridgeIp", "Landroid/widget/EditText;", "hueDiagnostic", "lights", "", "Lcom/tvhuesync/app/HueLight;", "lightsContainer", "Lcom/google/android/material/chip/ChipGroup;", "mediaProjectionLauncher", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "notifPermLauncher", "prefs", "Landroid/content/SharedPreferences;", "getPrefs", "()Landroid/content/SharedPreferences;", "prefs$delegate", "Lkotlin/Lazy;", "statusText", "username", "discoverBridge", "", "dispatchKeyEvent", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "ensureOverlayPermission", "launchCaptureService", "resultCode", "", "data", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "pairWithBridge", "pauseSyncKeepingPermission", "refreshLights", "renderLightCheckboxes", "requestCaptureAndStart", "resumeOrRequestSync", "saveSelectedLights", "sendServiceCommand", "action", "stopSync", "testRed", "toast", NotificationCompat.CATEGORY_MESSAGE, "updateStatus", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class MainActivity extends AppCompatActivity {
    private TextView captureDiagnostic;
    private EditText editBridgeIp;
    private TextView hueDiagnostic;
    private ChipGroup lightsContainer;
    private TextView statusText;

    /* JADX INFO: renamed from: prefs$delegate, reason: from kotlin metadata */
    private final Lazy prefs = LazyKt.lazy(new Function0<SharedPreferences>() { // from class: com.tvhuesync.app.MainActivity$prefs$2
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final SharedPreferences invoke() {
            return this.this$0.getSharedPreferences("tvhuesync", 0);
        }
    });
    private String bridgeIp = "";
    private String username = "";
    private String clientKey = "";
    private List<HueLight> lights = CollectionsKt.emptyList();
    private final MainActivity$captureReceiver$1 captureReceiver = new BroadcastReceiver() { // from class: com.tvhuesync.app.MainActivity$captureReceiver$1
        /* JADX WARN: Code duplicated, block: B:45:0x00e0  */
        /* JADX WARN: Code duplicated, block: B:47:0x00e8  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            TextView textView;
            TextView textView2 = null;
            if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, ScreenCaptureService.ACTION_CAPTURE_STATUS)) {
                String state = intent.getStringExtra("capture_state");
                if (state == null) {
                    state = "CAPTURE_OK";
                }
                int r = intent.getIntExtra(ScreenCaptureService.EXTRA_R, 0);
                int g = intent.getIntExtra(ScreenCaptureService.EXTRA_G, 0);
                int b = intent.getIntExtra(ScreenCaptureService.EXTRA_B, 0);
                String message = intent.getStringExtra(ScreenCaptureService.EXTRA_MESSAGE);
                if (message == null) {
                    message = "";
                }
                switch (state.hashCode()) {
                    case -354826404:
                        if (state.equals("CAPTURE_RECREATED")) {
                            textView = this.this$0.captureDiagnostic;
                            if (textView == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
                                textView = null;
                            }
                            textView.setText(this.this$0.getString(R.string.diag_capture_rebuilding_generic));
                        }
                        break;
                    case -328828341:
                        if (state.equals("CAPTURE_BLACK_OR_PROTECTED")) {
                            TextView textView3 = this.this$0.captureDiagnostic;
                            if (textView3 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
                                textView3 = null;
                            }
                            textView3.setText(this.this$0.getString(R.string.diag_capture_black_protected, new Object[]{Integer.valueOf(r), Integer.valueOf(g), Integer.valueOf(b)}));
                        }
                        break;
                    case -63798891:
                        if (state.equals("CAPTURE_OK")) {
                            TextView textView4 = this.this$0.captureDiagnostic;
                            if (textView4 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
                                textView4 = null;
                            }
                            textView4.setText(this.this$0.getString(R.string.diag_capture_active, new Object[]{Integer.valueOf(r), Integer.valueOf(g), Integer.valueOf(b)}));
                        }
                        break;
                    case 760403697:
                        if (state.equals("CAPTURE_BLACK_TRANSIENT")) {
                            TextView textView5 = this.this$0.captureDiagnostic;
                            if (textView5 == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
                                textView5 = null;
                            }
                            textView5.setText(this.this$0.getString(R.string.diag_capture_black_transient));
                        }
                        break;
                    case 1885287589:
                        if (state.equals("CAPTURE_RECREATING")) {
                            textView = this.this$0.captureDiagnostic;
                            if (textView == null) {
                                Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
                                textView = null;
                            }
                            textView.setText(this.this$0.getString(R.string.diag_capture_rebuilding_generic));
                        }
                        break;
                }
                if (!StringsKt.isBlank(message)) {
                    TextView textView6 = this.this$0.hueDiagnostic;
                    if (textView6 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("hueDiagnostic");
                    } else {
                        textView2 = textView6;
                    }
                    textView2.setText(message);
                }
            }
        }
    };
    private final ActivityResultLauncher<Intent> mediaProjectionLauncher = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda7
        @Override // androidx.activity.result.ActivityResultCallback
        public final void onActivityResult(Object obj) {
            MainActivity.mediaProjectionLauncher$lambda$0(this.f$0, (ActivityResult) obj);
        }
    });
    private final ActivityResultLauncher<String> notifPermLauncher = registerForActivityResult(new ActivityResultContracts.RequestPermission(), new ActivityResultCallback() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda8
        @Override // androidx.activity.result.ActivityResultCallback
        public final void onActivityResult(Object obj) {
            MainActivity.notifPermLauncher$lambda$1(((Boolean) obj).booleanValue());
        }
    });

    /* JADX INFO: Access modifiers changed from: private */
    public final SharedPreferences getPrefs() {
        Object value = this.prefs.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (SharedPreferences) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void mediaProjectionLauncher$lambda$0(MainActivity this$0, ActivityResult result) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(result, "result");
        if (result.getResultCode() == -1 && result.getData() != null) {
            int resultCode = result.getResultCode();
            Intent data = result.getData();
            Intrinsics.checkNotNull(data);
            this$0.launchCaptureService(resultCode, data);
            return;
        }
        String string = this$0.getString(R.string.toast_capture_permission_denied);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        this$0.toast(string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void notifPermLauncher$lambda$1(boolean it) {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        View viewFindViewById = findViewById(R.id.statusText);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.statusText = (TextView) viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.editBridgeIp);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.editBridgeIp = (EditText) viewFindViewById2;
        View viewFindViewById3 = findViewById(R.id.lightsContainer);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.lightsContainer = (ChipGroup) viewFindViewById3;
        View viewFindViewById4 = findViewById(R.id.captureDiagnostic);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.captureDiagnostic = (TextView) viewFindViewById4;
        View viewFindViewById5 = findViewById(R.id.hueDiagnostic);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById5, "findViewById(...)");
        this.hueDiagnostic = (TextView) viewFindViewById5;
        String string = getPrefs().getString("bridge_ip", "");
        if (string == null) {
            string = "";
        }
        this.bridgeIp = string;
        String string2 = getPrefs().getString("username", "");
        if (string2 == null) {
            string2 = "";
        }
        this.username = string2;
        String string3 = getPrefs().getString("client_key", "");
        this.clientKey = string3 != null ? string3 : "";
        if (this.bridgeIp.length() > 0) {
            EditText editText = this.editBridgeIp;
            if (editText == null) {
                Intrinsics.throwUninitializedPropertyAccessException("editBridgeIp");
                editText = null;
            }
            editText.setText(this.bridgeIp);
        }
        updateStatus();
        ensureOverlayPermission();
        ((Button) findViewById(R.id.btnDiscover)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$2(this.f$0, view);
            }
        });
        ((Button) findViewById(R.id.btnPair)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$3(this.f$0, view);
            }
        });
        ((Button) findViewById(R.id.btnRefreshLights)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$4(this.f$0, view);
            }
        });
        ((Button) findViewById(R.id.btnStartSync)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$5(this.f$0, view);
            }
        });
        ((Button) findViewById(R.id.btnStopSync)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$6(this.f$0, view);
            }
        });
        ((Button) findViewById(R.id.btnTestRed)).setOnClickListener(new View.OnClickListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.onCreate$lambda$7(this.f$0, view);
            }
        });
        ContextCompat.registerReceiver(this, this.captureReceiver, new IntentFilter(ScreenCaptureService.ACTION_CAPTURE_STATUS), 4);
        if (Build.VERSION.SDK_INT >= 33) {
            this.notifPermLauncher.launch("android.permission.POST_NOTIFICATIONS");
        }
        if (this.username.length() > 0) {
            if (this.bridgeIp.length() > 0) {
                refreshLights();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$2(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.discoverBridge();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.pairWithBridge();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$4(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.refreshLights();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$5(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.requestCaptureAndStart();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$6(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.stopSync();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$7(MainActivity this$0, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.testRed();
    }

    private final void ensureOverlayPermission() {
        if (!Settings.canDrawOverlays(this)) {
            startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
        }
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.MainActivity$discoverBridge$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.MainActivity$discoverBridge$1", f = "MainActivity.kt", i = {}, l = {126}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MainActivity.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            AnonymousClass1 anonymousClass1;
            Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    anonymousClass1 = this;
                    anonymousClass1.label = 1;
                    Object objDiscoverBridges = HueApiClient.INSTANCE.discoverBridges(anonymousClass1);
                    if (objDiscoverBridges == obj) {
                        return obj;
                    }
                    $result = objDiscoverBridges;
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    anonymousClass1 = this;
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            List bridges = (List) $result;
            if (!bridges.isEmpty()) {
                MainActivity.this.bridgeIp = ((HueBridge) CollectionsKt.first(bridges)).getIp();
                EditText editText = MainActivity.this.editBridgeIp;
                if (editText == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("editBridgeIp");
                    editText = null;
                }
                editText.setText(MainActivity.this.bridgeIp);
                MainActivity mainActivity = MainActivity.this;
                String string = MainActivity.this.getString(R.string.toast_bridge_found, new Object[]{MainActivity.this.bridgeIp});
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                mainActivity.toast(string);
            } else {
                MainActivity mainActivity2 = MainActivity.this;
                String string2 = MainActivity.this.getString(R.string.toast_bridge_not_found);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                mainActivity2.toast(string2);
            }
            MainActivity.this.updateStatus();
            return Unit.INSTANCE;
        }
    }

    private final void discoverBridge() {
        TextView textView = this.statusText;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        textView.setText(getString(R.string.status_searching_bridge));
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new AnonymousClass1(null), 3, null);
    }

    private final void pairWithBridge() {
        EditText editText = this.editBridgeIp;
        if (editText == null) {
            Intrinsics.throwUninitializedPropertyAccessException("editBridgeIp");
            editText = null;
        }
        String ip = StringsKt.trim((CharSequence) editText.getText().toString()).toString();
        if (ip.length() == 0) {
            String string = getString(R.string.toast_enter_ip_first);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            toast(string);
            return;
        }
        this.bridgeIp = ip;
        TextView textView = this.statusText;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        textView.setText(getString(R.string.status_connecting_press_button));
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C00411(null), 3, null);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.MainActivity$pairWithBridge$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.MainActivity$pairWithBridge$1", f = "MainActivity.kt", i = {0, 1, 1}, l = {CipherSuite.TLS_DH_RSA_WITH_SEED_CBC_SHA, CipherSuite.TLS_DHE_RSA_WITH_SEED_CBC_SHA}, m = "invokeSuspend", n = {"attempts", "result", "attempts"}, s = {"I$0", "L$0", "I$0"})
    static final class C00411 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int I$0;
        Object L$0;
        int label;

        C00411(Continuation<? super C00411> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MainActivity.this.new C00411(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00411) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:10:0x0030  */
        /* JADX WARN: Code duplicated, block: B:18:0x0056  */
        /* JADX WARN: Code duplicated, block: B:20:0x0068 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:21:0x0069  */
        /* JADX WARN: Code duplicated, block: B:23:0x0074  */
        /* JADX WARN: Code duplicated, block: B:26:0x007e  */
        /* JADX WARN: Code duplicated, block: B:27:0x00d7  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x0069 -> B:22:0x006f). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0074 -> B:9:0x002e). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            C00411 c00411;
            HuePairing result;
            int attempts;
            C00411 c00412;
            Object obj;
            Object $result2;
            HuePairing result2;
            HuePairing result3;
            int attempts2;
            Object $result3 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    c00411 = this;
                    result = null;
                    attempts = 0;
                    if (result == null || attempts >= 15) {
                        if (result != null) {
                            MainActivity.this.username = result.getUsername();
                            MainActivity.this.clientKey = result.getClientKey();
                            MainActivity.this.getPrefs().edit().putString("bridge_ip", MainActivity.this.bridgeIp).putString("username", MainActivity.this.username).putString("client_key", MainActivity.this.clientKey).apply();
                            MainActivity mainActivity = MainActivity.this;
                            String string = MainActivity.this.getString(R.string.toast_pairing_success);
                            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                            mainActivity.toast(string);
                            MainActivity.this.refreshLights();
                        } else {
                            MainActivity mainActivity2 = MainActivity.this;
                            String string2 = MainActivity.this.getString(R.string.toast_pairing_failed);
                            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                            mainActivity2.toast(string2);
                        }
                        MainActivity.this.updateStatus();
                        return Unit.INSTANCE;
                    }
                    c00411.L$0 = null;
                    c00411.I$0 = attempts;
                    c00411.label = 1;
                    Object objRegisterUser = HueApiClient.INSTANCE.registerUser(MainActivity.this.bridgeIp, c00411);
                    if (objRegisterUser == $result3) {
                        return $result3;
                    }
                    Object obj2 = $result3;
                    $result2 = $result;
                    $result = objRegisterUser;
                    c00412 = c00411;
                    obj = obj2;
                    result2 = (HuePairing) $result;
                    if (result2 == null) {
                        c00412.L$0 = result2;
                        c00412.I$0 = attempts;
                        c00412.label = 2;
                        if (DelayKt.delay(2000L, c00412) == obj) {
                            return obj;
                        }
                        int r8 = attempts;
                        result3 = result2;
                        $result = $result2;
                        $result3 = obj;
                        c00411 = c00412;
                        attempts2 = r8;
                        HuePairing huePairing = result3;
                        attempts = attempts2 + 1;
                        result = huePairing;
                    } else {
                        C00411 c00413 = c00412;
                        result = result2;
                        $result = $result2;
                        $result3 = obj;
                        c00411 = c00413;
                    }
                    if (result == null) {
                    }
                    if (result != null) {
                        MainActivity.this.username = result.getUsername();
                        MainActivity.this.clientKey = result.getClientKey();
                        MainActivity.this.getPrefs().edit().putString("bridge_ip", MainActivity.this.bridgeIp).putString("username", MainActivity.this.username).putString("client_key", MainActivity.this.clientKey).apply();
                        MainActivity mainActivity3 = MainActivity.this;
                        String string3 = MainActivity.this.getString(R.string.toast_pairing_success);
                        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                        mainActivity3.toast(string3);
                        MainActivity.this.refreshLights();
                    } else {
                        MainActivity mainActivity4 = MainActivity.this;
                        String string4 = MainActivity.this.getString(R.string.toast_pairing_failed);
                        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                        mainActivity4.toast(string4);
                    }
                    MainActivity.this.updateStatus();
                    return Unit.INSTANCE;
                case 1:
                    int attempts3 = this.I$0;
                    ResultKt.throwOnFailure($result);
                    attempts = attempts3;
                    c00412 = this;
                    obj = $result3;
                    $result2 = $result;
                    result2 = (HuePairing) $result;
                    if (result2 == null) {
                        c00412.L$0 = result2;
                        c00412.I$0 = attempts;
                        c00412.label = 2;
                        if (DelayKt.delay(2000L, c00412) == obj) {
                            return obj;
                        }
                        int r9 = attempts;
                        result3 = result2;
                        $result = $result2;
                        $result3 = obj;
                        c00411 = c00412;
                        attempts2 = r9;
                        HuePairing huePairing2 = result3;
                        attempts = attempts2 + 1;
                        result = huePairing2;
                    } else {
                        C00411 c00414 = c00412;
                        result = result2;
                        $result = $result2;
                        $result3 = obj;
                        c00411 = c00414;
                    }
                    if (result == null) {
                        break;
                    }
                    if (result != null) {
                        MainActivity.this.username = result.getUsername();
                        MainActivity.this.clientKey = result.getClientKey();
                        MainActivity.this.getPrefs().edit().putString("bridge_ip", MainActivity.this.bridgeIp).putString("username", MainActivity.this.username).putString("client_key", MainActivity.this.clientKey).apply();
                        MainActivity mainActivity5 = MainActivity.this;
                        String string5 = MainActivity.this.getString(R.string.toast_pairing_success);
                        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
                        mainActivity5.toast(string5);
                        MainActivity.this.refreshLights();
                    } else {
                        MainActivity mainActivity6 = MainActivity.this;
                        String string6 = MainActivity.this.getString(R.string.toast_pairing_failed);
                        Intrinsics.checkNotNullExpressionValue(string6, "getString(...)");
                        mainActivity6.toast(string6);
                    }
                    MainActivity.this.updateStatus();
                    return Unit.INSTANCE;
                case 2:
                    c00411 = this;
                    attempts2 = c00411.I$0;
                    result3 = (HuePairing) c00411.L$0;
                    ResultKt.throwOnFailure($result);
                    HuePairing huePairing3 = result3;
                    attempts = attempts2 + 1;
                    result = huePairing3;
                    if (result == null) {
                        break;
                    }
                    if (result != null) {
                        MainActivity.this.username = result.getUsername();
                        MainActivity.this.clientKey = result.getClientKey();
                        MainActivity.this.getPrefs().edit().putString("bridge_ip", MainActivity.this.bridgeIp).putString("username", MainActivity.this.username).putString("client_key", MainActivity.this.clientKey).apply();
                        MainActivity mainActivity7 = MainActivity.this;
                        String string7 = MainActivity.this.getString(R.string.toast_pairing_success);
                        Intrinsics.checkNotNullExpressionValue(string7, "getString(...)");
                        mainActivity7.toast(string7);
                        MainActivity.this.refreshLights();
                    } else {
                        MainActivity mainActivity8 = MainActivity.this;
                        String string8 = MainActivity.this.getString(R.string.toast_pairing_failed);
                        Intrinsics.checkNotNullExpressionValue(string8, "getString(...)");
                        mainActivity8.toast(string8);
                    }
                    MainActivity.this.updateStatus();
                    return Unit.INSTANCE;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshLights() {
        if (!(this.bridgeIp.length() == 0)) {
            if (!(this.username.length() == 0)) {
                if (!(this.clientKey.length() == 0)) {
                    BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new C00421(null), 3, null);
                    return;
                }
            }
        }
        String string = getString(R.string.toast_must_pair_first);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        toast(string);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.MainActivity$refreshLights$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.MainActivity$refreshLights$1", f = "MainActivity.kt", i = {}, l = {CipherSuite.TLS_RSA_PSK_WITH_AES_128_CBC_SHA256}, m = "invokeSuspend", n = {}, s = {})
    static final class C00421 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        int label;

        C00421(Continuation<? super C00421> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return MainActivity.this.new C00421(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C00421) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object $result) {
            C00421 c00421;
            MainActivity mainActivity;
            Object obj = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    c00421 = this;
                    mainActivity = MainActivity.this;
                    HueApiClient hueApiClient = HueApiClient.INSTANCE;
                    String str = MainActivity.this.bridgeIp;
                    String str2 = MainActivity.this.username;
                    final MainActivity mainActivity2 = MainActivity.this;
                    c00421.L$0 = mainActivity;
                    c00421.label = 1;
                    Object lights = hueApiClient.getLights(str, str2, new Function1<String, String>() { // from class: com.tvhuesync.app.MainActivity.refreshLights.1.1
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public final String invoke(String id) {
                            Intrinsics.checkNotNullParameter(id, "id");
                            String string = mainActivity2.getString(R.string.light_fallback_name, new Object[]{id});
                            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                            return string;
                        }
                    }, c00421);
                    if (lights == obj) {
                        return obj;
                    }
                    $result = lights;
                    break;
                case 1:
                    MainActivity mainActivity3 = (MainActivity) this.L$0;
                    ResultKt.throwOnFailure($result);
                    mainActivity = mainActivity3;
                    c00421 = this;
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mainActivity.lights = (List) $result;
            MainActivity.this.renderLightCheckboxes();
            MainActivity mainActivity4 = MainActivity.this;
            String string = MainActivity.this.getString(R.string.toast_lights_found, new Object[]{Boxing.boxInt(MainActivity.this.lights.size())});
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            mainActivity4.toast(string);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void renderLightCheckboxes() {
        ChipGroup chipGroup = this.lightsContainer;
        if (chipGroup == null) {
            Intrinsics.throwUninitializedPropertyAccessException("lightsContainer");
            chipGroup = null;
        }
        chipGroup.removeAllViews();
        Set<String> stringSet = getPrefs().getStringSet("selected_lights", SetsKt.emptySet());
        if (stringSet == null) {
            stringSet = SetsKt.emptySet();
        }
        ContextThemeWrapper chipContext = new ContextThemeWrapper(this, R.style.Widget_TvHueSync_Chip);
        for (final HueLight light : this.lights) {
            Chip chip = new Chip(chipContext);
            chip.setText(light.getName());
            chip.setCheckable(true);
            chip.setClickable(true);
            chip.setFocusable(true);
            chip.setChecked(stringSet.contains(light.getId()));
            chip.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.tvhuesync.app.MainActivity$$ExternalSyntheticLambda6
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    MainActivity.renderLightCheckboxes$lambda$8(light, this, compoundButton, z);
                }
            });
            light.setSelected(chip.isChecked());
            ChipGroup chipGroup2 = this.lightsContainer;
            if (chipGroup2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("lightsContainer");
                chipGroup2 = null;
            }
            chipGroup2.addView(chip);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderLightCheckboxes$lambda$8(HueLight light, MainActivity this$0, CompoundButton compoundButton, boolean isChecked) {
        Intrinsics.checkNotNullParameter(light, "$light");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        light.setSelected(isChecked);
        this$0.saveSelectedLights();
    }

    private final void saveSelectedLights() {
        Iterable $this$filter$iv = this.lights;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            HueLight it = (HueLight) element$iv$iv;
            if (it.getSelected()) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable $this$map$iv = (List) destination$iv$iv;
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            HueLight it2 = (HueLight) item$iv$iv;
            destination$iv$iv2.add(it2.getId());
        }
        getPrefs().edit().putStringSet("selected_lights", CollectionsKt.toSet((List) destination$iv$iv2)).apply();
    }

    private final void requestCaptureAndStart() {
        Iterable $this$filter$iv = this.lights;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            HueLight it = (HueLight) element$iv$iv;
            if (it.getSelected()) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable $this$map$iv = (List) destination$iv$iv;
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            HueLight it2 = (HueLight) item$iv$iv;
            destination$iv$iv2.add(it2.getId());
        }
        List selectedIds = (List) destination$iv$iv2;
        if (!(this.bridgeIp.length() == 0)) {
            if (!(this.username.length() == 0)) {
                if (!(this.clientKey.length() == 0)) {
                    if (selectedIds.isEmpty()) {
                        String string = getString(R.string.toast_no_lights_selected);
                        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                        toast(string);
                    }
                    Object systemService = getSystemService("media_projection");
                    Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.media.projection.MediaProjectionManager");
                    MediaProjectionManager projectionManager = (MediaProjectionManager) systemService;
                    Intent captureIntent = Build.VERSION.SDK_INT >= 34 ? projectionManager.createScreenCaptureIntent(MediaProjectionConfig.createConfigForDefaultDisplay()) : projectionManager.createScreenCaptureIntent();
                    Intrinsics.checkNotNull(captureIntent);
                    this.mediaProjectionLauncher.launch(captureIntent);
                    return;
                }
            }
        }
        String string2 = getString(R.string.toast_must_pair_first);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        toast(string2);
    }

    private final void launchCaptureService(int resultCode, Intent data) {
        Iterable $this$filter$iv = this.lights;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            HueLight it = (HueLight) element$iv$iv;
            if (it.getSelected()) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable $this$map$iv = (List) destination$iv$iv;
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            HueLight it2 = (HueLight) item$iv$iv;
            destination$iv$iv2.add(it2.getId());
        }
        ArrayList<String> arrayList = new ArrayList<>((List) destination$iv$iv2);
        Intent serviceIntent = new Intent(this, (Class<?>) ScreenCaptureService.class);
        serviceIntent.putExtra(ScreenCaptureService.EXTRA_RESULT_CODE, resultCode);
        serviceIntent.putExtra(ScreenCaptureService.EXTRA_RESULT_DATA, data);
        serviceIntent.putExtra(ScreenCaptureService.EXTRA_BRIDGE_IP, this.bridgeIp);
        serviceIntent.putExtra(ScreenCaptureService.EXTRA_USERNAME, this.username);
        serviceIntent.putExtra(ScreenCaptureService.EXTRA_CLIENT_KEY, this.clientKey);
        serviceIntent.putStringArrayListExtra(ScreenCaptureService.EXTRA_LIGHT_IDS, arrayList);
        if (Build.VERSION.SDK_INT >= 26) {
            startForegroundService(serviceIntent);
        } else {
            startService(serviceIntent);
        }
        getPrefs().edit().putBoolean("sync_running", true).apply();
        TextView textView = this.statusText;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        textView.setText(getString(R.string.status_sync_running, new Object[]{Integer.valueOf(arrayList.size())}));
        String string = getString(R.string.toast_sync_started);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        toast(string);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.core.app.ComponentActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        if (event.getAction() == 0 && event.getKeyCode() == 4057) {
            boolean running = getPrefs().getBoolean("sync_running", false);
            if (running) {
                pauseSyncKeepingPermission();
                return true;
            }
            resumeOrRequestSync();
            return true;
        }
        boolean running2 = super.dispatchKeyEvent(event);
        return running2;
    }

    private final void pauseSyncKeepingPermission() {
        getPrefs().edit().putBoolean("sync_running", false).apply();
        sendServiceCommand(ScreenCaptureService.ACTION_PAUSE_CAPTURE);
        TextView textView = this.statusText;
        TextView textView2 = null;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        textView.setText(getString(R.string.status_sync_paused));
        TextView textView3 = this.captureDiagnostic;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
        } else {
            textView2 = textView3;
        }
        textView2.setText(getString(R.string.diag_capture_paused));
    }

    private final void resumeOrRequestSync() {
        if (ScreenCaptureService.INSTANCE.getHasActiveProjection()) {
            getPrefs().edit().putBoolean("sync_running", true).apply();
            sendServiceCommand(ScreenCaptureService.ACTION_RESUME_CAPTURE);
            TextView textView = this.statusText;
            if (textView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("statusText");
                textView = null;
            }
            textView.setText(getString(R.string.status_sync_resumed));
            String string = getString(R.string.toast_sync_resumed);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            toast(string);
            return;
        }
        requestCaptureAndStart();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        try {
            Result.Companion companion = Result.INSTANCE;
            MainActivity $this$onDestroy_u24lambda_u2416 = this;
            $this$onDestroy_u24lambda_u2416.unregisterReceiver($this$onDestroy_u24lambda_u2416.captureReceiver);
            Result.m163constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m163constructorimpl(ResultKt.createFailure(th));
        }
        super.onDestroy();
    }

    private final void testRed() {
        sendServiceCommand(ScreenCaptureService.ACTION_TEST_RED);
        TextView textView = this.hueDiagnostic;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("hueDiagnostic");
            textView = null;
        }
        textView.setText(getString(R.string.diag_test_red_sent));
    }

    private final void sendServiceCommand(String action) {
        startService(new Intent(this, (Class<?>) ScreenCaptureService.class).setAction(action));
    }

    private final void stopSync() {
        getPrefs().edit().putBoolean("sync_running", false).apply();
        stopService(new Intent(this, (Class<?>) ScreenCaptureService.class));
        TextView textView = this.statusText;
        TextView textView2 = null;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        textView.setText(getString(R.string.status_sync_stopped));
        TextView textView3 = this.captureDiagnostic;
        if (textView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("captureDiagnostic");
            textView3 = null;
        }
        textView3.setText(getString(R.string.diag_capture_stopped));
        TextView textView4 = this.hueDiagnostic;
        if (textView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("hueDiagnostic");
        } else {
            textView2 = textView4;
        }
        textView2.setText(getString(R.string.diag_hue_stopped));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateStatus() {
        String string;
        TextView textView = this.statusText;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("statusText");
            textView = null;
        }
        if (this.username.length() > 0) {
            string = getString(R.string.status_paired, new Object[]{this.bridgeIp});
        } else {
            string = this.bridgeIp.length() > 0 ? getString(R.string.status_bridge_found_waiting_pair, new Object[]{this.bridgeIp}) : getString(R.string.status_waiting);
        }
        textView.setText(string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toast(String msg) {
        Toast.makeText(this, msg, 1).show();
    }
}
