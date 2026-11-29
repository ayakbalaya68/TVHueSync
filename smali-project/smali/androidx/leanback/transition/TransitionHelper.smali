.class public final Landroidx/leanback/transition/TransitionHelper;
.super Ljava/lang/Object;
.source "TransitionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/leanback/transition/TransitionHelper$TransitionStub;
    }
.end annotation


# static fields
.field public static final FADE_IN:I = 0x1

.field public static final FADE_OUT:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    return-void
.end method

.method public static addSharedElement(Landroid/app/FragmentTransaction;Landroid/view/View;Ljava/lang/String;)V
    .locals 0
    .param p0, "ft"    # Landroid/app/FragmentTransaction;
    .param p1, "view"    # Landroid/view/View;
    .param p2, "transitionName"    # Ljava/lang/String;

    .line 418
    nop

    .line 419
    invoke-virtual {p0, p1, p2}, Landroid/app/FragmentTransaction;->addSharedElement(Landroid/view/View;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 421
    return-void
.end method

.method public static addTarget(Ljava/lang/Object;Landroid/view/View;)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "view"    # Landroid/view/View;

    .line 377
    nop

    .line 378
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1}, Landroid/transition/Transition;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 380
    return-void
.end method

.method public static addTransition(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p0, "transitionSet"    # Ljava/lang/Object;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 223
    nop

    .line 224
    move-object v0, p0

    check-cast v0, Landroid/transition/TransitionSet;

    move-object v1, p1

    check-cast v1, Landroid/transition/Transition;

    invoke-virtual {v0, v1}, Landroid/transition/TransitionSet;->addTransition(Landroid/transition/Transition;)Landroid/transition/TransitionSet;

    .line 226
    return-void
.end method

.method public static addTransitionListener(Ljava/lang/Object;Landroidx/leanback/transition/TransitionListener;)V
    .locals 2
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "listener"    # Landroidx/leanback/transition/TransitionListener;

    .line 291
    if-nez p1, :cond_0

    .line 292
    return-void

    .line 294
    :cond_0
    nop

    .line 295
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    .line 296
    .local v0, "t":Landroid/transition/Transition;
    new-instance v1, Landroidx/leanback/transition/TransitionHelper$1;

    invoke-direct {v1, p1}, Landroidx/leanback/transition/TransitionHelper$1;-><init>(Landroidx/leanback/transition/TransitionListener;)V

    iput-object v1, p1, Landroidx/leanback/transition/TransitionListener;->mImpl:Ljava/lang/Object;

    .line 322
    iget-object v1, p1, Landroidx/leanback/transition/TransitionListener;->mImpl:Ljava/lang/Object;

    check-cast v1, Landroid/transition/Transition$TransitionListener;

    invoke-virtual {v0, v1}, Landroid/transition/Transition;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 323
    .end local v0    # "t":Landroid/transition/Transition;
    nop

    .line 330
    return-void
.end method

.method public static beginDelayedTransition(Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 1
    .param p0, "sceneRoot"    # Landroid/view/ViewGroup;
    .param p1, "transitionObject"    # Ljava/lang/Object;

    .line 440
    nop

    .line 441
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    .line 442
    .local v0, "transition":Landroid/transition/Transition;
    invoke-static {p0, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 444
    .end local v0    # "transition":Landroid/transition/Transition;
    return-void
.end method

.method public static createAutoTransition()Ljava/lang/Object;
    .locals 1

    .line 277
    nop

    .line 278
    new-instance v0, Landroid/transition/AutoTransition;

    invoke-direct {v0}, Landroid/transition/AutoTransition;-><init>()V

    return-object v0
.end method

.method public static createChangeBounds(Z)Ljava/lang/Object;
    .locals 1
    .param p0, "reparent"    # Z

    .line 153
    nop

    .line 154
    new-instance v0, Landroidx/leanback/transition/CustomChangeBounds;

    invoke-direct {v0}, Landroidx/leanback/transition/CustomChangeBounds;-><init>()V

    .line 155
    .local v0, "changeBounds":Landroidx/leanback/transition/CustomChangeBounds;
    invoke-virtual {v0, p0}, Landroidx/leanback/transition/CustomChangeBounds;->setReparent(Z)V

    .line 156
    return-object v0
.end method

.method public static createChangeTransform()Ljava/lang/Object;
    .locals 1

    .line 162
    nop

    .line 163
    new-instance v0, Landroid/transition/ChangeTransform;

    invoke-direct {v0}, Landroid/transition/ChangeTransform;-><init>()V

    return-object v0
.end method

.method public static createDefaultInterpolator(Landroid/content/Context;)Ljava/lang/Object;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 383
    nop

    .line 384
    const v0, 0x10c000f

    invoke-static {p0, v0}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v0

    return-object v0
.end method

.method public static createFadeAndShortSlide(I)Ljava/lang/Object;
    .locals 1
    .param p0, "edge"    # I

    .line 424
    nop

    .line 425
    new-instance v0, Landroidx/leanback/transition/FadeAndShortSlide;

    invoke-direct {v0, p0}, Landroidx/leanback/transition/FadeAndShortSlide;-><init>(I)V

    return-object v0
.end method

.method public static createFadeAndShortSlide(IF)Ljava/lang/Object;
    .locals 1
    .param p0, "edge"    # I
    .param p1, "distance"    # F

    .line 431
    nop

    .line 432
    new-instance v0, Landroidx/leanback/transition/FadeAndShortSlide;

    invoke-direct {v0, p0}, Landroidx/leanback/transition/FadeAndShortSlide;-><init>(I)V

    .line 433
    .local v0, "slide":Landroidx/leanback/transition/FadeAndShortSlide;
    invoke-virtual {v0, p1}, Landroidx/leanback/transition/FadeAndShortSlide;->setDistance(F)V

    .line 434
    return-object v0
.end method

.method public static createFadeTransition(I)Ljava/lang/Object;
    .locals 1
    .param p0, "fadeMode"    # I

    .line 284
    nop

    .line 285
    new-instance v0, Landroid/transition/Fade;

    invoke-direct {v0, p0}, Landroid/transition/Fade;-><init>(I)V

    return-object v0
.end method

.method public static createScale()Ljava/lang/Object;
    .locals 1

    .line 213
    nop

    .line 214
    new-instance v0, Landroid/transition/ChangeTransform;

    invoke-direct {v0}, Landroid/transition/ChangeTransform;-><init>()V

    return-object v0
.end method

.method public static createScene(Landroid/view/ViewGroup;Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 1
    .param p0, "sceneRoot"    # Landroid/view/ViewGroup;
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 144
    nop

    .line 145
    new-instance v0, Landroid/transition/Scene;

    invoke-direct {v0, p0}, Landroid/transition/Scene;-><init>(Landroid/view/ViewGroup;)V

    .line 146
    .local v0, "scene":Landroid/transition/Scene;
    invoke-virtual {v0, p1}, Landroid/transition/Scene;->setEnterAction(Ljava/lang/Runnable;)V

    .line 147
    return-object v0
.end method

.method public static createSlide(I)Ljava/lang/Object;
    .locals 1
    .param p0, "slideEdge"    # I

    .line 204
    nop

    .line 205
    new-instance v0, Landroidx/leanback/transition/SlideKitkat;

    invoke-direct {v0}, Landroidx/leanback/transition/SlideKitkat;-><init>()V

    .line 206
    .local v0, "slide":Landroidx/leanback/transition/SlideKitkat;
    invoke-virtual {v0, p0}, Landroidx/leanback/transition/SlideKitkat;->setSlideEdge(I)V

    .line 207
    return-object v0
.end method

.method public static createTransitionSet(Z)Ljava/lang/Object;
    .locals 1
    .param p0, "sequential"    # Z

    .line 194
    nop

    .line 195
    new-instance v0, Landroid/transition/TransitionSet;

    invoke-direct {v0}, Landroid/transition/TransitionSet;-><init>()V

    .line 196
    .local v0, "set":Landroid/transition/TransitionSet;
    invoke-virtual {v0, p0}, Landroid/transition/TransitionSet;->setOrdering(I)Landroid/transition/TransitionSet;

    .line 198
    return-object v0
.end method

.method public static exclude(Ljava/lang/Object;IZ)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetId"    # I
    .param p2, "exclude"    # Z

    .line 229
    nop

    .line 230
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->excludeTarget(IZ)Landroid/transition/Transition;

    .line 232
    return-void
.end method

.method public static exclude(Ljava/lang/Object;Landroid/view/View;Z)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetView"    # Landroid/view/View;
    .param p2, "exclude"    # Z

    .line 235
    nop

    .line 236
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->excludeTarget(Landroid/view/View;Z)Landroid/transition/Transition;

    .line 238
    return-void
.end method

.method public static excludeChildren(Ljava/lang/Object;IZ)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetId"    # I
    .param p2, "exclude"    # Z

    .line 241
    nop

    .line 242
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->excludeChildren(IZ)Landroid/transition/Transition;

    .line 244
    return-void
.end method

.method public static excludeChildren(Ljava/lang/Object;Landroid/view/View;Z)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetView"    # Landroid/view/View;
    .param p2, "exclude"    # Z

    .line 247
    nop

    .line 248
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->excludeChildren(Landroid/view/View;Z)Landroid/transition/Transition;

    .line 250
    return-void
.end method

.method public static getEnterTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 104
    nop

    .line 105
    invoke-virtual {p0}, Landroid/view/Window;->getEnterTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getExitTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 130
    nop

    .line 131
    invoke-virtual {p0}, Landroid/view/Window;->getExitTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getReenterTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 137
    nop

    .line 138
    invoke-virtual {p0}, Landroid/view/Window;->getReenterTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getReturnTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 117
    nop

    .line 118
    invoke-virtual {p0}, Landroid/view/Window;->getReturnTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getSharedElementEnterTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 64
    nop

    .line 65
    invoke-virtual {p0}, Landroid/view/Window;->getSharedElementEnterTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getSharedElementExitTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 90
    nop

    .line 91
    invoke-virtual {p0}, Landroid/view/Window;->getSharedElementExitTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getSharedElementReenterTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 97
    nop

    .line 98
    invoke-virtual {p0}, Landroid/view/Window;->getSharedElementReenterTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static getSharedElementReturnTransition(Landroid/view/Window;)Ljava/lang/Object;
    .locals 1
    .param p0, "window"    # Landroid/view/Window;

    .line 77
    nop

    .line 78
    invoke-virtual {p0}, Landroid/view/Window;->getSharedElementReturnTransition()Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static include(Ljava/lang/Object;I)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetId"    # I

    .line 253
    nop

    .line 254
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1}, Landroid/transition/Transition;->addTarget(I)Landroid/transition/Transition;

    .line 256
    return-void
.end method

.method public static include(Ljava/lang/Object;Landroid/view/View;)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "targetView"    # Landroid/view/View;

    .line 259
    nop

    .line 260
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1}, Landroid/transition/Transition;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 262
    return-void
.end method

.method public static loadTransition(Landroid/content/Context;I)Ljava/lang/Object;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "resId"    # I

    .line 391
    nop

    .line 392
    invoke-static {p0}, Landroid/transition/TransitionInflater;->from(Landroid/content/Context;)Landroid/transition/TransitionInflater;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/transition/TransitionInflater;->inflateTransition(I)Landroid/transition/Transition;

    move-result-object v0

    return-object v0
.end method

.method public static removeTransitionListener(Ljava/lang/Object;Landroidx/leanback/transition/TransitionListener;)V
    .locals 2
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "listener"    # Landroidx/leanback/transition/TransitionListener;

    .line 333
    nop

    .line 334
    if-eqz p1, :cond_1

    iget-object v0, p1, Landroidx/leanback/transition/TransitionListener;->mImpl:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_0

    .line 337
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    .line 338
    .local v0, "t":Landroid/transition/Transition;
    iget-object v1, p1, Landroidx/leanback/transition/TransitionListener;->mImpl:Ljava/lang/Object;

    check-cast v1, Landroid/transition/Transition$TransitionListener;

    invoke-virtual {v0, v1}, Landroid/transition/Transition;->removeListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 339
    const/4 v1, 0x0

    iput-object v1, p1, Landroidx/leanback/transition/TransitionListener;->mImpl:Ljava/lang/Object;

    .line 340
    .end local v0    # "t":Landroid/transition/Transition;
    nop

    .line 346
    return-void

    .line 335
    :cond_1
    :goto_0
    return-void
.end method

.method public static runTransition(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p0, "scene"    # Ljava/lang/Object;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 349
    nop

    .line 350
    move-object v0, p0

    check-cast v0, Landroid/transition/Scene;

    move-object v1, p1

    check-cast v1, Landroid/transition/Transition;

    invoke-static {v0, v1}, Landroid/transition/TransitionManager;->go(Landroid/transition/Scene;Landroid/transition/Transition;)V

    .line 368
    return-void
.end method

.method public static setChangeBoundsDefaultStartDelay(Ljava/lang/Object;I)V
    .locals 1
    .param p0, "changeBounds"    # Ljava/lang/Object;
    .param p1, "startDelay"    # I

    .line 188
    nop

    .line 189
    move-object v0, p0

    check-cast v0, Landroidx/leanback/transition/CustomChangeBounds;

    invoke-virtual {v0, p1}, Landroidx/leanback/transition/CustomChangeBounds;->setDefaultStartDelay(I)V

    .line 191
    return-void
.end method

.method public static setChangeBoundsStartDelay(Ljava/lang/Object;II)V
    .locals 1
    .param p0, "changeBounds"    # Ljava/lang/Object;
    .param p1, "viewId"    # I
    .param p2, "startDelay"    # I

    .line 175
    nop

    .line 176
    move-object v0, p0

    check-cast v0, Landroidx/leanback/transition/CustomChangeBounds;

    invoke-virtual {v0, p1, p2}, Landroidx/leanback/transition/CustomChangeBounds;->setStartDelay(II)V

    .line 178
    return-void
.end method

.method public static setChangeBoundsStartDelay(Ljava/lang/Object;Landroid/view/View;I)V
    .locals 1
    .param p0, "changeBounds"    # Ljava/lang/Object;
    .param p1, "view"    # Landroid/view/View;
    .param p2, "startDelay"    # I

    .line 169
    nop

    .line 170
    move-object v0, p0

    check-cast v0, Landroidx/leanback/transition/CustomChangeBounds;

    invoke-virtual {v0, p1, p2}, Landroidx/leanback/transition/CustomChangeBounds;->setStartDelay(Landroid/view/View;I)V

    .line 172
    return-void
.end method

.method public static setChangeBoundsStartDelay(Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 1
    .param p0, "changeBounds"    # Ljava/lang/Object;
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "startDelay"    # I

    .line 182
    nop

    .line 183
    move-object v0, p0

    check-cast v0, Landroidx/leanback/transition/CustomChangeBounds;

    invoke-virtual {v0, p1, p2}, Landroidx/leanback/transition/CustomChangeBounds;->setStartDelay(Ljava/lang/String;I)V

    .line 185
    return-void
.end method

.method public static setDuration(Ljava/lang/Object;J)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "duration"    # J

    .line 271
    nop

    .line 272
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->setDuration(J)Landroid/transition/Transition;

    .line 274
    return-void
.end method

.method public static setEnterTransition(Landroid/app/Fragment;Ljava/lang/Object;)V
    .locals 1
    .param p0, "fragment"    # Landroid/app/Fragment;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 398
    nop

    .line 399
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/app/Fragment;->setEnterTransition(Landroid/transition/Transition;)V

    .line 401
    return-void
.end method

.method public static setEnterTransition(Landroid/view/Window;Ljava/lang/Object;)V
    .locals 1
    .param p0, "window"    # Landroid/view/Window;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 111
    nop

    .line 112
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/view/Window;->setEnterTransition(Landroid/transition/Transition;)V

    .line 114
    return-void
.end method

.method public static setEpicenterCallback(Ljava/lang/Object;Landroidx/leanback/transition/TransitionEpicenterCallback;)V
    .locals 2
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "callback"    # Landroidx/leanback/transition/TransitionEpicenterCallback;

    .line 454
    nop

    .line 455
    if-nez p1, :cond_0

    .line 456
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/transition/Transition;->setEpicenterCallback(Landroid/transition/Transition$EpicenterCallback;)V

    goto :goto_0

    .line 458
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    new-instance v1, Landroidx/leanback/transition/TransitionHelper$2;

    invoke-direct {v1, p1}, Landroidx/leanback/transition/TransitionHelper$2;-><init>(Landroidx/leanback/transition/TransitionEpicenterCallback;)V

    invoke-virtual {v0, v1}, Landroid/transition/Transition;->setEpicenterCallback(Landroid/transition/Transition$EpicenterCallback;)V

    .line 466
    :goto_0
    return-void
.end method

.method public static setExitTransition(Landroid/app/Fragment;Ljava/lang/Object;)V
    .locals 1
    .param p0, "fragment"    # Landroid/app/Fragment;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 404
    nop

    .line 405
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/app/Fragment;->setExitTransition(Landroid/transition/Transition;)V

    .line 407
    return-void
.end method

.method public static setInterpolator(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "timeInterpolator"    # Ljava/lang/Object;

    .line 371
    nop

    .line 372
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    move-object v1, p1

    check-cast v1, Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v1}, Landroid/transition/Transition;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 374
    return-void
.end method

.method public static setReturnTransition(Landroid/view/Window;Ljava/lang/Object;)V
    .locals 1
    .param p0, "window"    # Landroid/view/Window;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 124
    nop

    .line 125
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/view/Window;->setReturnTransition(Landroid/transition/Transition;)V

    .line 127
    return-void
.end method

.method public static setSharedElementEnterTransition(Landroid/app/Fragment;Ljava/lang/Object;)V
    .locals 1
    .param p0, "fragment"    # Landroid/app/Fragment;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 411
    nop

    .line 412
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/app/Fragment;->setSharedElementEnterTransition(Landroid/transition/Transition;)V

    .line 414
    return-void
.end method

.method public static setSharedElementEnterTransition(Landroid/view/Window;Ljava/lang/Object;)V
    .locals 1
    .param p0, "window"    # Landroid/view/Window;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 71
    nop

    .line 72
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSharedElementEnterTransition(Landroid/transition/Transition;)V

    .line 74
    return-void
.end method

.method public static setSharedElementReturnTransition(Landroid/view/Window;Ljava/lang/Object;)V
    .locals 1
    .param p0, "window"    # Landroid/view/Window;
    .param p1, "transition"    # Ljava/lang/Object;

    .line 84
    nop

    .line 85
    move-object v0, p1

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSharedElementReturnTransition(Landroid/transition/Transition;)V

    .line 87
    return-void
.end method

.method public static setStartDelay(Ljava/lang/Object;J)V
    .locals 1
    .param p0, "transition"    # Ljava/lang/Object;
    .param p1, "startDelay"    # J

    .line 265
    nop

    .line 266
    move-object v0, p0

    check-cast v0, Landroid/transition/Transition;

    invoke-virtual {v0, p1, p2}, Landroid/transition/Transition;->setStartDelay(J)Landroid/transition/Transition;

    .line 268
    return-void
.end method

.method public static setTransitionGroup(Landroid/view/ViewGroup;Z)V
    .locals 0
    .param p0, "viewGroup"    # Landroid/view/ViewGroup;
    .param p1, "transitionGroup"    # Z

    .line 447
    nop

    .line 448
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setTransitionGroup(Z)V

    .line 450
    return-void
.end method

.method public static systemSupportsEntranceTransitions()Z
    .locals 1

    .line 53
    const/4 v0, 0x1

    return v0
.end method
