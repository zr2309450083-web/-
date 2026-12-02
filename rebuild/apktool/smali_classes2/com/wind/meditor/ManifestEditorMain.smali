.class public Lcom/wind/meditor/ManifestEditorMain;
.super Lcom/wind/meditor/base/BaseCommand;
.source "ManifestEditorMain.java"


# static fields
.field private static final ANDROID_NAMESPACE:Ljava/lang/String; = "android-"

.field private static final MULTI_NAME_SEPERATER:Ljava/lang/String; = ":"


# instance fields
.field private activityList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "activity-config"
        description = "add or replace an activity node, format: activity-name[:exported], supports true/false or 1/0 for exported, multi option is supported"
        longOpt = "activity"
        opt = "act"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private applicationAttributeList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "application-attribute-name-value"
        description = "set the application attribute,  name and value should be separated by : , if name is in android namespace, prefix \"android-\" should be set, multi option is supported"
        longOpt = "applicationAttribute"
        opt = "aa"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private applicationName:Ljava/lang/String;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "new-application-name"
        description = "set the app entry application name"
        longOpt = "applicationName"
        opt = "an"
    .end annotation
.end field

.field private debuggable:I
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "0 or 1"
        description = "set 1 to make the app debuggable = true, set 0 to make the app debuggable = false"
        longOpt = "debuggable"
        opt = "d"
    .end annotation
.end field

.field private deleteMetaDataList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "delete-meta-data-name"
        description = "delete the meta data name, multi option is supported"
        longOpt = "deleteMetaDataList"
        opt = "dmd"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private extractNativeLibs:I
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "0 or 1"
        description = "set 1 to make extractNativeLibs = true, set 0 to make extractNativeLibs = false"
        longOpt = "extractNativeLibs"
        opt = "e"
    .end annotation
.end field

.field private forceOverwrite:Z
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        description = "force overwrite"
        hasArg = false
        longOpt = "force"
        opt = "f"
    .end annotation
.end field

.field private manifestAttributeList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "manifest-attribute-name-value"
        description = "set the app manifest attribute,  name and value should be separated by : , if name is in android namespace, prefix \"android-\" should be set, multi option is supported"
        longOpt = "manifestAttribute"
        opt = "ma"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private metaDataList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "meta-data-name-value"
        description = "add the meta data,  name and value should be separated by :, multi option is supported"
        longOpt = "metaData"
        opt = "md"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private needSignApk:Z
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        description = "use jarsigner to sign the output apk file"
        hasArg = false
        longOpt = "signApk"
        opt = "s"
    .end annotation
.end field

.field private output:Ljava/lang/String;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "output-file"
        description = "output modified xml or apk file, default is $source_apk_dir/[file-name]-new.xml or [file-name]-new-unsigned.apk"
        longOpt = "output"
        opt = "o"
    .end annotation
.end field

.field private packageName:Ljava/lang/String;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "new-package-name"
        description = "set the android manifest package name"
        longOpt = "packageName"
        opt = "pkg"
    .end annotation
.end field

.field private usesPermissionList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "uses-permission-name"
        description = "add the app uses permission name to the manifest file, multi option is supported"
        longOpt = "usesPermission"
        opt = "up"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usesSdkAttributeList:Ljava/util/List;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "uses-sdk-attribute-name-value"
        description = "set the uses sdk attribute,  name and value should be separated by : , if name is in android namespace, prefix \"android-\" should be set, multi option is supported"
        longOpt = "usesSdkAttribute"
        opt = "ua"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private versionCode:I
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "new-version-code"
        description = "set the app version code"
        longOpt = "versionCode"
        opt = "vc"
    .end annotation
.end field

.field private versionName:Ljava/lang/String;
    .annotation runtime Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = "new-version-name"
        description = "set the app version name"
        longOpt = "versionName"
        opt = "vn"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Lcom/wind/meditor/base/BaseCommand;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/wind/meditor/ManifestEditorMain;->forceOverwrite:Z

    .line 32
    iput-boolean v0, p0, Lcom/wind/meditor/ManifestEditorMain;->needSignApk:Z

    const/4 v0, -0x1

    .line 47
    iput v0, p0, Lcom/wind/meditor/ManifestEditorMain;->debuggable:I

    .line 51
    iput v0, p0, Lcom/wind/meditor/ManifestEditorMain;->extractNativeLibs:I

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->usesPermissionList:Ljava/util/List;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->manifestAttributeList:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->applicationAttributeList:Ljava/util/List;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->usesSdkAttributeList:Ljava/util/List;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->metaDataList:Ljava/util/List;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->deleteMetaDataList:Ljava/util/List;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->activityList:Ljava/util/List;

    return-void
.end method

.method private composeProperty()Lcom/wind/meditor/property/ModificationProperty;
    .locals 12

    .line 204
    new-instance v0, Lcom/wind/meditor/property/ModificationProperty;

    invoke-direct {v0}, Lcom/wind/meditor/property/ModificationProperty;-><init>()V

    .line 206
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->packageName:Ljava/lang/String;

    invoke-static {v1}, Lcom/wind/meditor/utils/Utils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 207
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v3, "package"

    iget-object v4, p0, Lcom/wind/meditor/ManifestEditorMain;->packageName:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lcom/wind/meditor/property/AttributeItem;->setNamespace(Ljava/lang/String;)Lcom/wind/meditor/property/AttributeItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 210
    :cond_0
    iget v1, p0, Lcom/wind/meditor/ManifestEditorMain;->versionCode:I

    if-lez v1, :cond_1

    .line 211
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    iget v3, p0, Lcom/wind/meditor/ManifestEditorMain;->versionCode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "versionCode"

    invoke-direct {v1, v4, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 214
    :cond_1
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->versionName:Ljava/lang/String;

    invoke-static {v1}, Lcom/wind/meditor/utils/Utils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 215
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v3, "versionName"

    iget-object v4, p0, Lcom/wind/meditor/ManifestEditorMain;->versionName:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 218
    :cond_2
    iget v1, p0, Lcom/wind/meditor/ManifestEditorMain;->debuggable:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v1, :cond_4

    .line 219
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    iget v5, p0, Lcom/wind/meditor/ManifestEditorMain;->debuggable:I

    if-eqz v5, :cond_3

    move v5, v3

    goto :goto_0

    :cond_3
    move v5, v4

    :goto_0
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const-string v6, "debuggable"

    invoke-direct {v1, v6, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 222
    :cond_4
    iget v1, p0, Lcom/wind/meditor/ManifestEditorMain;->extractNativeLibs:I

    if-ltz v1, :cond_6

    .line 223
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    iget v5, p0, Lcom/wind/meditor/ManifestEditorMain;->extractNativeLibs:I

    if-eqz v5, :cond_5

    move v5, v3

    goto :goto_1

    :cond_5
    move v5, v4

    :goto_1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const-string v6, "extractNativeLibs"

    invoke-direct {v1, v6, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 226
    :cond_6
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->applicationName:Ljava/lang/String;

    invoke-static {v1}, Lcom/wind/meditor/utils/Utils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 227
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v5, "name"

    iget-object v6, p0, Lcom/wind/meditor/ManifestEditorMain;->applicationName:Ljava/lang/String;

    invoke-direct {v1, v5, v6}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 230
    :cond_7
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->usesPermissionList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 231
    invoke-virtual {v0, v5}, Lcom/wind/meditor/property/ModificationProperty;->addUsesPermission(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_2

    .line 234
    :cond_8
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->manifestAttributeList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    const-string v7, ":"

    const-string v8, "android-"

    if-eqz v5, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 235
    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 236
    array-length v7, v5

    if-ne v7, v6, :cond_9

    .line 237
    aget-object v6, v5, v4

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 238
    new-instance v6, Lcom/wind/meditor/property/AttributeItem;

    aget-object v7, v5, v4

    .line 239
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 238
    invoke-virtual {v0, v6}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_3

    .line 241
    :cond_a
    new-instance v6, Lcom/wind/meditor/property/AttributeItem;

    aget-object v7, v5, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6, v2}, Lcom/wind/meditor/property/AttributeItem;->setNamespace(Ljava/lang/String;)Lcom/wind/meditor/property/AttributeItem;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_3

    .line 246
    :cond_b
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->applicationAttributeList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 247
    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 248
    array-length v9, v5

    if-ne v9, v6, :cond_c

    .line 249
    aget-object v9, v5, v4

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 250
    new-instance v9, Lcom/wind/meditor/property/AttributeItem;

    aget-object v10, v5, v4

    .line 251
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v9, v10, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 250
    invoke-virtual {v0, v9}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_4

    .line 253
    :cond_d
    new-instance v9, Lcom/wind/meditor/property/AttributeItem;

    aget-object v10, v5, v4

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v9, v10, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v9, v2}, Lcom/wind/meditor/property/AttributeItem;->setNamespace(Ljava/lang/String;)Lcom/wind/meditor/property/AttributeItem;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_4

    .line 258
    :cond_e
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->usesSdkAttributeList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 259
    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 260
    array-length v9, v5

    if-ne v9, v6, :cond_f

    .line 261
    aget-object v9, v5, v4

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 262
    new-instance v9, Lcom/wind/meditor/property/AttributeItem;

    aget-object v10, v5, v4

    .line 263
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v9, v10, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 262
    invoke-virtual {v0, v9}, Lcom/wind/meditor/property/ModificationProperty;->addUsesSdkAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_5

    .line 265
    :cond_10
    new-instance v9, Lcom/wind/meditor/property/AttributeItem;

    aget-object v10, v5, v4

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v9, v10, v5}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v9, v2}, Lcom/wind/meditor/property/AttributeItem;->setNamespace(Ljava/lang/String;)Lcom/wind/meditor/property/AttributeItem;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/wind/meditor/property/ModificationProperty;->addUsesSdkAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_5

    .line 270
    :cond_11
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->metaDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 271
    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 273
    array-length v5, v2

    if-ne v5, v6, :cond_12

    .line 274
    new-instance v5, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    aget-object v8, v2, v4

    aget-object v2, v2, v3

    invoke-direct {v5, v8, v2}, Lcom/wind/meditor/property/ModificationProperty$MetaData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/wind/meditor/property/ModificationProperty;->addMetaData(Lcom/wind/meditor/property/ModificationProperty$MetaData;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_6

    .line 278
    :cond_13
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->deleteMetaDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 279
    invoke-virtual {v0, v2}, Lcom/wind/meditor/property/ModificationProperty;->addDeleteMetaData(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_7

    .line 282
    :cond_14
    iget-object p0, p0, Lcom/wind/meditor/ManifestEditorMain;->activityList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_15
    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 283
    invoke-virtual {v1, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 284
    array-length v2, v1

    if-lt v2, v3, :cond_15

    .line 285
    new-instance v2, Lcom/wind/meditor/property/ModificationProperty$Activity;

    aget-object v5, v1, v4

    invoke-direct {v2, v5}, Lcom/wind/meditor/property/ModificationProperty$Activity;-><init>(Ljava/lang/String;)V

    .line 286
    array-length v5, v1

    if-lt v5, v6, :cond_18

    aget-object v5, v1, v3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_18

    .line 287
    const-string v5, "true"

    aget-object v8, v1, v3

    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_17

    const-string v5, "1"

    aget-object v1, v1, v3

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_9

    :cond_16
    move v1, v4

    goto :goto_a

    :cond_17
    :goto_9
    move v1, v3

    :goto_a
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/wind/meditor/property/ModificationProperty$Activity;->setExported(Ljava/lang/Boolean;)V

    .line 289
    :cond_18
    invoke-virtual {v0, v2}, Lcom/wind/meditor/property/ModificationProperty;->addActivity(Lcom/wind/meditor/property/ModificationProperty$Activity;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_8

    :cond_19
    return-object v0
.end method

.method public static varargs main([Ljava/lang/String;)V
    .locals 1

    .line 96
    new-instance v0, Lcom/wind/meditor/ManifestEditorMain;

    invoke-direct {v0}, Lcom/wind/meditor/ManifestEditorMain;-><init>()V

    invoke-virtual {v0, p0}, Lcom/wind/meditor/ManifestEditorMain;->doMain([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected doCommandLine()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->remainingArgs:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 102
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->remainingArgs:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_0

    .line 103
    const-string v0, "Please choose one xml or apk file you want to process. "

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->e(Ljava/lang/String;)V

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->remainingArgs:[Ljava/lang/String;

    array-length v0, v0

    if-le v0, v1, :cond_1

    .line 106
    const-string v0, "This tool can only used with one xml or apk file."

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->e(Ljava/lang/String;)V

    .line 108
    :cond_1
    invoke-virtual {p0}, Lcom/wind/meditor/ManifestEditorMain;->usage()V

    return-void

    .line 112
    :cond_2
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->remainingArgs:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 113
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    .line 116
    const-string v1, "input file %s  do not exist, please check it!"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->e(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0}, Lcom/wind/meditor/ManifestEditorMain;->usage()V

    return-void

    .line 121
    :cond_3
    invoke-static {v0}, Lcom/wind/meditor/utils/FileTypeUtils;->isAndroidManifestFile(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 124
    invoke-static {v0}, Lcom/wind/meditor/utils/FileTypeUtils;->isApkFile(Ljava/lang/String;)Z

    move-result v1

    :cond_4
    if-nez v2, :cond_5

    if-nez v1, :cond_5

    .line 128
    const-string v0, "input file should be manifest file or apk file !!!"

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->e(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/wind/meditor/ManifestEditorMain;->usage()V

    return-void

    .line 135
    :cond_5
    iget-object v3, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    const-string v4, "-signed.apk"

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_6

    goto :goto_0

    :cond_6
    if-eqz v1, :cond_9

    .line 146
    iget-boolean v3, p0, Lcom/wind/meditor/ManifestEditorMain;->needSignApk:Z

    if-eqz v3, :cond_9

    .line 147
    iget-object v3, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-static {v3}, Lcom/wind/meditor/ManifestEditorMain;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_7
    :goto_0
    if-eqz v2, :cond_8

    .line 137
    invoke-static {v0}, Lcom/wind/meditor/ManifestEditorMain;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "-new.xml"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    :cond_8
    if-eqz v1, :cond_9

    .line 140
    invoke-static {v0}, Lcom/wind/meditor/ManifestEditorMain;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "-unsigned.apk"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    .line 141
    iget-boolean v3, p0, Lcom/wind/meditor/ManifestEditorMain;->needSignApk:Z

    if-eqz v3, :cond_9

    .line 142
    invoke-static {v0}, Lcom/wind/meditor/ManifestEditorMain;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 151
    :cond_9
    const-string v3, ""

    :goto_1
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_a

    iget-boolean v4, p0, Lcom/wind/meditor/ManifestEditorMain;->forceOverwrite:Z

    if-nez v4, :cond_a

    .line 153
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " exists, use --force to overwrite the output file"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->e(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p0}, Lcom/wind/meditor/ManifestEditorMain;->usage()V

    return-void

    .line 158
    :cond_a
    iget-object v4, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "output file path --> "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 160
    invoke-direct {p0}, Lcom/wind/meditor/ManifestEditorMain;->composeProperty()Lcom/wind/meditor/property/ModificationProperty;

    move-result-object v4

    if-eqz v2, :cond_b

    .line 163
    const-string v1, "Start to process manifest file "

    invoke-static {v1}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 164
    iget-object p0, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-static {v0, p0, v4}, Lcom/wind/meditor/core/FileProcesser;->processManifestFile(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V

    goto/16 :goto_3

    :cond_b
    if-eqz v1, :cond_d

    .line 166
    const-string v1, "Start to process apk."

    invoke-static {v1}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 167
    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/wind/meditor/core/FileProcesser;->processApkFile(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V

    .line 169
    iget-boolean v0, p0, Lcom/wind/meditor/ManifestEditorMain;->needSignApk:Z

    if-eqz v0, :cond_d

    .line 170
    const-string v0, "Start to sign the apk."

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 174
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 176
    const-string v1, "keystore"

    if-eqz v0, :cond_c

    .line 177
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 178
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_c
    const/4 v0, 0x0

    .line 183
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, " parentPath = "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " keyStoreFilePath = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->d(Ljava/lang/String;)V

    .line 185
    iget-object v0, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, " output unsigned apk path = "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " output signed apk path = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 190
    const-string v0, "assets/new_keystore"

    invoke-static {v0, v1}, Lcom/wind/meditor/utils/Utils;->copyFileFromJar(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget-object p0, p0, Lcom/wind/meditor/ManifestEditorMain;->output:Ljava/lang/String;

    invoke-static {p0, v1, v3}, Lcom/wind/meditor/core/ApkSigner;->signApk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 197
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_d
    :goto_3
    return-void
.end method
