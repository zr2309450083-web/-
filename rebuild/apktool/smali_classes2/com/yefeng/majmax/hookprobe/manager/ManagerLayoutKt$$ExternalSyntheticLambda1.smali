.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$2:Landroidx/compose/ui/Modifier;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$0:Z

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/ui/Modifier;

    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$3:Z

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$4:Lkotlin/jvm/functions/Function3;

    iput p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$5:I

    iput p7, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$0:Z

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function0;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/ui/Modifier;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$3:Z

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$4:Lkotlin/jvm/functions/Function3;

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$5:I

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda1;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->$r8$lambda$2wP6p0o7ZUFGySRHiPE_-7xHPig(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
