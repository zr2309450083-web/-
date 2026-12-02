.class final synthetic Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "GitHubSpeedTests.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->measure$MajsoulHookProbe_arm64Release$default(Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Long;",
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


# static fields
.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    const-class v2, Landroid/os/SystemClock;

    const-string v4, "elapsedRealtime()J"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-string v3, "elapsedRealtime"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Long;
    .locals 2

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests$measure$1;->invoke()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method
