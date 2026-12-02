package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UnlockCatalogStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u0018\u0010\b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, d2 = {"catalogVersionCopy", "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;", "localizedCatalogVersion", "", "raw", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "catalogCopy", "localizedCatalogMessage", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class UnlockCatalogStoreKt {
    private static final SettingsCopyTable catalogCopy;
    private static final SettingsCopyTable catalogVersionCopy;

    static {
        SettingsCopyTable settingsCopyTable = new SettingsCopyTable();
        settingsCopyTable.put("读取中…", "Loading…", "読み込み中…");
        catalogVersionCopy = settingsCopyTable;
        SettingsCopyTable settingsCopyTable2 = new SettingsCopyTable();
        settingsCopyTable2.put("启动时会自动检查解锁清单", "The unlock catalog is checked automatically at startup", "起動時に解放カタログを自動確認します");
        settingsCopyTable2.put("正在检查仓库解锁清单…", "Checking the repository catalog…", "リポジトリのカタログを確認中…");
        settingsCopyTable2.put("解锁清单已更新，完全重启游戏后生效", "The unlock catalog was updated; fully restart the game to apply it", "解放カタログを更新しました。ゲームを完全に再起動すると反映されます");
        settingsCopyTable2.put("已检查，当前清单无需更新", "Checked; the current catalog is up to date", "確認済みです。カタログの更新はありません");
        settingsCopyTable2.put("无法读取解锁清单", "Cannot read the unlock catalog", "カタログを読み込めません");
        settingsCopyTable2.put("网络不可用", "Network unavailable", "ネットワークを利用できません");
        settingsCopyTable2.put("仓库清单内容已修改但版本未提高，请等待维护者修正", "The repository catalog changed without a version increase; wait for the maintainer to fix it", "リポジトリのカタログがバージョンを上げずに変更されています。管理者の修正をお待ちください");
        settingsCopyTable2.put("无法创建清单缓存目录", "Cannot create the catalog cache directory", "カタログのキャッシュフォルダを作成できません");
        settingsCopyTable2.put("仓库配置无效", "The repository configuration is invalid", "リポジトリの設定が不正です");
        settingsCopyTable2.put("清单版本文件过大", "The catalog manifest is too large", "カタログのマニフェストが大きすぎます");
        settingsCopyTable2.put("清单格式需要更新应用后才能读取", "Update the app to read this catalog format", "このカタログ形式を読むにはアプリを更新してください");
        settingsCopyTable2.put("清单版本无效", "The catalog version is invalid", "カタログのバージョンが不正です");
        settingsCopyTable2.put("此清单需要更新应用后才能使用", "Update the app to use this catalog", "このカタログを使うにはアプリを更新してください");
        settingsCopyTable2.put("清单数据文件名无效", "The catalog data filename is invalid", "カタログのデータファイル名が不正です");
        settingsCopyTable2.put("清单校验值无效", "The catalog checksum is invalid", "カタログのチェックサムが不正です");
        settingsCopyTable2.put("清单数据过大", "The catalog data is too large", "カタログデータが大きすぎます");
        settingsCopyTable2.put("清单版本名称无效", "The catalog version name is invalid", "カタログのバージョン名が不正です");
        settingsCopyTable2.put("清单数据长度校验失败", "The catalog data length check failed", "カタログデータの長さの検証に失敗しました");
        settingsCopyTable2.put("清单数据 SHA-256 校验失败", "The catalog data SHA-256 check failed", "カタログデータの SHA-256 検証に失敗しました");
        settingsCopyTable2.put("清单数据栏目不完整或含未知栏目", "Catalog sections are missing or unknown", "カタログの項目に不足または未知の項目があります");
        settingsCopyTable2.put("表情角色清单长度无效", "The emote character list length is invalid", "スタンプ用キャラクター一覧の長さが不正です");
        settingsCopyTable2.put("表情角色 ID 无效", "An emote character ID is invalid", "スタンプ用キャラクター ID が不正です");
        settingsCopyTable2.put("表情角色 ID 超出范围", "An emote character ID is out of range", "スタンプ用キャラクター ID が範囲外です");
        settingsCopyTable2.put("清单 ID 数量过多", "The catalog contains too many IDs", "カタログの ID が多すぎます");
        settingsCopyTable2.put("清单列表长度无效", "A catalog list length is invalid", "カタログ内のリストの長さが不正です");
        settingsCopyTable2.put("清单包含重复 ID", "The catalog contains duplicate IDs", "カタログに重複した ID があります");
        settingsCopyTable2.put("清单 ID 超出范围", "A catalog ID is out of range", "カタログの ID が範囲外です");
        settingsCopyTable2.put("清单数字类型无效", "A catalog number has an invalid type", "カタログ内の数値の型が不正です");
        settingsCopyTable2.put("清单数字无效", "A catalog number is invalid", "カタログ内の数値が不正です");
        settingsCopyTable2.put("清单数字超出范围", "A catalog number is out of range", "カタログ内の数値が範囲外です");
        catalogCopy = settingsCopyTable2;
    }

    public static final String localizedCatalogVersion(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String strTranslate = catalogVersionCopy.translate(str, managerLanguage);
        return strTranslate == null ? str : strTranslate;
    }

    public static final String localizedCatalogMessage(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        SettingsCopyTable settingsCopyTable = catalogCopy;
        String strTranslate = settingsCopyTable.translate(str, managerLanguage);
        if (strTranslate != null) {
            return strTranslate;
        }
        String str2 = GitHubConnectionKt.settingsMessageArgument(str, "检查失败，继续使用本地清单：{value}", "Check failed; using the local catalog: {value}", "確認に失敗しました。ローカルカタログを使用します：{value}");
        if (str2 != null) {
            String strTranslate2 = settingsCopyTable.translate(str2, managerLanguage);
            if (strTranslate2 == null) {
                strTranslate2 = GitHubConnectionKt.localizedGitHubMessage(str2, managerLanguage);
            }
            return ManagerLanguageKt.tr(managerLanguage, "检查失败，继续使用本地清单：" + strTranslate2, "Check failed; using the local catalog: " + strTranslate2, "確認に失敗しました。ローカルカタログを使用します：" + strTranslate2);
        }
        return GitHubConnectionKt.localizedGitHubMessage(str, managerLanguage);
    }
}
