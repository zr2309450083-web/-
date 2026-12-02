.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/lifecycle/Lifecycle;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$0:Landroidx/lifecycle/Lifecycle;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$0:Landroidx/lifecycle/Lifecycle;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda11;->f$3:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/runtime/DisposableEffectScope;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->$r8$lambda$rHxa-ticVdlERkDU3r_7PztK4o0(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;

    move-result-object p0

    return-object p0
.end method
