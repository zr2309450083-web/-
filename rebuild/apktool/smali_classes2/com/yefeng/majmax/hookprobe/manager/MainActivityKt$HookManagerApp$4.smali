.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->HookManagerApp(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,1180:1\n1225#2,6:1181\n1225#2,6:1187\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4\n*L\n343#1:1181,6\n344#1:1187,6\n*E\n"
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

.field final synthetic $exportScope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $hasUpdate:Z

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field final synthetic $languageMenu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pageState:Landroidx/compose/runtime/saveable/SaveableStateHolder;

.field final synthetic $secondary:Z

.field final synthetic $selectedName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showAbout$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showLicenses$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $snackbars:Landroidx/compose/material3/SnackbarHostState;

.field final synthetic $updateScope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $updateState$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $wide:Z


# direct methods
.method public static synthetic $r8$lambda$ABNQoe2xFinz-PTxCrtvd5GOQGE(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->invoke$lambda$3$lambda$2(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$m0tVvxZpQg1wNJEuDtZDQAfJ-gk(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Landroid/content/Context;ZLcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;ZLandroidx/compose/material3/SnackbarHostState;Landroidx/compose/runtime/saveable/SaveableStateHolder;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
            "Landroid/content/Context;",
            "Z",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;Z",
            "Landroidx/compose/material3/SnackbarHostState;",
            "Landroidx/compose/runtime/saveable/SaveableStateHolder;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showAbout$delegate:Landroidx/compose/runtime/MutableState;

    move-object v1, p2

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showLicenses$delegate:Landroidx/compose/runtime/MutableState;

    move v1, p3

    iput-boolean v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$secondary:Z

    move-object v1, p4

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-object v1, p5

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    move-object v1, p6

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$languageMenu$delegate:Landroidx/compose/runtime/MutableState;

    move-object v1, p7

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-object v1, p8

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$context:Landroid/content/Context;

    move v1, p9

    iput-boolean v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$wide:Z

    move-object v1, p10

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    move-object v1, p11

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    move v1, p12

    iput-boolean v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$hasUpdate:Z

    move-object v1, p13

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$snackbars:Landroidx/compose/material3/SnackbarHostState;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$pageState:Landroidx/compose/runtime/saveable/SaveableStateHolder;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$exportScope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$updateScope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$updateState$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 343
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$HookManagerApp$lambda$15(Landroidx/compose/runtime/MutableState;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invoke$lambda$3$lambda$2(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 344
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$HookManagerApp$lambda$19(Landroidx/compose/runtime/MutableState;Z)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 258
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 259
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 344
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 259
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous> (MainActivity.kt:258)"

    const v4, -0x5a5880ce

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 260
    :cond_2
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v15, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getBackground-0d7_KjU()J

    move-result-wide v7

    .line 271
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;

    iget-boolean v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$secondary:Z

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$languageMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$context:Landroid/content/Context;

    move-object/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v9

    invoke-direct/range {v16 .. v22}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Landroid/content/Context;)V

    const v2, 0x417bc9f6

    const/4 v3, 0x1

    const/16 v4, 0x36

    invoke-static {v2, v3, v1, v15, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlin/jvm/functions/Function2;

    .line 304
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;

    iget-boolean v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$wide:Z

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v11, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$hasUpdate:Z

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-object/from16 v16, v1

    move/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    move/from16 v21, v11

    move-object/from16 v22, v12

    invoke-direct/range {v16 .. v22}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v5, 0x82a8d77

    invoke-static {v5, v3, v1, v15, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    .line 261
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$snackbars:Landroidx/compose/material3/SnackbarHostState;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v1, v6, v9}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3;-><init>(Landroidx/compose/material3/SnackbarHostState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v6, -0x3126af08

    invoke-static {v6, v3, v1, v15, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    .line 313
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4;

    iget-boolean v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$wide:Z

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v13, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$hasUpdate:Z

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$pageState:Landroidx/compose/runtime/saveable/SaveableStateHolder;

    iget-boolean v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$secondary:Z

    move-wide/from16 v32, v7

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$exportScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$updateScope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v34, v6

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$updateState$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v35, v5

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$context:Landroid/content/Context;

    move-object/from16 v36, v2

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showAbout$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showLicenses$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v30, v15

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$snackbars:Landroidx/compose/material3/SnackbarHostState;

    move-object/from16 v16, v1

    move/from16 v17, v9

    move-object/from16 v18, v10

    move-object/from16 v19, v11

    move-object/from16 v20, v12

    move/from16 v21, v13

    move-object/from16 v22, v14

    move-object/from16 v23, v3

    move/from16 v24, v4

    move-object/from16 v25, v7

    move-object/from16 v26, v8

    move-object/from16 v27, v6

    move-object/from16 v28, v5

    move-object/from16 v29, v2

    move-object/from16 v31, v15

    invoke-direct/range {v16 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/saveable/SaveableStateHolder;ZLkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/material3/SnackbarHostState;)V

    const v2, 0x3f365541

    move-object/from16 v15, p1

    const/16 v3, 0x36

    const/4 v4, 0x1

    invoke-static {v2, v4, v1, v15, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lkotlin/jvm/functions/Function3;

    const v14, 0x30000db0

    const/16 v16, 0x1b1

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, v36

    move-object/from16 v3, v35

    move-object/from16 v4, v34

    move-wide/from16 v7, v32

    move-object/from16 v13, p1

    move-object v0, v15

    move/from16 v15, v16

    .line 259
    invoke-static/range {v1 .. v15}, Landroidx/compose/material3/ScaffoldKt;->Scaffold-TvnljyQ(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    const v1, 0x90840ab

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    move-object v1, v0

    move-object/from16 v0, p0

    .line 343
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showAbout$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$HookManagerApp$lambda$14(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    const v2, 0x90843f0

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showAbout$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showAbout$delegate:Landroidx/compose/runtime/MutableState;

    .line 1181
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_3

    .line 1182
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v5, v2, :cond_4

    .line 343
    :cond_3
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 1184
    invoke-interface {v1, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 343
    :cond_4
    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v5, v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$AboutDialog(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    :cond_5
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 344
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showLicenses$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$HookManagerApp$lambda$18(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    if-eqz v2, :cond_8

    const v2, 0x9084cb3

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showLicenses$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->$showLicenses$delegate:Landroidx/compose/runtime/MutableState;

    .line 1187
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_6

    .line 1188
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v4, v2, :cond_7

    .line 344
    :cond_6
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 1190
    invoke-interface {v1, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 344
    :cond_7
    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v4, v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->ManagerLicensesDialog(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    :cond_8
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_9
    :goto_1
    return-void
.end method
