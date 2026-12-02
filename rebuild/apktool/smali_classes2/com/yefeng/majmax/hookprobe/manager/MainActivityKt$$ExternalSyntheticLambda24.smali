.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/layout/PaddingValues;

.field public final synthetic f$1:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/layout/PaddingValues;Lkotlinx/coroutines/CoroutineScope;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda24;->f$2:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->$r8$lambda$4C_4ch1kb4SFpHR0Fqaoy7mH1gI(Landroidx/compose/foundation/layout/PaddingValues;Lkotlinx/coroutines/CoroutineScope;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
