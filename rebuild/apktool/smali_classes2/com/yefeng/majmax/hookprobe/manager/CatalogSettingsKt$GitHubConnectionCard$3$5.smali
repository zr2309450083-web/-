.class final Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;
.super Ljava/lang/Object;
.source "CatalogSettings.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/ui/Modifier;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCatalogSettings.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CatalogSettings.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,194:1\n1225#2,6:195\n1#3:201\n*S KotlinDebug\n*F\n+ 1 CatalogSettings.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5\n*L\n147#1:195,6\n*E\n"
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

.field final synthetic $enabled$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $prefix$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $saved$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $source$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $speed$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_ManagerCard:Landroidx/compose/foundation/layout/ColumnScope;


# direct methods
.method public static synthetic $r8$lambda$Byq6-6lCEoozLGh2QADfyNUEH5k(Landroidx/compose/foundation/layout/ColumnScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->invoke$lambda$5$lambda$4(Landroidx/compose/foundation/layout/ColumnScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/foundation/layout/ColumnScope;Landroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/layout/ColumnScope;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$this_ManagerCard:Landroidx/compose/foundation/layout/ColumnScope;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$speed$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$enabled$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$source$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$prefix$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$saved$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$message$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$5$lambda$4(Landroidx/compose/foundation/layout/ColumnScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    .line 148
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$7(Landroidx/compose/runtime/MutableState;)Z

    move-result p2

    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$11(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p4}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object p3

    :cond_0
    check-cast p3, Ljava/lang/String;

    invoke-static {p4}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->save(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 149
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move-object p2, p0

    check-cast p2, Lkotlin/Unit;

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;

    invoke-virtual {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;->settings(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;

    move-result-object p1

    invoke-static {p5, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$5(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;)V

    const-string p1, "\u8fde\u63a5\u8bbe\u7f6e\u5df2\u4fdd\u5b58\uff0c\u4e0b\u6b21\u68c0\u67e5\u548c\u4e0b\u8f7d\u65f6\u4f7f\u7528"

    invoke-static {p6, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$21(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p7, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$24(Landroidx/compose/runtime/MutableState;Z)V

    .line 150
    :cond_1
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    const-string p0, "\u5730\u5740\u65e0\u6548"

    :cond_2
    invoke-static {p6, p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$21(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {p7, p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$24(Landroidx/compose/runtime/MutableState;Z)V

    .line 151
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 146
    check-cast p1, Landroidx/compose/ui/Modifier;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->invoke(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    const-string v2, "modifier"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, p3, 0x6

    if-nez v2, :cond_1

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int v2, p3, v2

    goto :goto_1

    :cond_1
    move/from16 v2, p3

    :goto_1
    and-int/lit8 v3, v2, 0x13

    const/16 v5, 0x12

    if-ne v3, v5, :cond_3

    .line 147
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    .line 151
    :cond_2
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 147
    :cond_3
    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, -0x1

    const-string v5, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:146)"

    const v6, -0x63100e9f

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_4
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$speed$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$2(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->getTesting()Z

    move-result v3

    const/4 v5, 0x1

    xor-int/2addr v3, v5

    const v6, -0x4169f4f5

    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$this_ManagerCard:Landroidx/compose/foundation/layout/ColumnScope;

    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v6

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$context:Landroid/content/Context;

    invoke-interface {v4, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    iget-object v8, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$this_ManagerCard:Landroidx/compose/foundation/layout/ColumnScope;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$context:Landroid/content/Context;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$enabled$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$source$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$prefix$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$saved$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$message$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$error$delegate:Landroidx/compose/runtime/MutableState;

    .line 195
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_5

    .line 196
    sget-object v6, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v6}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v7, v6, :cond_6

    .line 147
    :cond_5
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5$$ExternalSyntheticLambda0;

    move-object v7, v6

    invoke-direct/range {v7 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/layout/ColumnScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    .line 198
    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 147
    :cond_6
    move-object v6, v7

    check-cast v6, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 151
    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5$2;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v7, v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$5$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 v0, 0x36

    const v8, -0x1b3f316

    invoke-static {v8, v5, v7, v4, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function3;

    shl-int/lit8 v0, v2, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v7, v0, 0xc00

    const/4 v8, 0x0

    move-object v0, v6

    move-object/from16 v1, p1

    move v2, v3

    move-object v3, v5

    move-object/from16 v4, p2

    move v5, v7

    move v6, v8

    .line 147
    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_7
    :goto_3
    return-void
.end method
