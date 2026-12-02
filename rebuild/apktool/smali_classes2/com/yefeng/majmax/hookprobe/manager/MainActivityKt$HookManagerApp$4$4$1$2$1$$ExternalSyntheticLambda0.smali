.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/runtime/MutableState;

    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$4$1$2$1;->$r8$lambda$ubbK0oNGL5tNa-ugj-UOEpr62H8(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/Destination;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
