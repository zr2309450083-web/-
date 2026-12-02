.class final Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;
.super Ljava/lang/Object;
.source "MajsoulLauncher.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt;->MajsoulLaunchButton(Ljava/util/List;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nMajsoulLauncher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MajsoulLauncher.kt\ncom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,113:1\n1863#2:114\n1864#2:121\n1225#3,6:115\n*S KotlinDebug\n*F\n+ 1 MajsoulLauncher.kt\ncom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4\n*L\n95#1:114\n95#1:121\n96#1:115,6\n*E\n"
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
.field final synthetic $clients:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $menuOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onLaunched:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$y7kPP9yL2F6dhGDGGcuiB35d7J0(Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->invoke$lambda$2$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$clients:Ljava/util/List;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$onLaunched:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    .line 96
    invoke-static {p1, p2, p3, p4, p0}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt;->access$MajsoulLaunchButton$launch(Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 94
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v12, p2

    move/from16 v1, p3

    const-string v2, "$this$DropdownMenu"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 95
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    .line 95
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.MajsoulLaunchButton.<anonymous>.<anonymous> (MajsoulLauncher.kt:94)"

    const v4, 0x547c5326

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$clients:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    iget-object v13, v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$menuOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$context:Landroid/content/Context;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$onLaunched:Lkotlin/jvm/functions/Function0;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 114
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    .line 96
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4$1$1;

    invoke-direct {v0, v3, v11}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4$1$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 v1, 0x36

    const v2, 0x1bcb2293

    const/4 v4, 0x1

    invoke-static {v2, v4, v0, v12, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const v1, 0x4215c238

    invoke-interface {v12, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v12, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    invoke-interface {v12, v14}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v12, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v12, v11}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v12, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    .line 115
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_3

    .line 116
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v2, v1, :cond_4

    .line 96
    :cond_3
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4$$ExternalSyntheticLambda0;

    move-object v2, v1

    move-object v4, v14

    move-object v5, v15

    move-object v6, v11

    move-object v7, v13

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulLauncherKt$MajsoulLaunchButton$2$4$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)V

    .line 118
    invoke-interface {v12, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 96
    :cond_4
    move-object v1, v2

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v10, 0x6

    const/16 v17, 0x1fc

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v9, p2

    move-object/from16 v18, v11

    move/from16 v11, v17

    invoke-static/range {v0 .. v11}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    move-object/from16 v11, v18

    goto :goto_1

    .line 121
    :cond_5
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_6
    :goto_2
    return-void
.end method
