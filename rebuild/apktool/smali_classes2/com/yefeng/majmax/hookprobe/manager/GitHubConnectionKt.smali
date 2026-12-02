.class public final Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;
.super Ljava/lang/Object;
.source "GitHubConnection.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubConnection.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubConnection.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,296:1\n1#2:297\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u001a*\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\u0008\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\nH\u0000\"\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "settingsMessageArgument",
        "",
        "raw",
        "zh",
        "en",
        "ja",
        "githubCopy",
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;",
        "localizedGitHubMessage",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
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
.field private static final githubCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 253
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;-><init>()V

    .line 254
    const-string v1, "GH-Proxy backup \u00b7 gh-proxy.org"

    const-string v2, "GH-Proxy \u4e88\u5099 \u00b7 gh-proxy.org"

    const-string v3, "GH-Proxy \u5907\u7528 \u00b7 gh-proxy.org"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string v1, "Custom address"

    const-string v2, "\u30ab\u30b9\u30bf\u30e0\u30a2\u30c9\u30ec\u30b9"

    const-string v3, "\u81ea\u5b9a\u4e49\u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string v1, "Custom mirror address"

    const-string v2, "\u30ab\u30b9\u30bf\u30e0\u30df\u30e9\u30fc\u30a2\u30c9\u30ec\u30b9"

    const-string v3, "\u81ea\u5b9a\u4e49\u52a0\u901f\u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    const-string v1, "Connection settings saved; they apply to the next check and download"

    .line 259
    const-string v2, "\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u5b58\u3057\u307e\u3057\u305f\u3002\u6b21\u56de\u306e\u78ba\u8a8d\u3068\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304b\u3089\u9069\u7528\u3055\u308c\u307e\u3059"

    .line 257
    const-string v3, "\u8fde\u63a5\u8bbe\u7f6e\u5df2\u4fdd\u5b58\uff0c\u4e0b\u6b21\u68c0\u67e5\u548c\u4e0b\u8f7d\u65f6\u4f7f\u7528"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v1, "the address is not valid"

    const-string v2, "\u30a2\u30c9\u30ec\u30b9\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u5730\u5740\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string v1, "This GitHub address is not supported"

    const-string v2, "\u5bfe\u5fdc\u3057\u3066\u3044\u306a\u3044 GitHub \u30a2\u30c9\u30ec\u30b9\u3067\u3059"

    const-string v3, "\u4e0d\u662f\u53d7\u652f\u6301\u7684 GitHub \u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    const-string v1, "The mirror must be an HTTPS address without credentials, query parameters or a fragment"

    .line 264
    const-string v2, "\u30df\u30e9\u30fc\u306b\u306f\u8a8d\u8a3c\u60c5\u5831\u3001\u30af\u30a8\u30ea\u30d1\u30e9\u30e1\u30fc\u30bf\u3001\u30d5\u30e9\u30b0\u30e1\u30f3\u30c8\u3092\u542b\u307e\u306a\u3044 HTTPS \u30a2\u30c9\u30ec\u30b9\u3092\u6307\u5b9a\u3057\u3066\u304f\u3060\u3055\u3044"

    .line 262
    const-string v3, "\u52a0\u901f\u5730\u5740\u9700\u4e3a\u4e0d\u542b\u8d26\u53f7\u3001\u67e5\u8be2\u53c2\u6570\u6216\u7247\u6bb5\u7684 HTTPS \u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    const-string v1, "Enter a mirror address first"

    const-string v2, "\u5148\u306b\u30df\u30e9\u30fc\u30a2\u30c9\u30ec\u30b9\u3092\u5165\u529b\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u8bf7\u5148\u586b\u5199\u52a0\u901f\u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v1, "The response is not a JSON catalog"

    const-string v2, "\u5fdc\u7b54\u304c JSON \u30ab\u30bf\u30ed\u30b0\u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u4e0b\u8f7d\u5185\u5bb9\u4e0d\u662f JSON \u6e05\u5355"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    const-string v1, "Could not connect to the GitHub update source; check your network or mirror settings"

    .line 269
    const-string v2, "GitHub \u306e\u66f4\u65b0\u5143\u306b\u63a5\u7d9a\u3067\u304d\u307e\u305b\u3093\u3002\u30cd\u30c3\u30c8\u30ef\u30fc\u30af\u307e\u305f\u306f\u30df\u30e9\u30fc\u8a2d\u5b9a\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044"

    .line 267
    const-string v3, "\u65e0\u6cd5\u8fde\u63a5 GitHub \u66f4\u65b0\u6e90\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u6216\u52a0\u901f\u8bbe\u7f6e"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    const-string v1, "request timed out"

    const-string v2, "\u30ea\u30af\u30a8\u30b9\u30c8\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8\u3057\u307e\u3057\u305f"

    const-string v3, "\u8bf7\u6c42\u8d85\u65f6"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    const-string v1, "The update source redirected to an unsupported address"

    const-string v2, "\u66f4\u65b0\u5143\u304c\u672a\u5bfe\u5fdc\u306e\u30a2\u30c9\u30ec\u30b9\u306b\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u3057\u307e\u3057\u305f"

    const-string v3, "\u66f4\u65b0\u6e90\u8df3\u8f6c\u5230\u4e0d\u53d7\u652f\u6301\u7684\u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    const-string v1, "The update source returned an empty redirect address"

    const-string v2, "\u66f4\u65b0\u5143\u306e\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u5148\u304c\u7a7a\u3067\u3059"

    const-string v3, "\u66f4\u65b0\u6e90\u8df3\u8f6c\u5730\u5740\u4e3a\u7a7a"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    const-string v1, "The download exceeds the size limit"

    const-string v2, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u5185\u5bb9\u304c\u30b5\u30a4\u30ba\u4e0a\u9650\u3092\u8d85\u3048\u3066\u3044\u307e\u3059"

    const-string v3, "\u4e0b\u8f7d\u5185\u5bb9\u8d85\u8fc7\u5927\u5c0f\u9650\u5236"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    const-string v1, "The update source redirected too many times"

    const-string v2, "\u66f4\u65b0\u5143\u306e\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u56de\u6570\u304c\u591a\u3059\u304e\u307e\u3059"

    const-string v3, "\u66f4\u65b0\u6e90\u8df3\u8f6c\u6b21\u6570\u8fc7\u591a"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    const-string v1, "The APK download redirected to an unsupported address"

    const-string v2, "APK \u306e\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304c\u672a\u5bfe\u5fdc\u306e\u30a2\u30c9\u30ec\u30b9\u306b\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u3057\u307e\u3057\u305f"

    const-string v3, "\u5b89\u88c5\u5305\u8df3\u8f6c\u5230\u4e0d\u53d7\u652f\u6301\u7684\u5730\u5740"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    const-string v1, "The APK download returned an empty redirect address"

    const-string v2, "APK \u306e\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u5148\u304c\u7a7a\u3067\u3059"

    const-string v3, "\u5b89\u88c5\u5305\u8df3\u8f6c\u5730\u5740\u4e3a\u7a7a"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    const-string v1, "The APK exceeds the 512 MiB limit"

    const-string v2, "APK \u304c 512 MiB \u306e\u4e0a\u9650\u3092\u8d85\u3048\u3066\u3044\u307e\u3059"

    const-string v3, "\u5b89\u88c5\u5305\u8d85\u8fc7 512 MiB \u9650\u5236"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    const-string v1, "The APK download is incomplete; please retry"

    const-string v2, "APK \u306e\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304c\u4e0d\u5b8c\u5168\u3067\u3059\u3002\u518d\u8a66\u884c\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u5b89\u88c5\u5305\u4e0b\u8f7d\u4e0d\u5b8c\u6574\uff0c\u8bf7\u91cd\u8bd5"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    const-string v1, "The APK download redirected too many times"

    const-string v2, "APK \u306e\u30ea\u30c0\u30a4\u30ec\u30af\u30c8\u56de\u6570\u304c\u591a\u3059\u304e\u307e\u3059"

    const-string v3, "\u5b89\u88c5\u5305\u8df3\u8f6c\u6b21\u6570\u8fc7\u591a"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->githubCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    return-void
.end method

.method public static final synthetic access$getGithubCopy$p()Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;
    .locals 1

    .line 1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->githubCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    return-object v0
.end method

.method public static final localizedGitHubMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 6

    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->githubCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 285
    :cond_0
    const-string v0, "The update source returned HTTP {value}"

    const-string v1, "\u66f4\u65b0\u5143\u304c HTTP {value} \u3092\u8fd4\u3057\u307e\u3057\u305f"

    .line 284
    const-string v2, "\u66f4\u65b0\u6e90\u8fd4\u56de HTTP {value}"

    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 286
    const-string v1, " \u3092\u8fd4\u3057\u307e\u3057\u305f"

    const/4 v2, 0x0

    const-string v3, "[0-9]{3}"

    if-eqz v0, :cond_2

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    invoke-direct {v5, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    .line 287
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "\u66f4\u65b0\u6e90\u8fd4\u56de HTTP "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The update source returned HTTP "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u66f4\u65b0\u5143\u304c HTTP "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 290
    :cond_2
    const-string v0, "The APK download returned HTTP {value}"

    const-string v4, "APK \u306e\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304c HTTP {value} \u3092\u8fd4\u3057\u307e\u3057\u305f"

    .line 289
    const-string v5, "\u5b89\u88c5\u5305\u4e0b\u8f7d\u8fd4\u56de HTTP {value}"

    invoke-static {p0, v5, v0, v4}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 291
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    invoke-direct {v5, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v2, v0

    :cond_3
    if-eqz v2, :cond_4

    .line 292
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u5b89\u88c5\u5305\u4e0b\u8f7d\u8fd4\u56de HTTP "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "The APK download returned HTTP "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "APK \u306e\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u304c HTTP "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method public static final settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "en"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ja"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 241
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/enums/EnumEntries;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 244
    const-string v3, "{value}"

    const/4 v4, 0x2

    invoke-static {p1, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p3, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v5, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 245
    invoke-static {p1, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p3, v3, v2, v4, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v6, v7, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 246
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    if-lt v3, v6, :cond_0

    const/4 v3, 0x0

    invoke-static {p0, v5, v3, v4, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {p0, v1, v3, v4, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 247
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_1
    return-object v2
.end method
