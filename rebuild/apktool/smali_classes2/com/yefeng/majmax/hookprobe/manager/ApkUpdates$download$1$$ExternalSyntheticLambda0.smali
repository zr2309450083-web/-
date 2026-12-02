.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$LongRef;

.field public final synthetic f$2:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$1:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$2:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$1:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda0;->f$2:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$r8$lambda$LhVsePuTaX_muoEskhzMYwwbadQ(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/Ref$LongRef;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;JJ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
