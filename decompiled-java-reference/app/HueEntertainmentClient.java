package com.tvhuesync.app;

import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.SocketException;
import java.security.SecureRandom;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import org.bouncycastle.tls.BasicTlsPSKIdentity;
import org.bouncycastle.tls.CipherSuite;
import org.bouncycastle.tls.DTLSClientProtocol;
import org.bouncycastle.tls.DTLSTransport;
import org.bouncycastle.tls.PSKTlsClient;
import org.bouncycastle.tls.ProtocolVersion;
import org.bouncycastle.tls.UDPTransport;
import org.bouncycastle.tls.crypto.impl.bc.BcTlsCrypto;

/* JADX INFO: compiled from: HueEntertainmentClient.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0015\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\u0012\n\u0000\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\u0012\u001a\u00020\u0011J\u0019\u0010\u0013\u001a\u00020\u00112\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\b0\u0015¢\u0006\u0002\u0010\u0016J\f\u0010\u0017\u001a\u00020\u0018*\u00020\u0003H\u0002R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Lcom/tvhuesync/app/HueEntertainmentClient;", "", "bridgeIp", "", "username", "clientKeyHex", "areaId", "channelIds", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)V", "dtls", "Lorg/bouncycastle/tls/DTLSTransport;", "sequence", "", "socket", "Ljava/net/DatagramSocket;", "close", "", "connectAndStart", "send", "colors", "", "([[I)V", "hexToBytes", "", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class HueEntertainmentClient {
    private final String areaId;
    private final String bridgeIp;
    private final int[] channelIds;
    private final String clientKeyHex;
    private DTLSTransport dtls;
    private int sequence;
    private DatagramSocket socket;
    private final String username;

    public HueEntertainmentClient(String bridgeIp, String username, String clientKeyHex, String areaId, int[] channelIds) {
        Intrinsics.checkNotNullParameter(bridgeIp, "bridgeIp");
        Intrinsics.checkNotNullParameter(username, "username");
        Intrinsics.checkNotNullParameter(clientKeyHex, "clientKeyHex");
        Intrinsics.checkNotNullParameter(areaId, "areaId");
        Intrinsics.checkNotNullParameter(channelIds, "channelIds");
        this.bridgeIp = bridgeIp;
        this.username = username;
        this.clientKeyHex = clientKeyHex;
        this.areaId = areaId;
        this.channelIds = channelIds;
    }

    public final void connectAndStart() throws SocketException {
        byte[] psk = hexToBytes(this.clientKeyHex);
        if (!(psk.length == 16)) {
            throw new IllegalArgumentException("Hue clientkey 16 byte olmali".toString());
        }
        final BcTlsCrypto crypto = new BcTlsCrypto(new SecureRandom());
        final BasicTlsPSKIdentity identity = new BasicTlsPSKIdentity(this.username, psk);
        PSKTlsClient pSKTlsClient = new PSKTlsClient(crypto, identity) { // from class: com.tvhuesync.app.HueEntertainmentClient$connectAndStart$client$1
            {
                super(crypto, identity);
            }

            @Override // org.bouncycastle.tls.PSKTlsClient, org.bouncycastle.tls.AbstractTlsPeer
            protected int[] getSupportedCipherSuites() {
                return new int[]{CipherSuite.TLS_PSK_WITH_AES_128_GCM_SHA256};
            }

            @Override // org.bouncycastle.tls.PSKTlsClient, org.bouncycastle.tls.AbstractTlsPeer
            protected ProtocolVersion[] getSupportedVersions() {
                ProtocolVersion DTLSv12 = ProtocolVersion.DTLSv12;
                Intrinsics.checkNotNullExpressionValue(DTLSv12, "DTLSv12");
                return new ProtocolVersion[]{DTLSv12};
            }

            @Override // org.bouncycastle.tls.AbstractTlsPeer, org.bouncycastle.tls.TlsPeer
            public boolean requiresExtendedMasterSecret() {
                return false;
            }
        };
        DatagramSocket s = new DatagramSocket();
        s.connect(InetAddress.getByName(this.bridgeIp), 2100);
        s.setSoTimeout(5000);
        this.socket = s;
        UDPTransport transport = new UDPTransport(s, 1500);
        this.dtls = new DTLSClientProtocol().connect(pSKTlsClient, transport);
    }

    public final synchronized void send(int[][] colors) {
        Intrinsics.checkNotNullParameter(colors, "colors");
        DTLSTransport t = this.dtls;
        if (t == null) {
            return;
        }
        byte[] area = this.areaId.getBytes(Charsets.US_ASCII);
        Intrinsics.checkNotNullExpressionValue(area, "getBytes(...)");
        if (area.length != 36) {
            return;
        }
        int count = Math.min(this.channelIds.length, colors.length);
        byte[] packet = new byte[(count * 7) + 52];
        byte[] header = "HueStream".getBytes(Charsets.US_ASCII);
        Intrinsics.checkNotNullExpressionValue(header, "getBytes(...)");
        System.arraycopy(header, 0, packet, 0, 9);
        int off = 2;
        packet[9] = 2;
        packet[10] = 0;
        int r8 = this.sequence;
        this.sequence = r8 + 1;
        int r11 = 255;
        packet[11] = (byte) (r8 & 255);
        packet[12] = 0;
        packet[13] = 0;
        packet[14] = 0;
        packet[15] = 0;
        System.arraycopy(area, 0, packet, 16, 36);
        int off2 = 52;
        int i = 0;
        while (i < count) {
            int off3 = off2 + 1;
            packet[off2] = (byte) (this.channelIds[i] & r11);
            int[] c = colors[i];
            int r = RangesKt.coerceIn(c[0], 0, r11) * 257;
            int g = RangesKt.coerceIn(c[1], 0, r11) * 257;
            int b = RangesKt.coerceIn(c[off], 0, r11) * 257;
            int off4 = off3 + 1;
            packet[off3] = (byte) (r >>> 8);
            int off5 = off4 + 1;
            packet[off4] = (byte) r;
            int off6 = off5 + 1;
            packet[off5] = (byte) (g >>> 8);
            int off7 = off6 + 1;
            packet[off6] = (byte) g;
            int off8 = off7 + 1;
            packet[off7] = (byte) (b >>> 8);
            packet[off8] = (byte) b;
            i++;
            off2 = off8 + 1;
            off = 2;
            r11 = 255;
        }
        int i2 = packet.length;
        t.send(packet, 0, i2);
    }

    public final void close() {
        Unit unit;
        Unit unit2;
        try {
            Result.Companion companion = Result.INSTANCE;
            HueEntertainmentClient $this$close_u24lambda_u241 = this;
            DTLSTransport dTLSTransport = $this$close_u24lambda_u241.dtls;
            if (dTLSTransport != null) {
                dTLSTransport.close();
                unit2 = Unit.INSTANCE;
            } else {
                unit2 = null;
            }
            Result.m163constructorimpl(unit2);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m163constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            HueEntertainmentClient $this$close_u24lambda_u242 = this;
            DatagramSocket datagramSocket = $this$close_u24lambda_u242.socket;
            if (datagramSocket != null) {
                datagramSocket.close();
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m163constructorimpl(unit);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m163constructorimpl(ResultKt.createFailure(th2));
        }
        this.dtls = null;
        this.socket = null;
    }

    private final byte[] hexToBytes(String $this$hexToBytes) {
        String clean = StringsKt.trim((CharSequence) $this$hexToBytes).toString();
        if (!(clean.length() % 2 == 0)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        int length = clean.length() / 2;
        byte[] bArr = new byte[length];
        for (int r2 = 0; r2 < length; r2++) {
            int r4 = r2 * 2;
            String strSubstring = clean.substring(r4, r4 + 2);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            bArr[r2] = (byte) Integer.parseInt(strSubstring, CharsKt.checkRadix(16));
        }
        return bArr;
    }
}
