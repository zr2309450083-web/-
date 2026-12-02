.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;
.super Ljava/lang/Object;
.source "ModuleEmbeddingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModuleEmbeddingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,513:1\n1225#2,6:514\n*S KotlinDebug\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6\n*L\n381#1:514,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field final synthetic $export:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportPending$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $locked:Z

.field final synthetic $pendingFile$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;


# direct methods
.method public static synthetic $r8$lambda$W7RMzAxv7FClzes2ozElCTQNpXE(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->invoke$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;ZLandroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            "Z",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$pendingFile$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$export:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iput-boolean p7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$locked:Z

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)Lkotlin/Unit;
    .locals 9

    const/4 v0, 0x0

    .line 382
    invoke-static {p2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$42(Landroidx/compose/runtime/MutableState;Z)V

    .line 383
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;->getFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$39(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 384
    invoke-static {p4, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$35(Landroidx/compose/runtime/MutableState;Z)V

    .line 385
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1;

    const/4 v8, 0x0

    move-object v1, v0

    move-object v2, p5

    move-object v3, p6

    move-object v4, p0

    move-object v5, p4

    move-object v6, p3

    move-object v7, p2

    invoke-direct/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1;-><init>(Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object p3, v0

    check-cast p3, Lkotlin/jvm/functions/Function2;

    const/4 p4, 0x3

    const/4 p5, 0x0

    const/4 p2, 0x0

    const/4 p6, 0x0

    move-object p0, p1

    move-object p1, p2

    move-object p2, p6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 394
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 378
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 10

    const-string v0, "$this$ManagerDisclosure"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p1, p3, 0x11

    const/16 v0, 0x10

    if-ne p1, v0, :cond_1

    .line 379
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    .line 379
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:378)"

    const v1, 0x10c305c1

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$1;

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-direct {p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;)V

    const p3, -0x45bd32dc

    const/4 v0, 0x1

    const/16 v1, 0x36

    invoke-static {p3, v0, p1, p2, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p1

    check-cast p1, Lkotlin/jvm/functions/Function2;

    const/16 p3, 0x30

    const/4 v2, 0x0

    invoke-static {v2, p1, p2, p3, v0}, Landroidx/compose/foundation/text/selection/SelectionContainerKt;->SelectionContainer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    const p1, -0x228d8ead

    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$pendingFile$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p1

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p1, p3

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p1, p3

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p1, p3

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$export:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p1, p3

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p1, p3

    .line 381
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$artifact:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$pendingFile$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$export:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    .line 514
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p3

    if-nez p1, :cond_3

    .line 515
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne p3, p1, :cond_4

    .line 381
    :cond_3
    new-instance p3, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$$ExternalSyntheticLambda0;

    move-object v2, p3

    invoke-direct/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)V

    .line 517
    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 381
    :cond_4
    move-object v2, p3

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 395
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$locked:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$34(Landroidx/compose/runtime/MutableState;)Z

    move-result p1

    if-nez p1, :cond_5

    move v4, v0

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    move v4, p1

    .line 396
    :goto_1
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$3;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const p0, 0x6592cab

    invoke-static {p0, v0, p1, p2, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lkotlin/jvm/functions/Function3;

    const/16 v8, 0x6000

    const/16 v9, 0xa

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v7, p2

    .line 380
    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_6
    :goto_2
    return-void
.end method
