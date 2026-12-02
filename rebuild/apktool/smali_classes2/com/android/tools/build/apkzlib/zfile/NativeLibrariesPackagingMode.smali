.class public final enum Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
.super Ljava/lang/Enum;
.source "NativeLibrariesPackagingMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

.field public static final enum COMPRESSED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

.field public static final enum UNCOMPRESSED_AND_ALIGNED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
    .locals 2

    .line 20
    sget-object v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->COMPRESSED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    sget-object v1, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->UNCOMPRESSED_AND_ALIGNED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    filled-new-array {v0, v1}, [Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    const-string v1, "COMPRESSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->COMPRESSED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    .line 31
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    const-string v1, "UNCOMPRESSED_AND_ALIGNED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->UNCOMPRESSED_AND_ALIGNED:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    .line 20
    invoke-static {}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->$values()[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->$VALUES:[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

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

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 20
    const-class v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
    .locals 1

    .line 20
    sget-object v0, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->$VALUES:[Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    return-object v0
.end method
