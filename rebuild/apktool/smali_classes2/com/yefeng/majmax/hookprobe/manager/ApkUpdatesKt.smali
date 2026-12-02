.class public final Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;
.super Ljava/lang/Object;
.source "ApkUpdates.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nApkUpdates.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ApkUpdates.kt\ncom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt\n+ 2 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Effects.kt\nandroidx/compose/runtime/EffectsKt\n+ 5 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 6 Effects.kt\nandroidx/compose/runtime/EffectsKt$rememberCoroutineScope$1\n+ 7 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,287:1\n77#2:288\n1#3:289\n481#4:290\n480#4,4:291\n484#4,2:298\n488#4:304\n1225#5,3:295\n1228#5,3:301\n1225#5,6:305\n1225#5,6:311\n1225#5,6:317\n1225#5,6:323\n1225#5,6:329\n1225#5,6:335\n1225#5,6:341\n480#6:300\n81#7:347\n81#7:348\n107#7,2:349\n81#7:351\n107#7,2:352\n*S KotlinDebug\n*F\n+ 1 ApkUpdates.kt\ncom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt\n*L\n171#1:288\n175#1:290\n175#1:291,4\n175#1:298,2\n175#1:304\n175#1:295,3\n175#1:301,3\n176#1:305,6\n177#1:311,6\n198#1:317,6\n208#1:323,6\n217#1:329,6\n225#1:335,6\n238#1:341,6\n175#1:300\n173#1:347\n176#1:348\n176#1:349,2\n177#1:351\n177#1:352,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u001a\u0015\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001\u00a2\u0006\u0002\u0010\u0004\u001a\u0018\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0000\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c\u00b2\u0006\n\u0010\r\u001a\u00020\u000eX\u008a\u0084\u0002\u00b2\u0006\n\u0010\u000f\u001a\u00020\u0010X\u008a\u008e\u0002\u00b2\u0006\u000c\u0010\u0011\u001a\u0004\u0018\u00010\u0008X\u008a\u008e\u0002"
    }
    d2 = {
        "ApkUpdateActions",
        "",
        "release",
        "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;",
        "(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/compose/runtime/Composer;I)V",
        "apkCopy",
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;",
        "localizedApkMessage",
        "",
        "raw",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "MajsoulHookProbe_arm64Release",
        "transfer",
        "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;",
        "installing",
        "",
        "installError"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final apkCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;


# direct methods
.method public static synthetic $r8$lambda$ATUF8KTviE_jp1ed2RpJJzzkRKM(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/result/ActivityResult;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$9$lambda$8(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/result/ActivityResult;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FWMgBG6BCYTolOgDzFeZ02Y3QqM()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$13$lambda$12()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$TBAdOJttcg4Nmq4skebXt4AbWYA(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$22(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XE_PVcYvHvUcIu6-QPziPJEWqKc(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$19$lambda$18(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tSv5FusvZ5rUVVcl-N52ES3g1UE(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/compose/ManagedActivityResultLauncher;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$17$lambda$16(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/compose/ManagedActivityResultLauncher;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u60lXhiC3VF6RF5mtc-dJCh5npA(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;)F
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$11$lambda$10(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;)F

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 247
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;-><init>()V

    .line 248
    const-string v1, "The APK must be a release asset from the current repository"

    const-string v2, "APK \u306f\u73fe\u5728\u306e\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u30ea\u30ea\u30fc\u30b9\u6dfb\u4ed8\u30d5\u30a1\u30a4\u30eb\u3067\u3042\u308b\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059"

    const-string v3, "\u5b89\u88c5\u5305\u5fc5\u987b\u6765\u81ea\u5f53\u524d\u4ed3\u5e93\u7684\u53d1\u5e03\u9644\u4ef6"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    const-string v1, "Cannot create the update directory"

    const-string v2, "\u66f4\u65b0\u30d5\u30a9\u30eb\u30c0\u3092\u4f5c\u6210\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u66f4\u65b0\u76ee\u5f55"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    const-string v1, "Cannot replace the APK"

    const-string v2, "APK \u3092\u7f6e\u304d\u63db\u3048\u3089\u308c\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u66ff\u6362\u5b89\u88c5\u5305"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    const-string v1, "Cannot save the APK"

    const-string v2, "APK \u3092\u4fdd\u5b58\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u4fdd\u5b58\u5b89\u88c5\u5305"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    const-string v1, "Download failed; please retry"

    const-string v2, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u518d\u8a66\u884c\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u4e0b\u8f7d\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    const-string v1, "The cached APK is no longer valid. Download it again."

    const-string v2, "\u30ad\u30e3\u30c3\u30b7\u30e5\u6e08\u307f APK \u304c\u7121\u52b9\u306b\u306a\u308a\u307e\u3057\u305f\u3002\u518d\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u7f13\u5b58\u5b89\u88c5\u5305\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d\u3002"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const-string v1, "The APK is empty or has an invalid size"

    const-string v2, "APK \u304c\u7a7a\u304b\u3001\u30b5\u30a4\u30ba\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u5b89\u88c5\u5305\u4e3a\u7a7a\u6216\u5927\u5c0f\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string v1, "The APK size does not match the release record"

    const-string v2, "APK \u306e\u30b5\u30a4\u30ba\u304c\u30ea\u30ea\u30fc\u30b9\u60c5\u5831\u3068\u4e00\u81f4\u3057\u307e\u305b\u3093"

    const-string v3, "\u5b89\u88c5\u5305\u5927\u5c0f\u4e0e\u53d1\u5e03\u8bb0\u5f55\u4e0d\u4e00\u81f4"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string v1, "APK verification failed; download it again"

    const-string v2, "APK \u306e\u691c\u8a3c\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u518d\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u5b89\u88c5\u5305\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const-string v1, "The download is not a valid APK"

    const-string v2, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u3057\u305f\u30d5\u30a1\u30a4\u30eb\u306f\u6709\u52b9\u306a APK \u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u4e0b\u8f7d\u5185\u5bb9\u4e0d\u662f\u6709\u6548\u7684 APK \u5b89\u88c5\u5305"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    const-string v1, "The APK signature differs from this app; the update cannot be installed over it"

    const-string v2, "APK \u306e\u7f72\u540d\u304c\u73fe\u5728\u306e\u30a2\u30d7\u30ea\u3068\u7570\u306a\u308b\u305f\u3081\u3001\u4e0a\u66f8\u304d\u66f4\u65b0\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u5b89\u88c5\u5305\u7b7e\u540d\u4e0e\u5f53\u524d\u5e94\u7528\u4e0d\u4e00\u81f4\uff0c\u65e0\u6cd5\u8986\u76d6\u66f4\u65b0"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    const-string v1, "The APK does not belong to this app"

    const-string v2, "APK \u306f\u73fe\u5728\u306e\u30a2\u30d7\u30ea\u306e\u3082\u306e\u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u5b89\u88c5\u5305\u4e0d\u5c5e\u4e8e\u5f53\u524d\u5e94\u7528"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v1, "The APK version does not match the update information or is not newer"

    const-string v2, "APK \u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u304c\u66f4\u65b0\u60c5\u5831\u3068\u4e00\u81f4\u3057\u306a\u3044\u304b\u3001\u65b0\u3057\u3044\u30d0\u30fc\u30b8\u30e7\u30f3\u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u5b89\u88c5\u5305\u7248\u672c\u4e0e\u66f4\u65b0\u4fe1\u606f\u4e0d\u4e00\u81f4\uff0c\u6216\u4e0d\u662f\u66f4\u65b0\u7248\u672c"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string v1, "This Android version does not support the update"

    const-string v2, "\u73fe\u5728\u306e Android \u30d0\u30fc\u30b8\u30e7\u30f3\u306f\u3053\u306e\u66f4\u65b0\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u307e\u305b\u3093"

    const-string v3, "\u5f53\u524d Android \u7248\u672c\u4e0d\u652f\u6301\u6b64\u66f4\u65b0"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    const-string v1, "Cannot open the system installer"

    const-string v2, "\u30b7\u30b9\u30c6\u30e0\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u753b\u9762\u3092\u958b\u3051\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u5b89\u88c5\u754c\u9762"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    const-string v1, "App installation is not allowed yet. You can tap Install update again."

    const-string v2, "\u30a2\u30d7\u30ea\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u304c\u307e\u3060\u8a31\u53ef\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002\u300c\u66f4\u65b0\u3092\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u300d\u3092\u3082\u3046\u4e00\u5ea6\u62bc\u305b\u307e\u3059\u3002"

    const-string v3, "\u5c1a\u672a\u5141\u8bb8\u5b89\u88c5\u5e94\u7528\uff0c\u53ef\u518d\u6b21\u70b9\u51fb\u5b89\u88c5\u66f4\u65b0\u3002"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const-string v1, "Cannot open installation permissions. Allow this app to install updates in system settings."

    const-string v2, "\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6a29\u9650\u306e\u8a2d\u5b9a\u3092\u958b\u3051\u307e\u305b\u3093\u3002\u30b7\u30b9\u30c6\u30e0\u8a2d\u5b9a\u3067\u3053\u306e\u30a2\u30d7\u30ea\u306b\u3088\u308b\u66f4\u65b0\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3092\u8a31\u53ef\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u65e0\u6cd5\u6253\u5f00\u5b89\u88c5\u6743\u9650\u8bbe\u7f6e\uff0c\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u5141\u8bb8\u6b64\u5e94\u7528\u5b89\u88c5\u66f4\u65b0\u3002"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    const-string v1, "The archive cannot be read through the sharing component; retry later or use \u201cSave to Downloads\u201d"

    .line 268
    const-string v2, "\u5171\u6709\u30b3\u30f3\u30dd\u30fc\u30cd\u30f3\u30c8\u7d4c\u7531\u3067\u30a2\u30fc\u30ab\u30a4\u30d6\u3092\u8aad\u307f\u8fbc\u3081\u307e\u305b\u3093\u3002\u5f8c\u3067\u518d\u8a66\u884c\u3059\u308b\u304b\u300c\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u306b\u4fdd\u5b58\u300d\u3092\u4f7f\u3063\u3066\u304f\u3060\u3055\u3044"

    .line 266
    const-string v3, "\u6545\u969c\u5305\u65e0\u6cd5\u901a\u8fc7\u5206\u4eab\u7ec4\u4ef6\u8bfb\u53d6\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\u6216\u4f7f\u7528\u201c\u4fdd\u5b58\u5230\u4e0b\u8f7d\u201d"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->apkCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    return-void
.end method

.method public static final ApkUpdateActions(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/compose/runtime/Composer;I)V
    .locals 46

    move-object/from16 v11, p0

    move/from16 v12, p2

    const-string v0, "release"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x6e839b6e

    move-object/from16 v1, p1

    .line 170
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v15

    and-int/lit8 v1, v12, 0x6

    const/4 v13, 0x2

    const/4 v14, 0x4

    if-nez v1, :cond_1

    invoke-interface {v15, v11}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v14

    goto :goto_0

    :cond_0
    move v1, v13

    :goto_0
    or-int/2addr v1, v12

    move v10, v1

    goto :goto_1

    :cond_1
    move v10, v12

    :goto_1
    and-int/lit8 v1, v10, 0x3

    if-ne v1, v13, :cond_3

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 245
    :cond_2
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v8, v11

    move-object v0, v15

    goto/16 :goto_15

    .line 170
    :cond_3
    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, -0x1

    const-string v2, "com.yefeng.majmax.hookprobe.manager.ApkUpdateActions (ApkUpdates.kt:169)"

    invoke-static {v0, v10, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 171
    :cond_4
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    check-cast v0, Landroidx/compose/runtime/CompositionLocal;

    const v1, 0x789c5f52

    const-string v2, "CC:CompositionLocal.kt#9igjgp"

    .line 288
    invoke-static {v15, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 171
    move-object v9, v0

    check-cast v9, Landroid/content/Context;

    .line 172
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->managerLanguage()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v8

    .line 173
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->getState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v6, 0x0

    const/4 v7, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v15

    invoke-static/range {v1 .. v7}, Landroidx/lifecycle/compose/FlowExtKt;->collectAsStateWithLifecycle(Lkotlinx/coroutines/flow/StateFlow;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$State;Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;II)Landroidx/compose/runtime/State;

    move-result-object v16

    .line 174
    invoke-static/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$0(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getRelease()Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, v7

    :goto_3
    if-nez v0, :cond_6

    new-instance v17, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    move-object/from16 v7, v20

    move-object/from16 p1, v8

    move-object/from16 v8, v21

    move-object/from16 v39, v9

    move/from16 v9, v18

    move/from16 v18, v10

    move-object/from16 v10, v19

    invoke-direct/range {v0 .. v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v10, v17

    goto :goto_4

    :cond_6
    move-object/from16 p1, v8

    move-object/from16 v39, v9

    move/from16 v18, v10

    move-object v10, v0

    :goto_4
    const v0, 0x2e20b340

    .line 175
    const-string v1, "CC(rememberCoroutineScope)482@20332L144:Effects.kt#9igjgp"

    .line 290
    invoke-static {v15, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v0, -0x38e27f50

    .line 293
    const-string v1, "CC(remember):Effects.kt#9igjgp"

    .line 294
    invoke-static {v15, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 295
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .line 296
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_7

    .line 300
    sget-object v0, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    .line 299
    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0, v15}, Landroidx/compose/runtime/EffectsKt;->createCompositionCoroutineScope(Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    .line 298
    new-instance v1, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-direct {v1, v0}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    .line 301
    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object v0, v1

    .line 294
    :cond_7
    check-cast v0, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;

    invoke-static {v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 304
    invoke-virtual {v0}, Landroidx/compose/runtime/CompositionScopedCoroutineScopeCanceller;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    .line 290
    invoke-static {v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v0, -0x56a6a978

    .line 175
    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    and-int/lit8 v8, v18, 0xe

    const/4 v9, 0x0

    const/4 v6, 0x1

    if-ne v8, v14, :cond_8

    move v0, v6

    goto :goto_5

    :cond_8
    move v0, v9

    .line 305
    :goto_5
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_a

    .line 306
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_9

    goto :goto_6

    :cond_9
    const/4 v5, 0x0

    goto :goto_7

    .line 176
    :cond_a
    :goto_6
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v13, v5}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    .line 308
    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 176
    :goto_7
    move-object v4, v1

    check-cast v4, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const v0, -0x56a6a0f0

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    if-ne v8, v14, :cond_b

    move v0, v6

    goto :goto_8

    :cond_b
    move v0, v9

    .line 311
    :goto_8
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_c

    .line 312
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_d

    .line 177
    :cond_c
    invoke-static {v5, v5, v13, v5}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    .line 314
    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 177
    :cond_d
    move-object v13, v1

    check-cast v13, Landroidx/compose/runtime/MutableState;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 198
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    move-object v3, v0

    check-cast v3, Landroidx/activity/result/contract/ActivityResultContract;

    const v0, -0x56a61ba0

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    move-object/from16 v2, v39

    invoke-interface {v15, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {v15, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {v15, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {v15, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {v15, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    if-ne v8, v14, :cond_e

    move v1, v6

    goto :goto_9

    :cond_e
    move v1, v9

    :goto_9
    or-int/2addr v0, v1

    .line 317
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_10

    .line 318
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_f

    goto :goto_a

    :cond_f
    move-object/from16 v40, v2

    move-object v12, v3

    move-object/from16 v38, v4

    move-object/from16 v39, v7

    move v7, v6

    goto :goto_b

    .line 198
    :cond_10
    :goto_a
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda0;

    move-object v0, v1

    move-object v14, v1

    move-object v1, v2

    move-object/from16 v40, v2

    move-object v2, v10

    move-object v12, v3

    move-object v3, v7

    move-object/from16 v38, v4

    move-object v5, v13

    move-object/from16 v39, v7

    move v7, v6

    move-object/from16 v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    .line 320
    invoke-interface {v15, v14}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object v1, v14

    .line 198
    :goto_b
    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v12, v1, v15, v9}, Landroidx/activity/compose/ActivityResultRegistryKt;->rememberLauncherForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)Landroidx/activity/compose/ManagedActivityResultLauncher;

    move-result-object v12

    .line 203
    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getDownloading()Z

    move-result v0

    if-eqz v0, :cond_15

    const v0, -0x7e1a3dc0    # -8.440005E-38f

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 204
    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getTotal()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-string v12, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u4e2d\uff1a"

    const-string v9, "Downloading: "

    const-string v8, "\u6b63\u5728\u4e0b\u8f7d\uff1a"

    const-string v2, "format(...)"

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    const-string v5, "%.1f"

    const-string v14, " MiB"

    if-lez v0, :cond_13

    const v0, -0x7e19ea70

    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 205
    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getBytes()J

    move-result-wide v16

    const/16 v0, 0x64

    move-object/from16 v19, v2

    int-to-long v1, v0

    mul-long v16, v16, v1

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getTotal()J

    move-result-wide v0

    div-long v0, v16, v0

    .line 206
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-virtual/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getLocale()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getBytes()J

    move-result-wide v6

    long-to-double v6, v6

    div-double/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v6, v19

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    sget-object v16, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-virtual/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getLocale()Ljava/util/Locale;

    move-result-object v7

    move-object/from16 v19, v13

    move-object/from16 v16, v14

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getTotal()J

    move-result-wide v13

    long-to-double v13, v13

    div-double/2addr v13, v3

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, -0x56a5db05

    invoke-interface {v15, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v15, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    .line 323
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_11

    .line 324
    sget-object v4, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v4}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v4

    if-ne v5, v4, :cond_12

    .line 208
    :cond_11
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda1;

    invoke-direct {v5, v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;)V

    .line 326
    invoke-interface {v15, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 208
    :cond_12
    move-object v13, v5

    check-cast v13, Lkotlin/jvm/functions/Function0;

    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v4, v5, v6, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v14

    const/16 v23, 0x30

    const/16 v24, 0x7c

    const-wide/16 v4, 0x0

    const-wide/16 v17, 0x0

    const/4 v6, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v7, v19

    move-object/from16 v38, v7

    move-object/from16 v7, v16

    move-object/from16 v41, v15

    move-wide v15, v4

    move/from16 v19, v6

    move-object/from16 v22, v41

    invoke-static/range {v13 .. v24}, Landroidx/compose/material3/ProgressIndicatorKt;->LinearProgressIndicator-GJbTh5U(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;JJIFLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    .line 209
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "% \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " / "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 210
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 211
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, p1

    .line 209
    invoke-static {v2, v4, v8, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v36, 0x0

    const v37, 0x1fffe

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v34, v41

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 204
    invoke-interface/range {v41 .. v41}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 p1, v10

    move-object/from16 v0, v38

    move-object/from16 v9, v41

    move-object v10, v2

    goto/16 :goto_c

    :cond_13
    move-object v6, v2

    move-object v0, v13

    move-object v7, v14

    move-object/from16 v41, v15

    const/4 v1, 0x0

    move-object/from16 v2, p1

    const v13, -0x7e107797

    .line 212
    invoke-interface {v15, v13}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 213
    sget-object v13, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getLocale()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getBytes()J

    move-result-wide v1

    long-to-double v1, v1

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v14, 0x1

    invoke-static {v1, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v13, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v14, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/16 v16, 0x6

    const/16 v17, 0x1e

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/16 v18, 0x0

    move-object/from16 v14, p1

    move-object/from16 v42, v7

    move/from16 v7, v18

    move-object/from16 v43, v8

    move-object v8, v15

    move-object/from16 v44, v9

    move/from16 v9, v16

    move-object/from16 p1, v10

    move/from16 v10, v17

    invoke-static/range {v1 .. v10}, Landroidx/compose/material3/ProgressIndicatorKt;->LinearProgressIndicator-rIrjwxo(Landroidx/compose/ui/Modifier;JJIFLandroidx/compose/runtime/Composer;II)V

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v43

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v42

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v44

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v1, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v36, 0x0

    const v37, 0x1fffe

    const/4 v1, 0x0

    move-object v10, v14

    move-object v14, v1

    const-wide/16 v1, 0x0

    move-object v9, v15

    move-wide v15, v1

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v34, v9

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 212
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_c
    const v1, -0x56a5892c

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 329
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    .line 330
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_14

    .line 331
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda2;-><init>()V

    .line 332
    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 217
    :cond_14
    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$3;

    invoke-direct {v2, v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v3, -0x1a5ac030

    const/4 v6, 0x1

    const/16 v7, 0x36

    invoke-static {v3, v6, v2, v9, v7}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lkotlin/jvm/functions/Function3;

    const/16 v7, 0x6006

    const/16 v8, 0xe

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v9

    invoke-static/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 203
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v38, v0

    move-object v0, v9

    move-object v8, v11

    :goto_d
    move-object/from16 v9, p1

    goto/16 :goto_12

    :cond_15
    move v6, v7

    move-object v0, v13

    move-object v5, v15

    const/16 v7, 0x36

    move-object/from16 v45, v10

    move-object/from16 v10, p1

    move-object/from16 p1, v45

    .line 221
    invoke-virtual/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_19

    const v1, -0x7e08d5fc

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 223
    const-string v1, "The APK has been downloaded and verified; ready to install."

    .line 224
    const-string v2, "APK \u306e\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u3068\u691c\u8a3c\u304c\u5b8c\u4e86\u3057\u307e\u3057\u305f\u3002\u66f4\u65b0\u3092\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3067\u304d\u307e\u3059\u3002"

    .line 222
    const-string v3, "\u5b89\u88c5\u5305\u5df2\u4e0b\u8f7d\u5e76\u6821\u9a8c\uff0c\u53ef\u4ee5\u5b89\u88c5\u66f4\u65b0\u3002"

    invoke-static {v10, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v36, 0x0

    const v37, 0x1fffe

    const/4 v14, 0x0

    const/4 v1, 0x4

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v34, v5

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 225
    invoke-static/range {v38 .. v38}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$3(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    xor-int/lit8 v13, v2, 0x1

    const v2, -0x56a55522

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v5, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    move-object/from16 v3, v40

    invoke-interface {v5, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    move-object/from16 v14, p1

    invoke-interface {v5, v14}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    move-object/from16 v15, v38

    invoke-interface {v5, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    move-object/from16 v4, v39

    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v16

    or-int v2, v2, v16

    if-ne v8, v1, :cond_16

    move v9, v6

    :cond_16
    or-int v1, v2, v9

    invoke-interface {v5, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    .line 335
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_18

    .line 336
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v2, v1, :cond_17

    goto :goto_e

    :cond_17
    move-object/from16 v38, v0

    move-object v9, v5

    move v11, v7

    move-object/from16 p1, v14

    move v14, v6

    goto :goto_f

    .line 225
    :cond_18
    :goto_e
    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda3;

    move-object/from16 v38, v0

    move-object v0, v8

    move-object v1, v3

    move-object/from16 v2, v38

    move-object v3, v14

    move-object v9, v5

    move-object v5, v15

    move-object/from16 p1, v14

    move v14, v6

    move-object/from16 v6, p0

    move v11, v7

    move-object v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    .line 338
    invoke-interface {v9, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object v2, v8

    .line 225
    :goto_f
    move-object v1, v2

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 233
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$5;

    invoke-direct {v0, v10, v15}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$5;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)V

    const v2, 0x8f12258

    invoke-static {v2, v14, v0, v9, v11}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0xc00

    const/4 v7, 0x2

    const/4 v2, 0x0

    move v3, v13

    move-object v5, v9

    .line 225
    invoke-static/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 221
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v8, p0

    move-object v0, v9

    goto/16 :goto_d

    :cond_19
    move-object/from16 v38, v0

    move-object v0, v5

    move v14, v6

    move v11, v7

    move-object/from16 v3, v40

    const/4 v1, 0x4

    const v2, -0x7dfbc351

    .line 238
    invoke-interface {v0, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-static/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$0(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getDownloading()Z

    move-result v2

    xor-int/lit8 v4, v2, 0x1

    const v2, -0x56a5001a

    invoke-interface {v0, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v0, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    if-ne v8, v1, :cond_1a

    move v9, v14

    :cond_1a
    or-int v1, v2, v9

    .line 341
    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_1c

    .line 342
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v2, v1, :cond_1b

    goto :goto_10

    :cond_1b
    move-object/from16 v8, p0

    move v1, v11

    goto :goto_11

    .line 238
    :cond_1c
    :goto_10
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda4;

    move-object/from16 v8, p0

    move v1, v11

    invoke-direct {v2, v3, v8}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    .line 344
    invoke-interface {v0, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 238
    :goto_11
    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$7;

    move-object/from16 v9, p1

    invoke-direct {v3, v9, v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$7;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v5, 0x596239f8

    invoke-static {v5, v14, v3, v0, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0xc00

    const/4 v7, 0x2

    const/4 v3, 0x0

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move-object v4, v5

    move-object v5, v0

    invoke-static/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 243
    :goto_12
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getError()Ljava/lang/String;

    move-result-object v1

    const v2, -0x56a4e10b

    invoke-interface {v0, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    if-nez v1, :cond_1d

    goto :goto_13

    :cond_1d
    invoke-static {v1, v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->localizedApkMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v13

    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v0, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getError-0d7_KjU()J

    move-result-wide v15

    const/16 v36, 0x0

    const v37, 0x1fffa

    const/4 v14, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v34, v0

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_13
    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 244
    invoke-static/range {v38 .. v38}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1e

    goto :goto_14

    :cond_1e
    invoke-static {v1, v10}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->localizedApkMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v13

    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v0, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getError-0d7_KjU()J

    move-result-wide v15

    const/16 v36, 0x0

    const v37, 0x1fffa

    const/4 v14, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    move-object/from16 v34, v0

    invoke-static/range {v13 .. v37}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_14
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 245
    :cond_1f
    :goto_15
    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_20

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;

    move/from16 v2, p2

    invoke-direct {v1, v8, v2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$$ExternalSyntheticLambda5;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;I)V

    invoke-interface {v0, v1}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_20
    return-void
.end method

.method private static final ApkUpdateActions$install(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getFile()Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 180
    invoke-static {p2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V

    const/4 v0, 0x0

    .line 181
    invoke-static {p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 182
    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p4

    move-object v2, p5

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt$ApkUpdateActions$install$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;Ljava/io/File;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v0, v7

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object p0, p1

    move-object p1, v3

    move-object p2, v4

    move-object p3, v0

    move p4, v1

    move-object p5, v2

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final ApkUpdateActions$lambda$0(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;",
            ">;)",
            "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;"
        }
    .end annotation

    .line 347
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;

    return-object p0
.end method

.method private static final ApkUpdateActions$lambda$11$lambda$10(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;)F
    .locals 3

    .line 208
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getBytes()J

    move-result-wide v0

    long-to-float v0, v0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;->getTotal()J

    move-result-wide v1

    long-to-float p0, v1

    div-float/2addr v0, p0

    const/4 p0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, p0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p0

    return p0
.end method

.method private static final ApkUpdateActions$lambda$13$lambda$12()Lkotlin/Unit;
    .locals 1

    .line 217
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->cancel()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final ApkUpdateActions$lambda$17$lambda$16(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/compose/ManagedActivityResultLauncher;)Lkotlin/Unit;
    .locals 6

    const-string v0, "package:"

    const/4 v1, 0x0

    .line 226
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 227
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, p2

    move-object v1, p3

    move-object v2, p4

    move-object v3, p1

    move-object v4, p5

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$install(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;)V

    goto :goto_1

    .line 228
    :cond_0
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 229
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p2, p3, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p6, p2}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 230
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 228
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 230
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 231
    const-string p2, "\u65e0\u6cd5\u6253\u5f00\u5b89\u88c5\u6743\u9650\u8bbe\u7f6e\uff0c\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u5141\u8bb8\u6b64\u5e94\u7528\u5b89\u88c5\u66f4\u65b0\u3002"

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 230
    :cond_1
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 233
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final ApkUpdateActions$lambda$19$lambda$18(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)Lkotlin/Unit;
    .locals 1

    .line 238
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;->download(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final ApkUpdateActions$lambda$22(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 0

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result p1

    invoke-static {p0, p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final ApkUpdateActions$lambda$3(Landroidx/compose/runtime/MutableState;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 176
    check-cast p0, Landroidx/compose/runtime/State;

    .line 348
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .line 176
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 349
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private static final ApkUpdateActions$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 177
    check-cast p0, Landroidx/compose/runtime/State;

    .line 351
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static final ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 352
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private static final ApkUpdateActions$lambda$9$lambda$8(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/activity/result/ActivityResult;)Lkotlin/Unit;
    .locals 6

    const-string v0, "it"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p6

    invoke-virtual {p6}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p6

    if-eqz p6, :cond_0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$install(Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroid/content/Context;)V

    goto :goto_0

    .line 200
    :cond_0
    const-string p0, "\u5c1a\u672a\u5141\u8bb8\u5b89\u88c5\u5e94\u7528\uff0c\u53ef\u518d\u6b21\u70b9\u51fb\u5b89\u88c5\u66f4\u65b0\u3002"

    invoke-static {p4, p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 201
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$ApkUpdateActions$lambda$3(Landroidx/compose/runtime/MutableState;)Z
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$3(Landroidx/compose/runtime/MutableState;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$4(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method

.method public static final synthetic access$ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->ApkUpdateActions$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    return-void
.end method

.method public static final localizedApkMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 4

    .line 281
    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdatesKt;->apkCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 274
    :cond_0
    const-string v0, "The update component is not ready ({value}); reinstall the module"

    .line 275
    const-string v1, "\u66f4\u65b0\u30b3\u30f3\u30dd\u30fc\u30cd\u30f3\u30c8\u306e\u6e96\u5099\u304c\u3067\u304d\u3066\u3044\u307e\u305b\u3093\uff08{value}\uff09\u3002\u30e2\u30b8\u30e5\u30fc\u30eb\u3092\u518d\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3057\u3066\u304f\u3060\u3055\u3044"

    .line 273
    const-string v2, "\u66f4\u65b0\u7ec4\u4ef6\u672a\u5c31\u7eea\uff08{value}\uff09\uff0c\u8bf7\u91cd\u88c5\u6a21\u5757"

    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 276
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u66f4\u65b0\u7ec4\u4ef6\u672a\u5c31\u7eea\uff08"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\uff09\uff0c\u8bf7\u91cd\u88c5\u6a21\u5757"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The update component is not ready ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "); reinstall the module"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u66f4\u65b0\u30b3\u30f3\u30dd\u30fc\u30cd\u30f3\u30c8\u306e\u6e96\u5099\u304c\u3067\u304d\u3066\u3044\u307e\u305b\u3093\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff09\u3002\u30e2\u30b8\u30e5\u30fc\u30eb\u3092\u518d\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    invoke-static {p1, p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 281
    :cond_1
    const-string v0, "The APK URI points to the wrong component: {value}"

    const-string v1, "APK \u306e URI \u304c\u8aa4\u3063\u305f\u30b3\u30f3\u30dd\u30fc\u30cd\u30f3\u30c8\u3092\u6307\u3057\u3066\u3044\u307e\u3059\uff1a{value}"

    .line 280
    const-string v2, "\u5b89\u88c5\u5305 URI \u6307\u5411\u4e86\u9519\u8bef\u7684\u7ec4\u4ef6\uff1a{value}"

    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 282
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "\u5b89\u88c5\u5305 URI \u6307\u5411\u4e86\u9519\u8bef\u7684\u7ec4\u4ef6\uff1a"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The APK URI points to the wrong component: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "APK \u306e URI \u304c\u8aa4\u3063\u305f\u30b3\u30f3\u30dd\u30fc\u30cd\u30f3\u30c8\u3092\u6307\u3057\u3066\u3044\u307e\u3059\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    invoke-static {p1, p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 285
    :cond_2
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->localizedGitHubMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
