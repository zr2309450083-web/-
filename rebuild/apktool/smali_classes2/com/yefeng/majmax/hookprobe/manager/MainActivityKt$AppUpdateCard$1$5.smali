.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1180:1\n149#2:1181\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5\n*L\n1042#1:1181\n*E\n"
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
.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $state:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->$state:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1041
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 27

    move-object/from16 v0, p0

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 1042
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1043
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 1042
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard.<anonymous>.<anonymous> (MainActivity.kt:1041)"

    const v4, -0x3ecfef9

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->$state:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Error;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Error;->getMessage()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->localizedUpdateFailure(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$AppUpdateCard$1$5;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->localizedGitHubMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0xe

    int-to-float v1, v1

    .line 1181
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1042
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 1043
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v15, p1

    invoke-virtual {v0, v15, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnErrorContainer-0d7_KjU()J

    move-result-wide v4

    const/16 v25, 0x0

    const v26, 0x1fff8

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v0, 0x0

    move-wide v15, v0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x30

    move-object/from16 v23, p1

    .line 1042
    invoke-static/range {v2 .. v26}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
