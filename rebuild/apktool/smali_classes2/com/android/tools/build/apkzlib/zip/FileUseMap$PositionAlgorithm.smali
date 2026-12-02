.class public final enum Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;
.super Ljava/lang/Enum;
.source "FileUseMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/FileUseMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PositionAlgorithm"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

.field public static final enum BEST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

.field public static final enum FIRST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;
    .locals 2

    .line 591
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->BEST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->FIRST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    filled-new-array {v0, v1}, [Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 593
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    const-string v1, "BEST_FIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->BEST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    .line 596
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    const-string v1, "FIRST_FIT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->FIRST_FIT:Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    .line 591
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->$values()[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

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

    .line 591
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 591
    const-class v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;
    .locals 1

    .line 591
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zip/FileUseMap$PositionAlgorithm;

    return-object v0
.end method
