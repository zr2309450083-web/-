.class public Lorg/lsposed/lspatch/share/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final CONFIG_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/config.json"

.field public static final DOCUMENTS_PROVIDER_AUTHORITY_SUFFIX:Ljava/lang/String; = ".lspatch.documents"

.field public static final DOCUMENTS_PROVIDER_CLASS:Ljava/lang/String; = "org.lsposed.lspatch.loader.LSPatchDocumentsProvider"

.field public static final EMBEDDED_MODULES_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/modules/"

.field public static final LOADER_DEX_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/loader.dex"

.field public static final MANAGER_PACKAGE_NAME:Ljava/lang/String; = "org.lsposed.lspatch"

.field public static final MANAGER_SERVICE_NAME:Ljava/lang/String; = "org.lsposed.lspatch.manager.ModuleService"

.field public static final META_LOADER_DEX_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/metaloader.dex"

.field public static final MIGRATE_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/migrate.zip"

.field public static final MIN_ROLLING_VERSION_CODE:I = 0x15c

.field public static final ORIGINAL_APK_ASSET_PATH:Ljava/lang/String; = "assets/lspatch/origin.apk"

.field public static final PATCH_FILE_SUFFIX:Ljava/lang/String; = "-lspatched.apk"

.field public static final PROXY_APP_COMPONENT_FACTORY:Ljava/lang/String; = "org.lsposed.lspatch.metaloader.LSPAppComponentFactoryStub"

.field public static final SIGBYPASS_LV_DISABLE:I = 0x0

.field public static final SIGBYPASS_LV_MAX:I = 0x4

.field public static final SIGBYPASS_LV_PM:I = 0x1

.field public static final SIGBYPASS_LV_PM_OPENAT:I = 0x2

.field public static final SIGBYPASS_LV_PM_OPENAT_SVC:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
