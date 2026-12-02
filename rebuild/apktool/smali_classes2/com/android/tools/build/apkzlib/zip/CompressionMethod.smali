.class public final enum Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
.super Ljava/lang/Enum;
.source "CompressionMethod.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zip/CompressionMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

.field public static final enum DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

.field public static final enum STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;


# instance fields
.field methodCode:I


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 2

    .line 22
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    filled-new-array {v0, v1}, [Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 24
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    const-string v1, "STORE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->STORE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 27
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    const/4 v1, 0x1

    const/16 v2, 0x8

    const-string v3, "DEFLATE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 22
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->$values()[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->methodCode:I

    return-void
.end method

.method static fromCode(J)Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 6
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 49
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->values()[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 50
    iget v4, v3, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->methodCode:I

    int-to-long v4, v4

    cmp-long v4, v4, p0

    if-nez v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 22
    const-class v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 1

    .line 22
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    return-object v0
.end method
