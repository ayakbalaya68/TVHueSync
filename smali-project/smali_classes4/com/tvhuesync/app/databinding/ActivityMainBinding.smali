.class public final Lcom/tvhuesync/app/databinding/ActivityMainBinding;
.super Ljava/lang/Object;
.source "ActivityMainBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnDiscover:Lcom/google/android/material/button/MaterialButton;

.field public final btnPair:Lcom/google/android/material/button/MaterialButton;

.field public final btnRefreshLights:Lcom/google/android/material/button/MaterialButton;

.field public final btnStartSync:Lcom/google/android/material/button/MaterialButton;

.field public final btnStopSync:Lcom/google/android/material/button/MaterialButton;

.field public final btnTestRed:Lcom/google/android/material/button/MaterialButton;

.field public final captureDiagnostic:Landroid/widget/TextView;

.field public final editBridgeIp:Landroid/widget/EditText;

.field public final hueDiagnostic:Landroid/widget/TextView;

.field public final lightsContainer:Lcom/google/android/material/chip/ChipGroup;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final statusText:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/google/android/material/chip/ChipGroup;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "rootView"    # Landroid/widget/FrameLayout;
    .param p2, "btnDiscover"    # Lcom/google/android/material/button/MaterialButton;
    .param p3, "btnPair"    # Lcom/google/android/material/button/MaterialButton;
    .param p4, "btnRefreshLights"    # Lcom/google/android/material/button/MaterialButton;
    .param p5, "btnStartSync"    # Lcom/google/android/material/button/MaterialButton;
    .param p6, "btnStopSync"    # Lcom/google/android/material/button/MaterialButton;
    .param p7, "btnTestRed"    # Lcom/google/android/material/button/MaterialButton;
    .param p8, "captureDiagnostic"    # Landroid/widget/TextView;
    .param p9, "editBridgeIp"    # Landroid/widget/EditText;
    .param p10, "hueDiagnostic"    # Landroid/widget/TextView;
    .param p11, "lightsContainer"    # Lcom/google/android/material/chip/ChipGroup;
    .param p12, "statusText"    # Landroid/widget/TextView;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->rootView:Landroid/widget/FrameLayout;

    .line 65
    iput-object p2, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnDiscover:Lcom/google/android/material/button/MaterialButton;

    .line 66
    iput-object p3, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnPair:Lcom/google/android/material/button/MaterialButton;

    .line 67
    iput-object p4, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnRefreshLights:Lcom/google/android/material/button/MaterialButton;

    .line 68
    iput-object p5, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnStartSync:Lcom/google/android/material/button/MaterialButton;

    .line 69
    iput-object p6, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnStopSync:Lcom/google/android/material/button/MaterialButton;

    .line 70
    iput-object p7, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->btnTestRed:Lcom/google/android/material/button/MaterialButton;

    .line 71
    iput-object p8, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->captureDiagnostic:Landroid/widget/TextView;

    .line 72
    iput-object p9, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->editBridgeIp:Landroid/widget/EditText;

    .line 73
    iput-object p10, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->hueDiagnostic:Landroid/widget/TextView;

    .line 74
    iput-object p11, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->lightsContainer:Lcom/google/android/material/chip/ChipGroup;

    .line 75
    iput-object p12, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->statusText:Landroid/widget/TextView;

    .line 76
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/tvhuesync/app/databinding/ActivityMainBinding;
    .locals 27
    .param p0, "rootView"    # Landroid/view/View;

    .line 105
    move-object/from16 v0, p0

    sget v1, Lcom/tvhuesync/app/R$id;->btnDiscover:I

    .line 106
    .local v1, "id":I
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/button/MaterialButton;

    .line 107
    .local v2, "btnDiscover":Lcom/google/android/material/button/MaterialButton;
    if-eqz v2, :cond_a

    .line 111
    sget v1, Lcom/tvhuesync/app/R$id;->btnPair:I

    .line 112
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/google/android/material/button/MaterialButton;

    .line 113
    .local v16, "btnPair":Lcom/google/android/material/button/MaterialButton;
    if-eqz v16, :cond_9

    .line 117
    sget v1, Lcom/tvhuesync/app/R$id;->btnRefreshLights:I

    .line 118
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/google/android/material/button/MaterialButton;

    .line 119
    .local v17, "btnRefreshLights":Lcom/google/android/material/button/MaterialButton;
    if-eqz v17, :cond_8

    .line 123
    sget v1, Lcom/tvhuesync/app/R$id;->btnStartSync:I

    .line 124
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Lcom/google/android/material/button/MaterialButton;

    .line 125
    .local v18, "btnStartSync":Lcom/google/android/material/button/MaterialButton;
    if-eqz v18, :cond_7

    .line 129
    sget v1, Lcom/tvhuesync/app/R$id;->btnStopSync:I

    .line 130
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Lcom/google/android/material/button/MaterialButton;

    .line 131
    .local v19, "btnStopSync":Lcom/google/android/material/button/MaterialButton;
    if-eqz v19, :cond_6

    .line 135
    sget v1, Lcom/tvhuesync/app/R$id;->btnTestRed:I

    .line 136
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Lcom/google/android/material/button/MaterialButton;

    .line 137
    .local v20, "btnTestRed":Lcom/google/android/material/button/MaterialButton;
    if-eqz v20, :cond_5

    .line 141
    sget v1, Lcom/tvhuesync/app/R$id;->captureDiagnostic:I

    .line 142
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Landroid/widget/TextView;

    .line 143
    .local v21, "captureDiagnostic":Landroid/widget/TextView;
    if-eqz v21, :cond_4

    .line 147
    sget v1, Lcom/tvhuesync/app/R$id;->editBridgeIp:I

    .line 148
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Landroid/widget/EditText;

    .line 149
    .local v22, "editBridgeIp":Landroid/widget/EditText;
    if-eqz v22, :cond_3

    .line 153
    sget v1, Lcom/tvhuesync/app/R$id;->hueDiagnostic:I

    .line 154
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Landroid/widget/TextView;

    .line 155
    .local v23, "hueDiagnostic":Landroid/widget/TextView;
    if-eqz v23, :cond_2

    .line 159
    sget v1, Lcom/tvhuesync/app/R$id;->lightsContainer:I

    .line 160
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/google/android/material/chip/ChipGroup;

    .line 161
    .local v24, "lightsContainer":Lcom/google/android/material/chip/ChipGroup;
    if-eqz v24, :cond_1

    .line 165
    sget v1, Lcom/tvhuesync/app/R$id;->statusText:I

    .line 166
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Landroid/widget/TextView;

    .line 167
    .local v25, "statusText":Landroid/widget/TextView;
    if-eqz v25, :cond_0

    .line 171
    new-instance v26, Lcom/tvhuesync/app/databinding/ActivityMainBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/FrameLayout;

    move-object/from16 v3, v26

    move-object v5, v2

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    move-object/from16 v9, v19

    move-object/from16 v10, v20

    move-object/from16 v11, v21

    move-object/from16 v12, v22

    move-object/from16 v13, v23

    move-object/from16 v14, v24

    move-object/from16 v15, v25

    invoke-direct/range {v3 .. v15}, Lcom/tvhuesync/app/databinding/ActivityMainBinding;-><init>(Landroid/widget/FrameLayout;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/google/android/material/chip/ChipGroup;Landroid/widget/TextView;)V

    return-object v26

    .line 168
    :cond_0
    goto :goto_0

    .line 162
    .end local v25    # "statusText":Landroid/widget/TextView;
    :cond_1
    goto :goto_0

    .line 156
    .end local v24    # "lightsContainer":Lcom/google/android/material/chip/ChipGroup;
    :cond_2
    goto :goto_0

    .line 150
    .end local v23    # "hueDiagnostic":Landroid/widget/TextView;
    :cond_3
    goto :goto_0

    .line 144
    .end local v22    # "editBridgeIp":Landroid/widget/EditText;
    :cond_4
    goto :goto_0

    .line 138
    .end local v21    # "captureDiagnostic":Landroid/widget/TextView;
    :cond_5
    goto :goto_0

    .line 132
    .end local v20    # "btnTestRed":Lcom/google/android/material/button/MaterialButton;
    :cond_6
    goto :goto_0

    .line 126
    .end local v19    # "btnStopSync":Lcom/google/android/material/button/MaterialButton;
    :cond_7
    goto :goto_0

    .line 120
    .end local v18    # "btnStartSync":Lcom/google/android/material/button/MaterialButton;
    :cond_8
    goto :goto_0

    .line 114
    .end local v17    # "btnRefreshLights":Lcom/google/android/material/button/MaterialButton;
    :cond_9
    goto :goto_0

    .line 108
    .end local v16    # "btnPair":Lcom/google/android/material/button/MaterialButton;
    :cond_a
    nop

    .line 175
    .end local v2    # "btnDiscover":Lcom/google/android/material/button/MaterialButton;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v2

    .line 176
    .local v2, "missingId":Ljava/lang/String;
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "Missing required view with ID: "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/tvhuesync/app/databinding/ActivityMainBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;

    .line 86
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/tvhuesync/app/databinding/ActivityMainBinding;

    move-result-object v0

    return-object v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/tvhuesync/app/databinding/ActivityMainBinding;
    .locals 2
    .param p0, "inflater"    # Landroid/view/LayoutInflater;
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "attachToParent"    # Z

    .line 92
    sget v0, Lcom/tvhuesync/app/R$layout;->activity_main:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 93
    .local v0, "root":Landroid/view/View;
    if-eqz p2, :cond_0

    .line 94
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 96
    :cond_0
    invoke-static {v0}, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->bind(Landroid/view/View;)Lcom/tvhuesync/app/databinding/ActivityMainBinding;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/tvhuesync/app/databinding/ActivityMainBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
