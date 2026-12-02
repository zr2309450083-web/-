.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;
.super Ljava/lang/Object;
.source "ModuleEmbeddingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->ModuleEmbeddingScreen(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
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

.field final synthetic $exportPending$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $inspection$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $locked:Z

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
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;ZLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;Z",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$inspection$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$locked:Z

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$targetsOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$context:Landroid/content/Context;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 199
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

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

    .line 200
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 200
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:199)"

    const v1, -0x59226bbb

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$inspection$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$locked:Z

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$targetsOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$exportPending$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$target:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$context:Landroid/content/Context;

    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$selected$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3;->$exportLaunchError$delegate:Landroidx/compose/runtime/MutableState;

    move-object v2, p1

    invoke-direct/range {v2 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;ZLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    const/16 p0, 0x36

    const p3, -0x5be89c7c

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
