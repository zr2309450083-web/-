.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->AboutDialog(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,1180:1\n149#2:1181\n86#3:1182\n84#3,5:1183\n89#3:1216\n93#3:1238\n79#4,6:1188\n86#4,4:1203\n90#4,2:1213\n94#4:1237\n368#5,9:1194\n377#5:1215\n378#5,2:1235\n4034#6,6:1207\n1225#7,6:1217\n1225#7,6:1223\n1225#7,6:1229\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3\n*L\n373#1:1181\n373#1:1182\n373#1:1183,5\n373#1:1216\n373#1:1238\n373#1:1188,6\n373#1:1203,4\n373#1:1213,2\n373#1:1237\n373#1:1194,9\n373#1:1215\n373#1:1235,2\n373#1:1207,6\n381#1:1217,6\n384#1:1223,6\n389#1:1229,6\n*E\n"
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

.field final synthetic $showLicense$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $versionText:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$5vOfLhrrP71Ilzwq4BVOOuqWgL0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->invoke$lambda$6$lambda$5$lambda$4(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GkFeHzbxga7ut5sIV_FeCH5SfV0(Landroid/content/Context;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->invoke$lambda$6$lambda$1$lambda$0(Landroid/content/Context;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$svTdKDV8Y2ie6yrkHleKbK6g0r8(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->invoke$lambda$6$lambda$3$lambda$2(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroid/content/Context;Ljava/lang/String;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$versionText:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$showLicense$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$6$lambda$1$lambda$0(Landroid/content/Context;)Lkotlin/Unit;
    .locals 1

    .line 381
    const-string v0, "https://github.com/YeFeng233/lsp-majsoul-unlock"

    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$openUrl(Landroid/content/Context;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invoke$lambda$6$lambda$3$lambda$2(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 385
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/ClipboardManager;

    .line 387
    const-string v0, "Version info"

    const-string v1, "\u30d0\u30fc\u30b8\u30e7\u30f3\u60c5\u5831"

    const-string v2, "\u7248\u672c\u4fe1\u606f"

    invoke-static {p1, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/CharSequence;

    .line 386
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 388
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invoke$lambda$6$lambda$5$lambda$4(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x1

    .line 389
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$AboutDialog$lambda$35(Landroidx/compose/runtime/MutableState;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 372
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 373
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 392
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    .line 373
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous> (MainActivity.kt:372)"

    const v4, 0x1b47af91

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object v9, v1

    check-cast v9, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x0

    const/4 v7, 0x1

    invoke-static {v1, v8, v1, v7}, Landroidx/compose/foundation/ScrollKt;->rememberScrollState(ILandroidx/compose/runtime/Composer;II)Landroidx/compose/foundation/ScrollState;

    move-result-object v10

    const/16 v14, 0xe

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v15}, Landroidx/compose/foundation/ScrollKt;->verticalScroll$default(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollState;ZLandroidx/compose/foundation/gestures/FlingBehavior;ZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    sget-object v3, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/16 v4, 0xc

    int-to-float v4, v4

    .line 1181
    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 373
    invoke-virtual {v3, v4}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v3

    check-cast v3, Landroidx/compose/foundation/layout/Arrangement$Vertical;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$context:Landroid/content/Context;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$versionText:Ljava/lang/String;

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3;->$showLicense$delegate:Landroidx/compose/runtime/MutableState;

    const v0, -0x1cd0f17e

    const-string v4, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo"

    .line 1182
    invoke-static {v8, v0, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1183
    sget-object v0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v0

    const/4 v4, 0x6

    .line 1186
    invoke-static {v3, v0, v8, v4}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v0

    const v3, -0x4ee9b9da

    .line 1187
    const-string v4, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    .line 1188
    invoke-static {v8, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1189
    invoke-static {v8, v1}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v1

    .line 1190
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v3

    .line 1191
    invoke-static {v8, v2}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 1193
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v4

    const v5, -0x2942ffcf

    .line 1192
    const-string v6, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    .line 1194
    invoke-static {v8, v5, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1195
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/runtime/Applier;

    if-nez v5, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 1196
    :cond_3
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 1197
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1198
    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 1200
    :cond_4
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 1202
    :goto_1
    invoke-static/range {p1 .. p1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .line 1203
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v5

    invoke-static {v4, v0, v5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1204
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v4, v3, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1206
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .line 1208
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 1209
    :cond_5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 1210
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v1, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1213
    :cond_6
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v4, v2, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const v0, -0x16ef5699

    .line 1215
    const-string v1, "C88@4444L9:Column.kt#2w3rfo"

    .line 1216
    invoke-static {v8, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    .line 374
    const-string v0, "App"

    const-string v1, "\u30a2\u30d7\u30ea"

    const-string v2, "\u5e94\u7528"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getAppName()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x4

    const-wide/16 v2, 0x0

    move-object/from16 v4, p1

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 375
    const-string v0, "Version"

    const-string v1, "\u30d0\u30fc\u30b8\u30e7\u30f3"

    const-string v2, "\u7248\u672c"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0.9.8 \u00b7 79"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 377
    const-string v0, "Channel"

    const-string v1, "\u30ea\u30ea\u30fc\u30b9\u30c1\u30e3\u30f3\u30cd\u30eb"

    const-string v2, "\u53d1\u5e03\u901a\u9053"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "stable"

    invoke-static {v1, v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->managerChannelLabel(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 378
    const-string v0, "Build commit"

    const-string v1, "\u30d3\u30eb\u30c9\u30b3\u30df\u30c3\u30c8"

    const-string v2, "\u6784\u5efa\u63d0\u4ea4"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x30

    const-string v1, "5323b74"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 379
    const-string v0, "Package"

    const-string v1, "\u30d1\u30c3\u30b1\u30fc\u30b8\u540d"

    const-string v2, "\u5305\u540d"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.yefeng.majmax.hookprobe"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 380
    const-string v0, "Developer"

    const-string v1, "\u958b\u767a\u8005"

    const-string v2, "\u5f00\u53d1\u8005"

    invoke-static {v9, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "YeFeng233"

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$InfoRow-FNF3uiM(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    const v0, -0x7d509eeb

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    .line 1217
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_7

    .line 1218
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_8

    .line 381
    :cond_7
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, v10}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    .line 1220
    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 381
    :cond_8
    move-object v0, v1

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$2;

    invoke-direct {v1, v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v2, -0x5f6964f

    const/16 v13, 0x36

    invoke-static {v2, v7, v1, v8, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0x6000

    const/16 v14, 0xe

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v5, p1

    move v15, v7

    move v7, v14

    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    const v0, -0x7d508099

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {v8, v11}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 1223
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_9

    .line 1224
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_a

    .line 384
    :cond_9
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda1;

    invoke-direct {v1, v10, v9, v11}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)V

    .line 1226
    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 384
    :cond_a
    move-object v0, v1

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 388
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$4;

    invoke-direct {v1, v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$4;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v2, 0x7780201a

    invoke-static {v2, v15, v1, v8, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0x6000

    const/16 v7, 0xe

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v5, p1

    .line 384
    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    const v0, -0x7d504fbc

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 1229
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .line 1230
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 389
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda2;

    invoke-direct {v0, v12}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 1232
    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 389
    :cond_b
    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$6;

    invoke-direct {v1, v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AboutDialog$3$1$6;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v2, 0x69659fb9

    invoke-static {v2, v15, v1, v8, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0x6006

    const/16 v7, 0xe

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v5, p1

    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 1216
    invoke-static/range {p1 .. p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1235
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 1194
    invoke-static/range {p1 .. p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1188
    invoke-static/range {p1 .. p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1182
    invoke-static/range {p1 .. p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1238
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_c
    :goto_2
    return-void
.end method
