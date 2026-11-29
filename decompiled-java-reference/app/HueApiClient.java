package com.tvhuesync.app;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: HueApiClient.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0006\bÆ\u0002\u0018\u00002\u00020\u0001:\u0002$%B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007H\u0086@¢\u0006\u0002\u0010\tJ$\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\u00072\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0086@¢\u0006\u0002\u0010\u000fJ:\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\u00072\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\r2\u0014\b\u0002\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u0014H\u0086@¢\u0006\u0002\u0010\u0015J.\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\r2\b\u0010\u0019\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0002J\b\u0010\u001a\u001a\u00020\u001bH\u0002J\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0006\u0010\f\u001a\u00020\rH\u0086@¢\u0006\u0002\u0010\u001eJ.\u0010\u001f\u001a\u00020 2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010!\u001a\u00020\r2\u0006\u0010\"\u001a\u00020 H\u0086@¢\u0006\u0002\u0010#R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006&"}, d2 = {"Lcom/tvhuesync/app/HueApiClient;", "", "()V", "CONNECT_TIMEOUT_MS", "", "READ_TIMEOUT_MS", "discoverBridges", "", "Lcom/tvhuesync/app/HueBridge;", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getEntertainmentAreas", "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;", "bridgeIp", "", "applicationKey", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getLights", "Lcom/tvhuesync/app/HueLight;", "username", "fallbackName", "Lkotlin/Function1;", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "httpRequest", "urlString", "method", "body", "insecureSocketFactory", "Ljavax/net/ssl/SSLSocketFactory;", "registerUser", "Lcom/tvhuesync/app/HuePairing;", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "startEntertainment", "", "areaId", "start", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "EntertainmentArea", "EntertainmentChannel", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class HueApiClient {
    private static final int CONNECT_TIMEOUT_MS = 4000;
    public static final HueApiClient INSTANCE = new HueApiClient();
    private static final int READ_TIMEOUT_MS = 5000;

    private HueApiClient() {
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.HueApiClient$discoverBridges$2, reason: invalid class name */
    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/tvhuesync/app/HueBridge;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.HueApiClient$discoverBridges$2", f = "HueApiClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends HueBridge>>, Object> {
        int label;

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends HueBridge>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<HueBridge>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<HueBridge>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    try {
                        String response = HueApiClient.httpRequest$default(HueApiClient.INSTANCE, "https://discovery.meethue.com", "GET", null, null, 8, null);
                        JSONArray arr = new JSONArray(response);
                        Iterable $this$map$iv = RangesKt.until(0, arr.length());
                        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
                        Iterator<Integer> it = $this$map$iv.iterator();
                        while (it.hasNext()) {
                            int item$iv$iv = ((IntIterator) it).nextInt();
                            JSONObject obj2 = arr.getJSONObject(item$iv$iv);
                            String string = obj2.getString("internalipaddress");
                            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                            destination$iv$iv.add(new HueBridge(string, obj2.optString("id")));
                        }
                        return (List) destination$iv$iv;
                    } catch (Exception e) {
                        return CollectionsKt.emptyList();
                    }
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object discoverBridges(Continuation<? super List<HueBridge>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(null), continuation);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.HueApiClient$registerUser$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "Lcom/tvhuesync/app/HuePairing;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.HueApiClient$registerUser$2", f = "HueApiClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00392 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super HuePairing>, Object> {
        final /* synthetic */ String $bridgeIp;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00392(String str, Continuation<? super C00392> continuation) {
            super(2, continuation);
            this.$bridgeIp = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00392(this.$bridgeIp, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super HuePairing> continuation) {
            return ((C00392) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    try {
                        String body = new JSONObject().put("devicetype", "tvhuesync#android").put("generateclientkey", true).toString();
                        Intrinsics.checkNotNullExpressionValue(body, "toString(...)");
                        JSONArray arr = new JSONArray(HueApiClient.httpRequest$default(HueApiClient.INSTANCE, "https://" + this.$bridgeIp + "/api", "POST", body, null, 8, null));
                        JSONObject jSONObjectOptJSONObject = arr.optJSONObject(0);
                        JSONObject success = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("success") : null;
                        if (success == null) {
                            return null;
                        }
                        String username = success.optString("username");
                        String clientKey = success.optString("clientkey");
                        Intrinsics.checkNotNull(username);
                        if (StringsKt.isBlank(username)) {
                            return null;
                        }
                        Intrinsics.checkNotNull(clientKey);
                        if (StringsKt.isBlank(clientKey)) {
                            return null;
                        }
                        return new HuePairing(this.$bridgeIp, username, clientKey);
                    } catch (Exception e) {
                        return null;
                    }
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object registerUser(String bridgeIp, Continuation<? super HuePairing> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00392(bridgeIp, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object getLights$default(HueApiClient hueApiClient, String str, String str2, Function1 function1, Continuation continuation, int r5, Object obj) {
        if ((r5 & 4) != 0) {
            function1 = new Function1<String, String>() { // from class: com.tvhuesync.app.HueApiClient.getLights.2
                @Override // kotlin.jvm.functions.Function1
                public final String invoke(String it) {
                    Intrinsics.checkNotNullParameter(it, "it");
                    return "Light " + it;
                }
            };
        }
        return hueApiClient.getLights(str, str2, function1, continuation);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.HueApiClient$getLights$3, reason: invalid class name */
    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/tvhuesync/app/HueLight;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.HueApiClient$getLights$3", f = "HueApiClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends HueLight>>, Object> {
        final /* synthetic */ String $bridgeIp;
        final /* synthetic */ Function1<String, String> $fallbackName;
        final /* synthetic */ String $username;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass3(String str, String str2, Function1<? super String, String> function1, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$bridgeIp = str;
            this.$username = str2;
            this.$fallbackName = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$bridgeIp, this.$username, this.$fallbackName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends HueLight>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<HueLight>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<HueLight>> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    try {
                        final JSONObject obj2 = new JSONObject(HueApiClient.httpRequest$default(HueApiClient.INSTANCE, "https://" + this.$bridgeIp + "/api/" + this.$username + "/lights", "GET", null, null, 8, null));
                        Iterator<String> itKeys = obj2.keys();
                        Intrinsics.checkNotNullExpressionValue(itKeys, "keys(...)");
                        Sequence sequenceAsSequence = SequencesKt.asSequence(itKeys);
                        final Function1<String, String> function1 = this.$fallbackName;
                        return SequencesKt.toList(SequencesKt.map(sequenceAsSequence, new Function1<String, HueLight>() { // from class: com.tvhuesync.app.HueApiClient.getLights.3.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public final HueLight invoke(String id) {
                                Intrinsics.checkNotNull(id);
                                String strOptString = obj2.getJSONObject(id).optString("name", function1.invoke(id));
                                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                return new HueLight(id, strOptString, false, 4, null);
                            }
                        }));
                    } catch (Exception e) {
                        return CollectionsKt.emptyList();
                    }
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object getLights(String bridgeIp, String username, Function1<? super String, String> function1, Continuation<? super List<HueLight>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass3(bridgeIp, username, function1, null), continuation);
    }

    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0006\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, d2 = {"Lcom/tvhuesync/app/HueApiClient$EntertainmentChannel;", "", "id", "", "x", "", "(ID)V", "getId", "()I", "getX", "()D", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final /* data */ class EntertainmentChannel {
        private final int id;
        private final double x;

        public static /* synthetic */ EntertainmentChannel copy$default(EntertainmentChannel entertainmentChannel, int r1, double d, int r4, Object obj) {
            if ((r4 & 1) != 0) {
                r1 = entertainmentChannel.id;
            }
            if ((r4 & 2) != 0) {
                d = entertainmentChannel.x;
            }
            return entertainmentChannel.copy(r1, d);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getX() {
            return this.x;
        }

        public final EntertainmentChannel copy(int id, double x) {
            return new EntertainmentChannel(id, x);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof EntertainmentChannel)) {
                return false;
            }
            EntertainmentChannel entertainmentChannel = (EntertainmentChannel) other;
            return this.id == entertainmentChannel.id && Double.compare(this.x, entertainmentChannel.x) == 0;
        }

        public int hashCode() {
            return (Integer.hashCode(this.id) * 31) + Double.hashCode(this.x);
        }

        public String toString() {
            return "EntertainmentChannel(id=" + this.id + ", x=" + this.x + ")";
        }

        public EntertainmentChannel(int id, double x) {
            this.id = id;
            this.x = x;
        }

        public final int getId() {
            return this.id;
        }

        public final double getX() {
            return this.x;
        }
    }

    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\u0002\u0010\bJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J-\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\t\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u000b\u0010\fR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001c"}, d2 = {"Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;", "", "id", "", "name", "channels", "", "Lcom/tvhuesync/app/HueApiClient$EntertainmentChannel;", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "channelIds", "", "getChannelIds", "()[I", "getChannels", "()Ljava/util/List;", "getId", "()Ljava/lang/String;", "getName", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final /* data */ class EntertainmentArea {
        private final List<EntertainmentChannel> channels;
        private final String id;
        private final String name;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ EntertainmentArea copy$default(EntertainmentArea entertainmentArea, String str, String str2, List list, int r4, Object obj) {
            if ((r4 & 1) != 0) {
                str = entertainmentArea.id;
            }
            if ((r4 & 2) != 0) {
                str2 = entertainmentArea.name;
            }
            if ((r4 & 4) != 0) {
                list = entertainmentArea.channels;
            }
            return entertainmentArea.copy(str, str2, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final List<EntertainmentChannel> component3() {
            return this.channels;
        }

        public final EntertainmentArea copy(String id, String name, List<EntertainmentChannel> channels) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(channels, "channels");
            return new EntertainmentArea(id, name, channels);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof EntertainmentArea)) {
                return false;
            }
            EntertainmentArea entertainmentArea = (EntertainmentArea) other;
            return Intrinsics.areEqual(this.id, entertainmentArea.id) && Intrinsics.areEqual(this.name, entertainmentArea.name) && Intrinsics.areEqual(this.channels, entertainmentArea.channels);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.channels.hashCode();
        }

        public String toString() {
            return "EntertainmentArea(id=" + this.id + ", name=" + this.name + ", channels=" + this.channels + ")";
        }

        public EntertainmentArea(String id, String name, List<EntertainmentChannel> channels) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(channels, "channels");
            this.id = id;
            this.name = name;
            this.channels = channels;
        }

        public final List<EntertainmentChannel> getChannels() {
            return this.channels;
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final int[] getChannelIds() {
            Iterable $this$map$iv = this.channels;
            Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
            for (Object item$iv$iv : $this$map$iv) {
                EntertainmentChannel it = (EntertainmentChannel) item$iv$iv;
                destination$iv$iv.add(Integer.valueOf(it.getId()));
            }
            return CollectionsKt.toIntArray((List) destination$iv$iv);
        }
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.HueApiClient$getEntertainmentAreas$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"}, d2 = {"<anonymous>", "", "Lcom/tvhuesync/app/HueApiClient$EntertainmentArea;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.HueApiClient$getEntertainmentAreas$2", f = "HueApiClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00372 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends EntertainmentArea>>, Object> {
        final /* synthetic */ String $applicationKey;
        final /* synthetic */ String $bridgeIp;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00372(String str, String str2, Continuation<? super C00372> continuation) {
            super(2, continuation);
            this.$bridgeIp = str;
            this.$applicationKey = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00372(this.$bridgeIp, this.$applicationKey, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends EntertainmentArea>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<EntertainmentArea>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<EntertainmentArea>> continuation) {
            return ((C00372) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    C00372 c00372 = this;
                    Object $result = obj;
                    try {
                        JSONObject obj2 = new JSONObject(HueApiClient.INSTANCE.httpRequest("https://" + c00372.$bridgeIp + "/clip/v2/resource/entertainment_configuration", "GET", null, c00372.$applicationKey));
                        JSONArray jSONArrayOptJSONArray = obj2.optJSONArray("data");
                        try {
                            if (jSONArrayOptJSONArray == null) {
                                return CollectionsKt.emptyList();
                            }
                            JSONArray data = jSONArrayOptJSONArray;
                            List $this$invokeSuspend_u24lambda_u242 = CollectionsKt.createListBuilder();
                            int i = 0;
                            int length = data.length();
                            while (i < length) {
                                JSONObject area = data.getJSONObject(i);
                                JSONArray channels = area.optJSONArray("channels");
                                if (channels == null) {
                                    channels = new JSONArray();
                                } else {
                                    Intrinsics.checkNotNull(channels);
                                }
                                List $this$invokeSuspend_u24lambda_u242_u24lambda_u240 = CollectionsKt.createListBuilder();
                                int j = 0;
                                int length2 = channels.length();
                                while (j < length2) {
                                    JSONObject ch = channels.getJSONObject(j);
                                    int r16 = length2;
                                    C00372 c00373 = c00372;
                                    try {
                                        int id = ch.optInt("channel_id", j);
                                        Object $result2 = $result;
                                        try {
                                            JSONObject pos = ch.optJSONObject("position");
                                            double x = pos != null ? pos.optDouble("x", j) : j;
                                            $this$invokeSuspend_u24lambda_u242_u24lambda_u240.add(new EntertainmentChannel(id, x));
                                            j++;
                                            $result = $result2;
                                            length2 = r16;
                                            c00372 = c00373;
                                            data = data;
                                            $this$invokeSuspend_u24lambda_u242 = $this$invokeSuspend_u24lambda_u242;
                                        } catch (Exception e) {
                                        }
                                    } catch (Exception e2) {
                                    }
                                }
                                C00372 c00374 = c00372;
                                Object $result3 = $result;
                                JSONArray data2 = data;
                                List list = $this$invokeSuspend_u24lambda_u242;
                                Iterable $this$sortedBy$iv = CollectionsKt.build($this$invokeSuspend_u24lambda_u242_u24lambda_u240);
                                List parsed = CollectionsKt.sortedWith($this$sortedBy$iv, new Comparator() { // from class: com.tvhuesync.app.HueApiClient$getEntertainmentAreas$2$invokeSuspend$lambda$2$$inlined$sortedBy$1
                                    /* JADX WARN: Multi-variable type inference failed */
                                    @Override // java.util.Comparator
                                    public final int compare(T t, T t2) {
                                        HueApiClient.EntertainmentChannel it = (HueApiClient.EntertainmentChannel) t;
                                        HueApiClient.EntertainmentChannel it2 = (HueApiClient.EntertainmentChannel) t2;
                                        return ComparisonsKt.compareValues(Double.valueOf(it.getX()), Double.valueOf(it2.getX()));
                                    }
                                });
                                if (!parsed.isEmpty()) {
                                    String strOptString = area.optString("id");
                                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                    String strOptString2 = area.optString("name", "Entertainment");
                                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                    $this$invokeSuspend_u24lambda_u242.add(new EntertainmentArea(strOptString, strOptString2, parsed));
                                }
                                i++;
                                $result = $result3;
                                c00372 = c00374;
                                data = data2;
                                $this$invokeSuspend_u24lambda_u242 = list;
                            }
                            return CollectionsKt.build($this$invokeSuspend_u24lambda_u242);
                        } catch (Exception e3) {
                        }
                    } catch (Exception e4) {
                    }
                    return CollectionsKt.emptyList();
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object getEntertainmentAreas(String bridgeIp, String applicationKey, Continuation<? super List<EntertainmentArea>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00372(bridgeIp, applicationKey, null), continuation);
    }

    /* JADX INFO: renamed from: com.tvhuesync.app.HueApiClient$startEntertainment$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: HueApiClient.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 9, 0}, xi = 48)
    @DebugMetadata(c = "com.tvhuesync.app.HueApiClient$startEntertainment$2", f = "HueApiClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C00402 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ String $applicationKey;
        final /* synthetic */ String $areaId;
        final /* synthetic */ String $bridgeIp;
        final /* synthetic */ boolean $start;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00402(boolean z, String str, String str2, String str3, Continuation<? super C00402> continuation) {
            super(2, continuation);
            this.$start = z;
            this.$bridgeIp = str;
            this.$areaId = str2;
            this.$applicationKey = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00402(this.$start, this.$bridgeIp, this.$areaId, this.$applicationKey, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C00402) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    boolean z = false;
                    try {
                        String body = new JSONObject().put("action", this.$start ? "start" : "stop").toString();
                        Intrinsics.checkNotNullExpressionValue(body, "toString(...)");
                        String response = HueApiClient.INSTANCE.httpRequest("https://" + this.$bridgeIp + "/clip/v2/resource/entertainment_configuration/" + this.$areaId, "PUT", body, this.$applicationKey);
                        if (!StringsKt.isBlank(response)) {
                            z = true;
                        }
                    } catch (Exception e) {
                    }
                    return Boxing.boxBoolean(z);
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object startEntertainment(String bridgeIp, String applicationKey, String areaId, boolean start, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00402(start, bridgeIp, areaId, applicationKey, null), continuation);
    }

    static /* synthetic */ String httpRequest$default(HueApiClient hueApiClient, String str, String str2, String str3, String str4, int r5, Object obj) throws IOException {
        if ((r5 & 8) != 0) {
            str4 = null;
        }
        return hueApiClient.httpRequest(str, str2, str3, str4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String httpRequest(String urlString, String method, String body, String applicationKey) throws IOException {
        URLConnection uRLConnectionOpenConnection = new URL(urlString).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection conn = (HttpURLConnection) uRLConnectionOpenConnection;
        boolean z = false;
        if ((conn instanceof HttpsURLConnection) && StringsKt.contains$default((CharSequence) urlString, (CharSequence) "192.168.", false, 2, (Object) null)) {
            ((HttpsURLConnection) conn).setSSLSocketFactory(insecureSocketFactory());
            ((HttpsURLConnection) conn).setHostnameVerifier(new HostnameVerifier() { // from class: com.tvhuesync.app.HueApiClient$$ExternalSyntheticLambda0
                @Override // javax.net.ssl.HostnameVerifier
                public final boolean verify(String str, SSLSession sSLSession) {
                    return HueApiClient.httpRequest$lambda$0(str, sSLSession);
                }
            });
        }
        conn.setRequestMethod(method);
        conn.setConnectTimeout(CONNECT_TIMEOUT_MS);
        conn.setReadTimeout(READ_TIMEOUT_MS);
        conn.setRequestProperty("Accept", "application/json");
        String str = applicationKey;
        if (!(str == null || StringsKt.isBlank(str))) {
            conn.setRequestProperty("hue-application-key", applicationKey);
        }
        if (body != null) {
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/json");
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(conn.getOutputStream());
            try {
                OutputStreamWriter it = outputStreamWriter;
                it.write(body);
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(outputStreamWriter, null);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(outputStreamWriter, th);
                    throw th2;
                }
            }
        }
        int code = conn.getResponseCode();
        InputStream stream = 200 <= code && code < 300 ? conn.getInputStream() : conn.getErrorStream();
        if (stream == null) {
            return "";
        }
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(stream));
        try {
            BufferedReader it2 = bufferedReader;
            String result = TextStreamsKt.readText(it2);
            CloseableKt.closeFinally(bufferedReader, null);
            conn.disconnect();
            if (200 <= code && code < 300) {
                z = true;
            }
            if (z) {
                return result;
            }
            throw new IOException("HTTP " + code + ": " + result);
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                CloseableKt.closeFinally(bufferedReader, th3);
                throw th4;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean httpRequest$lambda$0(String str, SSLSession sSLSession) {
        return true;
    }

    private final SSLSocketFactory insecureSocketFactory() throws NoSuchAlgorithmException, KeyManagementException {
        TrustManager[] trustAll = {new X509TrustManager() { // from class: com.tvhuesync.app.HueApiClient$insecureSocketFactory$trustAll$1
            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] chain, String authType) {
                Intrinsics.checkNotNullParameter(chain, "chain");
                Intrinsics.checkNotNullParameter(authType, "authType");
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] chain, String authType) {
                Intrinsics.checkNotNullParameter(chain, "chain");
                Intrinsics.checkNotNullParameter(authType, "authType");
            }
        }};
        SSLContext context = SSLContext.getInstance("TLS");
        context.init(null, trustAll, new SecureRandom());
        SSLSocketFactory socketFactory = context.getSocketFactory();
        Intrinsics.checkNotNullExpressionValue(socketFactory, "getSocketFactory(...)");
        return socketFactory;
    }
}
