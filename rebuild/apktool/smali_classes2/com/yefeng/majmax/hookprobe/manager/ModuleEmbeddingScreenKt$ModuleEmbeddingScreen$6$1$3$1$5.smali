.class final Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5;
.super Ljava/lang/Object;
.source "ModuleEmbeddingScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nModuleEmbeddingScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,513:1\n1863#2,2:514\n*S KotlinDebug\n*F\n+ 1 ModuleEmbeddingScreen.kt\ncom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5\n*L\n248#1:514,2\n*E\n"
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
.field final synthetic $inspection$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5;->$inspection$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 247
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 3

    const-string v0, "$this$ManagerDisclosure"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p1, p3, 0x11

    const/16 v0, 0x10

    if-ne p1, v0, :cond_1

    .line 248
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_4

    .line 248
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:247)"

    const v1, -0x6c134b54

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5;->$inspection$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->access$ModuleEmbeddingScreen$lambda$11(Landroidx/compose/runtime/MutableState;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;->getModules()Ljava/util/List;

    move-result-object p0

    goto :goto_1

    :cond_3
    move-object p0, p1

    :goto_1
    if-nez p0, :cond_4

    goto :goto_3

    :cond_4
    check-cast p0, Ljava/lang/Iterable;

    .line 514
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 249
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5$1$1;

    invoke-direct {v0, p3}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$5$1$1;-><init>(Ljava/lang/String;)V

    const/16 p3, 0x36

    const v1, 0x57c427ba

    const/4 v2, 0x1

    invoke-static {v1, v2, v0, p2, p3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p3

    check-cast p3, Lkotlin/jvm/functions/Function2;

    const/16 v0, 0x30

    invoke-static {p1, p3, p2, v0, v2}, Landroidx/compose/foundation/text/selection/SelectionContainerKt;->SelectionContainer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    goto :goto_2

    .line 248
    :cond_5
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_6
    :goto_4
    return-void
.end method
