.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4;->invoke(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,1180:1\n1863#2:1181\n1864#2:1188\n1225#3,6:1182\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1\n*L\n319#1:1181\n319#1:1188\n321#1:1182,6\n*E\n"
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
.field final synthetic $destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field final synthetic $embedOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hasUpdate:Z

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $selectedName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$dx9OHQE9Av_DKBb5_ShvwdOLH2M(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->invoke$lambda$2$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$hasUpdate:Z

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    .line 321
    invoke-static {p1, p2, p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$HookManagerApp$navigate(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/Destination;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 318
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v12, p2

    move/from16 v1, p3

    const-string v2, "$this$NavigationRail"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 319
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 323
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 319
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:318)"

    const v4, 0x614b27a

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/Destination;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v13, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v11, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$hasUpdate:Z

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 1181
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    const/4 v1, 0x1

    if-ne v13, v0, :cond_3

    move v2, v1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    const v3, -0x6402d6b7

    .line 320
    invoke-interface {v12, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v12, v14}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    invoke-interface {v12, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-interface {v12, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    .line 1182
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_4

    .line 1183
    sget-object v3, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v3}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v4, v3, :cond_5

    .line 321
    :cond_4
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v14, v15}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    .line 1185
    invoke-interface {v12, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 321
    :cond_5
    move-object v3, v4

    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$1$2;

    invoke-direct {v4, v0, v11, v10}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$1$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v5, -0x4d3c0765

    const/16 v6, 0x36

    invoke-static {v5, v1, v4, v12, v6}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v4

    check-cast v4, Lkotlin/jvm/functions/Function2;

    .line 322
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$1$3;

    invoke-direct {v5, v0, v10}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$1$1$3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v0, -0x32631a88    # -3.2903552E8f

    invoke-static {v0, v1, v5, v12, v6}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const v17, 0x30180

    const/16 v18, 0x1d8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v19, 0x0

    move v0, v2

    move-object v1, v3

    move-object v2, v4

    move-object v3, v6

    move v4, v7

    move v6, v8

    move-object v7, v9

    move-object/from16 v8, v19

    move-object/from16 v9, p2

    move-object/from16 v19, v10

    move/from16 v10, v17

    move/from16 v17, v11

    move/from16 v11, v18

    .line 320
    invoke-static/range {v0 .. v11}, Landroidx/compose/material3/NavigationRailKt;->NavigationRailItem(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/NavigationRailItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    move/from16 v11, v17

    move-object/from16 v10, v19

    goto/16 :goto_1

    .line 1188
    :cond_6
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_7
    :goto_3
    return-void
.end method
