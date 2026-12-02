.class public final Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;
.super Ljava/lang/Object;
.source "UnlockCatalogStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnlockCatalogStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnlockCatalogStore.kt\ncom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,194:1\n1#2:195\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "catalogVersionCopy",
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;",
        "localizedCatalogVersion",
        "",
        "raw",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "catalogCopy",
        "localizedCatalogMessage",
        "MajsoulHookProbe_arm64Release"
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
.field private static final catalogCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

.field private static final catalogVersionCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 140
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;-><init>()V

    .line 141
    const-string v1, "Loading\u2026"

    const-string v2, "\u8aad\u307f\u8fbc\u307f\u4e2d\u2026"

    const-string v3, "\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;->catalogVersionCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    .line 148
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;-><init>()V

    .line 149
    const-string v1, "The unlock catalog is checked automatically at startup"

    const-string v2, "\u8d77\u52d5\u6642\u306b\u89e3\u653e\u30ab\u30bf\u30ed\u30b0\u3092\u81ea\u52d5\u78ba\u8a8d\u3057\u307e\u3059"

    const-string v3, "\u542f\u52a8\u65f6\u4f1a\u81ea\u52a8\u68c0\u67e5\u89e3\u9501\u6e05\u5355"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    const-string v1, "Checking the repository catalog\u2026"

    const-string v2, "\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u30ab\u30bf\u30ed\u30b0\u3092\u78ba\u8a8d\u4e2d\u2026"

    const-string v3, "\u6b63\u5728\u68c0\u67e5\u4ed3\u5e93\u89e3\u9501\u6e05\u5355\u2026"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    const-string v1, "The unlock catalog was updated; fully restart the game to apply it"

    const-string v2, "\u89e3\u653e\u30ab\u30bf\u30ed\u30b0\u3092\u66f4\u65b0\u3057\u307e\u3057\u305f\u3002\u30b2\u30fc\u30e0\u3092\u5b8c\u5168\u306b\u518d\u8d77\u52d5\u3059\u308b\u3068\u53cd\u6620\u3055\u308c\u307e\u3059"

    const-string v3, "\u89e3\u9501\u6e05\u5355\u5df2\u66f4\u65b0\uff0c\u5b8c\u5168\u91cd\u542f\u6e38\u620f\u540e\u751f\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v1, "Checked; the current catalog is up to date"

    const-string v2, "\u78ba\u8a8d\u6e08\u307f\u3067\u3059\u3002\u30ab\u30bf\u30ed\u30b0\u306e\u66f4\u65b0\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u5df2\u68c0\u67e5\uff0c\u5f53\u524d\u6e05\u5355\u65e0\u9700\u66f4\u65b0"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    const-string v1, "Cannot read the unlock catalog"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u3092\u8aad\u307f\u8fbc\u3081\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u8bfb\u53d6\u89e3\u9501\u6e05\u5355"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v1, "Network unavailable"

    const-string v2, "\u30cd\u30c3\u30c8\u30ef\u30fc\u30af\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u7f51\u7edc\u4e0d\u53ef\u7528"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    const-string v1, "The repository catalog changed without a version increase; wait for the maintainer to fix it"

    .line 157
    const-string v2, "\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u30ab\u30bf\u30ed\u30b0\u304c\u30d0\u30fc\u30b8\u30e7\u30f3\u3092\u4e0a\u3052\u305a\u306b\u5909\u66f4\u3055\u308c\u3066\u3044\u307e\u3059\u3002\u7ba1\u7406\u8005\u306e\u4fee\u6b63\u3092\u304a\u5f85\u3061\u304f\u3060\u3055\u3044"

    .line 155
    const-string v3, "\u4ed3\u5e93\u6e05\u5355\u5185\u5bb9\u5df2\u4fee\u6539\u4f46\u7248\u672c\u672a\u63d0\u9ad8\uff0c\u8bf7\u7b49\u5f85\u7ef4\u62a4\u8005\u4fee\u6b63"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    const-string v1, "Cannot create the catalog cache directory"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30ad\u30e3\u30c3\u30b7\u30e5\u30d5\u30a9\u30eb\u30c0\u3092\u4f5c\u6210\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u6e05\u5355\u7f13\u5b58\u76ee\u5f55"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    const-string v1, "The repository configuration is invalid"

    const-string v2, "\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u8a2d\u5b9a\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u4ed3\u5e93\u914d\u7f6e\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string v1, "The catalog manifest is too large"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30de\u30cb\u30d5\u30a7\u30b9\u30c8\u304c\u5927\u304d\u3059\u304e\u307e\u3059"

    const-string v3, "\u6e05\u5355\u7248\u672c\u6587\u4ef6\u8fc7\u5927"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string v1, "Update the app to read this catalog format"

    const-string v2, "\u3053\u306e\u30ab\u30bf\u30ed\u30b0\u5f62\u5f0f\u3092\u8aad\u3080\u306b\u306f\u30a2\u30d7\u30ea\u3092\u66f4\u65b0\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u6e05\u5355\u683c\u5f0f\u9700\u8981\u66f4\u65b0\u5e94\u7528\u540e\u624d\u80fd\u8bfb\u53d6"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string v1, "The catalog version is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u7248\u672c\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    const-string v1, "Update the app to use this catalog"

    const-string v2, "\u3053\u306e\u30ab\u30bf\u30ed\u30b0\u3092\u4f7f\u3046\u306b\u306f\u30a2\u30d7\u30ea\u3092\u66f4\u65b0\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u6b64\u6e05\u5355\u9700\u8981\u66f4\u65b0\u5e94\u7528\u540e\u624d\u80fd\u4f7f\u7528"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v1, "The catalog data filename is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30c7\u30fc\u30bf\u30d5\u30a1\u30a4\u30eb\u540d\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u6570\u636e\u6587\u4ef6\u540d\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    const-string v1, "The catalog checksum is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30c1\u30a7\u30c3\u30af\u30b5\u30e0\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u6821\u9a8c\u503c\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    const-string v1, "The catalog data is too large"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u30c7\u30fc\u30bf\u304c\u5927\u304d\u3059\u304e\u307e\u3059"

    const-string v3, "\u6e05\u5355\u6570\u636e\u8fc7\u5927"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string v1, "The catalog version name is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u540d\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u7248\u672c\u540d\u79f0\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v1, "The catalog data length check failed"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u30c7\u30fc\u30bf\u306e\u9577\u3055\u306e\u691c\u8a3c\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u6e05\u5355\u6570\u636e\u957f\u5ea6\u6821\u9a8c\u5931\u8d25"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v1, "The catalog data SHA-256 check failed"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u30c7\u30fc\u30bf\u306e SHA-256 \u691c\u8a3c\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u6e05\u5355\u6570\u636e SHA-256 \u6821\u9a8c\u5931\u8d25"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    const-string v1, "Catalog sections are missing or unknown"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u9805\u76ee\u306b\u4e0d\u8db3\u307e\u305f\u306f\u672a\u77e5\u306e\u9805\u76ee\u304c\u3042\u308a\u307e\u3059"

    const-string v3, "\u6e05\u5355\u6570\u636e\u680f\u76ee\u4e0d\u5b8c\u6574\u6216\u542b\u672a\u77e5\u680f\u76ee"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    const-string v1, "The emote character list length is invalid"

    const-string v2, "\u30b9\u30bf\u30f3\u30d7\u7528\u30ad\u30e3\u30e9\u30af\u30bf\u30fc\u4e00\u89a7\u306e\u9577\u3055\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u8868\u60c5\u89d2\u8272\u6e05\u5355\u957f\u5ea6\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    const-string v1, "An emote character ID is invalid"

    const-string v2, "\u30b9\u30bf\u30f3\u30d7\u7528\u30ad\u30e3\u30e9\u30af\u30bf\u30fc ID \u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u8868\u60c5\u89d2\u8272 ID \u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const-string v1, "An emote character ID is out of range"

    const-string v2, "\u30b9\u30bf\u30f3\u30d7\u7528\u30ad\u30e3\u30e9\u30af\u30bf\u30fc ID \u304c\u7bc4\u56f2\u5916\u3067\u3059"

    const-string v3, "\u8868\u60c5\u89d2\u8272 ID \u8d85\u51fa\u8303\u56f4"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v1, "The catalog contains too many IDs"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e ID \u304c\u591a\u3059\u304e\u307e\u3059"

    const-string v3, "\u6e05\u5355 ID \u6570\u91cf\u8fc7\u591a"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v1, "A catalog list length is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u5185\u306e\u30ea\u30b9\u30c8\u306e\u9577\u3055\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u5217\u8868\u957f\u5ea6\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v1, "The catalog contains duplicate IDs"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306b\u91cd\u8907\u3057\u305f ID \u304c\u3042\u308a\u307e\u3059"

    const-string v3, "\u6e05\u5355\u5305\u542b\u91cd\u590d ID"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const-string v1, "A catalog ID is out of range"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e ID \u304c\u7bc4\u56f2\u5916\u3067\u3059"

    const-string v3, "\u6e05\u5355 ID \u8d85\u51fa\u8303\u56f4"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v1, "A catalog number has an invalid type"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u5185\u306e\u6570\u5024\u306e\u578b\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u6570\u5b57\u7c7b\u578b\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string v1, "A catalog number is invalid"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u5185\u306e\u6570\u5024\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6e05\u5355\u6570\u5b57\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string v1, "A catalog number is out of range"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u5185\u306e\u6570\u5024\u304c\u7bc4\u56f2\u5916\u3067\u3059"

    const-string v3, "\u6e05\u5355\u6570\u5b57\u8d85\u51fa\u8303\u56f4"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;->catalogCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    return-void
.end method

.method public static final localizedCatalogMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 4

    .line 187
    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;->catalogCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 187
    :cond_0
    const-string v1, "Check failed; using the local catalog: {value}"

    const-string v2, "\u78ba\u8a8d\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u30ed\u30fc\u30ab\u30eb\u30ab\u30bf\u30ed\u30b0\u3092\u4f7f\u7528\u3057\u307e\u3059\uff1a{value}"

    .line 186
    const-string v3, "\u68c0\u67e5\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u672c\u5730\u6e05\u5355\uff1a{value}"

    invoke-static {p0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 188
    invoke-virtual {v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-static {v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->localizedGitHubMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    .line 189
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u68c0\u67e5\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u672c\u5730\u6e05\u5355\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Check failed; using the local catalog: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u78ba\u8a8d\u306b\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u30ed\u30fc\u30ab\u30eb\u30ab\u30bf\u30ed\u30b0\u3092\u4f7f\u7528\u3057\u307e\u3059\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 189
    invoke-static {p1, v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 192
    :cond_2
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->localizedGitHubMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final localizedCatalogVersion(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 1

    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;->catalogVersionCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method
