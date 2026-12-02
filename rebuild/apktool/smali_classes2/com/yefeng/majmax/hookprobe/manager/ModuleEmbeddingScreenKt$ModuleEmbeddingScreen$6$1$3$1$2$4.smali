.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;
.super Ljava/lang/Object;
.source "ModuleEmbeddingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nModuleEmbeddingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,513:1\n1863#2:514\n1864#2:521\n1225#3,6:515\n*S KotlinDebug\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4\n*L\n215#1:514\n215#1:521\n224#1:515,6\n*E\n"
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

.field final synthetic $targetsOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$gBU8EPyUy4jwQROvYWpGPT819Ug(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->invoke$lambda$2$lambda$1$lambda$0(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$targetsOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 225
    invoke-static {p2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$27(Landroidx/compose/runtime/MutableState;Z)V

    .line 226
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;

    invoke-virtual {p2, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->select(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)V

    .line 227
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$8(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 228
    invoke-static {p4, v0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$42(Landroidx/compose/runtime/MutableState;Z)V

    .line 229
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 214
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v12, p2

    move/from16 v1, p3

    const-string v2, "$this$DropdownMenu"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 215
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_4

    .line 215
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:214)"

    const v4, 0x95a7679

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->getAll()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v13, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$context:Landroid/content/Context;

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$targetsOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    .line 514
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    .line 217
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$1;

    invoke-direct {v1, v0, v15}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v2, 0x5381f93a

    const/4 v8, 0x1

    const/16 v7, 0x36

    invoke-static {v2, v8, v1, v12, v7}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const v2, -0x1ba9a131

    invoke-interface {v12, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v12, v13}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    invoke-interface {v12, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-interface {v12, v14}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    .line 515
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_4

    .line 516
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v3, v2, :cond_3

    goto :goto_2

    :cond_3
    move-object/from16 p1, v11

    move v11, v7

    goto :goto_3

    .line 224
    :cond_4
    :goto_2
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$$ExternalSyntheticLambda0;

    move-object v2, v6

    move-object v3, v13

    move-object v4, v0

    move-object v5, v11

    move-object v8, v6

    move-object v6, v14

    move-object/from16 p1, v11

    move v11, v7

    move-object v7, v10

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    .line 518
    invoke-interface {v12, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object v3, v8

    .line 224
    :goto_3
    move-object v2, v3

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 223
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$3;

    invoke-direct {v3, v0, v9}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)V

    const v0, -0x6fd2e283

    const/4 v4, 0x1

    invoke-static {v0, v4, v3, v12, v11}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/16 v11, 0xc06

    const/16 v17, 0x1f4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v18, 0x0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v4

    move-object v4, v5

    move v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v9

    move-object/from16 v9, p2

    move-object/from16 v19, v10

    move v10, v11

    move-object/from16 v20, p1

    move/from16 v11, v17

    .line 216
    invoke-static/range {v0 .. v11}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    move-object/from16 v9, v18

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    goto/16 :goto_1

    .line 521
    :cond_5
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_6
    :goto_4
    return-void
.end method
