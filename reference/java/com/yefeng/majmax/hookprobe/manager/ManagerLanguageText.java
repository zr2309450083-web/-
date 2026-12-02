package com.yefeng.majmax.hookprobe.manager;

import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001\u0010B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0002J\u0016\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\tJ\u001a\u0010\n\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\tH\u0002R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;", "", "<init>", "()V", "normalize", "", "raw", "trim", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "pattern", "text", "EXACT", "", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;", "REJECTIONS", "Copy", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerLanguageText {
    public static final int $stable;
    private static final Map<String, Copy> EXACT;
    public static final ManagerLanguageText INSTANCE = new ManagerLanguageText();
    private static final Map<String, Copy> REJECTIONS;

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerLanguage.values().length];
            try {
                iArr[ManagerLanguage.ENGLISH.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerLanguage.JAPANESE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerLanguage.TRADITIONAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ManagerLanguage.SIMPLIFIED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private ManagerLanguageText() {
    }

    private final String normalize(String raw) {
        return new Regex("\\s+").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.trim(raw).toString(), (char) 8211, '-', false, 4, (Object) null), (char) 8212, '-', false, 4, (Object) null), (char) 12288, ' ', false, 4, (Object) null), (char) 160, ' ', false, 4, (Object) null), " ");
    }

    public final String trim(String raw, ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        Intrinsics.checkNotNullParameter(language, "language");
        if (language == ManagerLanguage.SIMPLIFIED) {
            return raw;
        }
        String strNormalize = normalize(raw);
        if (strNormalize.length() == 0) {
            return raw;
        }
        String strPattern = pattern(strNormalize, language);
        if (strPattern != null) {
            return strPattern;
        }
        Copy copy = EXACT.get(strNormalize);
        return copy == null ? raw : ManagerLanguageKt.tr(language, copy.getZh(), copy.getEn(), copy.getJa());
    }

    private final String pattern(String text, ManagerLanguage language) {
        Copy copy;
        String str = text;
        MatchResult matchResultMatchEntire = new Regex("^随机等待 ([0-9.]+) 秒 · 可随时关闭$").matchEntire(str);
        if (matchResultMatchEntire != null) {
            String str2 = (String) matchResultMatchEntire.getGroupValues().get(1);
            int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i == 1) {
                return "Waiting " + str2 + " s · you can stop it anytime";
            }
            if (i == 2) {
                return str2 + " 秒待機中 · いつでも停止できます";
            }
            if (i == 3) {
                return "隨機等候 " + str2 + " 秒 · 可隨時關閉";
            }
            if (i == 4) {
                return null;
            }
            throw new NoWhenBranchMatchedException();
        }
        MatchResult matchResultMatchEntire2 = new Regex("^(.+)，等待新的完整牌局状态$").matchEntire(str);
        if (matchResultMatchEntire2 == null || (copy = REJECTIONS.get(matchResultMatchEntire2.getGroupValues().get(1))) == null) {
            return null;
        }
        int i2 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i2 == 1) {
            return copy.getEn() + ", waiting for a full game state";
        }
        if (i2 == 2) {
            return copy.getJa() + "。対局状態の完全な再同期を待っています";
        }
        if (i2 == 3) {
            return TraditionalChinese.INSTANCE.text(copy.getZh()) + "，等待新的完整牌局狀態";
        }
        if (i2 == 4) {
            return null;
        }
        throw new NoWhenBranchMatchedException();
    }

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\b\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText$Copy;", "", "zh", "", "en", "ja", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getZh", "()Ljava/lang/String;", "getEn", "getJa", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    private static final class Copy {
        private final String en;
        private final String ja;
        private final String zh;

        public Copy(String str, String str2, String str3) {
            Intrinsics.checkNotNullParameter(str, "zh");
            Intrinsics.checkNotNullParameter(str2, "en");
            Intrinsics.checkNotNullParameter(str3, "ja");
            this.zh = str;
            this.en = str2;
            this.ja = str3;
        }

        public final String getEn() {
            return this.en;
        }

        public final String getJa() {
            return this.ja;
        }

        public final String getZh() {
            return this.zh;
        }
    }

    static {
        Map mapCreateMapBuilder = MapsKt.createMapBuilder();
        EXACT$lambda$3$put(mapCreateMapBuilder, "助手未开启", "Assistant is off", "アシストは停止中です");
        EXACT$lambda$3$put(mapCreateMapBuilder, "助手已开启", "Assistant is running", "アシストは起動中です");
        EXACT$lambda$3$put(mapCreateMapBuilder, "本地引擎加载失败，请停止助手并重启管理应用", "The local engine failed to load. Stop the assistant and restart the manager app.", "ローカルエンジンの読み込みに失敗しました。アシストを停止し、管理アプリを再起動してください。");
        EXACT$lambda$3$put(mapCreateMapBuilder, "本地引擎异常，等待恢复", "Local engine error, waiting to recover", "ローカルエンジンでエラーが発生しました。復帰を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "助手服务中断，等待恢复", "Assistant service interrupted, waiting to recover", "アシストサービスが中断しました。復帰を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "等待牌局", "Waiting for a game", "対局待ちです");
        EXACT$lambda$3$put(mapCreateMapBuilder, "等待游戏连接，请先开启助手再进入牌局", "Waiting for the game connection. Start the assistant before entering a match.", "ゲームとの接続待ちです。アシストを起動してから対局に入ってください。");
        EXACT$lambda$3$put(mapCreateMapBuilder, "定时时间已到，正在退出雀魂，随后等待系统自动息屏", "The timer has expired. Exiting Majsoul, then waiting for the system to turn off the screen.", "設定時刻になりました。雀魂を終了し、システムによる画面消灯を待ちます。");
        EXACT$lambda$3$put(mapCreateMapBuilder, "采集服务未启动，请确认游戏已安装并重新开启助手", "The capture service is not running. Check that the game is installed, then start the assistant again.", "取得サービスが起動していません。ゲームがインストール済みか確認し、アシストを起動し直してください。");
        EXACT$lambda$3$put(mapCreateMapBuilder, "游戏连接已断开，等待重新同步", "Game connection lost, waiting to resync", "ゲームとの接続が切れました。再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "检测到消息丢失，等待恢复完整牌局同步", "Dropped messages detected, waiting for a full game state", "メッセージの欠落を検出しました。対局状態の完全な再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "分析未跟上牌局，等待恢复完整牌局同步", "Analysis fell behind the game, waiting for a full game state", "分析が対局に追いついていません。対局状態の完全な再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "Hook 已连接，等待进入牌局或恢复完整牌局同步", "Hook connected, waiting for a game to start or a full resync", "Hook に接続しました。対局開始、または完全な再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "连接或同步已变化，等待恢复 · 无人值守模式保持原开关状态", "Connection or sync changed, waiting to recover · unattended mode keeps its setting", "接続または同期が変化しました。復帰を待っています · 放置モードの設定は維持されます");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无人值守模式已关闭", "Unattended mode is off", "放置モードはオフです");
        EXACT$lambda$3$put(mapCreateMapBuilder, "助手已停止，无人值守模式已关闭", "Assistant stopped, unattended mode is off", "アシストを停止しました。放置モードはオフです");
        EXACT$lambda$3$put(mapCreateMapBuilder, "模型自检中，无人值守模式已关闭", "Model self-test running, unattended mode is off", "モデル自己診断中です。放置モードはオフです");
        EXACT$lambda$3$put(mapCreateMapBuilder, "正在加载本地模型自检…", "Loading the local model self-test…", "ローカルモデルの自己診断を読み込み中…");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无人值守模式已恢复 · 等待完整牌局同步", "Unattended mode restored · waiting for a full game state", "放置モードを再開しました · 対局状態の完全な再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无人值守模式已开启 · 等待完整牌局同步", "Unattended mode on · waiting for a full game state", "放置モードをオンにしました · 対局状態の完全な再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "已确认游戏发送操作 · 等待下一回合", "Move confirmed by the game · waiting for the next turn", "操作の送信を確認しました · 次の手番を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "已手动关闭无人值守模式", "Unattended mode turned off manually", "放置モードを手動でオフにしました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "已在游戏内关闭无人值守模式", "Unattended mode turned off in-game", "ゲーム内で放置モードをオフにしました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "检测到手动操作 · 等待新的一回合", "Manual input detected · waiting for the next turn", "手動操作を検出しました · 次の手番を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "等待牌局同步或模型恢复 · 无人值守模式保持开启", "Waiting for game sync or model recovery · unattended mode stays on", "対局同期またはモデル復帰を待っています · 放置モードはオンのままです");
        EXACT$lambda$3$put(mapCreateMapBuilder, "游戏已自动处理超时窗口，等待下一次同步", "The game handled the timeout window itself, waiting for the next sync", "タイムアウト処理はゲーム側で完了しました。次の同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "等待期间牌局已变化，等待最新同步", "The game changed while waiting, waiting for the latest sync", "待機中に対局が変化しました。最新の同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "操作确认超时，等待游戏重新同步", "Move confirmation timed out, waiting for the game to resync", "操作確認がタイムアウトしました。ゲームの再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "AI 动作与合法操作未能匹配，等待新的操作窗口", "The AI move matched no legal action, waiting for the next action window", "AI の打牌が有効な操作と一致しませんでした。次の操作機会を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "提示数据包过大被丢弃，等待下一手", "A hint packet was too large and was dropped, waiting for the next turn", "ヒントのパケットが大きすぎるため破棄しました。次の手を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "游戏自动操作已完成，等待下一次同步", "The game acted automatically, waiting for the next sync", "ゲーム側の自動操作が完了しました。次の同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "操作反馈格式异常，等待重新同步", "Unexpected move feedback, waiting to resync", "操作フィードバックの形式が不正です。再同期を待っています");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无法启用模型", "Cannot enable this model", "このモデルを有効にできません");
        EXACT$lambda$3$put(mapCreateMapBuilder, "自检失败", "Self-test failed", "自己診断に失敗しました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "模型导入失败，继续使用内置模型。", "Model import failed; the built-in model stays in use.", "モデルの取り込みに失敗しました。内蔵モデルのまま続行します。");
        EXACT$lambda$3$put(mapCreateMapBuilder, "读取中…", "Loading…", "読み込み中…");
        EXACT$lambda$3$put(mapCreateMapBuilder, "启动时会自动检查解锁清单", "The unlock catalog is checked automatically at startup", "起動時にアンロックカタログを自動確認します");
        EXACT$lambda$3$put(mapCreateMapBuilder, "正在检查仓库解锁清单…", "Checking the repository catalog…", "リポジトリのカタログを確認中…");
        EXACT$lambda$3$put(mapCreateMapBuilder, "已检查，当前清单无需更新", "Checked; the current catalog is up to date", "確認済み。現在のカタログは最新です");
        EXACT$lambda$3$put(mapCreateMapBuilder, "解锁清单已更新，完全重启游戏后生效", "Catalog updated; fully restart the game to apply", "カタログを更新しました。ゲームを完全再起動すると反映されます");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无法读取解锁清单", "Cannot read the unlock catalog", "カタログを読み込めません");
        EXACT$lambda$3$put(mapCreateMapBuilder, "无法连接 GitHub 更新源，请检查网络或加速设置", "Could not reach the GitHub update source; check the network or mirror settings", "GitHub の更新元に接続できません。通信環境またはミラー設定を確認してください");
        EXACT$lambda$3$put(mapCreateMapBuilder, "正在测试各加速源…", "Testing the mirrors…", "各ミラーをテスト中…");
        EXACT$lambda$3$put(mapCreateMapBuilder, "全部线路测试失败，已保留原连接设置", "Every mirror failed; the previous connection settings are kept", "すべての経路でテストが失敗しました。以前の接続設定を保持します");
        EXACT$lambda$3$put(mapCreateMapBuilder, "测速未完成，已保留原连接设置", "The test did not finish; the previous connection settings are kept", "テストが完了しませんでした。以前の接続設定を保持します");
        EXACT$lambda$3$put(mapCreateMapBuilder, "测试中断", "test interrupted", "テスト中断");
        EXACT$lambda$3$put(mapCreateMapBuilder, "请求超时", "request timed out", "リクエストがタイムアウトしました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "域名无法解析", "the host name could not be resolved", "ホスト名を解決できません");
        EXACT$lambda$3$put(mapCreateMapBuilder, "HTTPS 连接失败", "the HTTPS connection failed", "HTTPS 接続に失敗しました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "连接失败", "connection failed", "接続に失敗しました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "返回内容不是有效清单", "the response is not a valid catalog", "応答が有効なカタログではありません");
        EXACT$lambda$3$put(mapCreateMapBuilder, "请求失败", "the request failed", "リクエストに失敗しました");
        EXACT$lambda$3$put(mapCreateMapBuilder, "地址无效", "the address is not valid", "アドレスが不正です");
        EXACT$lambda$3$put(mapCreateMapBuilder, "连接设置已保存，下次检查和下载时使用", "Connection settings saved; they apply to the next check and download", "接続設定を保存しました。次回の確認とダウンロードから適用されます");
        EXACT = MapsKt.build(mapCreateMapBuilder);
        Map mapCreateMapBuilder2 = MapsKt.createMapBuilder();
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "推荐已过期", "the recommendation expired", "推奨手が期限切れになりました");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "回合校验未通过", "the turn check failed", "巡目の照合に失敗しました");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "手牌校验未通过", "the hand check failed", "手牌の照合に失敗しました");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "目标牌当前不可操作", "that tile cannot be played right now", "その牌は現在選択できません");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "鸣牌或立直组合已变化", "the call or riichi line changed", "副露・立直の組み合わせが変わりました");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "目标牌或座位已变化", "the target tile or seat changed", "対象の牌または席が変わりました");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "可以和牌，请手动确认", "a win is available, confirm manually", "和了できます。手動で確定してください");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "正在选择特殊操作", "a special action is being selected", "特殊操作を選択中です");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "服务器未确认操作", "the server did not confirm the move", "サーバーが操作を確認しませんでした");
        REJECTIONS$lambda$5$put$4(mapCreateMapBuilder2, "游戏操作状态异常", "unexpected game action state", "ゲームの操作状態が不正です");
        REJECTIONS = MapsKt.build(mapCreateMapBuilder2);
        $stable = 8;
    }

    private static final void EXACT$lambda$3$put(Map<String, Copy> map, String str, String str2, String str3) {
        map.put(str, new Copy(str, str2, str3));
    }

    private static final void REJECTIONS$lambda$5$put$4(Map<String, Copy> map, String str, String str2, String str3) {
        map.put(str, new Copy(str, str2, str3));
    }
}
