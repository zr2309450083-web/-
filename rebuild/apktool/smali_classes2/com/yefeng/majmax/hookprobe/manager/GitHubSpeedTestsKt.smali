.class public final Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt;
.super Ljava/lang/Object;
.source "GitHubSpeedTests.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubSpeedTests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubSpeedTests.kt\ncom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,166:1\n1#2:167\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u001a\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "speedCopy",
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;",
        "localizedSpeedMessage",
        "",
        "raw",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "localizedSpeedSummary",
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
.field private static final speedCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 121
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;-><init>()V

    .line 122
    const-string v1, "Testing the mirrors\u2026"

    const-string v2, "\u5404\u30df\u30e9\u30fc\u3092\u30c6\u30b9\u30c8\u4e2d\u2026"

    const-string v3, "\u6b63\u5728\u6d4b\u8bd5\u5404\u52a0\u901f\u6e90\u2026"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    const-string v1, "Every mirror failed; the previous connection settings are kept"

    const-string v2, "\u3059\u3079\u3066\u306e\u7d4c\u8def\u3067\u30c6\u30b9\u30c8\u304c\u5931\u6557\u3057\u307e\u3057\u305f\u3002\u4ee5\u524d\u306e\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u6301\u3057\u307e\u3059"

    const-string v3, "\u5168\u90e8\u7ebf\u8def\u6d4b\u8bd5\u5931\u8d25\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    const-string v1, "The test did not finish; the previous connection settings are kept"

    const-string v2, "\u30c6\u30b9\u30c8\u304c\u5b8c\u4e86\u3057\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u4ee5\u524d\u306e\u63a5\u7d9a\u8a2d\u5b9a\u3092\u4fdd\u6301\u3057\u307e\u3059"

    const-string v3, "\u6d4b\u901f\u672a\u5b8c\u6210\uff0c\u5df2\u4fdd\u7559\u539f\u8fde\u63a5\u8bbe\u7f6e"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const-string v1, "test interrupted"

    const-string v2, "\u30c6\u30b9\u30c8\u4e2d\u65ad"

    const-string v3, "\u6d4b\u8bd5\u4e2d\u65ad"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    const-string v1, "request timed out"

    const-string v2, "\u30ea\u30af\u30a8\u30b9\u30c8\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8\u3057\u307e\u3057\u305f"

    const-string v3, "\u8bf7\u6c42\u8d85\u65f6"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    const-string v1, "the host name could not be resolved"

    const-string v2, "\u30db\u30b9\u30c8\u540d\u3092\u89e3\u6c7a\u3067\u304d\u307e\u305b\u3093"

    const-string v3, "\u57df\u540d\u65e0\u6cd5\u89e3\u6790"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    const-string v1, "the HTTPS connection failed"

    const-string v2, "HTTPS \u63a5\u7d9a\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "HTTPS \u8fde\u63a5\u5931\u8d25"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const-string v1, "connection failed"

    const-string v2, "\u63a5\u7d9a\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u8fde\u63a5\u5931\u8d25"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    const-string v1, "the response is not a valid catalog"

    const-string v2, "\u5fdc\u7b54\u304c\u6709\u52b9\u306a\u30ab\u30bf\u30ed\u30b0\u3067\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u8fd4\u56de\u5185\u5bb9\u4e0d\u662f\u6709\u6548\u6e05\u5355"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    const-string v1, "the request failed"

    const-string v2, "\u30ea\u30af\u30a8\u30b9\u30c8\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const-string v3, "\u8bf7\u6c42\u5931\u8d25"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    const-string v1, "Testing\u2026"

    const-string v2, "\u30c6\u30b9\u30c8\u4e2d\u2026"

    const-string v3, "\u6d4b\u8bd5\u4e2d\u2026"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    const-string v1, "The speed-test file address is invalid"

    const-string v2, "\u901f\u5ea6\u30c6\u30b9\u30c8\u7528\u30d5\u30a1\u30a4\u30eb\u306e\u30a2\u30c9\u30ec\u30b9\u304c\u4e0d\u6b63\u3067\u3059"

    const-string v3, "\u6d4b\u901f\u6587\u4ef6\u5730\u5740\u65e0\u6548"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    const-string v1, "This mirror cached an outdated catalog"

    const-string v2, "\u3053\u306e\u30df\u30e9\u30fc\u306e\u30ab\u30bf\u30ed\u30b0\u30ad\u30e3\u30c3\u30b7\u30e5\u306f\u53e4\u3044\u30d0\u30fc\u30b8\u30e7\u30f3\u3067\u3059"

    const-string v3, "\u7ebf\u8def\u7f13\u5b58\u7684\u6e05\u5355\u7248\u672c\u8fc7\u65e7"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const-string v1, "The catalog checksum does not match"

    const-string v2, "\u30ab\u30bf\u30ed\u30b0\u306e\u30c1\u30a7\u30c3\u30af\u30b5\u30e0\u304c\u4e00\u81f4\u3057\u307e\u305b\u3093"

    const-string v3, "\u6e05\u5355\u6821\u9a8c\u503c\u4e0d\u4e00\u81f4"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt;->speedCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    return-void
.end method

.method public static final localizedSpeedMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 3

    .line 139
    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt;->localizedSpeedSummary(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 141
    :cond_0
    const-string v0, "{value}; invalid custom address skipped"

    const-string v1, "{value}\u3002\u7121\u52b9\u306a\u30ab\u30b9\u30bf\u30e0\u30a2\u30c9\u30ec\u30b9\u3092\u30b9\u30ad\u30c3\u30d7\u3057\u307e\u3057\u305f"

    .line 140
    const-string v2, "{value}\uff1b\u65e0\u6548\u81ea\u5b9a\u4e49\u5730\u5740\u5df2\u8df3\u8fc7"

    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt;->localizedSpeedSummary(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 144
    const-string p0, "; invalid custom address skipped"

    const-string v1, "\u3002\u7121\u52b9\u306a\u30ab\u30b9\u30bf\u30e0\u30a2\u30c9\u30ec\u30b9\u3092\u30b9\u30ad\u30c3\u30d7\u3057\u307e\u3057\u305f"

    .line 143
    const-string v2, "\uff1b\u65e0\u6548\u81ea\u5b9a\u4e49\u5730\u5740\u5df2\u8df3\u8fc7"

    invoke-static {p1, v2, p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 147
    :cond_1
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStoreKt;->localizedCatalogMessage(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final localizedSpeedSummary(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 7

    .line 151
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTestsKt;->speedCopy:Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;

    invoke-virtual {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 153
    :cond_0
    const-string v0, "Automatically enabled and saved: {value}"

    const-string v1, "\u81ea\u52d5\u3067\u6709\u52b9\u5316\u3057\u4fdd\u5b58\u3057\u307e\u3057\u305f\uff1a{value}"

    .line 152
    const-string v2, "\u5df2\u81ea\u52a8\u542f\u7528\u5e76\u4fdd\u5b58\uff1a{value}"

    invoke-static {p0, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnectionKt;->settingsMessageArgument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 155
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^(.+)\uff08([0-9]+) ms\uff09$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v0

    if-nez v0, :cond_1

    .line 156
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^(.+) \\(([0-9]+) ms\\)$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_2

    .line 158
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;

    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;->label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    .line 159
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u81ea\u52a8\u542f\u7528\u5e76\u4fdd\u5b58\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ms\uff09"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 161
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Automatically enabled and saved: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ms)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u81ea\u52d5\u3067\u6709\u52b9\u5316\u3057\u4fdd\u5b58\u3057\u307e\u3057\u305f\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 160
    invoke-static {p1, v1, v4, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method
