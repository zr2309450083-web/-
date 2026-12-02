.class final synthetic Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$1$1$3$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function0<",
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
.field final synthetic $refreshVersion$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableIntState;)V
    .locals 6

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$1$1$3$1;->$refreshVersion$delegate:Landroidx/compose/runtime/MutableIntState;

    const-class v2, Lkotlin/jvm/internal/Intrinsics$Kotlin;

    const-string v4, "LogsScreen$refresh(Landroidx/compose/runtime/MutableIntState;)V"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-string v3, "refresh"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 568
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$1$1$3$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 0

    .line 568
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$1$1$3$1;->$refreshVersion$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$refresh(Landroidx/compose/runtime/MutableIntState;)V

    return-void
.end method
