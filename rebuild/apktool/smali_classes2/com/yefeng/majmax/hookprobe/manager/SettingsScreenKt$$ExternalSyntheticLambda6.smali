.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/layout/PaddingValues;

.field public final synthetic f$1:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$5:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/layout/PaddingValues;Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$1:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$2:Lkotlin/jvm/functions/Function0;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$3:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$4:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$5:Lkotlin/jvm/functions/Function0;

    iput p7, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$1:Lcom/yefeng/majmax/hookprobe/manager/UpdateState;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$2:Lkotlin/jvm/functions/Function0;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$3:Lkotlin/jvm/functions/Function0;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$4:Lkotlin/jvm/functions/Function0;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$5:Lkotlin/jvm/functions/Function0;

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$$ExternalSyntheticLambda6;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->$r8$lambda$cIprDL3pYVdKxQPV2VKZ5hLXFbY(Landroidx/compose/foundation/layout/PaddingValues;Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
