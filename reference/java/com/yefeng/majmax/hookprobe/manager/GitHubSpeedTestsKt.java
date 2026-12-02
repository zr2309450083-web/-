package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u001a\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\b"}, d2 = {"speedCopy", "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;", "localizedSpeedMessage", "", "raw", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "localizedSpeedSummary", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class GitHubSpeedTestsKt {
    private static final SettingsCopyTable speedCopy;

    static {
        SettingsCopyTable settingsCopyTable = new SettingsCopyTable();
        settingsCopyTable.put("正在测试各加速源…", "Testing the mirrors…", "各ミラーをテスト中…");
        settingsCopyTable.put("全部线路测试失败，已保留原连接设置", "Every mirror failed; the previous connection settings are kept", "すべての経路でテストが失敗しました。以前の接続設定を保持します");
        settingsCopyTable.put("测速未完成，已保留原连接设置", "The test did not finish; the previous connection settings are kept", "テストが完了しませんでした。以前の接続設定を保持します");
        settingsCopyTable.put("测试中断", "test interrupted", "テスト中断");
        settingsCopyTable.put("请求超时", "request timed out", "リクエストがタイムアウトしました");
        settingsCopyTable.put("域名无法解析", "the host name could not be resolved", "ホスト名を解決できません");
        settingsCopyTable.put("HTTPS 连接失败", "the HTTPS connection failed", "HTTPS 接続に失敗しました");
        settingsCopyTable.put("连接失败", "connection failed", "接続に失敗しました");
        settingsCopyTable.put("返回内容不是有效清单", "the response is not a valid catalog", "応答が有効なカタログではありません");
        settingsCopyTable.put("请求失败", "the request failed", "リクエストに失敗しました");
        settingsCopyTable.put("测试中…", "Testing…", "テスト中…");
        settingsCopyTable.put("测速文件地址无效", "The speed-test file address is invalid", "速度テスト用ファイルのアドレスが不正です");
        settingsCopyTable.put("线路缓存的清单版本过旧", "This mirror cached an outdated catalog", "このミラーのカタログキャッシュは古いバージョンです");
        settingsCopyTable.put("清单校验值不一致", "The catalog checksum does not match", "カタログのチェックサムが一致しません");
        speedCopy = settingsCopyTable;
    }

    public static final String localizedSpeedMessage(String str, ManagerLanguage managerLanguage) {
        String strLocalizedSpeedSummary;
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String strLocalizedSpeedSummary2 = localizedSpeedSummary(str, managerLanguage);
        if (strLocalizedSpeedSummary2 != null) {
            return strLocalizedSpeedSummary2;
        }
        String str2 = GitHubConnectionKt.settingsMessageArgument(str, "{value}；无效自定义地址已跳过", "{value}; invalid custom address skipped", "{value}。無効なカスタムアドレスをスキップしました");
        return (str2 == null || (strLocalizedSpeedSummary = localizedSpeedSummary(str2, managerLanguage)) == null) ? UnlockCatalogStoreKt.localizedCatalogMessage(str, managerLanguage) : strLocalizedSpeedSummary + ManagerLanguageKt.tr(managerLanguage, "；无效自定义地址已跳过", "; invalid custom address skipped", "。無効なカスタムアドレスをスキップしました");
    }

    private static final String localizedSpeedSummary(String str, ManagerLanguage managerLanguage) {
        String strTranslate = speedCopy.translate(str, managerLanguage);
        if (strTranslate != null) {
            return strTranslate;
        }
        String str2 = GitHubConnectionKt.settingsMessageArgument(str, "已自动启用并保存：{value}", "Automatically enabled and saved: {value}", "自動で有効化し保存しました：{value}");
        if (str2 == null) {
            return null;
        }
        String str3 = str2;
        MatchResult matchResultMatchEntire = new Regex("^(.+)（([0-9]+) ms）$").matchEntire(str3);
        if (matchResultMatchEntire == null) {
            matchResultMatchEntire = new Regex("^(.+) \\(([0-9]+) ms\\)$").matchEntire(str3);
        }
        if (matchResultMatchEntire == null) {
            return null;
        }
        String strLabel = new GitHubConnection.Preset((String) matchResultMatchEntire.getGroupValues().get(1), "").label(managerLanguage);
        String str4 = (String) matchResultMatchEntire.getGroupValues().get(2);
        return ManagerLanguageKt.tr(managerLanguage, "已自动启用并保存：" + strLabel + "（" + str4 + " ms）", "Automatically enabled and saved: " + strLabel + " (" + str4 + " ms)", "自動で有効化し保存しました：" + strLabel + "（" + str4 + " ms）");
    }
}
