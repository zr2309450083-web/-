.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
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
.field final synthetic $destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field final synthetic $embedOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hasUpdate:Z

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $selectedName$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $wide:Z


# direct methods
.method constructor <init>(ZLcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$wide:Z

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$hasUpdate:Z

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 304
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 11

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 305
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 311
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 305
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:304)"

    const v2, 0x82a8d77

    invoke-static {v2, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$wide:Z

    if-nez p2, :cond_3

    sget-object p2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v0, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {p2, p1, v0}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/compose/material3/ColorScheme;->getSurface-0d7_KjU()J

    move-result-wide v1

    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2$1;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$destination:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$selectedName$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$hasUpdate:Z

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-object v3, p2

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$2$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 p0, 0x36

    const v0, -0xe2c2647

    const/4 v3, 0x1

    invoke-static {v0, v3, p2, p1, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Lkotlin/jvm/functions/Function3;

    const/high16 v9, 0x30000

    const/16 v10, 0x1d

    const/4 v0, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v8, p1

    invoke-static/range {v0 .. v10}, Landroidx/compose/material3/NavigationBarKt;->NavigationBar-HsRjFd4(Landroidx/compose/ui/Modifier;JJFLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    :cond_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_4
    :goto_1
    return-void
.end method
