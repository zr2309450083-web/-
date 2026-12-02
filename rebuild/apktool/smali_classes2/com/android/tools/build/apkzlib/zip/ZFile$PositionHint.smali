.class final enum Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;
.super Ljava/lang/Enum;
.source "ZFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/ZFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "PositionHint"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

.field public static final enum ANYWHERE:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

.field public static final enum LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;
    .locals 2

    .line 2886
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->ANYWHERE:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    filled-new-array {v0, v1}, [Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 2888
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    const-string v1, "ANYWHERE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->ANYWHERE:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    .line 2891
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    const-string v1, "LOWEST_OFFSET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->LOWEST_OFFSET:Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    .line 2886
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->$values()[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2886
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 2886
    const-class v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;
    .locals 1

    .line 2886
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zip/ZFile$PositionHint;

    return-object v0
.end method
