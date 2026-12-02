.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$0:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$1:Z

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$2:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$0:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$1:Z

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$2:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$$ExternalSyntheticLambda25;->f$3:I

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->$r8$lambda$UMgjlL7YcsezpAKhYTMK-8vM_nw(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
