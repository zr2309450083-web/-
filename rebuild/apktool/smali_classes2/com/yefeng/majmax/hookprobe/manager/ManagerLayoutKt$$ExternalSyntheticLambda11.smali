.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JLkotlin/jvm/functions/Function3;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$1:J

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$2:Lkotlin/jvm/functions/Function3;

    iput p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$3:I

    iput p6, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$4:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$1:J

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$2:Lkotlin/jvm/functions/Function3;

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$3:I

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt$$ExternalSyntheticLambda11;->f$4:I

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->$r8$lambda$zxNVe9AN6w4r2Cv_yplrVpTp9Kk(Ljava/lang/String;JLkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
