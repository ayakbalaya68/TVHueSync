package com.tvhuesync.app.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.chip.ChipGroup;
import com.tvhuesync.app.R;

/* JADX INFO: loaded from: classes4.dex */
public final class ActivityMainBinding implements ViewBinding {
    public final MaterialButton btnDiscover;
    public final MaterialButton btnPair;
    public final MaterialButton btnRefreshLights;
    public final MaterialButton btnStartSync;
    public final MaterialButton btnStopSync;
    public final MaterialButton btnTestRed;
    public final TextView captureDiagnostic;
    public final EditText editBridgeIp;
    public final TextView hueDiagnostic;
    public final ChipGroup lightsContainer;
    private final FrameLayout rootView;
    public final TextView statusText;

    private ActivityMainBinding(FrameLayout rootView, MaterialButton btnDiscover, MaterialButton btnPair, MaterialButton btnRefreshLights, MaterialButton btnStartSync, MaterialButton btnStopSync, MaterialButton btnTestRed, TextView captureDiagnostic, EditText editBridgeIp, TextView hueDiagnostic, ChipGroup lightsContainer, TextView statusText) {
        this.rootView = rootView;
        this.btnDiscover = btnDiscover;
        this.btnPair = btnPair;
        this.btnRefreshLights = btnRefreshLights;
        this.btnStartSync = btnStartSync;
        this.btnStopSync = btnStopSync;
        this.btnTestRed = btnTestRed;
        this.captureDiagnostic = captureDiagnostic;
        this.editBridgeIp = editBridgeIp;
        this.hueDiagnostic = hueDiagnostic;
        this.lightsContainer = lightsContainer;
        this.statusText = statusText;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static ActivityMainBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ActivityMainBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View root = inflater.inflate(R.layout.activity_main, parent, false);
        if (attachToParent) {
            parent.addView(root);
        }
        return bind(root);
    }

    public static ActivityMainBinding bind(View rootView) {
        int id = R.id.btnDiscover;
        MaterialButton btnDiscover = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
        if (btnDiscover != null) {
            id = R.id.btnPair;
            MaterialButton btnPair = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
            if (btnPair != null) {
                id = R.id.btnRefreshLights;
                MaterialButton btnRefreshLights = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
                if (btnRefreshLights != null) {
                    id = R.id.btnStartSync;
                    MaterialButton btnStartSync = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
                    if (btnStartSync != null) {
                        id = R.id.btnStopSync;
                        MaterialButton btnStopSync = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
                        if (btnStopSync != null) {
                            id = R.id.btnTestRed;
                            MaterialButton btnTestRed = (MaterialButton) ViewBindings.findChildViewById(rootView, id);
                            if (btnTestRed != null) {
                                id = R.id.captureDiagnostic;
                                TextView captureDiagnostic = (TextView) ViewBindings.findChildViewById(rootView, id);
                                if (captureDiagnostic != null) {
                                    id = R.id.editBridgeIp;
                                    EditText editBridgeIp = (EditText) ViewBindings.findChildViewById(rootView, id);
                                    if (editBridgeIp != null) {
                                        id = R.id.hueDiagnostic;
                                        TextView hueDiagnostic = (TextView) ViewBindings.findChildViewById(rootView, id);
                                        if (hueDiagnostic != null) {
                                            id = R.id.lightsContainer;
                                            ChipGroup lightsContainer = (ChipGroup) ViewBindings.findChildViewById(rootView, id);
                                            if (lightsContainer != null) {
                                                id = R.id.statusText;
                                                TextView statusText = (TextView) ViewBindings.findChildViewById(rootView, id);
                                                if (statusText != null) {
                                                    return new ActivityMainBinding((FrameLayout) rootView, btnDiscover, btnPair, btnRefreshLights, btnStartSync, btnStopSync, btnTestRed, captureDiagnostic, editBridgeIp, hueDiagnostic, lightsContainer, statusText);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        String missingId = rootView.getResources().getResourceName(id);
        throw new NullPointerException("Missing required view with ID: ".concat(missingId));
    }
}
