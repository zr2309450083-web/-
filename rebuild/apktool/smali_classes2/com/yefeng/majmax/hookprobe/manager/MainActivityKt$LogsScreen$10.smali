.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->LogsScreen(Landroidx/compose/foundation/layout/PaddingValues;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,1180:1\n1225#2,6:1181\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10\n*L\n854#1:1181,6\n*E\n"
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
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $durations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportBusy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportError$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportOutcome$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ExportOutcome;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exportScope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $range$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $shareAvailable:Z


# direct methods
.method public static synthetic $r8$lambda$kpeCPo9xDC88eiHZSVmFnBuDfGg(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->invoke$lambda$1$lambda$0(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ExportOutcome;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Z)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$appContext:Landroid/content/Context;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportBusy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportError$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportOutcome$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$durations:Ljava/util/List;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$range$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-boolean p10, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$shareAvailable:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;)Lkotlin/Unit;
    .locals 15

    const/4 v0, 0x1

    move-object/from16 v8, p2

    .line 855
    invoke-static {v8, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$113(Landroidx/compose/runtime/MutableState;Z)V

    const/4 v0, 0x0

    move-object/from16 v7, p3

    .line 856
    invoke-static {v7, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$116(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    move-object/from16 v6, p4

    .line 857
    invoke-static {v6, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$119(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ExportOutcome;)V

    .line 858
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;

    const-string v13, "\u521b\u5efa\u6545\u969c\u5305"

    const-string v14, "EXPORT_STARTED"

    const-string v11, "INFO"

    const-string v12, "diagnostics"

    move-object v10, p0

    invoke-virtual/range {v9 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;->append(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    move-result-object v2

    .line 861
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$1$1$1;

    const/4 v9, 0x0

    move-object v1, v0

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    invoke-direct/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$1$1$1;-><init>(Lkotlinx/coroutines/Job;Landroid/content/Context;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 p0, p1

    move-object/from16 p1, v3

    move-object/from16 p2, v4

    move-object/from16 p3, v0

    move/from16 p4, v1

    move-object/from16 p5, v2

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 883
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 853
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 854
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 889
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 854
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:853)"

    const v4, 0x3aa1c065

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportBusy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$112(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/lit8 v3, v1, 0x1

    const v1, 0x63b0f01e

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$context:Landroid/content/Context;

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {v10, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v1, v4

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$appContext:Landroid/content/Context;

    invoke-interface {v10, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v1, v4

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$context:Landroid/content/Context;

    iget-object v13, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportBusy$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportError$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportOutcome$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$appContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$durations:Ljava/util/List;

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$range$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 1181
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    if-nez v1, :cond_3

    .line 1182
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v8, v1, :cond_4

    .line 854
    :cond_3
    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$$ExternalSyntheticLambda0;

    move-object v11, v8

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    invoke-direct/range {v11 .. v19}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;)V

    .line 1184
    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 854
    :cond_4
    move-object v1, v8

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 883
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$2;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-boolean v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$shareAvailable:Z

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10;->$exportBusy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v4, v5, v6, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$10$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ZLandroidx/compose/runtime/MutableState;)V

    const/16 v0, 0x36

    const v5, 0x4c3dcc8

    invoke-static {v5, v2, v4, v10, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function3;

    const/high16 v11, 0x30000000

    const/16 v12, 0x1fa

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    move-object v0, v1

    move-object v1, v2

    move v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v13

    move-object/from16 v10, p1

    .line 854
    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/ButtonKt;->TextButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Landroidx/compose/material3/ButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_5
    :goto_1
    return-void
.end method
