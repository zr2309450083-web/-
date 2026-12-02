.class public final enum Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
.super Ljava/lang/Enum;
.source "DataDescriptorType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

.field public static final enum DATA_DESCRIPTOR_WITHOUT_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

.field public static final enum DATA_DESCRIPTOR_WITH_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

.field public static final enum NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;


# instance fields
.field public size:I


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 3

    .line 28
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    sget-object v1, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITHOUT_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    sget-object v2, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITH_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    filled-new-array {v0, v1, v2}, [Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 30
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    const-string v1, "NO_DATA_DESCRIPTOR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->NO_DATA_DESCRIPTOR:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    .line 33
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    const/4 v1, 0x1

    const/16 v2, 0xc

    const-string v3, "DATA_DESCRIPTOR_WITHOUT_SIGNATURE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITHOUT_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    .line 36
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    const/4 v1, 0x2

    const/16 v2, 0x10

    const-string v3, "DATA_DESCRIPTOR_WITH_SIGNATURE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->DATA_DESCRIPTOR_WITH_SIGNATURE:Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    .line 28
    invoke-static {}, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->$values()[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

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

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput p3, p0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->size:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 28
    const-class v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;
    .locals 1

    .line 28
    sget-object v0, Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->$VALUES:[Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/zip/DataDescriptorType;

    return-object v0
.end method
