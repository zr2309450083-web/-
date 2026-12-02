package com.yefeng.majmax.hookprobe.helper;

import com.yefeng.majmax.hookprobe.manager.AiEndpointProviderKt;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguage;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguageChoice;
import com.yefeng.majmax.hookprobe.manager.TraditionalChinese;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: GameMenuText.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001 B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u000b\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000eJ\u0018\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u001a\u0010\u0011\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u000b\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u001d\u0010\u0015\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000eH\u0000¢\u0006\u0002\b\u0016J\u0016\u0010\u0017\u001a\u00020\u00062\u0006\u0010\u0018\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u000eJ\u0018\u0010\u001b\u001a\u00020\u000e2\b\u0010\u001c\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u001d\u001a\u00020\u000eJ\u0018\u0010\u001b\u001a\u00020\u000e2\b\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\u001d\u001a\u00020\u000eR\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\n0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;", "", "<init>", "()V", "EXACT", "", "", "Lcom/yefeng/majmax/hookprobe/helper/GameMenuText$Copy;", "PREFIX", "", "Lkotlin/Pair;", "text", "zh", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "pick", "copy", "pattern", "SCORE", "Lkotlin/text/Regex;", "YAKUMAN", "scoreText", "scoreText$MajsoulHookProbe_arm64Release", "tileName", "tile", "roundLabel", "round", "languageOf", "tag", "current", "snapshot", "Lorg/json/JSONObject;", "Copy", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GameMenuText {
    public static final int $stable;
    private static final Map<String, Copy> EXACT;
    public static final GameMenuText INSTANCE = new GameMenuText();
    private static final List<Pair<String, Copy>> PREFIX;
    private static final Regex SCORE;
    private static final Regex YAKUMAN;

    /* JADX INFO: compiled from: GameMenuText.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerLanguage.values().length];
            try {
                iArr[ManagerLanguage.SIMPLIFIED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerLanguage.TRADITIONAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerLanguage.ENGLISH.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ManagerLanguage.JAPANESE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private GameMenuText() {
    }

    /* JADX INFO: compiled from: GameMenuText.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\b\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/helper/GameMenuText$Copy;", "", "zh", "", "en", "ja", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getZh", "()Ljava/lang/String;", "getEn", "getJa", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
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
        EXACT$lambda$0$put(mapCreateMapBuilder, "雀魂助手", "Mahjong Assistant", "雀魂アシスト");
        EXACT$lambda$0$put(mapCreateMapBuilder, "控制", "Control", "操作");
        EXACT$lambda$0$put(mapCreateMapBuilder, "调节", "Adjust", "調整");
        EXACT$lambda$0$put(mapCreateMapBuilder, "25%–100% · 自动保存，文字与把手保持清晰", "25%–100% · Saved automatically; text and the handle stay clear.", "25%–100%・自動保存。文字とハンドルは鮮明なままです。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "请在“控制”页开启无人值守，自动启动助手服务", "Enable unattended mode in Control to start the assistant service.", "「操作」でおまかせをオンにすると、アシストサービスが起動します。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "可在“控制”页关闭无人值守，助手服务继续运行", "Disable unattended mode in Control; the assistant service keeps running.", "「操作」でおまかせをオフにできます。アシストサービスは継続します。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "可在“控制”页开启无人值守", "Enable unattended mode in Control.", "「操作」でおまかせをオンにできます。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "说明", " help", "の説明");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开关", " switch", "の切り替え");
        EXACT$lambda$0$put(mapCreateMapBuilder, "降低出牌随机性", "Decrease discard randomness", "打牌のランダム性を下げる");
        EXACT$lambda$0$put(mapCreateMapBuilder, "增加出牌随机性", "Increase discard randomness", "打牌のランダム性を上げる");
        EXACT$lambda$0$put(mapCreateMapBuilder, "状态", "Status", "状態");
        EXACT$lambda$0$put(mapCreateMapBuilder, "收起面板", "Collapse panel", "パネルを閉じる");
        EXACT$lambda$0$put(mapCreateMapBuilder, "从左侧展开雀魂助手", "Open Mahjong Assistant from the left edge", "左端から雀魂アシストを開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "收起", "Hide", "閉じる");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手", "Assistant", "アシスト");
        EXACT$lambda$0$put(mapCreateMapBuilder, "设置", "Settings", "設定");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时退出说明", "About timed exit", "タイマー終了の説明");
        EXACT$lambda$0$put(mapCreateMapBuilder, "关闭后可修改时长", "Turn off to edit duration", "オフにして時間を変更");
        EXACT$lambda$0$put(mapCreateMapBuilder, "到时退出，牌局中等本场结束", "Exits when due; waits for the match to end", "時間が来たら終了。対局中は終局を待ちます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "到点后等待整场结算，非对局时立即退出", "Waits for the whole match to settle; exits immediately outside a match", "時間が来たら対局全体の精算を待ち、対局中でなければすぐに終了します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "释放助手后，按系统设置自然息屏", "Releases the assistant; screen sleep follows system settings", "アシストを終了し、システム設定に従って自動消灯します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "到时后，等待整场牌局结算；不在牌局时立即退出雀魂并释放助手。息屏和锁屏沿用系统设置，无需额外权限。关闭定时后可修改时长。", "When due, waits for the whole match to settle, or exits immediately outside a match, then releases the assistant. Sleep and lock follow system settings; no extra permissions are needed. Turn the timer off to edit its duration.", "時間が来たら対局全体の精算を待ち、対局中でなければすぐに雀魂とアシストを終了します。消灯・ロックはシステム設定に従い、追加権限は不要です。時間の変更はタイマーをオフにして行います。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时退出", "Timed exit", "タイマー終了");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时退出开关", "Timed exit switch", "タイマー終了のスイッチ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "距离退出", "Exit in", "終了まで");
        EXACT$lambda$0$put(mapCreateMapBuilder, "小时", "Hours", "時間");
        EXACT$lambda$0$put(mapCreateMapBuilder, "分钟", "Minutes", "分");
        EXACT$lambda$0$put(mapCreateMapBuilder, "减少小时", "Decrease hours", "時間を減らす");
        EXACT$lambda$0$put(mapCreateMapBuilder, "增加小时", "Increase hours", "時間を増やす");
        EXACT$lambda$0$put(mapCreateMapBuilder, "减少分钟", "Decrease minutes", "分を減らす");
        EXACT$lambda$0$put(mapCreateMapBuilder, "增加分钟", "Increase minutes", "分を増やす");
        EXACT$lambda$0$put(mapCreateMapBuilder, "先关闭定时退出，再修改时长", "Turn the timer off to edit its duration", "時間を変更するにはタイマーをオフにしてください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "到点后，整场牌局结束或不在牌局时立即退出雀魂并释放助手，随后按系统设置自动息屏/锁屏", "When time is up, exit Mahjong Soul and release the assistant after the whole match ends, or immediately if not in a match. The system then sleeps/locks as configured.", "時間終了後、対局全体の終了を待って雀魂とアシストを終了します。対局中でなければすぐに終了し、その後はシステム設定に従って消灯・ロックします");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无需额外权限", "No extra permissions", "追加権限不要");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无需额外权限 · 退出后等待系统自动息屏", "No extra permissions · after exit, wait for system sleep", "追加権限不要 · 終了後はシステムの自動消灯を待ちます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "按系统超时息屏/锁屏，充电常亮设置不变", "Sleep/lock follows system timeout; stay awake while charging is unchanged", "消灯・ロックはシステムのタイムアウトに従い、充電中の常時点灯設定は変更しません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "时间已到 · 等待本场结算", "Time is up · waiting for match settlement", "時間終了 · 対局の精算待ち");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在退出雀魂并释放助手…", "Exiting Mahjong Soul and releasing the assistant…", "雀魂とアシストを終了中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已退出雀魂，等待系统自动息屏", "Mahjong Soul exited; waiting for system sleep", "雀魂を終了しました。システムの自動消灯待ちです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时退出执行失败", "Timed exit failed", "タイマー終了に失敗しました");
        EXACT$lambda$0$put(mapCreateMapBuilder, "时长必须大于 0 分钟", "Set a duration greater than 0 minutes", "0 分より長い時間を設定してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在保存定时设置…", "Saving timer settings…", "タイマー設定を保存中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在读取定时设置…", "Reading timer settings…", "タイマー設定を読込中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 定时设置可能未保存", "Manager not responding · timer settings may not be saved", "管理アプリ応答なし · タイマー設定が保存されていない可能性があります");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时设置保存失败", "Could not save timer settings", "タイマー設定を保存できません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时设置未生效，请检查助手状态", "Timer not applied; check assistant status", "タイマーを適用できません。アシストの状態を確認してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "时间范围：0–99 小时、0–59 分钟", "Range: 0–99 hours, 0–59 minutes", "範囲：0～99 時間、0～59 分");
        EXACT$lambda$0$put(mapCreateMapBuilder, "退出操作已开始", "Exit has already started", "終了処理は開始済みです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "请先关闭定时，再修改时间", "Turn the timer off before changing the duration", "時間を変更する前にタイマーをオフにしてください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "请设置大于 0 分钟的时间", "Set a duration greater than 0 minutes", "0 分より長い時間を設定してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "请先开启实时助手，模型自检中不可启用", "Start the live assistant first; unavailable during self-test", "先にリアルタイムアシストを起動してください。自己診断中は利用できません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时时间保存失败", "Could not save the timer duration", "タイマーの時間を保存できません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在释放助手并退出雀魂，随后等待系统自动息屏", "Releasing the assistant and exiting Mahjong Soul, then waiting for system sleep", "アシストと雀魂を終了し、その後はシステムの自動消灯を待ちます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已通知雀魂自行退出，等待系统自动息屏", "Mahjong Soul asked to exit; waiting for system sleep", "雀魂に終了を通知しました。システムの自動消灯待ちです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手已释放，雀魂未确认退出，请手动退出游戏", "Assistant released; game exit not confirmed. Please exit the game manually", "アシストは終了しましたが、雀魂の終了を確認できません。手動でゲームを終了してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "定时时间已到，正在退出雀魂，随后等待系统自动息屏", "Time is up; exiting Mahjong Soul, then waiting for system sleep", "時間になりました。雀魂を終了し、その後はシステムの自動消灯を待ちます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推理线程未能释放，已停止助手；请手动退出雀魂", "Inference could not stop cleanly; assistant stopped. Please exit Mahjong Soul manually", "推論処理を解放できないためアシストを停止しました。手動で雀魂を終了してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "退出请求已失效，请手动退出雀魂", "Exit request expired; please exit Mahjong Soul manually", "終了リクエストが失効しました。手動で雀魂を終了してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "退出执行中断，请手动退出雀魂", "Exit interrupted; please exit Mahjong Soul manually", "終了処理が中断しました。手動で雀魂を終了してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手运行中", "Assistant running", "アシスト実行中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手未开启", "Assistant off", "アシスト未起動");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守中", "Unattended", "放置モード中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "服务未连接", "No service", "サービス未接続");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未开启", "Off", "オフ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "读取显示模式", "Reading mode", "表示モードを読み込み中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "服务状态", "Service", "サービス");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守开", "Unattended on", "放置モード オン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守", "Unattended", "放置モード");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自动控制", "Automation", "自動操作");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手服务自动分析并出牌", "The assistant analyses and plays for you", "アシストが自動で分析して打牌します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自动续打", "Auto next game", "自動連戦");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自动下一局", "Auto next game", "自動で次局へ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "整场牌局结束后自动继续", "Continues after the whole match ends", "対局が終わると自動で続けます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推荐与番点", "Discards & points", "打牌と点数");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点击穿透固定面板上的推荐与番点", "Recommendations and hand values on the fixed panel", "固定パネルの打牌推奨と点数表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "固定面板", "Fixed panel", "固定パネル");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已开启", "On", "オン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已关闭", "Off", "オフ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开", "On", "オン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "关", "Off", "オフ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "待开启", "Pending", "オン待ち");
        EXACT$lambda$0$put(mapCreateMapBuilder, "启动中…", "Starting…", "起動中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "启动中", "Starting", "起動中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "运行中", "Running", "実行中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自检中 · 暂不可开", "Self-test · unavailable", "自己診断中 · オン不可");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自检中", "Self-test", "自己診断中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未启动", "Not started", "未起動");
        EXACT$lambda$0$put(mapCreateMapBuilder, "待机", "Standby", "待機");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点按关闭 · 助手服务继续运行", "Tap to turn off · the service keeps running", "タップでオフ · サービスは継続");
        EXACT$lambda$0$put(mapCreateMapBuilder, "模型自检中，结束后可开启", "Model self-test running; you can turn it on afterwards", "モデル自己診断中です。終了後オンにできます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点按开启，自动拉起管理应用服务", "Tap to start the manager's service", "タップで管理アプリのサービスを起動します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点按开启 AI 自动出牌", "Tap to let the AI play for you", "タップで AI の自動打牌を開始");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自检中不生效", "Inactive during self-test", "自己診断中は無効");
        EXACT$lambda$0$put(mapCreateMapBuilder, "待条件满足", "Waiting for conditions", "条件待ち");
        EXACT$lambda$0$put(mapCreateMapBuilder, "仅按下一局原按钮", "Presses the game's own next-game button only", "ゲームの「次局」ボタンのみを押します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "牌局结束后自动继续，与上项独立", "Continues after the game; independent of the item above", "対局後に自動で続行。上の項目とは独立です");
        EXACT$lambda$0$put(mapCreateMapBuilder, "牌局结束后自动继续", "Continues when the game ends", "対局が終わると自動で続行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "只调用游戏的“下一局”原按钮，不伪造请求；未开启时不排队", "Only presses the game's own “next game” button; nothing is forged and nothing queues while it is off", "ゲーム本来の「次局」ボタンのみを押します。リクエストの偽造や、オフ時の待機はしません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点按开启", "Tap to turn on", "タップでオン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "穿透固定面板上的推荐与番点", "Discards & points on the pass-through panel", "クリック透過パネルの打牌推奨と点数");
        EXACT$lambda$0$put(mapCreateMapBuilder, "固定面板显示建议牌与番点", "The fixed panel shows discards and hand values", "固定パネルに打牌推奨と点数を表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已隐藏建议牌与番点", "Discards and hand values are hidden", "打牌推奨と点数を非表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "固定面板显示建议牌与番点 · 不影响其他功能", "The fixed panel shows discards and hand values · other features unaffected", "固定パネルに打牌推奨と点数を表示 · 他の機能に影響なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已隐藏建议牌与番点 · 其他功能不受影响", "Discards and hand values are hidden · other features unaffected", "打牌推奨と点数を非表示 · 他の機能に影響なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "固定面板显示建议牌与番点；可随时在此关闭", "The fixed panel shows discards and hand values; turn it off here anytime", "固定パネルに打牌推奨と点数を表示。いつでもここでオフにできます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已隐藏建议牌与番点，其他功能不受影响", "Discards and hand values are hidden; other features are unaffected", "打牌推奨と点数を非表示にしました。他の機能に影響はありません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "出牌随机性", "Discard randomness", "打牌ランダム性");
        EXACT$lambda$0$put(mapCreateMapBuilder, "训练对手出牌随机性等级", "Training opponent discard-randomness level", "対戦相手の打牌ランダム性レベル");
        EXACT$lambda$0$put(mapCreateMapBuilder, "随机延迟", "Random delay", "ランダム遅延");
        EXACT$lambda$0$put(mapCreateMapBuilder, "最小", "Min", "最小");
        EXACT$lambda$0$put(mapCreateMapBuilder, "最大", "Max", "最大");
        EXACT$lambda$0$put(mapCreateMapBuilder, "随机延迟最小值", "Random delay minimum", "ランダム遅延の最小値");
        EXACT$lambda$0$put(mapCreateMapBuilder, "随机延迟最大值", "Random delay maximum", "ランダム遅延の最大値");
        EXACT$lambda$0$put(mapCreateMapBuilder, "0–5 秒 · 0.1 秒步进 · 两端相同为固定延迟", "0–5 s · 0.1 s steps · equal values mean a fixed delay", "0～5秒・0.1秒刻み・同じ値なら固定遅延");
        EXACT$lambda$0$put(mapCreateMapBuilder, "只控制点击穿透固定面板的内容；猫头提示与其他开关各自独立", "Only controls the click-through fixed panel; tile hints and the other switches are independent", "クリック透過の固定パネルの内容のみを制御。牌上ヒントと他のスイッチは独立です");
        EXACT$lambda$0$put(mapCreateMapBuilder, "读取显示模式", "Reading mode", "表示モードを読み込み中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守开", "Unattended on", "放置モード オン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "待机", "Standby", "待機");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未连接", "Not connected", "未接続");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用 · 未安装", "Manager app · not installed", "管理アプリ · 未インストール");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用 · 无响应", "Manager app · no response", "管理アプリ · 応答なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "前台服务 · 自检中", "Foreground service · self-test", "常駐サービス · 自己診断中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "前台服务 · 未运行", "Foreground service · not running", "常駐サービス · 停止中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "前台服务 · 运行中", "Foreground service · running", "常駐サービス · 実行中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在启动助手服务…", "Starting the assistant service…", "アシストサービスを起動中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "模型自检中 · 暂不可开启", "Model self-test · cannot start yet", "モデル自己診断中 · まだ開始できません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手未启动", "Assistant is not started", "アシストは未起動です");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守已开启", "Unattended mode is on", "放置モードはオンです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手已就绪 · 无人值守关闭", "Assistant ready · unattended off", "アシスト準備完了 · 放置モード オフ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "关闭无人值守", "Turn unattended off", "放置モードをオフ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开启无人值守", "Turn unattended on", "放置モードをオン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点击开启即自动启动管理应用的前台分析服务", "Turning it on starts the manager's foreground analysis service", "オンにすると管理アプリの解析サービスが起動します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点击关闭只关闭无人值守，助手服务继续运行", "Turning it off only stops unattended mode; the service keeps running", "オフにすると放置モードだけが停止し、サービスは継続します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开启后按 AI 首选操作，可随时在此关闭", "Once on, the AI plays its top pick; turn it off here anytime", "オンにすると AI の第一候補で打牌。いつでもここでオフにできます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "打开管理应用", "Open the manager app", "管理アプリを開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未安装管理应用 · 点击打开", "Manager app not installed · tap to open", "管理アプリ未インストール · タップで開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 点击打开", "Manager app not responding · tap to open", "管理アプリ応答なし · タップで開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点击打开管理应用", "Tap to open the manager app", "タップで管理アプリを開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "系统悬浮窗模式", "Floating window mode", "フローティングウィンドウモード");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在启动分析与无人值守…", "Starting analysis and unattended mode…", "解析と放置モードを起動中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未找到管理应用 · 请先安装", "Manager app not found · install it first", "管理アプリが見つかりません · 先にインストールしてください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 点击重试", "Manager app not responding · tap to retry", "管理アプリ応答なし · タップで再試行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已请求启动 · 等待服务就绪", "Start requested · waiting for the service", "起動を要求しました · サービスの準備を待っています");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在通过管理应用完成启动…", "Finishing the start through the manager app…", "管理アプリ経由で起動を完了中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无法打开管理应用 · 请手动开启助手", "Cannot open the manager app · start the assistant manually", "管理アプリを開けません · 手動でアシストを起動してください");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无法启动前台服务 · 点击重试", "Cannot start the foreground service · tap to retry", "常駐サービスを起動できません · タップで再試行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "启动中断 · 点击重试", "Start interrupted · tap to retry", "起動が中断しました · タップで再試行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "启动超时 · 点击重试", "Start timed out · tap to retry", "起動がタイムアウトしました · タップで再試行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在开启整场后续局…", "Enabling auto next game…", "自動次局をオンにしています…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在关闭整场后续局…", "Disabling auto next game…", "自動次局をオフにしています…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 设置可能未保存", "Manager app not responding · the setting may not be saved", "管理アプリ応答なし · 設定が保存されていない可能性があります");
        EXACT$lambda$0$put(mapCreateMapBuilder, "整场后续局已开启", "Auto next game is on", "自動次局をオンにしました");
        EXACT$lambda$0$put(mapCreateMapBuilder, "整场后续局已关闭 · 无人值守未变", "Auto next game is off · unattended unchanged", "自動次局をオフにしました · 放置モードは変更なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在显示推荐与番点面板…", "Showing the discards & points panel…", "打牌と点数のパネルを表示中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在隐藏推荐与番点面板…", "Hiding the discards & points panel…", "打牌と点数のパネルを非表示中…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 面板设置可能未保存", "Manager app not responding · the panel setting may not be saved", "管理アプリ応答なし · パネル設定が保存されていない可能性があります");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推荐与番点面板已开启", "Discards & points panel is on", "打牌と点数のパネルをオンにしました");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推荐与番点面板已关闭 · 其他功能未变", "Discards & points panel is off · other features unchanged", "打牌と点数のパネルをオフにしました · 他の機能は変更なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正在关闭无人值守…", "Turning unattended mode off…", "放置モードをオフにしています…");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 模式可能仍在开启", "Manager app not responding · the mode may still be on", "管理アプリ応答なし · モードがオンのままの可能性があります");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未能关闭无人值守 · 点击重试", "Could not turn unattended off · tap to retry", "放置モードをオフにできません · タップで再試行");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已关闭无人值守 · 助手服务保持运行", "Unattended off · the assistant service keeps running", "放置モードをオフにしました · サービスは継続します");
        EXACT$lambda$0$put(mapCreateMapBuilder, "未安装管理应用", "Manager app is not installed", "管理アプリがインストールされていません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "对手名称", "Opponent names", "相手の名前");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正常", "Normal", "通常");
        EXACT$lambda$0$put(mapCreateMapBuilder, "正常显示", "Server names", "通常表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "预设昵称", "Preset names", "プリセット名");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自定义", "Custom", "カスタム");
        EXACT$lambda$0$put(mapCreateMapBuilder, "左家", "Left", "上家");
        EXACT$lambda$0$put(mapCreateMapBuilder, "对家", "Top", "対面");
        EXACT$lambda$0$put(mapCreateMapBuilder, "右家", "Right", "下家");
        EXACT$lambda$0$put(mapCreateMapBuilder, "保存名称", "Save names", "名前を保存");
        EXACT$lambda$0$put(mapCreateMapBuilder, "留空保留原名", "Empty keeps the name", "空欄なら元の名前");
        EXACT$lambda$0$put(mapCreateMapBuilder, "三位对手显示预设昵称 · 当前牌桌立即生效", "Opponents show preset names · applies to the current table", "相手はプリセット名で表示 · 現在の対局に反映");
        EXACT$lambda$0$put(mapCreateMapBuilder, "留空的一席保留原名 · 当前牌桌立即生效", "An empty seat keeps the server name · applies to the current table", "空欄の席は元の名前のまま · 現在の対局に反映");
        EXACT$lambda$0$put(mapCreateMapBuilder, "保留对手原名 · 当前牌桌立即生效", "Opponent names are kept · applies to the current table", "相手の元の名前のまま · 現在の対局に反映");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自定义名称已保存 · 当前牌桌立即生效", "Custom names saved · applies to the current table", "カスタム名を保存しました · 現在の対局に反映");
        EXACT$lambda$0$put(mapCreateMapBuilder, "名称模式未保存", "The naming mode was not saved", "名前モードを保存できません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 名称模式未保存", "Manager app not responding · the naming mode was not saved", "管理アプリ応答なし · 名前モードが保存されていません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "管理应用无响应 · 自定义名称未保存", "Manager app not responding · the custom names were not saved", "管理アプリ応答なし · カスタム名が保存されていません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "展开雀魂助手", "Expand Mahjong Assistant", "雀魂アシストを展開");
        EXACT$lambda$0$put(mapCreateMapBuilder, "打开雀魂助手菜单", "Open the Mahjong Assistant menu", "雀魂アシストのメニューを開く");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开关", " switch", "スイッチ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "拖动悬浮窗", "Drag the floating window", "ウィンドウをドラッグ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "收起成浮标", "Collapse to a bubble", "バブルに折りたたむ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手分区", "Assistant tab", "アシストタブ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "设置分区", "Settings tab", "設定タブ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手分区，已选中", "Assistant tab, selected", "アシストタブ、選択中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "设置分区，已选中", "Settings tab, selected", "設定タブ、選択中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "，切换后查看推荐与对局状态", ", shows recommendations and game state", "、切り替えると打牌推奨と対局状態を表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "，切换后调整宽度、透明度和开关", ", adjust width, opacity and switches", "、切り替えると幅・透明度・スイッチを調整");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点击展开助手面板，选择无人值守和自动下一局开关，可拖动", "Tap to open the assistant panel and set unattended and auto next game; draggable", "タップでアシストパネルを開き、放置モードと自動次局を設定。ドラッグ可");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守模式开关", "Unattended mode switch", "放置モードのスイッチ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推荐与番点面板开关", "Discards & points panel switch", "打牌と点数のパネルのスイッチ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "整场结束后自动匹配（实验性）", "Auto next game after the match (experimental)", "対局後に自動で次局（試験的）");
        EXACT$lambda$0$put(mapCreateMapBuilder, "关闭 AI 助手", "Stop the AI assistant", "AI アシストを停止");
        EXACT$lambda$0$put(mapCreateMapBuilder, "本地自检 · 样例", "Local self-test · sample", "ローカル自己診断 · サンプル");
        EXACT$lambda$0$put(mapCreateMapBuilder, "雀魂 · 本地 AI", "Mahjong · local AI", "雀魂 · ローカル AI");
        EXACT$lambda$0$put(mapCreateMapBuilder, "雀魂 · 本地助手", "Mahjong · local assistant", "雀魂 · ローカルアシスト");
        EXACT$lambda$0$put(mapCreateMapBuilder, "自检中，不会操作游戏", "Self-test: the game is not touched", "自己診断中。ゲームは操作しません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无人值守运行中", "Unattended mode running", "放置モード実行中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "样例数据，仅供自检", "Sample data, for self-test only", "サンプルデータ（自己診断用）");
        EXACT$lambda$0$put(mapCreateMapBuilder, "对局已同步，等待操作", "Game synced, waiting for a move", "対局同期済み。操作を待っています");
        EXACT$lambda$0$put(mapCreateMapBuilder, "等待牌局连接", "Waiting for a game", "対局待ちです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "等待牌局", "Waiting for a game", "対局待ちです");
        EXACT$lambda$0$put(mapCreateMapBuilder, "点开关即可随时暂停；手动出牌会关闭此模式", "Flip the switch to pause anytime; playing manually turns this mode off", "スイッチでいつでも一時停止。手動で打牌するとこのモードはオフになります");
        EXACT$lambda$0$put(mapCreateMapBuilder, "开启后按 AI 首选自动出牌，可随时停止", "Once on, the AI plays its top pick; you can stop anytime", "オンにすると AI の第一候補で自動打牌。いつでも停止できます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "整场结束后调用游戏的结算与“下一局”，不新建或伪造请求", "After the match the game's own settlement and “next game” are used; no requests are forged", "対局後にゲーム本来の精算と「次局」を呼び出します。リクエストの偽造はしません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "模型自检中不会自动匹配", "No auto next game during the self-test", "自己診断中は自動次局を行いません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "仅调用游戏的“下一局”原按钮；可随时在此关闭", "Only presses the game's own “next game” button; turn it off here anytime", "ゲーム本来の「次局」ボタンのみを押します。いつでもここでオフにできます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "默认关闭。与无人值守独立，开启后自动续局", "Off by default. Independent of unattended mode; continues automatically when on", "既定はオフ。放置モードとは独立で、オンにすると自動で次局へ進みます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "先开启助手，再启动雀魂进入对局。中途开启或重连后，需等待完整牌局同步。", "Start the assistant first, then open Mahjong Soul. After a mid-game start or a reconnect, a full game sync is needed.", "先にアシストを起動し、雀魂を開いて対局に入ってください。途中から起動した場合や再接続後は、対局の完全な再同期が必要です。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "实验性 Mortal v4 · 特征含近似计算", "Experimental Mortal v4 · approximate features", "試験的な Mortal v4 · 特徴量に近似計算を含みます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "等待操作机会", "Waiting for a turn", "打牌の機会を待っています");
        EXACT$lambda$0$put(mapCreateMapBuilder, "🎯 推荐切牌", "🎯 Recommended discard", "🎯 おすすめの打牌");
        EXACT$lambda$0$put(mapCreateMapBuilder, "🛡️ 防守参考  ", "🛡️ Defence reference  ", "🛡️ 守備の参考  ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "⚠️ 已立直：", "⚠️ Riichi: ", "⚠️ リーチ：");
        EXACT$lambda$0$put(mapCreateMapBuilder, "和牌率为听牌后的估计；风险指数越低越好，含打点权重，并非实际放铳概率。", "Win rates are estimates once tenpai; the risk index is better when lower. It includes hand-value weighting and is not a real deal-in probability.", "和了率はテンパイ後の推定値です。リスク指数は低いほど良く、打点補正を含むため実際の放銃率ではありません。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "（含模型加载）", " (incl. model load)", "（モデル読み込みを含む）");
        EXACT$lambda$0$put(mapCreateMapBuilder, "手机本地计算 · ", "On-device · ", "スマホ内で計算 · ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "首选", "Top", "第一候補");
        EXACT$lambda$0$put(mapCreateMapBuilder, "跳过", "Pass", "パス");
        EXACT$lambda$0$put(mapCreateMapBuilder, "和牌", "Win", "アガリ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "立直", "Riichi", "リーチ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "拔北", "Kita", "北抜き");
        EXACT$lambda$0$put(mapCreateMapBuilder, "九种九牌流局", "Nine terminals draw", "九種九牌による流局");
        EXACT$lambda$0$put(mapCreateMapBuilder, "窗口外观", "Appearance", "ウィンドウ表示");
        EXACT$lambda$0$put(mapCreateMapBuilder, "背景不透明度", "Background opacity", "背景の不透明度");
        EXACT$lambda$0$put(mapCreateMapBuilder, "隐藏侧边把手", "Hide edge handle", "サイドハンドルを隠す");
        EXACT$lambda$0$put(mapCreateMapBuilder, "隐藏后仍可点击或滑动边缘打开抽屉", "Hidden it stays tappable: tap or swipe the edge to open the drawer", "隠しても操作できます。端をタップまたはスワイプすると引き出しが開きます");
        EXACT$lambda$0$put(mapCreateMapBuilder, "窗口宽度", "Window width", "ウィンドウ幅");
        EXACT$lambda$0$put(mapCreateMapBuilder, "助手操作", "Assistant actions", "アシスト操作");
        EXACT$lambda$0$put(mapCreateMapBuilder, "停止助手会关闭无人值守模式并隐藏悬浮窗；拖动标题栏移动，点“收起”变成浮标。", "Stopping the assistant turns unattended mode off and hides this window. Drag the title bar to move it; tap “Hide” to collapse it to a bubble.", "アシストを停止すると放置モードがオフになり、このウィンドウも閉じます。タイトルバーのドラッグで移動、「閉じる」でバブルに折りたたみます。");
        EXACT$lambda$0$put(mapCreateMapBuilder, "停止助手", "Stop assistant", "アシスト停止");
        EXACT$lambda$0$put(mapCreateMapBuilder, "推荐切牌 · 决策概率", "Discard · decision probability", "打牌推奨 · 判断確率");
        EXACT$lambda$0$put(mapCreateMapBuilder, "等待出牌机会", "Waiting for a turn", "打牌の機会を待っています");
        EXACT$lambda$0$put(mapCreateMapBuilder, "和牌番点", "Hand value", "和了の点数");
        EXACT$lambda$0$put(mapCreateMapBuilder, "当前听牌番点", "Hand value at tenpai", "テンパイ時の点数");
        EXACT$lambda$0$put(mapCreateMapBuilder, "（振听不可荣和）", " (furiten: no ron)", "（フリテン：ロン不可）");
        EXACT$lambda$0$put(mapCreateMapBuilder, "无役", "No yaku", "役なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "役满", "Yakuman", "役満");
        EXACT$lambda$0$put(mapCreateMapBuilder, "基础估算；不含里宝/一发/本场/供托/和牌赤5", "Baseline estimate; excludes ura-dora, ippatsu, honba, riichi sticks and aka-5 on the win", "概算です。裏ドラ・一発・本場・供託・和了時の赤5は含みません");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已听牌 · 暂无可用番点", "Tenpai · no hand value available", "テンパイ · 利用できる点数なし");
        EXACT$lambda$0$put(mapCreateMapBuilder, "等待手牌分析", "Waiting for the hand analysis", "手牌の分析を待っています");
        EXACT$lambda$0$put(mapCreateMapBuilder, "防守参考", "Defence reference", "守備の参考");
        EXACT$lambda$0$put(mapCreateMapBuilder, "已立直：", "Riichi: ", "リーチ：");
        EXACT$lambda$0$put(mapCreateMapBuilder, "听牌", "tenpai", "テンパイ");
        EXACT$lambda$0$put(mapCreateMapBuilder, "和牌形", "winning shape", "和了形");
        EXACT$lambda$0$put(mapCreateMapBuilder, "振听", "furiten", "フリテン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "向听", "shanten", "シャンテン");
        EXACT$lambda$0$put(mapCreateMapBuilder, "下家", "next player", "下家");
        EXACT$lambda$0$put(mapCreateMapBuilder, "对家", "opposite player", "対面");
        EXACT$lambda$0$put(mapCreateMapBuilder, "上家", "previous player", "上家");
        EXACT$lambda$0$put(mapCreateMapBuilder, "东", "East", "東");
        EXACT$lambda$0$put(mapCreateMapBuilder, "南", "South", "南");
        EXACT$lambda$0$put(mapCreateMapBuilder, "西", "West", "西");
        EXACT$lambda$0$put(mapCreateMapBuilder, "北", "North", "北");
        EXACT$lambda$0$put(mapCreateMapBuilder, "白", "White", "白");
        EXACT$lambda$0$put(mapCreateMapBuilder, "发", "Green", "發");
        EXACT$lambda$0$put(mapCreateMapBuilder, "中", "Red", "中");
        EXACT$lambda$0$put(mapCreateMapBuilder, "赤5", "Red 5", "赤5");
        EXACT$lambda$0$put(mapCreateMapBuilder, "万", "m", "萬");
        EXACT$lambda$0$put(mapCreateMapBuilder, "筒", "p", "筒");
        EXACT$lambda$0$put(mapCreateMapBuilder, "索", "s", "索");
        EXACT = MapsKt.build(mapCreateMapBuilder);
        PREFIX = CollectionsKt.listOf(new Pair[]{TuplesKt.to("自动下一局 · ", new Copy("自动下一局 · ", "Auto next game · ", "自動で次局へ · ")), TuplesKt.to("助手 · ", new Copy("助手 · ", "Assistant · ", "アシスト · ")), TuplesKt.to("系统悬浮窗不可用 · ", new Copy("系统悬浮窗不可用 · ", "Floating window unavailable · ", "フローティングウィンドウ利用不可 · ")), TuplesKt.to("手机本地计算 · ", new Copy("手机本地计算 · ", "On-device · ", "スマホ内で計算 · ")), TuplesKt.to("风险 ", new Copy("风险 ", "Risk ", "リスク ")), TuplesKt.to("切", new Copy("切", "Discard ", "打 "))});
        SCORE = new Regex("^(-?\\d+)番(\\d+)符 (-?\\d+)点$");
        YAKUMAN = new Regex("^役满 (-?\\d+)点$");
        $stable = 8;
    }

    private static final void EXACT$lambda$0$put(Map<String, Copy> map, String str, String str2, String str3) {
        map.put(str, new Copy(str, str2, str3));
    }

    public final String text(String zh, ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(zh, "zh");
        Intrinsics.checkNotNullParameter(language, "language");
        if (language != ManagerLanguage.SIMPLIFIED) {
            String str = zh;
            if (str.length() != 0) {
                Copy copy = EXACT.get(zh);
                if (copy != null) {
                    return INSTANCE.pick(copy, language);
                }
                for (Pair<String, Copy> pair : PREFIX) {
                    String strComponent1 = pair.component1();
                    Copy copyComponent2 = pair.component2();
                    if (StringsKt.startsWith$default(zh, strComponent1, false, 2, (Object) null)) {
                        String strPick = pick(copyComponent2, language);
                        String strSubstring = zh.substring(strComponent1.length());
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                        return strPick + strSubstring;
                    }
                }
                String strPattern = pattern(StringsKt.trim(str).toString(), language);
                if (strPattern != null) {
                    return strPattern;
                }
            }
        }
        return zh;
    }

    private final String pick(Copy copy, ManagerLanguage language) {
        int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i == 1) {
            return copy.getZh();
        }
        if (i == 2) {
            return TraditionalChinese.INSTANCE.text(copy.getZh());
        }
        if (i == 3) {
            return copy.getEn();
        }
        if (i != 4) {
            throw new NoWhenBranchMatchedException();
        }
        return copy.getJa();
    }

    private final String pattern(String text, ManagerLanguage language) {
        String str = text;
        MatchResult matchResultMatchEntire = new Regex("^(\\d{1,2}) 小时 (\\d{1,2}) 分钟后执行$").matchEntire(str);
        if (matchResultMatchEntire != null) {
            String str2 = (String) matchResultMatchEntire.getGroupValues().get(1);
            String str3 = (String) matchResultMatchEntire.getGroupValues().get(2);
            int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i == 2) {
                return TraditionalChinese.INSTANCE.text(text);
            }
            if (i == 3) {
                return "Run after " + str2 + " h " + str3 + " min";
            }
            if (i != 4) {
                return null;
            }
            return str2 + " 時間 " + str3 + " 分後に実行";
        }
        MatchResult matchResultMatchEntire2 = new Regex("^(-?\\d+)向听 · 听牌后显示番点$").matchEntire(str);
        if (matchResultMatchEntire2 != null) {
            String str4 = (String) matchResultMatchEntire2.getGroupValues().get(1);
            int i2 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i2 == 2) {
                return str4 + " 向聽 · 聽牌後顯示番點";
            }
            if (i2 == 3) {
                return str4 + "-shanten · hand value shown at tenpai";
            }
            if (i2 != 4) {
                return null;
            }
            return str4 + " シャンテン · テンパイ後に点数を表示";
        }
        MatchResult matchResultMatchEntire3 = new Regex("^荣和 (.+) / 自摸 (.+)$").matchEntire(str);
        if (matchResultMatchEntire3 != null) {
            GameMenuText gameMenuText = INSTANCE;
            String strScoreText$MajsoulHookProbe_arm64Release = gameMenuText.scoreText$MajsoulHookProbe_arm64Release((String) matchResultMatchEntire3.getGroupValues().get(1), language);
            String strScoreText$MajsoulHookProbe_arm64Release2 = gameMenuText.scoreText$MajsoulHookProbe_arm64Release((String) matchResultMatchEntire3.getGroupValues().get(2), language);
            int i3 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i3 == 2) {
                return "榮和 " + strScoreText$MajsoulHookProbe_arm64Release + " · 自摸 " + strScoreText$MajsoulHookProbe_arm64Release2;
            }
            if (i3 == 3) {
                return "Ron " + strScoreText$MajsoulHookProbe_arm64Release + " · Tsumo " + strScoreText$MajsoulHookProbe_arm64Release2;
            }
            if (i3 != 4) {
                return null;
            }
            return "ロン " + strScoreText$MajsoulHookProbe_arm64Release + " · ツモ " + strScoreText$MajsoulHookProbe_arm64Release2;
        }
        MatchResult matchResultMatchEntire4 = new Regex("^立直 荣(.+) / 摸(.+)$").matchEntire(str);
        if (matchResultMatchEntire4 != null) {
            GameMenuText gameMenuText2 = INSTANCE;
            String strScoreText$MajsoulHookProbe_arm64Release3 = gameMenuText2.scoreText$MajsoulHookProbe_arm64Release((String) matchResultMatchEntire4.getGroupValues().get(1), language);
            String strScoreText$MajsoulHookProbe_arm64Release4 = gameMenuText2.scoreText$MajsoulHookProbe_arm64Release((String) matchResultMatchEntire4.getGroupValues().get(2), language);
            int i4 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i4 == 2) {
                return "立直 榮" + strScoreText$MajsoulHookProbe_arm64Release3 + " · 摸" + strScoreText$MajsoulHookProbe_arm64Release4;
            }
            if (i4 == 3) {
                return "Riichi · ron " + strScoreText$MajsoulHookProbe_arm64Release3 + " · tsumo " + strScoreText$MajsoulHookProbe_arm64Release4;
            }
            if (i4 != 4) {
                return null;
            }
            return "リーチ ロン" + strScoreText$MajsoulHookProbe_arm64Release3 + " · ツモ" + strScoreText$MajsoulHookProbe_arm64Release4;
        }
        if (SCORE.matches(str) || YAKUMAN.matches(str)) {
            return scoreText$MajsoulHookProbe_arm64Release(text, language);
        }
        MatchResult matchResultMatchEntire5 = new Regex("^拔北 ×(\\d+)：已计入三麻番数$").matchEntire(str);
        if (matchResultMatchEntire5 != null) {
            String str5 = (String) matchResultMatchEntire5.getGroupValues().get(1);
            int i5 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i5 == 2) {
                return "拔北 ×" + str5 + "：已計入三麻番數";
            }
            if (i5 == 3) {
                return "Kita x" + str5 + ": counted in the 3-player hand value";
            }
            if (i5 != 4) {
                return null;
            }
            return "北抜き ×" + str5 + "：三麻の点数に反映済み";
        }
        MatchResult matchResultMatchEntire6 = new Regex("^(估计和率|和率) ([0-9.]+)%$").matchEntire(str);
        if (matchResultMatchEntire6 != null) {
            String str6 = (String) matchResultMatchEntire6.getGroupValues().get(2);
            int i6 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i6 == 2) {
                return (StringsKt.startsWith$default(text, "估计", false, 2, (Object) null) ? "估計" : "") + "和率 " + str6 + "%";
            }
            if (i6 == 3) {
                return "Win rate " + str6 + "%";
            }
            if (i6 != 4) {
                return null;
            }
            return "和了率 " + str6 + "%";
        }
        MatchResult matchResultMatchEntire7 = new Regex("^进张 (\\d+) 枚$").matchEntire(str);
        if (matchResultMatchEntire7 != null) {
            String str7 = (String) matchResultMatchEntire7.getGroupValues().get(1);
            int i7 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i7 == 2) {
                return "進張 " + str7 + " 枚";
            }
            if (i7 == 3) {
                return str7 + " winning tiles";
            }
            if (i7 != 4) {
                return null;
            }
            return "有効牌 " + str7 + " 枚";
        }
        MatchResult matchResultMatchEntire8 = new Regex("^放铳风险指数 (.+)$").matchEntire(str);
        if (matchResultMatchEntire8 != null) {
            String str8 = (String) matchResultMatchEntire8.getGroupValues().get(1);
            int i8 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i8 == 2) {
                return "放銃風險指數 " + str8;
            }
            if (i8 == 3) {
                return "Deal-in risk index " + str8;
            }
            if (i8 != 4) {
                return null;
            }
            return "放銃リスク指数 " + str8;
        }
        MatchResult matchResultMatchEntire9 = new Regex("^(\\d+)人$").matchEntire(str);
        if (matchResultMatchEntire9 == null) {
            return null;
        }
        String str9 = (String) matchResultMatchEntire9.getGroupValues().get(1);
        int i9 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i9 == 2) {
            return str9 + "人";
        }
        if (i9 == 3) {
            return str9 + " players";
        }
        if (i9 != 4) {
            return null;
        }
        return str9 + "人";
    }

    public final String scoreText$MajsoulHookProbe_arm64Release(String zh, ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(zh, "zh");
        Intrinsics.checkNotNullParameter(language, "language");
        String str = zh;
        MatchResult matchResultMatchEntire = SCORE.matchEntire(str);
        if (matchResultMatchEntire != null) {
            String str2 = (String) matchResultMatchEntire.getGroupValues().get(1);
            String str3 = (String) matchResultMatchEntire.getGroupValues().get(2);
            String str4 = (String) matchResultMatchEntire.getGroupValues().get(3);
            int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i == 1) {
                return zh;
            }
            if (i == 2) {
                return TraditionalChinese.INSTANCE.text(zh);
            }
            if (i == 3) {
                return str2 + " han " + str3 + " fu, " + str4 + " pts";
            }
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            return str2 + "翻 " + str3 + "符 " + str4 + "点";
        }
        MatchResult matchResultMatchEntire2 = YAKUMAN.matchEntire(str);
        if (matchResultMatchEntire2 == null) {
            return zh;
        }
        String str5 = (String) matchResultMatchEntire2.getGroupValues().get(1);
        int i2 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i2 == 1) {
            return zh;
        }
        if (i2 == 2) {
            return TraditionalChinese.INSTANCE.text(zh);
        }
        if (i2 == 3) {
            return "yakuman, " + str5 + " pts";
        }
        if (i2 != 4) {
            throw new NoWhenBranchMatchedException();
        }
        return "役満 " + str5 + "点";
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0074  */
    /* JADX WARN: Code duplicated, block: B:36:0x0080  */
    /* JADX WARN: Code duplicated, block: B:40:0x008c  */
    /* JADX WARN: Code duplicated, block: B:44:0x0098  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:56:0x00bc  */
    public final String tileName(String tile, ManagerLanguage language) {
        String str;
        String str2;
        StringBuilder sbAppend;
        StringBuilder sbAppend2;
        StringBuilder sbAppend3;
        Intrinsics.checkNotNullParameter(tile, "tile");
        Intrinsics.checkNotNullParameter(language, "language");
        if (tile.length() == 0) {
            return tile;
        }
        String strRemoveSuffix = StringsKt.removeSuffix(tile, "r");
        switch (strRemoveSuffix) {
            case "C":
                str = "中";
                break;
            case "E":
                str = "东";
                break;
            case "F":
                str = "发";
                break;
            case "N":
                str = "北";
                break;
            case "P":
                str = "白";
                break;
            case "S":
                str = "南";
                break;
            case "W":
                str = "西";
                break;
            case "1z":
                str = "东";
                break;
            case "2z":
                str = "南";
                break;
            case "3z":
                str = "西";
                break;
            case "4z":
                str = "北";
                break;
            case "5z":
                str = "白";
                break;
            case "6z":
                str = "发";
                break;
            case "7z":
                str = "中";
                break;
            default:
                str = null;
                break;
        }
        if (str != null) {
            return text(str, language);
        }
        if (strRemoveSuffix.length() < 2) {
            return tile;
        }
        char cCharAt = strRemoveSuffix.charAt(0);
        char cCharAt2 = strRemoveSuffix.charAt(1);
        if (cCharAt2 == 'm') {
            str2 = "万";
        } else if (cCharAt2 == 'p') {
            str2 = "筒";
        } else {
            if (cCharAt2 != 's') {
                return tile;
            }
            str2 = "索";
        }
        boolean z = cCharAt == '0';
        String strValueOf = z ? null : String.valueOf(cCharAt);
        int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i == 1) {
            String strText = text(str2, language);
            if (z) {
                sbAppend = new StringBuilder("赤5");
            } else {
                sbAppend = new StringBuilder();
                sbAppend = sbAppend.append(strValueOf);
            }
            return sbAppend.append(strText).toString();
        }
        if (i == 2) {
            return (z ? new StringBuilder().append(TraditionalChinese.INSTANCE.text("赤5")) : new StringBuilder().append(strValueOf)).append(TraditionalChinese.INSTANCE.text(str2)).toString();
        }
        if (i == 3) {
            String strText2 = text(str2, language);
            if (z) {
                sbAppend2 = new StringBuilder("Red 5");
            } else {
                sbAppend2 = new StringBuilder();
                sbAppend2 = sbAppend2.append(strValueOf);
            }
            return sbAppend2.append(strText2).toString();
        }
        if (i != 4) {
            throw new NoWhenBranchMatchedException();
        }
        String strText3 = text(str2, language);
        if (z) {
            sbAppend3 = new StringBuilder("赤5");
        } else {
            sbAppend3 = new StringBuilder();
            sbAppend3 = sbAppend3.append(strValueOf);
        }
        return sbAppend3.append(strText3).toString();
    }

    public final String roundLabel(String round, ManagerLanguage language) {
        List<Pair> listListOf;
        Intrinsics.checkNotNullParameter(round, "round");
        Intrinsics.checkNotNullParameter(language, "language");
        if (round.length() == 0) {
            return round;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i == 1) {
            listListOf = CollectionsKt.listOf(new Pair[]{TuplesKt.to("E", "东"), TuplesKt.to("S", "南"), TuplesKt.to("W", "西"), TuplesKt.to("N", "北")});
        } else if (i == 2) {
            listListOf = CollectionsKt.listOf(new Pair[]{TuplesKt.to("E", "東"), TuplesKt.to("S", "南"), TuplesKt.to("W", "西"), TuplesKt.to("N", "北")});
        } else if (i == 3) {
            listListOf = CollectionsKt.listOf(new Pair[]{TuplesKt.to("E", "East "), TuplesKt.to("S", "South "), TuplesKt.to("W", "West "), TuplesKt.to("N", "North ")});
        } else {
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            listListOf = CollectionsKt.listOf(new Pair[]{TuplesKt.to("E", "東"), TuplesKt.to("S", "南"), TuplesKt.to("W", "西"), TuplesKt.to("N", "北")});
        }
        String strReplace$default = round;
        for (Pair pair : listListOf) {
            strReplace$default = StringsKt.replace$default(strReplace$default, (String) pair.component1(), (String) pair.component2(), false, 4, (Object) null);
        }
        return strReplace$default;
    }

    public final ManagerLanguage languageOf(String tag, ManagerLanguage current) {
        Intrinsics.checkNotNullParameter(current, "current");
        String string = tag != null ? StringsKt.trim(tag).toString() : null;
        if (string == null) {
            string = "";
        }
        if (string.length() == 0) {
            return current;
        }
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (Intrinsics.areEqual(lowerCase, "zh") || StringsKt.startsWith$default(lowerCase, "zh-", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "zh_", false, 2, (Object) null)) {
            ManagerLanguage managerLanguageExplicitOrNull = ManagerLanguageChoice.INSTANCE.fromTag(string).explicitOrNull();
            return managerLanguageExplicitOrNull == null ? current : managerLanguageExplicitOrNull;
        }
        if (Intrinsics.areEqual(lowerCase, "en") || StringsKt.startsWith$default(lowerCase, "en-", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "en_", false, 2, (Object) null)) {
            return ManagerLanguage.ENGLISH;
        }
        return (Intrinsics.areEqual(lowerCase, "ja") || StringsKt.startsWith$default(lowerCase, "ja-", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "ja_", false, 2, (Object) null)) ? ManagerLanguage.JAPANESE : current;
    }

    public final ManagerLanguage languageOf(JSONObject snapshot, ManagerLanguage current) {
        Intrinsics.checkNotNullParameter(current, "current");
        return languageOf(snapshot != null ? snapshot.optString(AiEndpointProviderKt.KEY_UI_LANGUAGE, "") : null, current);
    }
}
