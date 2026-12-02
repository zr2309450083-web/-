.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;->f$0:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;->f$0:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;->f$1:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->$r8$lambda$TBAdOJttcg4Nmq4skebXt4AbWYA(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
