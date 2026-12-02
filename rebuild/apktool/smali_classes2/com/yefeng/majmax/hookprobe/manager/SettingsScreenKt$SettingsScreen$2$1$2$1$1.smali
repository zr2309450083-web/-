.class final Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;
.super Ljava/lang/Object;
.source "SettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/material3/SingleChoiceSegmentedButtonRowScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSettingsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsScreen.kt\ncom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,193:1\n1872#2,2:194\n1874#2:202\n1225#3,6:196\n*S KotlinDebug\n*F\n+ 1 SettingsScreen.kt\ncom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1\n*L\n76#1:194,2\n76#1:202\n78#1:196,6\n*E\n"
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

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;


# direct methods
.method public static synthetic $r8$lambda$TxuXIGXhAiZ1hgL7QSinEOz8eu4(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->invoke$lambda$2$lambda$1$lambda$0(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)Lkotlin/Unit;
    .locals 1

    .line 78
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->select(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 75
    check-cast p1, Landroidx/compose/material3/SingleChoiceSegmentedButtonRowScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->invoke(Landroidx/compose/material3/SingleChoiceSegmentedButtonRowScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/material3/SingleChoiceSegmentedButtonRowScope;Landroidx/compose/runtime/Composer;I)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    const-string v1, "$this$SingleChoiceSegmentedButtonRow"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, p3, 0x6

    if-nez v1, :cond_1

    invoke-interface {v14, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int v1, p3, v1

    move v13, v1

    goto :goto_1

    :cond_1
    move/from16 v13, p3

    :goto_1
    and-int/lit8 v1, v13, 0x13

    const/16 v2, 0x12

    if-ne v1, v2, :cond_3

    .line 76
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 82
    :cond_2
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_5

    .line 76
    :cond_3
    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, -0x1

    const-string v2, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:75)"

    const v3, -0x6217e765

    invoke-static {v3, v13, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_4
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$context:Landroid/content/Context;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 195
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, 0x0

    move/from16 v1, v17

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v18, v1, 0x1

    if-gez v1, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_5
    move-object v7, v0

    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    const/4 v8, 0x1

    if-ne v12, v7, :cond_6

    move v9, v8

    goto :goto_4

    :cond_6
    move/from16 v9, v17

    .line 77
    :goto_4
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v8, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxHeight$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v19

    .line 79
    sget-object v0, Landroidx/compose/material3/SegmentedButtonDefaults;->INSTANCE:Landroidx/compose/material3/SegmentedButtonDefaults;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/enums/EnumEntries;->size()I

    move-result v2

    const/16 v5, 0xc00

    const/4 v6, 0x4

    move-object/from16 v4, p2

    invoke-virtual/range {v0 .. v6}, Landroidx/compose/material3/SegmentedButtonDefaults;->itemShape(IILandroidx/compose/foundation/shape/CornerBasedShape;Landroidx/compose/runtime/Composer;II)Landroidx/compose/ui/graphics/Shape;

    move-result-object v3

    const v0, -0x794900c5

    .line 77
    invoke-interface {v14, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v14, v11}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {v14, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 196
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_7

    .line 197
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_8

    .line 78
    :cond_7
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v11, v7}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)V

    .line 199
    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 78
    :cond_8
    move-object v2, v1

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 79
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1$1$2;

    invoke-direct {v0, v7, v10}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1$1$1$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 v1, 0x36

    const v4, -0x668ac98f

    invoke-static {v4, v8, v0, v14, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lkotlin/jvm/functions/Function2;

    and-int/lit8 v0, v13, 0xe

    or-int/lit16 v8, v0, 0x6000

    const/16 v21, 0x6

    const/16 v22, 0x1f0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v0, p1

    move v1, v9

    move-object/from16 v4, v19

    move/from16 v19, v8

    move-object/from16 v8, v23

    move-object/from16 v9, v24

    move-object/from16 v23, v10

    move-object/from16 v10, v20

    move-object/from16 v20, v11

    move-object/from16 v11, p2

    move-object/from16 v24, v12

    move/from16 v12, v19

    move/from16 v19, v13

    move/from16 v13, v21

    move/from16 v14, v22

    .line 77
    invoke-static/range {v0 .. v14}, Landroidx/compose/material3/SegmentedButtonKt;->SegmentedButton(Landroidx/compose/material3/SingleChoiceSegmentedButtonRowScope;ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/SegmentedButtonColors;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;III)V

    move-object/from16 v14, p2

    move/from16 v1, v18

    move/from16 v13, v19

    move-object/from16 v11, v20

    move-object/from16 v10, v23

    move-object/from16 v12, v24

    goto/16 :goto_3

    .line 202
    :cond_9
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_a
    :goto_5
    return-void
.end method
