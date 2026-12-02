.class final enum Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;
.super Ljava/lang/Enum;
.source "AiScreen.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;",
        "",
        "zh",
        "",
        "en",
        "ja",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getZh",
        "()Ljava/lang/String;",
        "getEn",
        "getJa",
        "IMPORTING",
        "IMPORT_FAILED",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

.field public static final enum IMPORTING:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

.field public static final enum IMPORT_FAILED:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;


# instance fields
.field private final en:Ljava/lang/String;

.field private final ja:Ljava/lang/String;

.field private final zh:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;
    .locals 2

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->IMPORTING:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->IMPORT_FAILED:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    filled-new-array {v0, v1}, [Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 560
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    const-string v4, "Copying and checking the model\u2026"

    const-string v5, "\u30e2\u30c7\u30eb\u3092\u30b3\u30d4\u30fc\u3057\u3066\u78ba\u8a8d\u4e2d\u2026"

    const-string v1, "IMPORTING"

    const/4 v2, 0x0

    const-string v3, "\u6b63\u5728\u590d\u5236\u5e76\u68c0\u67e5\u6a21\u578b\u2026"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->IMPORTING:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    .line 561
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    const-string v11, "Model import failed; the built-in model stays in use."

    .line 562
    const-string v12, "\u30e2\u30c7\u30eb\u306e\u53d6\u308a\u8fbc\u307f\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u5185\u8535\u30e2\u30c7\u30eb\u306e\u307e\u307e\u7d9a\u884c\u3057\u307e\u3059\u3002"

    .line 561
    const-string v8, "IMPORT_FAILED"

    const/4 v9, 0x1

    const-string v10, "\u6a21\u578b\u5bfc\u5165\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u5185\u7f6e\u6a21\u578b\u3002"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->IMPORT_FAILED:Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->$values()[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 559
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->zh:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->en:Ljava/lang/String;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->ja:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 563
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 563
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;

    return-object v0
.end method


# virtual methods
.method public final getEn()Ljava/lang/String;
    .locals 0

    .line 559
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->en:Ljava/lang/String;

    return-object p0
.end method

.method public final getJa()Ljava/lang/String;
    .locals 0

    .line 559
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->ja:Ljava/lang/String;

    return-object p0
.end method

.method public final getZh()Ljava/lang/String;
    .locals 0

    .line 559
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;->zh:Ljava/lang/String;

    return-object p0
.end method
