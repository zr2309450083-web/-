.class public Lorg/lsposed/lspatch/share/LSPConfig;
.super Ljava/lang/Object;
.source "LSPConfig.java"


# static fields
.field public static final instance:Lorg/lsposed/lspatch/share/LSPConfig;


# instance fields
.field public API_CODE:I

.field public CORE_VERSION_CODE:I

.field public CORE_VERSION_HASH:Ljava/lang/String;

.field public CORE_VERSION_NAME:Ljava/lang/String;

.field public VERSION_CODE:I

.field public VERSION_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Lorg/lsposed/lspatch/share/LSPConfig;

    invoke-direct {v0}, Lorg/lsposed/lspatch/share/LSPConfig;-><init>()V

    sput-object v0, Lorg/lsposed/lspatch/share/LSPConfig;->instance:Lorg/lsposed/lspatch/share/LSPConfig;

    const/16 v1, 0x66

    .line 19
    iput v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->API_CODE:I

    const/16 v1, 0x1e7

    .line 20
    iput v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->VERSION_CODE:I

    .line 21
    const-string v1, "1.2"

    iput-object v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->VERSION_NAME:Ljava/lang/String;

    const/16 v1, 0x1c8a

    .line 22
    iput v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->CORE_VERSION_CODE:I

    .line 23
    const-string v1, "canary-3106"

    iput-object v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->CORE_VERSION_NAME:Ljava/lang/String;

    .line 24
    const-string v1, "e00c5c5038bbcc14e0b382ab893301d6993e6989"

    iput-object v1, v0, Lorg/lsposed/lspatch/share/LSPConfig;->CORE_VERSION_HASH:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
