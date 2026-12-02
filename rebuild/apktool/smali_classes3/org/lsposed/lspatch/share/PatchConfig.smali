.class public Lorg/lsposed/lspatch/share/PatchConfig;
.super Ljava/lang/Object;
.source "PatchConfig.java"


# instance fields
.field public final addedPermissions:[Ljava/lang/String;

.field public final appComponentFactory:Ljava/lang/String;

.field public final debuggable:Z

.field public final injectDex:Z

.field public final injectDocumentsProvider:Z

.field public final lspConfig:Lorg/lsposed/lspatch/share/LSPConfig;

.field public final managerPackageName:Ljava/lang/String;

.field public final originalSignature:Ljava/lang/String;

.field public final sigBypassLevel:I

.field public final useManager:Z

.field public final versionCode:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(ZZLjava/lang/Integer;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-boolean p1, p0, Lorg/lsposed/lspatch/share/PatchConfig;->useManager:Z

    .line 59
    iput-boolean p2, p0, Lorg/lsposed/lspatch/share/PatchConfig;->debuggable:Z

    .line 60
    iput-object p3, p0, Lorg/lsposed/lspatch/share/PatchConfig;->versionCode:Ljava/lang/Integer;

    .line 61
    iput p4, p0, Lorg/lsposed/lspatch/share/PatchConfig;->sigBypassLevel:I

    .line 62
    iput-object p5, p0, Lorg/lsposed/lspatch/share/PatchConfig;->originalSignature:Ljava/lang/String;

    .line 63
    iput-object p6, p0, Lorg/lsposed/lspatch/share/PatchConfig;->appComponentFactory:Ljava/lang/String;

    .line 64
    iput-boolean p7, p0, Lorg/lsposed/lspatch/share/PatchConfig;->injectDex:Z

    .line 65
    iput-object p8, p0, Lorg/lsposed/lspatch/share/PatchConfig;->addedPermissions:[Ljava/lang/String;

    .line 66
    iput-boolean p9, p0, Lorg/lsposed/lspatch/share/PatchConfig;->injectDocumentsProvider:Z

    if-eqz p1, :cond_1

    if-eqz p10, :cond_0

    .line 68
    invoke-virtual {p10}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    const-string p10, "org.lsposed.lspatch"

    :goto_0
    iput-object p10, p0, Lorg/lsposed/lspatch/share/PatchConfig;->managerPackageName:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, Lorg/lsposed/lspatch/share/PatchConfig;->managerPackageName:Ljava/lang/String;

    .line 74
    :goto_1
    sget-object p1, Lorg/lsposed/lspatch/share/LSPConfig;->instance:Lorg/lsposed/lspatch/share/LSPConfig;

    iput-object p1, p0, Lorg/lsposed/lspatch/share/PatchConfig;->lspConfig:Lorg/lsposed/lspatch/share/LSPConfig;

    return-void
.end method


# virtual methods
.method public resolveManagerPackageName()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lorg/lsposed/lspatch/share/PatchConfig;->managerPackageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    iget-object p0, p0, Lorg/lsposed/lspatch/share/PatchConfig;->managerPackageName:Ljava/lang/String;

    return-object p0

    .line 82
    :cond_0
    const-string p0, "org.lsposed.lspatch"

    return-object p0
.end method
