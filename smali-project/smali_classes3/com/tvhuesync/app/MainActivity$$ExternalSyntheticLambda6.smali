.class public final synthetic Lcom/tvhuesync/app/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/tvhuesync/app/HueLight;

.field public final synthetic f$1:Lcom/tvhuesync/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/tvhuesync/app/HueLight;Lcom/tvhuesync/app/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tvhuesync/app/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/tvhuesync/app/HueLight;

    iput-object p2, p0, Lcom/tvhuesync/app/MainActivity$$ExternalSyntheticLambda6;->f$1:Lcom/tvhuesync/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/tvhuesync/app/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/tvhuesync/app/HueLight;

    iget-object v1, p0, Lcom/tvhuesync/app/MainActivity$$ExternalSyntheticLambda6;->f$1:Lcom/tvhuesync/app/MainActivity;

    invoke-static {v0, v1, p1, p2}, Lcom/tvhuesync/app/MainActivity;->$r8$lambda$FdwrBbM5MRaDkX7fdJBigJPubG4(Lcom/tvhuesync/app/HueLight;Lcom/tvhuesync/app/MainActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
