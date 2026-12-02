.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->AiScreen(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $displayMode$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fourCustom$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $notificationPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showStop$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $status$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $threeCustom$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$status$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$displayMode$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$fourCustom$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$threeCustom$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$context:Landroid/content/Context;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$notificationPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$showStop$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$clients:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 209
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 12

    const-string v0, "$this$managerSection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p1, p3, 0x11

    const/16 v0, 0x10

    if-ne p1, v0, :cond_1

    .line 210
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 210
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:209)"

    const v1, -0x4f2c4bb

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2$1;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$status$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$displayMode$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$fourCustom$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$threeCustom$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$context:Landroid/content/Context;

    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$notificationPermission:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$showStop$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2;->$clients:Ljava/util/List;

    move-object v2, p1

    invoke-direct/range {v2 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$2$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    const/16 p0, 0x36

    const p3, 0x7c693e04

    const/4 v0, 0x1

    invoke-static {p3, v0, p1, p2, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, p2

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerCard(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/CardColors;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
