.class final enum Lcom/android/tools/build/apkzlib/zip/ZipFileState;
.super Ljava/lang/Enum;
.source "ZipFileState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zip/ZipFileState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zip/ZipFileState;

.field public static final enum CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

.field public static final enum OPEN_RO:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

.field public static final enum OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zip/ZipFileState;
    .locals 3

    .line 20
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RO:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    filled-new-array {v0, v1, v2}, [Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const-string v1, "CLOSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipFileState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->CLOSED:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 25
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const-string v1, "OPEN_RO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipFileState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RO:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 28
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    const-string v1, "OPEN_RW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/zip/ZipFileState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->OPEN_RW:Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    .line 20
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->$values()[Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/ZipFileState;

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

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/ZipFileState;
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
    const-class v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zip/ZipFileState;
    .locals 1

    .line 20
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/ZipFileState;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zip/ZipFileState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zip/ZipFileState;

    return-object v0
.end method
