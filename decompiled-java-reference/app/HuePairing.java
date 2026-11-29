package com.tvhuesync.app;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HueModels.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/tvhuesync/app/HuePairing;", "", "bridgeIp", "", "username", "clientKey", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getBridgeIp", "()Ljava/lang/String;", "getClientKey", "getUsername", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final /* data */ class HuePairing {
    private final String bridgeIp;
    private final String clientKey;
    private final String username;

    public static /* synthetic */ HuePairing copy$default(HuePairing huePairing, String str, String str2, String str3, int r4, Object obj) {
        if ((r4 & 1) != 0) {
            str = huePairing.bridgeIp;
        }
        if ((r4 & 2) != 0) {
            str2 = huePairing.username;
        }
        if ((r4 & 4) != 0) {
            str3 = huePairing.clientKey;
        }
        return huePairing.copy(str, str2, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getBridgeIp() {
        return this.bridgeIp;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getUsername() {
        return this.username;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getClientKey() {
        return this.clientKey;
    }

    public final HuePairing copy(String bridgeIp, String username, String clientKey) {
        Intrinsics.checkNotNullParameter(bridgeIp, "bridgeIp");
        Intrinsics.checkNotNullParameter(username, "username");
        Intrinsics.checkNotNullParameter(clientKey, "clientKey");
        return new HuePairing(bridgeIp, username, clientKey);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HuePairing)) {
            return false;
        }
        HuePairing huePairing = (HuePairing) other;
        return Intrinsics.areEqual(this.bridgeIp, huePairing.bridgeIp) && Intrinsics.areEqual(this.username, huePairing.username) && Intrinsics.areEqual(this.clientKey, huePairing.clientKey);
    }

    public int hashCode() {
        return (((this.bridgeIp.hashCode() * 31) + this.username.hashCode()) * 31) + this.clientKey.hashCode();
    }

    public String toString() {
        return "HuePairing(bridgeIp=" + this.bridgeIp + ", username=" + this.username + ", clientKey=" + this.clientKey + ")";
    }

    public HuePairing(String bridgeIp, String username, String clientKey) {
        Intrinsics.checkNotNullParameter(bridgeIp, "bridgeIp");
        Intrinsics.checkNotNullParameter(username, "username");
        Intrinsics.checkNotNullParameter(clientKey, "clientKey");
        this.bridgeIp = bridgeIp;
        this.username = username;
        this.clientKey = clientKey;
    }

    public final String getBridgeIp() {
        return this.bridgeIp;
    }

    public final String getUsername() {
        return this.username;
    }

    public final String getClientKey() {
        return this.clientKey;
    }
}
