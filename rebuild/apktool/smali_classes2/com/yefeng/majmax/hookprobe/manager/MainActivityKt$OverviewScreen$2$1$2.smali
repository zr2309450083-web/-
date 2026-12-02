.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->OverviewScreen(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $assistant$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $automation$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;"
        }
    .end annotation
.end field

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

.field final synthetic $onNavigate:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $refresh$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $status$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/content/Context;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Ljava/util/List<",
            "+",
            "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableIntState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$clients:Ljava/util/List;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$onNavigate:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$assistant$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$automation$delegate:Landroidx/compose/runtime/State;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$context:Landroid/content/Context;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$refresh$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 419
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 14

    move-object v0, p0

    move-object/from16 v13, p2

    move/from16 v1, p3

    const-string v2, "$this$managerSection"

    move-object v3, p1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 420
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 420
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:419)"

    const v4, -0x2894bd91

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Landroidx/compose/material3/CardDefaults;->INSTANCE:Landroidx/compose/material3/CardDefaults;

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v13, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getPrimaryContainer-0d7_KjU()J

    move-result-wide v2

    .line 421
    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v13, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnPrimaryContainer-0d7_KjU()J

    move-result-wide v4

    sget v6, Landroidx/compose/material3/CardDefaults;->$stable:I

    shl-int/lit8 v11, v6, 0xc

    const/16 v12, 0xc

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object/from16 v10, p2

    .line 420
    invoke-virtual/range {v1 .. v12}, Landroidx/compose/material3/CardDefaults;->cardColors-ro_MJ88(JJJJLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/CardColors;

    move-result-object v1

    .line 421
    new-instance v11, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2$1;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$clients:Ljava/util/List;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$onNavigate:Lkotlin/jvm/functions/Function1;

    iget-object v6, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$status$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$assistant$delegate:Landroidx/compose/runtime/State;

    iget-object v8, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$automation$delegate:Landroidx/compose/runtime/State;

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$context:Landroid/content/Context;

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2;->$refresh$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$OverviewScreen$2$1$2$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/content/Context;Landroidx/compose/runtime/MutableIntState;)V

    const/16 v0, 0x36

    const v2, -0x552e9052

    const/4 v3, 0x1

    invoke-static {v2, v3, v11, v13, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x0

    move-object/from16 v4, p2

    .line 420
    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerCard(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/CardColors;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
