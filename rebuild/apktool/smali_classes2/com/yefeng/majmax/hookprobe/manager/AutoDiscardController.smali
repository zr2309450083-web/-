.class public final Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
.super Ljava/lang/Object;
.source "AutoDiscardController.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;,
        Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoDiscardController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoDiscardController.kt\ncom/yefeng/majmax/hookprobe/manager/AutoDiscardController\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,520:1\n1#2:521\n1#2:532\n1611#3,9:522\n1863#3:531\n1864#3:533\n1620#3:534\n*S KotlinDebug\n*F\n+ 1 AutoDiscardController.kt\ncom/yefeng/majmax/hookprobe/manager/AutoDiscardController\n*L\n286#1:532\n286#1:522,9\n286#1:531\n286#1:533\n286#1:534\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u001c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0001\u0018\u0000 K2\u00020\u0001:\u0003IJKB\u0099\u0001\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u0012\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u000e\u0008\u0002\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0014\u0008\u0002\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00050\u0003\u0012\u0016\u0008\u0002\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003\u0012\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007\u0012\u0014\u0008\u0002\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u0003\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J(\u0010,\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u00042\u0006\u0010.\u001a\u00020\u00042\u0006\u0010/\u001a\u00020\u00042\u0006\u00100\u001a\u00020\u0004H\u0002J\u0008\u00101\u001a\u00020\u0005H\u0002J\u0010\u00102\u001a\u00020\u00042\u0006\u00103\u001a\u00020\u0017H\u0002J\u0012\u00104\u001a\u00020\u00052\u0008\u00103\u001a\u0004\u0018\u00010\u0017H\u0002J\u000e\u00105\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0004J\u000e\u00107\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0004J\u0006\u00108\u001a\u00020\u000bJ\u0006\u00109\u001a\u00020\u000bJ\u000e\u0010:\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0004J\u000e\u0010;\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0004J\u0006\u0010<\u001a\u00020\u0005J\u000e\u0010=\u001a\u00020\u00052\u0006\u0010>\u001a\u00020\u000bJ\u000e\u0010?\u001a\u00020\u00052\u0006\u0010@\u001a\u00020\u0017J\u0010\u0010A\u001a\u00020\u00052\u0006\u0010@\u001a\u00020\u0017H\u0002J\u0018\u0010B\u001a\u00020\u00172\u0006\u0010@\u001a\u00020\u00172\u0006\u0010C\u001a\u00020DH\u0002J\u0006\u0010E\u001a\u00020FJ\u0012\u0010G\u001a\u0004\u0018\u00010\u00042\u0008\u0010H\u001a\u0004\u0018\u00010\u0004R\u001a\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00050\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00050\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00040\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R6\u0010#\u001a*\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040%\u0012\u0004\u0012\u00020&0$j\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040%\u0012\u0004\u0012\u00020&`\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006L"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;",
        "",
        "log",
        "Lkotlin/Function1;",
        "",
        "",
        "now",
        "Lkotlin/Function0;",
        "",
        "delayMs",
        "initialEnabled",
        "",
        "modeChanged",
        "event",
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;",
        "randomnessLevel",
        "",
        "chooseRandomIndex",
        "<init>",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V",
        "emit",
        "enabled",
        "latest",
        "Lorg/json/JSONObject;",
        "pending",
        "attempted",
        "pendingAt",
        "notBefore",
        "serial",
        "count",
        "wireConfirmed",
        "submitted",
        "accepted",
        "manual",
        "",
        "folded",
        "Ljava/util/LinkedHashMap;",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;",
        "Lkotlin/collections/LinkedHashMap;",
        "lastFlushAt",
        "ackSeen",
        "ackFolded",
        "ackWritten",
        "noteRejection",
        "stage",
        "code",
        "detail",
        "ackId",
        "flushFolded",
        "decisionKey",
        "source",
        "markManual",
        "yieldManually",
        "reason",
        "pause",
        "isEnabled",
        "needsSync",
        "suspend",
        "invalidate",
        "toggle",
        "setEnabled",
        "value",
        "observe",
        "result",
        "offer",
        "chooseDiscardRecommendation",
        "recommendations",
        "Lorg/json/JSONArray;",
        "lastAckTally",
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;",
        "poll",
        "acknowledgements",
        "FoldedRow",
        "AckTally",
        "Companion",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

.field public static final FOLD_CAPACITY:I = 0x40

.field public static final REJECT_DEDUPE_MS:J = 0x7d0L


# instance fields
.field private accepted:Z

.field private ackFolded:I

.field private ackSeen:I

.field private ackWritten:I

.field private attempted:Ljava/lang/String;

.field private final chooseRandomIndex:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private count:J

.field private final delayMs:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final emit:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private enabled:Z

.field private final folded:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;",
            ">;"
        }
    .end annotation
.end field

.field private lastFlushAt:J

.field private latest:Lorg/json/JSONObject;

.field private final log:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final manual:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final modeChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private notBefore:J

.field private final now:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private pending:Lorg/json/JSONObject;

.field private pendingAt:J

.field private final randomnessLevel:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private serial:Ljava/lang/String;

.field private submitted:Z

.field private wireConfirmed:Z


# direct methods
.method public static synthetic $r8$lambda$6w9z7fdzBs_Tx50efgjNmWqs6Bs(Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->_init_$lambda$1(Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TSXbjKfeMsyyxpHumd-6-w7a988(I)I
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->_init_$lambda$3(I)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cY90mUyeme28XDXngVcxxLZDu24()J
    .locals 2

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->_init_$lambda$0()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$ut3cBFA5FST93bLEQ4nC64tBOhw(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit$lambda$4(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zzdUHgmoGP4hl-e2xDjWHQX1NDM()I
    .locals 1

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->_init_$lambda$2()I

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->$stable:I

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "log"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "now"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "delayMs"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modeChanged"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "randomnessLevel"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "chooseRandomIndex"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    .line 36
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    .line 37
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->delayMs:Lkotlin/jvm/functions/Function0;

    .line 38
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->modeChanged:Lkotlin/jvm/functions/Function1;

    .line 40
    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->randomnessLevel:Lkotlin/jvm/functions/Function0;

    .line 41
    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->chooseRandomIndex:Lkotlin/jvm/functions/Function1;

    if-nez p6, :cond_0

    .line 43
    new-instance p6, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda4;

    invoke-direct {p6, p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda4;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;)V

    :cond_0
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    .line 46
    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    .line 49
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->attempted:Ljava/lang/String;

    .line 52
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "toString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->serial:Ljava/lang/String;

    .line 58
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->manual:Ljava/util/Set;

    .line 67
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    .line 161
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz p0, :cond_1

    .line 162
    const-string p3, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u6062\u590d \u00b7 \u7b49\u5f85\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    goto :goto_0

    :cond_1
    const-string p3, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5173\u95ed"

    .line 161
    :goto_0
    invoke-direct {p2, p0, p3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {p1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    .line 36
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$1;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$1;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    goto :goto_0

    :cond_0
    move-object v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_1

    .line 37
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda0;-><init>()V

    goto :goto_1

    :cond_1
    move-object v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    move v3, p4

    :goto_2
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_3

    .line 38
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda1;-><init>()V

    goto :goto_3

    :cond_3
    move-object v4, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :cond_4
    move-object v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_5

    .line 40
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda2;-><init>()V

    goto :goto_5

    :cond_5
    move-object v6, p7

    :goto_5
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_6

    .line 41
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$$ExternalSyntheticLambda3;-><init>()V

    goto :goto_6

    :cond_6
    move-object v0, p8

    :goto_6
    move-object p2, p0

    move-object p3, p1

    move-object p4, v1

    move-object p5, v2

    move p6, v3

    move-object p7, v4

    move-object p8, v5

    move-object/from16 p9, v6

    move-object/from16 p10, v0

    .line 35
    invoke-direct/range {p2 .. p10}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0()J
    .locals 4

    .line 37
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;-><init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->randomDelayMs()J

    move-result-wide v0

    return-wide v0
.end method

.method private static final _init_$lambda$1(Z)Lkotlin/Unit;
    .locals 0

    .line 38
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$2()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private static final _init_$lambda$3(I)I
    .locals 1

    .line 41
    sget-object v0, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    invoke-virtual {v0, p0}, Lkotlin/random/Random$Default;->nextInt(I)I

    move-result p0

    return p0
.end method

.method private final chooseDiscardRecommendation(Lorg/json/JSONObject;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    .line 281
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 282
    :cond_0
    const-string v5, "autoContext"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 283
    const-string v6, "kind"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "discard"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f

    iget-object v7, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->randomnessLevel:Lkotlin/jvm/functions/Function0;

    invoke-interface {v7}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-lez v7, :cond_f

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    .line 284
    const-string v9, "riichi"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-ne v9, v7, :cond_1

    goto/16 :goto_6

    .line 285
    :cond_1
    const-string v9, "hand"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v4

    .line 286
    :cond_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-static {v3, v9}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 522
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .line 531
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_3
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "optString(...)"

    if-eqz v11, :cond_4

    move-object v11, v9

    check-cast v11, Lkotlin/collections/IntIterator;

    invoke-virtual {v11}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v11

    .line 286
    sget-object v13, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    invoke-virtual {v1, v11}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->toGameTile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_3

    .line 530
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 534
    :cond_4
    check-cast v10, Ljava/util/List;

    .line 522
    check-cast v10, Ljava/lang/Iterable;

    .line 286
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 287
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    return-object v4

    .line 288
    :cond_5
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->randomnessLevel:Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/16 v9, 0xa

    invoke-static {v4, v3, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    if-lt v4, v9, :cond_6

    .line 289
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_1

    :cond_6
    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    int-to-double v13, v4

    mul-double/2addr v13, v9

    const-wide/high16 v9, 0x4022000000000000L    # 9.0

    div-double/2addr v13, v9

    .line 290
    invoke-static {v13, v14}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v4, v9

    add-int/2addr v4, v7

    const/4 v9, 0x3

    invoke-static {v4, v9}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v4

    .line 291
    :goto_1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 292
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v10, Ljava/util/Set;

    .line 293
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONArray;->length()I

    move-result v11

    move v13, v3

    :goto_2
    const-string v14, "tile"

    if-ge v13, v11, :cond_a

    .line 294
    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_7

    goto :goto_3

    .line 295
    :cond_7
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 296
    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    invoke-virtual {v15, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v14}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->toGameTile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_8

    goto :goto_3

    .line 297
    :cond_8
    invoke-interface {v1, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-interface {v10, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    move-object v7, v9

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_3
    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x1

    goto :goto_2

    .line 299
    :cond_a
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v10, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    move-object v7, v9

    check-cast v7, Ljava/util/Collection;

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 300
    invoke-virtual {v11, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v11, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 301
    :cond_c
    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9, v4}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    .line 302
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->chooseRandomIndex:Lkotlin/jvm/functions/Function1;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    invoke-static {v0, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-eqz v5, :cond_d

    .line 303
    const-string v1, "drawnTile"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    invoke-virtual {v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->toGameTile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_d
    const/4 v1, 0x0

    .line 304
    :goto_5
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->toGameTile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 305
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_e

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v3, 0x1

    :cond_e
    const-string v0, "tsumogiri"

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "put(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_f
    :goto_6
    return-object v4
.end method

.method private final decisionKey(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 131
    const-string p0, "sourceGeneration"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    const-string p0, "connection"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "revision"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final emit$lambda$4(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;)Lkotlin/Unit;
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getDetail()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getCode()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;->getDetail()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final flushFolded()V
    .locals 7

    .line 119
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->lastFlushAt:J

    .line 120
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "next(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;

    .line 122
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;->getRepeats()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_1

    .line 124
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "repeats="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;->getStage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;->getAckId()Ljava/lang/String;

    move-result-object v1

    const-string v6, "GAME_REJECTED_REPEAT"

    invoke-direct {v4, v6, v2, v5, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 126
    :cond_2
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method private final markManual(Lorg/json/JSONObject;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 135
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->decisionKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->manual:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    .line 136
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->accepted:Z

    return-void
.end method

.method private final noteRejection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    .line 90
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 91
    iget-wide v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->lastFlushAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_0

    iput-wide v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->lastFlushAt:J

    .line 92
    :cond_0
    iget-wide v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->lastFlushAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7d0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->flushFolded()V

    :cond_1
    const/4 v1, 0x3

    .line 98
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v9, v1, v2

    const/4 v12, 0x1

    aput-object v10, v1, v12

    const/4 v2, 0x2

    aput-object v11, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 99
    iget v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackSeen:I

    add-int/2addr v1, v12

    iput v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackSeen:I

    .line 100
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;

    if-eqz v1, :cond_2

    .line 102
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;->getRepeats()I

    move-result v2

    add-int/2addr v2, v12

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;->setRepeats(I)V

    .line 103
    iget v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackFolded:I

    add-int/2addr v1, v12

    iput v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackFolded:I

    return-void

    .line 107
    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    move-object v14, v1

    check-cast v14, Ljava/util/Map;

    new-instance v15, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;

    const/4 v6, 0x1

    iget-wide v7, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->lastFlushAt:J

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$FoldedRow;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)V

    invoke-interface {v14, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackWritten:I

    add-int/2addr v1, v12

    iput v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackWritten:I

    .line 109
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    move-object/from16 v3, p4

    invoke-direct {v2, v10, v11, v9, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->folded:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_3

    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->flushFolded()V

    :cond_3
    return-void
.end method

.method private final offer(Lorg/json/JSONObject;)V
    .locals 9

    .line 246
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const-string v0, "canAct"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "inputPending"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 247
    :cond_0
    const-string v0, "recommendations"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    .line 248
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    .line 249
    :cond_2
    invoke-direct {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->chooseDiscardRecommendation(Lorg/json/JSONObject;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v1

    .line 251
    const-string v3, "legalOperations"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_3

    return-void

    .line 252
    :cond_3
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->decisionKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 253
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->attempted:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->manual:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "sourceSequence"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gtz v4, :cond_4

    goto/16 :goto_0

    .line 254
    :cond_4
    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->attempted:Ljava/lang/String;

    .line 255
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    invoke-virtual {v3, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->prepareAction(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_5

    move-object p1, p0

    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    .line 256
    const-string p1, "AI \u52a8\u4f5c\u4e0e\u5408\u6cd5\u64cd\u4f5c\u672a\u80fd\u5339\u914d\uff0c\u7b49\u5f85\u65b0\u7684\u64cd\u4f5c\u7a97\u53e3"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    return-void

    .line 259
    :cond_5
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->submitted:Z

    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->accepted:Z

    .line 260
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pendingAt:J

    .line 261
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->delayMs:Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 262
    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pendingAt:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->notBefore:J

    .line 263
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 264
    const-string p1, "analysis"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string p1, "input"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 265
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->serial:Ljava/lang/String;

    iget-wide v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->count:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->count:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {v4, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    const-string p1, "action"

    invoke-virtual {v4, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    const-string p1, "delayMs"

    invoke-virtual {v4, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 268
    const-string p1, "tile"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "gameTile"

    invoke-virtual {v4, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "moqie"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    const-string v5, "tsumogiri"

    invoke-virtual {v4, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 263
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    .line 270
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    const-string v5, "kind"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "kind="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " delayMs="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 271
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "optString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    const-string v0, "QUEUED"

    const-string v5, "queued"

    invoke-direct {v4, v0, v1, v5, p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    long-to-double v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%.1f"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "format(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u968f\u673a\u7b49\u5f85 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u79d2 \u00b7 \u53ef\u968f\u65f6\u5173\u95ed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_6
    :goto_0
    return-void
.end method


# virtual methods
.method public final declared-synchronized invalidate(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    const-string v0, "reason"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    .line 176
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized isEnabled()Z
    .locals 1

    monitor-enter p0

    .line 165
    :try_start_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized lastAckTally()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;
    .locals 4

    monitor-enter p0

    .line 311
    :try_start_0
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackSeen:I

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackFolded:I

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackWritten:I

    invoke-direct {v0, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;-><init>(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized needsSync()Z
    .locals 2

    monitor-enter p0

    .line 166
    :try_start_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "status"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "live"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized observe(Lorg/json/JSONObject;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    const-string v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    .line 201
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 202
    :cond_0
    :try_start_1
    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "live"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "modelFallback"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_5

    .line 205
    :cond_1
    const-string v0, "input"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 206
    const-string p1, "payload"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 207
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz p1, :cond_3

    .line 208
    const-string v2, "auto_operation"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "timeuse"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    cmp-long v2, v2, v4

    if-ltz v2, :cond_3

    .line 209
    :cond_2
    const-string p1, "\u6e38\u620f\u5df2\u81ea\u52a8\u5904\u7406\u8d85\u65f6\u7a97\u53e3\uff0c\u7b49\u5f85\u4e0b\u4e00\u6b21\u540c\u6b65"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_5

    if-eqz p1, :cond_5

    .line 210
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;

    const-string v3, "method"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "optString(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$Companion;->matchesInput(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x1

    .line 213
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    .line 214
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    const-string v3, "UPLINK_CONFIRMED"

    const-string v4, ""

    const-string v5, "uplink"

    const-string v6, "id"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "optString(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    const-string v2, "\u5df2\u786e\u8ba4\u6e38\u620f\u53d1\u9001\u64cd\u4f5c \u00b7 \u7b49\u5f85\u4e0b\u4e00\u56de\u5408"

    invoke-direct {v1, p1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    .line 211
    :cond_5
    :goto_0
    const-string p1, "\u68c0\u6d4b\u5230\u624b\u52a8\u64cd\u4f5c \u00b7 \u7b49\u5f85\u65b0\u7684\u4e00\u56de\u5408"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->yieldManually(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 217
    :goto_1
    monitor-exit p0

    return-void

    .line 219
    :cond_6
    :try_start_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz v0, :cond_c

    .line 221
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->submitted:Z

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    if-nez v1, :cond_9

    .line 222
    const-string v1, "revision"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "revision"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_8

    .line 223
    const-string v1, "step"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "step"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_8

    .line 224
    const-string v1, "connection"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "connection"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 225
    const-string v1, "sourceGeneration"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "sourceGeneration"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_7

    goto :goto_2

    .line 232
    :cond_7
    const-string v1, "sourceSequence"

    const-string v2, "sourceSequence"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_3

    .line 226
    :cond_8
    :goto_2
    const-string v0, "\u7b49\u5f85\u671f\u95f4\u724c\u5c40\u5df2\u53d8\u5316\uff0c\u7b49\u5f85\u6700\u65b0\u540c\u6b65"

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    .line 227
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    .line 228
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->offer(Lorg/json/JSONObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 229
    monitor-exit p0

    return-void

    .line 234
    :cond_9
    :goto_3
    :try_start_3
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pendingAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2ee0

    cmp-long v1, v1, v3

    if-lez v1, :cond_a

    .line 235
    const-string p1, "\u64cd\u4f5c\u786e\u8ba4\u8d85\u65f6\uff0c\u7b49\u5f85\u6e38\u620f\u91cd\u65b0\u540c\u6b65"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    goto :goto_4

    .line 236
    :cond_a
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    if-eqz v1, :cond_b

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->accepted:Z

    if-eqz v1, :cond_b

    const-string v1, "revision"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "revision"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    .line 238
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->offer(Lorg/json/JSONObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 240
    :cond_b
    :goto_4
    monitor-exit p0

    return-void

    .line 242
    :cond_c
    :try_start_4
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->offer(Lorg/json/JSONObject;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 243
    monitor-exit p0

    return-void

    .line 203
    :cond_d
    :goto_5
    :try_start_5
    const-string p1, "\u7b49\u5f85\u724c\u5c40\u540c\u6b65\u6216\u6a21\u578b\u6062\u590d \u00b7 \u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u4fdd\u6301\u5f00\u542f"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method public final declared-synchronized pause(Ljava/lang/String;)V
    .locals 3

    const-string v0, "PAUSED: "

    monitor-enter p0

    :try_start_0
    const-string v1, "reason"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->flushFolded()V

    .line 154
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 v0, 0x0

    .line 155
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    .line 156
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->modeChanged:Lkotlin/jvm/functions/Function1;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    invoke-direct {v2, v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized poll(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    monitor-enter p0

    const/4 v0, 0x0

    .line 314
    :try_start_0
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackSeen:I

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackFolded:I

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->ackWritten:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz p1, :cond_1b

    .line 315
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;

    .line 316
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 317
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p1

    :goto_0
    if-ge v0, p1, :cond_1a

    .line 318
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 319
    const-string v4, "state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v5, "button_coords"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto/16 :goto_1

    :sswitch_1
    const-string v5, "rematch_paused"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto/16 :goto_1

    :sswitch_2
    const-string v5, "rematch_failed"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto/16 :goto_1

    :sswitch_3
    const-string v5, "continued"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_1

    .line 337
    :cond_0
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v4, "ROUND_CONTINUED"

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 319
    :sswitch_4
    const-string v5, "resync"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 338
    :cond_1
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v4, "RESYNC_REQUESTED"

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 319
    :sswitch_5
    const-string v5, "rematch_confirmed"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_1

    :sswitch_6
    const-string v5, "ack_oversize"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 332
    :cond_2
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v4, "ACK_OVERSIZE hint_payload_dropped"

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    const-string v3, "\u63d0\u793a\u6570\u636e\u5305\u8fc7\u5927\u88ab\u4e22\u5f03\uff0c\u7b49\u5f85\u4e0b\u4e00\u624b"

    invoke-virtual {p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 319
    :sswitch_7
    const-string v5, "rematch_again"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_1

    :sswitch_8
    const-string v5, "hand_geometry"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_1

    :sswitch_9
    const-string v5, "hand_coords"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_1

    :sswitch_a
    const-string v5, "rematch_step"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_1

    :sswitch_b
    const-string v5, "external"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 336
    :cond_3
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v3, :cond_19

    const-string v3, "\u6e38\u620f\u81ea\u52a8\u64cd\u4f5c\u5df2\u5b8c\u6210\uff0c\u7b49\u5f85\u4e0b\u4e00\u6b21\u540c\u6b65"

    invoke-virtual {p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 340
    :cond_4
    :goto_1
    const-string v4, "state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "manual"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 343
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 344
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_6

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_5
    move-object v4, v1

    :goto_2
    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 345
    :cond_6
    const-string v3, "\u68c0\u6d4b\u5230\u624b\u52a8\u64cd\u4f5c \u00b7 \u7b49\u5f85\u65b0\u7684\u4e00\u56de\u5408"

    invoke-virtual {p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->yieldManually(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 350
    :cond_7
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 351
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_9

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz v5, :cond_8

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_8
    move-object v5, v1

    :goto_3
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    .line 356
    :cond_9
    iget-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v5, :cond_19

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_a

    goto/16 :goto_7

    .line 357
    :cond_a
    const-string v5, "state"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_e

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, 0x1

    sparse-switch v6, :sswitch_data_1

    goto/16 :goto_4

    :sswitch_c
    const-string v6, "waiting"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    goto/16 :goto_4

    .line 359
    :cond_b
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v5, "reason"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "GAME_WAITING "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 357
    :sswitch_d
    const-string v6, "submitted"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_4

    .line 361
    :cond_c
    iput-boolean v7, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->submitted:Z

    .line 362
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    const-string v6, "GAME_SUBMITTED"

    const-string v7, ""

    const-string v8, "submitted"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 357
    :sswitch_e
    const-string v6, "probe"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 358
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v5, "reason"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CLAIM_PROBE "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 357
    :sswitch_f
    const-string v6, "accepted"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_4

    .line 365
    :cond_d
    iput-boolean v7, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->accepted:Z

    .line 366
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->emit:Lkotlin/jvm/functions/Function1;

    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;

    const-string v6, "SERVER_ACCEPTED"

    const-string v7, ""

    const-string v8, "accepted"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    .line 369
    :cond_e
    :goto_4
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/AutoAckDetails;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoAckDetails;

    const-string v6, "state"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "optString(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "reason"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "optString(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/AutoAckDetails;->render(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 370
    const-string v6, "command"

    const-string v7, "GAME_REJECTED"

    invoke-direct {p0, v6, v7, v5, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->noteRejection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    const-string v4, "state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_2

    goto/16 :goto_5

    :sswitch_10
    const-string v4, "win_available"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_5

    .line 378
    :cond_f
    const-string v3, "\u53ef\u4ee5\u548c\u724c\uff0c\u8bf7\u624b\u52a8\u786e\u8ba4"

    goto/16 :goto_6

    .line 371
    :sswitch_11
    const-string v4, "illegal_combination"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    goto/16 :goto_5

    .line 376
    :cond_10
    const-string v3, "\u9e23\u724c\u6216\u7acb\u76f4\u7ec4\u5408\u5df2\u53d8\u5316"

    goto/16 :goto_6

    .line 371
    :sswitch_12
    const-string v4, "invalid_hand"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_5

    :sswitch_13
    const-string v4, "illegal_tile"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto :goto_5

    .line 375
    :cond_11
    const-string v3, "\u76ee\u6807\u724c\u5f53\u524d\u4e0d\u53ef\u64cd\u4f5c"

    goto :goto_6

    .line 371
    :sswitch_14
    const-string v4, "stale"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    goto :goto_5

    .line 372
    :cond_12
    const-string v3, "\u63a8\u8350\u5df2\u8fc7\u671f"

    goto :goto_6

    .line 371
    :sswitch_15
    const-string v4, "hand_mismatch"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto :goto_5

    :sswitch_16
    const-string v4, "target_mismatch"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto :goto_5

    .line 377
    :cond_13
    const-string v3, "\u76ee\u6807\u724c\u6216\u5ea7\u4f4d\u5df2\u53d8\u5316"

    goto :goto_6

    .line 371
    :sswitch_17
    const-string v4, "failed"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    goto :goto_5

    .line 380
    :cond_14
    const-string v3, "\u670d\u52a1\u5668\u672a\u786e\u8ba4\u64cd\u4f5c"

    goto :goto_6

    .line 371
    :sswitch_18
    const-string v4, "unknown_hand"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto :goto_5

    .line 374
    :cond_15
    const-string v3, "\u624b\u724c\u6821\u9a8c\u672a\u901a\u8fc7"

    goto :goto_6

    .line 371
    :sswitch_19
    const-string v4, "round_mismatch"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    goto :goto_5

    .line 373
    :cond_16
    const-string v3, "\u56de\u5408\u6821\u9a8c\u672a\u901a\u8fc7"

    goto :goto_6

    .line 371
    :sswitch_1a
    const-string v4, "special_selection"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_5

    .line 379
    :cond_17
    const-string v3, "\u6b63\u5728\u9009\u62e9\u7279\u6b8a\u64cd\u4f5c"

    goto :goto_6

    .line 381
    :cond_18
    :goto_5
    const-string v3, "\u6e38\u620f\u64cd\u4f5c\u72b6\u6001\u5f02\u5e38"

    .line 383
    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c\u7b49\u5f85\u65b0\u7684\u5b8c\u6574\u724c\u5c40\u72b6\u6001"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    :cond_19
    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 387
    :cond_1a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 315
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception p1

    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 387
    :goto_8
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1b

    const-string p1, "\u64cd\u4f5c\u53cd\u9988\u683c\u5f0f\u5f02\u5e38\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    .line 388
    :cond_1b
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz p1, :cond_1e

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    if-eqz p1, :cond_1e

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->accepted:Z

    if-eqz p1, :cond_1e

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    if-eqz p1, :cond_1c

    const-string v0, "revision"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_9

    :cond_1c
    move-object p1, v1

    :goto_9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz v0, :cond_1d

    const-string v2, "revision"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_a

    :cond_1d
    move-object v0, v1

    :goto_a
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    .line 389
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    .line 390
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    if-eqz p1, :cond_1e

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->offer(Lorg/json/JSONObject;)V

    .line 392
    :cond_1e
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pendingAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2ee0

    cmp-long p1, v2, v4

    if-lez p1, :cond_1f

    const-string p1, "\u64cd\u4f5c\u786e\u8ba4\u8d85\u65f6\uff0c\u7b49\u5f85\u6e38\u620f\u91cd\u65b0\u540c\u6b65"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->suspend(Ljava/lang/String;)V

    .line 393
    :cond_1f
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz p1, :cond_20

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->submitted:Z

    if-nez p1, :cond_20

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->wireConfirmed:Z

    if-nez p1, :cond_20

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->now:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->notBefore:J

    cmp-long p1, v2, v4

    if-ltz p1, :cond_20

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_20
    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6c869c35 -> :sswitch_b
        -0x657c9c87 -> :sswitch_a
        -0x59362a12 -> :sswitch_9
        -0x561379be -> :sswitch_8
        -0x4b1a93ad -> :sswitch_7
        -0x41902a35 -> :sswitch_6
        -0x3d0b352e -> :sswitch_5
        -0x37b228b2 -> :sswitch_4
        -0x180b9763 -> :sswitch_3
        -0x10008656 -> :sswitch_2
        0x1157e9b -> :sswitch_1
        0x385eddcb -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x7ff16059 -> :sswitch_f
        0x65fc7b0 -> :sswitch_e
        0x14c868fb -> :sswitch_d
        0x4289964d -> :sswitch_c
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x7808267a -> :sswitch_1a
        -0x58280ea1 -> :sswitch_19
        -0x4ea814bc -> :sswitch_18
        -0x4c696bc3 -> :sswitch_17
        -0x38177b44 -> :sswitch_16
        -0xc61f062 -> :sswitch_15
        0x68ac399 -> :sswitch_14
        0x1ae5b1d7 -> :sswitch_13
        0x1f6729b7 -> :sswitch_12
        0x5e782b86 -> :sswitch_11
        0x7c8c2e26 -> :sswitch_10
    .end sparse-switch
.end method

.method public final declared-synchronized setEnabled(Z)V
    .locals 1

    monitor-enter p0

    .line 195
    :try_start_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 196
    :try_start_1
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->toggle()V

    goto :goto_0

    :cond_1
    const-string p1, "\u5df2\u5728\u6e38\u620f\u5185\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f"

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pause(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 197
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized suspend(Ljava/lang/String;)V
    .locals 3

    const-string v0, "WAITING: "

    monitor-enter p0

    :try_start_0
    const-string v1, "reason"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 v0, 0x0

    .line 170
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    .line 171
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    invoke-direct {v1, v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized toggle()V
    .locals 5

    monitor-enter p0

    .line 180
    :try_start_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    if-eqz v0, :cond_0

    const-string v0, "\u5df2\u624b\u52a8\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f"

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pause(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 181
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    const/4 v1, 0x1

    .line 182
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z

    .line 183
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->modeChanged:Lkotlin/jvm/functions/Function1;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    const-string v4, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5f00\u542f \u00b7 \u7b49\u5f85\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-direct {v3, v1, v4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {v2, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 185
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    const-string v2, "ENABLED"

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 186
    const-string v1, "status"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const-string v2, "live"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "modelFallback"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->offer(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized yieldManually(Ljava/lang/String;)V
    .locals 3

    const-string v0, "HANDOVER: "

    monitor-enter p0

    :try_start_0
    const-string v1, "reason"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->enabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit p0

    return-void

    .line 146
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->log:Lkotlin/jvm/functions/Function1;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->pending:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->latest:Lorg/json/JSONObject;

    :cond_1
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->markManual(Lorg/json/JSONObject;)V

    .line 148
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->manual:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;->manual:Ljava/util/Set;

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 149
    :cond_2
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardState;->getMutable$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;-><init>(ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 150
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
