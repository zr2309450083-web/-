.class public final enum Lorg/lsposed/patch/util/Logger$Stage;
.super Ljava/lang/Enum;
.source "Logger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lsposed/patch/util/Logger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Stage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/lsposed/patch/util/Logger$Stage;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum DONE:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum EMBEDDING:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum INJECTING:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum PACKING_SPLIT:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum READING:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum REWRITING:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum SIGNING:Lorg/lsposed/patch/util/Logger$Stage;

.field public static final enum WRITING:Lorg/lsposed/patch/util/Logger$Stage;


# direct methods
.method private static synthetic $values()[Lorg/lsposed/patch/util/Logger$Stage;
    .locals 8

    .line 23
    sget-object v0, Lorg/lsposed/patch/util/Logger$Stage;->READING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v1, Lorg/lsposed/patch/util/Logger$Stage;->SIGNING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v2, Lorg/lsposed/patch/util/Logger$Stage;->PACKING_SPLIT:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v3, Lorg/lsposed/patch/util/Logger$Stage;->REWRITING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v4, Lorg/lsposed/patch/util/Logger$Stage;->INJECTING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v5, Lorg/lsposed/patch/util/Logger$Stage;->EMBEDDING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v6, Lorg/lsposed/patch/util/Logger$Stage;->WRITING:Lorg/lsposed/patch/util/Logger$Stage;

    sget-object v7, Lorg/lsposed/patch/util/Logger$Stage;->DONE:Lorg/lsposed/patch/util/Logger$Stage;

    filled-new-array/range {v0 .. v7}, [Lorg/lsposed/patch/util/Logger$Stage;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 24
    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "READING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->READING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "SIGNING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->SIGNING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "PACKING_SPLIT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->PACKING_SPLIT:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "REWRITING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->REWRITING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "INJECTING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->INJECTING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "EMBEDDING"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->EMBEDDING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "WRITING"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->WRITING:Lorg/lsposed/patch/util/Logger$Stage;

    new-instance v0, Lorg/lsposed/patch/util/Logger$Stage;

    const-string v1, "DONE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lorg/lsposed/patch/util/Logger$Stage;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->DONE:Lorg/lsposed/patch/util/Logger$Stage;

    .line 23
    invoke-static {}, Lorg/lsposed/patch/util/Logger$Stage;->$values()[Lorg/lsposed/patch/util/Logger$Stage;

    move-result-object v0

    sput-object v0, Lorg/lsposed/patch/util/Logger$Stage;->$VALUES:[Lorg/lsposed/patch/util/Logger$Stage;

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

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/lsposed/patch/util/Logger$Stage;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    const-class v0, Lorg/lsposed/patch/util/Logger$Stage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/lsposed/patch/util/Logger$Stage;

    return-object p0
.end method

.method public static values()[Lorg/lsposed/patch/util/Logger$Stage;
    .locals 1

    .line 23
    sget-object v0, Lorg/lsposed/patch/util/Logger$Stage;->$VALUES:[Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v0}, [Lorg/lsposed/patch/util/Logger$Stage;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/lsposed/patch/util/Logger$Stage;

    return-object v0
.end method
