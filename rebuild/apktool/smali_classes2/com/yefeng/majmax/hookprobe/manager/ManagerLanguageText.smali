.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;
.super Ljava/lang/Object;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;,
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nManagerLanguage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ManagerLanguage.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLanguageText\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,731:1\n1#2:732\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001\u0010B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0002J\u0016\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\tJ\u001a\u0010\n\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\tH\u0002R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;",
        "",
        "<init>",
        "()V",
        "normalize",
        "",
        "raw",
        "trim",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "pattern",
        "text",
        "EXACT",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;",
        "REJECTIONS",
        "Copy",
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

.field private static final EXACT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;

.field private static final REJECTIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;

    .line 507
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    .line 509
    const-string v1, "Assistant is off"

    const-string v2, "\u30a2\u30b7\u30b9\u30c8\u306f\u505c\u6b62\u4e2d\u3067\u3059"

    const-string v3, "\u52a9\u624b\u672a\u5f00\u542f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    const-string v1, "Assistant is running"

    const-string v2, "\u30a2\u30b7\u30b9\u30c8\u306f\u8d77\u52d5\u4e2d\u3067\u3059"

    const-string v3, "\u52a9\u624b\u5df2\u5f00\u542f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    const-string v1, "The local engine failed to load. Stop the assistant and restart the manager app."

    .line 513
    const-string v2, "\u30ed\u30fc\u30ab\u30eb\u30a8\u30f3\u30b8\u30f3\u306e\u8aad\u307f\u8fbc\u307f\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u30a2\u30b7\u30b9\u30c8\u3092\u505c\u6b62\u3057\u3001\u7ba1\u7406\u30a2\u30d7\u30ea\u3092\u518d\u8d77\u52d5\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    .line 511
    const-string v3, "\u672c\u5730\u5f15\u64ce\u52a0\u8f7d\u5931\u8d25\uff0c\u8bf7\u505c\u6b62\u52a9\u624b\u5e76\u91cd\u542f\u7ba1\u7406\u5e94\u7528"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    const-string v1, "Local engine error, waiting to recover"

    .line 515
    const-string v2, "\u30ed\u30fc\u30ab\u30eb\u30a8\u30f3\u30b8\u30f3\u3067\u30a8\u30e9\u30fc\u304c\u767a\u751f\u3057\u307e\u3057\u305f\u3002\u5fa9\u5e30\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 514
    const-string v3, "\u672c\u5730\u5f15\u64ce\u5f02\u5e38\uff0c\u7b49\u5f85\u6062\u590d"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    const-string v1, "Assistant service interrupted, waiting to recover"

    .line 517
    const-string v2, "\u30a2\u30b7\u30b9\u30c8\u30b5\u30fc\u30d3\u30b9\u304c\u4e2d\u65ad\u3057\u307e\u3057\u305f\u3002\u5fa9\u5e30\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 516
    const-string v3, "\u52a9\u624b\u670d\u52a1\u4e2d\u65ad\uff0c\u7b49\u5f85\u6062\u590d"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    const-string v1, "Waiting for a game"

    const-string v2, "\u5bfe\u5c40\u5f85\u3061\u3067\u3059"

    const-string v3, "\u7b49\u5f85\u724c\u5c40"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    const-string v1, "Waiting for the game connection. Start the assistant before entering a match."

    .line 521
    const-string v2, "\u30b2\u30fc\u30e0\u3068\u306e\u63a5\u7d9a\u5f85\u3061\u3067\u3059\u3002\u30a2\u30b7\u30b9\u30c8\u3092\u8d77\u52d5\u3057\u3066\u304b\u3089\u5bfe\u5c40\u306b\u5165\u3063\u3066\u304f\u3060\u3055\u3044\u3002"

    .line 519
    const-string v3, "\u7b49\u5f85\u6e38\u620f\u8fde\u63a5\uff0c\u8bf7\u5148\u5f00\u542f\u52a9\u624b\u518d\u8fdb\u5165\u724c\u5c40"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    const-string v1, "The timer has expired. Exiting Majsoul, then waiting for the system to turn off the screen."

    .line 524
    const-string v2, "\u8a2d\u5b9a\u6642\u523b\u306b\u306a\u308a\u307e\u3057\u305f\u3002\u96c0\u9b42\u3092\u7d42\u4e86\u3057\u3001\u30b7\u30b9\u30c6\u30e0\u306b\u3088\u308b\u753b\u9762\u6d88\u706f\u3092\u5f85\u3061\u307e\u3059\u3002"

    .line 522
    const-string v3, "\u5b9a\u65f6\u65f6\u95f4\u5df2\u5230\uff0c\u6b63\u5728\u9000\u51fa\u96c0\u9b42\uff0c\u968f\u540e\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    const-string v1, "The capture service is not running. Check that the game is installed, then start the assistant again."

    .line 527
    const-string v2, "\u53d6\u5f97\u30b5\u30fc\u30d3\u30b9\u304c\u8d77\u52d5\u3057\u3066\u3044\u307e\u305b\u3093\u3002\u30b2\u30fc\u30e0\u304c\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6e08\u307f\u304b\u78ba\u8a8d\u3057\u3001\u30a2\u30b7\u30b9\u30c8\u3092\u8d77\u52d5\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    .line 525
    const-string v3, "\u91c7\u96c6\u670d\u52a1\u672a\u542f\u52a8\uff0c\u8bf7\u786e\u8ba4\u6e38\u620f\u5df2\u5b89\u88c5\u5e76\u91cd\u65b0\u5f00\u542f\u52a9\u624b"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    const-string v1, "Game connection lost, waiting to resync"

    .line 529
    const-string v2, "\u30b2\u30fc\u30e0\u3068\u306e\u63a5\u7d9a\u304c\u5207\u308c\u307e\u3057\u305f\u3002\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 528
    const-string v3, "\u6e38\u620f\u8fde\u63a5\u5df2\u65ad\u5f00\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    const-string v1, "Dropped messages detected, waiting for a full game state"

    .line 532
    const-string v2, "\u30e1\u30c3\u30bb\u30fc\u30b8\u306e\u6b20\u843d\u3092\u691c\u51fa\u3057\u307e\u3057\u305f\u3002\u5bfe\u5c40\u72b6\u614b\u306e\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 530
    const-string v3, "\u68c0\u6d4b\u5230\u6d88\u606f\u4e22\u5931\uff0c\u7b49\u5f85\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    const-string v1, "Analysis fell behind the game, waiting for a full game state"

    .line 535
    const-string v2, "\u5206\u6790\u304c\u5bfe\u5c40\u306b\u8ffd\u3044\u3064\u3044\u3066\u3044\u307e\u305b\u3093\u3002\u5bfe\u5c40\u72b6\u614b\u306e\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 533
    const-string v3, "\u5206\u6790\u672a\u8ddf\u4e0a\u724c\u5c40\uff0c\u7b49\u5f85\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    const-string v1, "Hook connected, waiting for a game to start or a full resync"

    .line 538
    const-string v2, "Hook \u306b\u63a5\u7d9a\u3057\u307e\u3057\u305f\u3002\u5bfe\u5c40\u958b\u59cb\u3001\u307e\u305f\u306f\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 536
    const-string v3, "Hook \u5df2\u8fde\u63a5\uff0c\u7b49\u5f85\u8fdb\u5165\u724c\u5c40\u6216\u6062\u590d\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    const-string v1, "Connection or sync changed, waiting to recover \u00b7 unattended mode keeps its setting"

    .line 541
    const-string v2, "\u63a5\u7d9a\u307e\u305f\u306f\u540c\u671f\u304c\u5909\u5316\u3057\u307e\u3057\u305f\u3002\u5fa9\u5e30\u3092\u5f85\u3063\u3066\u3044\u307e\u3059 \u00b7 \u653e\u7f6e\u30e2\u30fc\u30c9\u306e\u8a2d\u5b9a\u306f\u7dad\u6301\u3055\u308c\u307e\u3059"

    .line 539
    const-string v3, "\u8fde\u63a5\u6216\u540c\u6b65\u5df2\u53d8\u5316\uff0c\u7b49\u5f85\u6062\u590d \u00b7 \u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u4fdd\u6301\u539f\u5f00\u5173\u72b6\u6001"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    const-string v1, "Unattended mode is off"

    const-string v2, "\u653e\u7f6e\u30e2\u30fc\u30c9\u306f\u30aa\u30d5\u3067\u3059"

    const-string v3, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5173\u95ed"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    const-string v1, "Assistant stopped, unattended mode is off"

    .line 544
    const-string v2, "\u30a2\u30b7\u30b9\u30c8\u3092\u505c\u6b62\u3057\u307e\u3057\u305f\u3002\u653e\u7f6e\u30e2\u30fc\u30c9\u306f\u30aa\u30d5\u3067\u3059"

    .line 543
    const-string v3, "\u52a9\u624b\u5df2\u505c\u6b62\uff0c\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5173\u95ed"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    const-string v1, "Model self-test running, unattended mode is off"

    .line 546
    const-string v2, "\u30e2\u30c7\u30eb\u81ea\u5df1\u8a3a\u65ad\u4e2d\u3067\u3059\u3002\u653e\u7f6e\u30e2\u30fc\u30c9\u306f\u30aa\u30d5\u3067\u3059"

    .line 545
    const-string v3, "\u6a21\u578b\u81ea\u68c0\u4e2d\uff0c\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5173\u95ed"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    const-string v1, "Loading the local model self-test\u2026"

    .line 548
    const-string v2, "\u30ed\u30fc\u30ab\u30eb\u30e2\u30c7\u30eb\u306e\u81ea\u5df1\u8a3a\u65ad\u3092\u8aad\u307f\u8fbc\u307f\u4e2d\u2026"

    .line 547
    const-string v3, "\u6b63\u5728\u52a0\u8f7d\u672c\u5730\u6a21\u578b\u81ea\u68c0\u2026"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v1, "Unattended mode restored \u00b7 waiting for a full game state"

    .line 551
    const-string v2, "\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u518d\u958b\u3057\u307e\u3057\u305f \u00b7 \u5bfe\u5c40\u72b6\u614b\u306e\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 549
    const-string v3, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u6062\u590d \u00b7 \u7b49\u5f85\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    const-string v1, "Unattended mode on \u00b7 waiting for a full game state"

    .line 554
    const-string v2, "\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u30aa\u30f3\u306b\u3057\u307e\u3057\u305f \u00b7 \u5bfe\u5c40\u72b6\u614b\u306e\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 552
    const-string v3, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5f00\u542f \u00b7 \u7b49\u5f85\u5b8c\u6574\u724c\u5c40\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    const-string v1, "Move confirmed by the game \u00b7 waiting for the next turn"

    .line 557
    const-string v2, "\u64cd\u4f5c\u306e\u9001\u4fe1\u3092\u78ba\u8a8d\u3057\u307e\u3057\u305f \u00b7 \u6b21\u306e\u624b\u756a\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 555
    const-string v3, "\u5df2\u786e\u8ba4\u6e38\u620f\u53d1\u9001\u64cd\u4f5c \u00b7 \u7b49\u5f85\u4e0b\u4e00\u56de\u5408"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    const-string v1, "Unattended mode turned off manually"

    .line 559
    const-string v2, "\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u624b\u52d5\u3067\u30aa\u30d5\u306b\u3057\u307e\u3057\u305f"

    .line 558
    const-string v3, "\u5df2\u624b\u52a8\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    const-string v1, "Unattended mode turned off in-game"

    .line 561
    const-string v2, "\u30b2\u30fc\u30e0\u5185\u3067\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u30aa\u30d5\u306b\u3057\u307e\u3057\u305f"

    .line 560
    const-string v3, "\u5df2\u5728\u6e38\u620f\u5185\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 562
    const-string v1, "Manual input detected \u00b7 waiting for the next turn"

    .line 563
    const-string v2, "\u624b\u52d5\u64cd\u4f5c\u3092\u691c\u51fa\u3057\u307e\u3057\u305f \u00b7 \u6b21\u306e\u624b\u756a\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 562
    const-string v3, "\u68c0\u6d4b\u5230\u624b\u52a8\u64cd\u4f5c \u00b7 \u7b49\u5f85\u65b0\u7684\u4e00\u56de\u5408"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    const-string v1, "Waiting for game sync or model recovery \u00b7 unattended mode stays on"

    .line 566
    const-string v2, "\u5bfe\u5c40\u540c\u671f\u307e\u305f\u306f\u30e2\u30c7\u30eb\u5fa9\u5e30\u3092\u5f85\u3063\u3066\u3044\u307e\u3059 \u00b7 \u653e\u7f6e\u30e2\u30fc\u30c9\u306f\u30aa\u30f3\u306e\u307e\u307e\u3067\u3059"

    .line 564
    const-string v3, "\u7b49\u5f85\u724c\u5c40\u540c\u6b65\u6216\u6a21\u578b\u6062\u590d \u00b7 \u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u4fdd\u6301\u5f00\u542f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    const-string v1, "The game handled the timeout window itself, waiting for the next sync"

    .line 569
    const-string v2, "\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8\u51e6\u7406\u306f\u30b2\u30fc\u30e0\u5074\u3067\u5b8c\u4e86\u3057\u307e\u3057\u305f\u3002\u6b21\u306e\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 567
    const-string v3, "\u6e38\u620f\u5df2\u81ea\u52a8\u5904\u7406\u8d85\u65f6\u7a97\u53e3\uff0c\u7b49\u5f85\u4e0b\u4e00\u6b21\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 571
    const-string v1, "The game changed while waiting, waiting for the latest sync"

    .line 572
    const-string v2, "\u5f85\u6a5f\u4e2d\u306b\u5bfe\u5c40\u304c\u5909\u5316\u3057\u307e\u3057\u305f\u3002\u6700\u65b0\u306e\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 570
    const-string v3, "\u7b49\u5f85\u671f\u95f4\u724c\u5c40\u5df2\u53d8\u5316\uff0c\u7b49\u5f85\u6700\u65b0\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    const-string v1, "Move confirmation timed out, waiting for the game to resync"

    .line 575
    const-string v2, "\u64cd\u4f5c\u78ba\u8a8d\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8\u3057\u307e\u3057\u305f\u3002\u30b2\u30fc\u30e0\u306e\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 573
    const-string v3, "\u64cd\u4f5c\u786e\u8ba4\u8d85\u65f6\uff0c\u7b49\u5f85\u6e38\u620f\u91cd\u65b0\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    const-string v1, "The AI move matched no legal action, waiting for the next action window"

    .line 578
    const-string v2, "AI \u306e\u6253\u724c\u304c\u6709\u52b9\u306a\u64cd\u4f5c\u3068\u4e00\u81f4\u3057\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u6b21\u306e\u64cd\u4f5c\u6a5f\u4f1a\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 576
    const-string v3, "AI \u52a8\u4f5c\u4e0e\u5408\u6cd5\u64cd\u4f5c\u672a\u80fd\u5339\u914d\uff0c\u7b49\u5f85\u65b0\u7684\u64cd\u4f5c\u7a97\u53e3"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    const-string v1, "A hint packet was too large and was dropped, waiting for the next turn"

    .line 581
    const-string v2, "\u30d2\u30f3\u30c8\u306e\u30d1\u30b1\u30c3\u30c8\u304c\u5927\u304d\u3059\u304e\u308b\u305f\u3081\u7834\u68c4\u3057\u307e\u3057\u305f\u3002\u6b21\u306e\u624b\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 579
    const-string v3, "\u63d0\u793a\u6570\u636e\u5305\u8fc7\u5927\u88ab\u4e22\u5f03\uff0c\u7b49\u5f85\u4e0b\u4e00\u624b"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 583
    const-string v1, "The game acted automatically, waiting for the next sync"

    .line 584
    const-string v2, "\u30b2\u30fc\u30e0\u5074\u306e\u81ea\u52d5\u64cd\u4f5c\u304c\u5b8c\u4e86\u3057\u307e\u3057\u305f\u3002\u6b21\u306e\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 582
    const-string v3, "\u6e38\u620f\u81ea\u52a8\u64cd\u4f5c\u5df2\u5b8c\u6210\uff0c\u7b49\u5f85\u4e0b\u4e00\u6b21\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    const-string v1, "Unexpected move feedback, waiting to resync"

    .line 586
    const-string v2, "\u64cd\u4f5c\u30d5\u30a3\u30fc\u30c9\u30d0\u30c3\u30af\u306e\u5f62\u5f0f\u304c\u4e0d\u6b63\u3067\u3059\u3002\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    .line 585
    const-string v3, "\u64cd\u4f5c\u53cd\u9988\u683c\u5f0f\u5f02\u5e38\uff0c\u7b49\u5f85\u91cd\u65b0\u540c\u6b65"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 587
    const-string v1, "Cannot enable this model"

    const-string v2, "\u3053\u306e\u30e2\u30c7\u30eb\u3092\u6709\u52b9\u306b\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u542f\u7528\u6a21\u578b"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    const-string v1, "Self-test failed"

    const-string v2, "\u81ea\u5df1\u8a3a\u65ad\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u81ea\u68c0\u5931\u8d25"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    const-string v1, "Model import failed; the built-in model stays in use."

    .line 591
    const-string v2, "\u30e2\u30c7\u30eb\u306e\u53d6\u308a\u8fbc\u307f\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u5185\u8535\u30e2\u30c7\u30eb\u306e\u307e\u307e\u7d9a\u884c\u3057\u307e\u3059\u3002"

    .line 589
    const-string v3, "\u6a21\u578b\u5bfc\u5165\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u5185\u7f6e\u6a21\u578b\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    const-string v1, "Loading\u2026"

    const-string v2, "\u8aad\u307f\u8fbc\u307f\u4e2d\u2026"

    const-string v3, "\u8bfb\u53d6\u4e2d\u2026"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    const-string v1, "The unlock catalog is checked automatically at startup"

    .line 596
    const-string v2, "\u8d77\u52d5\u6642\u306b\u30a2\u30f3\u30ed\u30c3\u30af\u30ab\u30bf\u30ed\u30b0\u3092\u81ea\u52d5\u78ba\u8a8d\u3057\u307e\u3059"

    .line 595
    const-string v3, "\u542f\u52a8\u65f6\u4f1a\u81ea\u52a8\u68c0\u67e5\u89e3\u9501\u6e05\u5355"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    const-string v1, "Checking the repository catalog\u2026"

    .line 598
    const-string v2, "\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u30ab\u30bf\u30ed\u30b0\u3092\u78ba\u8a8d\u4e2d\u2026"

    .line 597
    const-string v3, "\u6b63\u5728\u68c0\u67e5\u4ed3\u5e93\u89e3\u9501\u6e05\u5355\u2026"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    const-string v1, "Checked; the current catalog is up to date"

    .line 600
    const-string v2, "\u78ba\u8a8d\u6e08\u307f\u3002\u73fe\u5728\u306e\u30ab\u30bf\u30ed\u30b0\u306f\u6700\u65b0\u3067\u3059"

    .line 599
    const-string v3, "\u5df2\u68c0\u67e5\uff0c\u5f53\u524d\u6e05\u5355\u65e0\u9700\u66f4\u65b0"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    const-string v1, "Catalog updated; fully restart the game to apply"

    .line 602
    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u3092\u66f4\u65b0\u3057\u307e\u3057\u305f\u3002\u30b2\u30fc\u30e0\u3092\u5b8c\u5168\u518d\u8d77\u52d5\u3059\u308b\u3068\u53cd\u6620\u3055\u308c\u307e\u3059"

    .line 601
    const-string v3, "\u89e3\u9501\u6e05\u5355\u5df2\u66f4\u65b0\uff0c\u5b8c\u5168\u91cd\u542f\u6e38\u620f\u540e\u751f\u6548"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v1, "Cannot read the unlock catalog"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u3092\u8aad\u307f\u8fbc\u3081\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u8bfb\u53d6\u89e3\u9501\u6e05\u5355"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v1, "Could not reach the GitHub update source; check the network or mirror settings"

    .line 606
    const-string v2, "GitHub \u306e\u66f4\u65b0\u5143\u306b\u63a5\u7d9a\u3067\u304d\u307e\u305b\u3093\u3002\u901a\u4fe1\u74b0\u5883\u307e\u305f\u306f\u30df\u30e9\u30fc\u8a2d\u5b9a\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044"

    .line 604
    const-string v3, "\u65e0\u6cd5\u8fde\u63a5 GitHub \u66f4\u65b0\u6e90\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u6216\u52a0\u901f\u8bbe\u7f6e"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    const-string v1, "Testing the mirrors\u2026"

    const-string v2, "\u5404\u30df\u30e9\u30fc\u3092\u30c6\u30b9\u30c8\u4e2d\u2026"

    const-string v3, "\u6b63\u5728\u6d4b\u8bd5\u5404\u52a0\u901f\u6e90\u2026"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const-string v1, "Every mirror failed; the previous connection settings are kept"

    .line 611
    const-string v2, "\u3059\u3079\u3066\u306e\u7d4c\u8def\u3067\u30c6\u30b9\u30c8\u304c\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u4ee5\u524d\u306e\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u6301\u3057\u307e\u3059"

    .line 609
    const-string v3, "\u5168\u90e8\u7ebf\u8def\u6d4b\u8bd5\u5931\u8d25\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    const-string v1, "The test did not finish; the previous connection settings are kept"

    .line 613
    const-string v2, "\u30c6\u30b9\u30c8\u304c\u5b8c\u4e86\u3057\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u4ee5\u524d\u306e\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u6301\u3057\u307e\u3059"

    .line 612
    const-string v3, "\u6d4b\u901f\u672a\u5b8c\u6210\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    const-string v1, "test interrupted"

    const-string v2, "\u30c6\u30b9\u30c8\u4e2d\u65ad"

    const-string v3, "\u6d4b\u8bd5\u4e2d\u65ad"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    const-string v1, "request timed out"

    const-string v2, "\u30ea\u30af\u30a8\u30b9\u30c8\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8\u3057\u307e\u3057\u305f"

    const-string v3, "\u8bf7\u6c42\u8d85\u65f6"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    const-string v1, "the host name could not be resolved"

    const-string v2, "\u30db\u30b9\u30c8\u540d\u3092\u89e3\u6c7a\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u57df\u540d\u65e0\u6cd5\u89e3\u6790"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    const-string v1, "the HTTPS connection failed"

    const-string v2, "HTTPS \u63a5\u7d9a\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "HTTPS \u8fde\u63a5\u5931\u8d25"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    const-string v1, "connection failed"

    const-string v2, "\u63a5\u7d9a\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u8fde\u63a5\u5931\u8d25"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    const-string v1, "the response is not a valid catalog"

    const-string v2, "\u5fdc\u7b54\u304c\u6709\u52b9\u306a\u30ab\u30bf\u30ed\u30b0\u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u8fd4\u56de\u5185\u5bb9\u4e0d\u662f\u6709\u6548\u6e05\u5355"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    const-string v1, "the request failed"

    const-string v2, "\u30ea\u30af\u30a8\u30b9\u30c8\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u8bf7\u6c42\u5931\u8d25"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    const-string v1, "the address is not valid"

    const-string v2, "\u30a2\u30c9\u30ec\u30b9\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u5730\u5740\u65e0\u6548"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    const-string v1, "Connection settings saved; they apply to the next check and download"

    .line 624
    const-string v2, "\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u5b58\u3057\u307e\u3057\u305f\u3002\u6b21\u56de\u306e\u78ba\u8a8d\u3068\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304b\u3089\u9069\u7528\u3055\u308c\u307e\u3059"

    .line 622
    const-string v3, "\u8fde\u63a5\u8bbe\u7f6e\u5df2\u4fdd\u5b58\uff0c\u4e0b\u6b21\u68c0\u67e5\u548c\u4e0b\u8f7d\u65f6\u4f7f\u7528"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT:Ljava/util/Map;

    .line 628
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    .line 630
    const-string v1, "the recommendation expired"

    const-string v2, "\u63a8\u5968\u624b\u304c\u671f\u9650\u5207\u308c\u306b\u306a\u308a\u307e\u3057\u305f"

    const-string v3, "\u63a8\u8350\u5df2\u8fc7\u671f"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    const-string v1, "the turn check failed"

    const-string v2, "\u5de1\u76ee\u306e\u7167\u5408\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u56de\u5408\u6821\u9a8c\u672a\u901a\u8fc7"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    const-string v1, "the hand check failed"

    const-string v2, "\u624b\u724c\u306e\u7167\u5408\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u624b\u724c\u6821\u9a8c\u672a\u901a\u8fc7"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 633
    const-string v1, "that tile cannot be played right now"

    .line 634
    const-string v2, "\u305d\u306e\u724c\u306f\u73fe\u5728\u9078\u629e\u3067\u304d\u307e\u305b\u3093"

    .line 633
    const-string v3, "\u76ee\u6807\u724c\u5f53\u524d\u4e0d\u53ef\u64cd\u4f5c"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    const-string v1, "the call or riichi line changed"

    .line 636
    const-string v2, "\u526f\u9732\u30fb\u7acb\u76f4\u306e\u7d44\u307f\u5408\u308f\u305b\u304c\u5909\u308f\u308a\u307e\u3057\u305f"

    .line 635
    const-string v3, "\u9e23\u724c\u6216\u7acb\u76f4\u7ec4\u5408\u5df2\u53d8\u5316"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 637
    const-string v1, "the target tile or seat changed"

    .line 638
    const-string v2, "\u5bfe\u8c61\u306e\u724c\u307e\u305f\u306f\u5e2d\u304c\u5909\u308f\u308a\u307e\u3057\u305f"

    .line 637
    const-string v3, "\u76ee\u6807\u724c\u6216\u5ea7\u4f4d\u5df2\u53d8\u5316"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    const-string v1, "a win is available, confirm manually"

    .line 640
    const-string v2, "\u548c\u4e86\u3067\u304d\u307e\u3059\u3002\u624b\u52d5\u3067\u78ba\u5b9a\u3057\u3066\u304f\u3060\u3055\u3044"

    .line 639
    const-string v3, "\u53ef\u4ee5\u548c\u724c\uff0c\u8bf7\u624b\u52a8\u786e\u8ba4"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    const-string v1, "a special action is being selected"

    const-string v2, "\u7279\u6b8a\u64cd\u4f5c\u3092\u9078\u629e\u4e2d\u3067\u3059"

    const-string v3, "\u6b63\u5728\u9009\u62e9\u7279\u6b8a\u64cd\u4f5c"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    const-string v1, "the server did not confirm the move"

    .line 643
    const-string v2, "\u30b5\u30fc\u30d0\u30fc\u304c\u64cd\u4f5c\u3092\u78ba\u8a8d\u3057\u307e\u305b\u3093\u3067\u3057\u305f"

    .line 642
    const-string v3, "\u670d\u52a1\u5668\u672a\u786e\u8ba4\u64cd\u4f5c"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    const-string v1, "unexpected game action state"

    const-string v2, "\u30b2\u30fc\u30e0\u306e\u64cd\u4f5c\u72b6\u614b\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e38\u620f\u64cd\u4f5c\u72b6\u6001\u5f02\u5e38"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 628
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS:Ljava/util/Map;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final EXACT$lambda$3$put(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 508
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;

    invoke-direct {v0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final REJECTIONS$lambda$5$put$4(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 629
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;

    invoke-direct {v0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 458
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v1, 0x2013

    const/16 v2, 0x2d

    const/4 v3, 0x0

    .line 459
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/16 v7, 0x2014

    const/16 v8, 0x2d

    const/4 v9, 0x0

    .line 460
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3000

    const/16 v2, 0x20

    .line 461
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xa0

    const/16 v8, 0x20

    .line 462
    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    .line 463
    new-instance p1, Lkotlin/text/Regex;

    const-string v0, "\\s+"

    invoke-direct {p1, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v0, " "

    invoke-virtual {p1, p0, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final pattern(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 6

    .line 490
    new-instance p0, Lkotlin/text/Regex;

    const-string v0, "^\u968f\u673a\u7b49\u5f85 ([0-9.]+) \u79d2 \u00b7 \u53ef\u968f\u65f6\u5173\u95ed$"

    invoke-direct {p0, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object p0

    const/4 v0, 0x4

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p0, :cond_4

    .line 481
    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 482
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v4, :cond_3

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 485
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u96a8\u6a5f\u7b49\u5019 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u79d2 \u00b7 \u53ef\u96a8\u6642\u95dc\u9589"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 484
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u79d2\u5f85\u6a5f\u4e2d \u00b7 \u3044\u3064\u3067\u3082\u505c\u6b62\u3067\u304d\u307e\u3059"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 483
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Waiting "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " s \u00b7 you can stop it anytime"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    return-object v3

    .line 490
    :cond_4
    new-instance p0, Lkotlin/text/Regex;

    const-string v5, "^(.+)\uff0c\u7b49\u5f85\u65b0\u7684\u5b8c\u6574\u724c\u5c40\u72b6\u6001$"

    invoke-direct {p0, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 491
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->REJECTIONS:Ljava/util/Map;

    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;

    if-nez p0, :cond_5

    return-object v3

    .line 492
    :cond_5
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v4, :cond_9

    if-eq p1, v2, :cond_8

    if-eq p1, v1, :cond_7

    if-ne p1, v0, :cond_6

    goto :goto_1

    :cond_6
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 496
    :cond_7
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/TraditionalChinese;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TraditionalChinese;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getZh()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/TraditionalChinese;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff0c\u7b49\u5f85\u65b0\u7684\u5b8c\u6574\u724c\u5c40\u72c0\u614b"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 494
    :cond_8
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getJa()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u3002\u5bfe\u5c40\u72b6\u614b\u306e\u5b8c\u5168\u306a\u518d\u540c\u671f\u3092\u5f85\u3063\u3066\u3044\u307e\u3059"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 493
    :cond_9
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getEn()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", waiting for a full game state"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_a
    :goto_1
    return-object v3
.end method


# virtual methods
.method public final trim(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 2

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 466
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    if-ne p2, v0, :cond_0

    return-object p1

    .line 467
    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 468
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object p1

    .line 469
    :cond_1
    invoke-direct {p0, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->pattern(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    return-object p0

    .line 472
    :cond_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->EXACT:Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;

    if-nez p0, :cond_3

    return-object p1

    .line 475
    :cond_3
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getZh()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getEn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;->getJa()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p1, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
