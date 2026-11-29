package com.tvhuesync.app;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HueModels.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u001f\u0010\u000b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u000f\u001a\u00020\u0010HÖ\u0001J\t\u0010\u0011\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/tvhuesync/app/HueBridge;", "", "ip", "", "id", "(Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getIp", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final /* data */ class HueBridge {
    private final String id;
    private final String ip;

    public static /* synthetic */ HueBridge copy$default(HueBridge hueBridge, String str, String str2, int r3, Object obj) {
        if ((r3 & 1) != 0) {
            str = hueBridge.ip;
        }
        if ((r3 & 2) != 0) {
            str2 = hueBridge.id;
        }
        return hueBridge.copy(str, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getIp() {
        return this.ip;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getId() {
        return this.id;
    }

    public final HueBridge copy(String ip, String id) {
        Intrinsics.checkNotNullParameter(ip, "ip");
        return new HueBridge(ip, id);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof HueBridge)) {
            return false;
        }
        HueBridge hueBridge = (HueBridge) other;
        return Intrinsics.areEqual(this.ip, hueBridge.ip) && Intrinsics.areEqual(this.id, hueBridge.id);
    }

    public int hashCode() {
        return (this.ip.hashCode() * 31) + (this.id == null ? 0 : this.id.hashCode());
    }

    public String toString() {
        return "HueBridge(ip=" + this.ip + ", id=" + this.id + ")";
    }

    public HueBridge(String ip, String id) {
        Intrinsics.checkNotNullParameter(ip, "ip");
        this.ip = ip;
        this.id = id;
    }

    public /* synthetic */ HueBridge(String str, String str2, int r3, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (r3 & 2) != 0 ? null : str2);
    }

    public final String getIp() {
        return this.ip;
    }

    public final String getId() {
        return this.id;
    }
}
