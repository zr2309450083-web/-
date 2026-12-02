package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GitHubConnection.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a*\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\b\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\nH\u0000\"\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000b"}, d2 = {"settingsMessageArgument", "", "raw", "zh", "en", "ja", "githubCopy", "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;", "localizedGitHubMessage", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class GitHubConnectionKt {
    private static final SettingsCopyTable githubCopy;

    public static final String settingsMessageArgument(String str, String str2, String str3, String str4) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(str2, "zh");
        Intrinsics.checkNotNullParameter(str3, "en");
        Intrinsics.checkNotNullParameter(str4, "ja");
        for (ManagerLanguage managerLanguage : ManagerLanguage.getEntries()) {
            String strTr = ManagerLanguageKt.tr(managerLanguage, StringsKt.substringBefore$default(str2, "{value}", (String) null, 2, (Object) null), StringsKt.substringBefore$default(str3, "{value}", (String) null, 2, (Object) null), StringsKt.substringBefore$default(str4, "{value}", (String) null, 2, (Object) null));
            String strTr2 = ManagerLanguageKt.tr(managerLanguage, StringsKt.substringAfter$default(str2, "{value}", (String) null, 2, (Object) null), StringsKt.substringAfter$default(str3, "{value}", (String) null, 2, (Object) null), StringsKt.substringAfter$default(str4, "{value}", (String) null, 2, (Object) null));
            if (str.length() >= strTr.length() + strTr2.length() && StringsKt.startsWith$default(str, strTr, false, 2, (Object) null) && StringsKt.endsWith$default(str, strTr2, false, 2, (Object) null)) {
                String strSubstring = str.substring(strTr.length(), str.length() - strTr2.length());
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                return strSubstring;
            }
        }
        return null;
    }

    static {
        SettingsCopyTable settingsCopyTable = new SettingsCopyTable();
        settingsCopyTable.put("GH-Proxy 备用 · gh-proxy.org", "GH-Proxy backup · gh-proxy.org", "GH-Proxy 予備 · gh-proxy.org");
        settingsCopyTable.put("自定义地址", "Custom address", "カスタムアドレス");
        settingsCopyTable.put("自定义加速地址", "Custom mirror address", "カスタムミラーアドレス");
        settingsCopyTable.put("连接设置已保存，下次检查和下载时使用", "Connection settings saved; they apply to the next check and download", "接続設定を保存しました。次回の確認とダウンロードから適用されます");
        settingsCopyTable.put("地址无效", "the address is not valid", "アドレスが不正です");
        settingsCopyTable.put("不是受支持的 GitHub 地址", "This GitHub address is not supported", "対応していない GitHub アドレスです");
        settingsCopyTable.put("加速地址需为不含账号、查询参数或片段的 HTTPS 地址", "The mirror must be an HTTPS address without credentials, query parameters or a fragment", "ミラーには認証情報、クエリパラメータ、フラグメントを含まない HTTPS アドレスを指定してください");
        settingsCopyTable.put("请先填写加速地址", "Enter a mirror address first", "先にミラーアドレスを入力してください");
        settingsCopyTable.put("下载内容不是 JSON 清单", "The response is not a JSON catalog", "応答が JSON カタログではありません");
        settingsCopyTable.put("无法连接 GitHub 更新源，请检查网络或加速设置", "Could not connect to the GitHub update source; check your network or mirror settings", "GitHub の更新元に接続できません。ネットワークまたはミラー設定を確認してください");
        settingsCopyTable.put("请求超时", "request timed out", "リクエストがタイムアウトしました");
        settingsCopyTable.put("更新源跳转到不受支持的地址", "The update source redirected to an unsupported address", "更新元が未対応のアドレスにリダイレクトしました");
        settingsCopyTable.put("更新源跳转地址为空", "The update source returned an empty redirect address", "更新元のリダイレクト先が空です");
        settingsCopyTable.put("下载内容超过大小限制", "The download exceeds the size limit", "ダウンロード内容がサイズ上限を超えています");
        settingsCopyTable.put("更新源跳转次数过多", "The update source redirected too many times", "更新元のリダイレクト回数が多すぎます");
        settingsCopyTable.put("安装包跳转到不受支持的地址", "The APK download redirected to an unsupported address", "APK のダウンロードが未対応のアドレスにリダイレクトしました");
        settingsCopyTable.put("安装包跳转地址为空", "The APK download returned an empty redirect address", "APK のリダイレクト先が空です");
        settingsCopyTable.put("安装包超过 512 MiB 限制", "The APK exceeds the 512 MiB limit", "APK が 512 MiB の上限を超えています");
        settingsCopyTable.put("安装包下载不完整，请重试", "The APK download is incomplete; please retry", "APK のダウンロードが不完全です。再試行してください");
        settingsCopyTable.put("安装包跳转次数过多", "The APK download redirected too many times", "APK のリダイレクト回数が多すぎます");
        githubCopy = settingsCopyTable;
    }

    public static final String localizedGitHubMessage(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String strTranslate = githubCopy.translate(str, managerLanguage);
        if (strTranslate != null) {
            return strTranslate;
        }
        String str2 = settingsMessageArgument(str, "更新源返回 HTTP {value}", "The update source returned HTTP {value}", "更新元が HTTP {value} を返しました");
        if (str2 != null) {
            if (!new Regex("[0-9]{3}").matches(str2)) {
                str2 = null;
            }
            if (str2 != null) {
                return ManagerLanguageKt.tr(managerLanguage, "更新源返回 HTTP " + str2, "The update source returned HTTP " + str2, "更新元が HTTP " + str2 + " を返しました");
            }
        }
        String str3 = settingsMessageArgument(str, "安装包下载返回 HTTP {value}", "The APK download returned HTTP {value}", "APK のダウンロードが HTTP {value} を返しました");
        if (str3 == null) {
            return str;
        }
        String str4 = new Regex("[0-9]{3}").matches(str3) ? str3 : null;
        return str4 != null ? ManagerLanguageKt.tr(managerLanguage, "安装包下载返回 HTTP " + str4, "The APK download returned HTTP " + str4, "APK のダウンロードが HTTP " + str4 + " を返しました") : str;
    }
}
