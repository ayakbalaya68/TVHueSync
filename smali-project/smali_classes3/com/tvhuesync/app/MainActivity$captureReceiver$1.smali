.class public final Lcom/tvhuesync/app/MainActivity$captureReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tvhuesync/app/MainActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/tvhuesync/app/MainActivity$captureReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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
.field final synthetic this$0:Lcom/tvhuesync/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/tvhuesync/app/MainActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/tvhuesync/app/MainActivity;

    iput-object p1, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    .line 39
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 41
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, "com.tvhuesync.app.CAPTURE_STATUS"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 42
    :cond_1
    const-string v1, "capture_state"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAPTURE_OK"

    if-nez v1, :cond_2

    move-object v1, v2

    .line 43
    .local v1, "state":Ljava/lang/String;
    :cond_2
    const-string v3, "capture_r"

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 44
    .local v3, "r":I
    const-string v5, "capture_g"

    invoke-virtual {p2, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 45
    .local v5, "g":I
    const-string v6, "capture_b"

    invoke-virtual {p2, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 46
    .local v4, "b":I
    const-string v6, "diagnostic_message"

    invoke-virtual {p2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_3

    const-string v6, ""

    .line 47
    .local v6, "message":Ljava/lang/String;
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v7

    const-string v8, "captureDiagnostic"

    sparse-switch v7, :sswitch_data_0

    :goto_1
    goto/16 :goto_2

    :sswitch_0
    const-string v2, "CAPTURE_RECREATING"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_1

    :sswitch_1
    const-string v2, "CAPTURE_BLACK_TRANSIENT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 52
    :cond_4
    iget-object v2, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getCaptureDiagnostic$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_5

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_5
    iget-object v7, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v8, Lcom/tvhuesync/app/R$string;->diag_capture_black_transient:I

    invoke-virtual {v7, v8}, Lcom/tvhuesync/app/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 47
    :sswitch_2
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    .line 48
    :cond_6
    iget-object v2, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getCaptureDiagnostic$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_7

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_7
    iget-object v7, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v8, Lcom/tvhuesync/app/R$string;->diag_capture_active:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v10, v11}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/tvhuesync/app/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 47
    :sswitch_3
    const-string v2, "CAPTURE_BLACK_OR_PROTECTED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_1

    .line 50
    :cond_8
    iget-object v2, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getCaptureDiagnostic$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_9

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_9
    iget-object v7, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v8, Lcom/tvhuesync/app/R$string;->diag_capture_black_protected:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v10, v11}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lcom/tvhuesync/app/MainActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 47
    :sswitch_4
    const-string v2, "CAPTURE_RECREATED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto/16 :goto_1

    .line 54
    :cond_a
    iget-object v2, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getCaptureDiagnostic$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_b

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v0

    :cond_b
    iget-object v7, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    sget v8, Lcom/tvhuesync/app/R$string;->diag_capture_rebuilding_generic:I

    invoke-virtual {v7, v8}, Lcom/tvhuesync/app/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    :goto_2
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/tvhuesync/app/MainActivity$captureReceiver$1;->this$0:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v2}, Lcom/tvhuesync/app/MainActivity;->access$getHueDiagnostic$p(Lcom/tvhuesync/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_c

    const-string v2, "hueDiagnostic"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_c
    move-object v0, v2

    :goto_3
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    :cond_d
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x152638a4 -> :sswitch_4
        -0x139985b5 -> :sswitch_3
        -0x3cd7e6b -> :sswitch_2
        0x2d52d6f1 -> :sswitch_1
        0x705f34a5 -> :sswitch_0
    .end sparse-switch
.end method
