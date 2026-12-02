package com.yefeng.majmax.hookprobe.manager;

import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ManagerLogQuery.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u001e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a,\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0000\u001a4\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0000\u001a\u0014\u0010\t\u001a\u00020\u0005*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\bH\u0000¨\u0006\n"}, d2 = {"filterManagerLogs", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "records", "query", "", "level", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "summary", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ManagerLogQueryKt {
    public static final List<DiagnosticRecord> filterManagerLogs(List<DiagnosticRecord> list, String str, String str2) {
        Intrinsics.checkNotNullParameter(list, "records");
        Intrinsics.checkNotNullParameter(str, "query");
        Intrinsics.checkNotNullParameter(str2, "level");
        return filterManagerLogs(list, str, str2, ManagerLanguageState.INSTANCE.getCurrent());
    }

    public static final List<DiagnosticRecord> filterManagerLogs(List<DiagnosticRecord> list, String str, String str2, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(list, "records");
        Intrinsics.checkNotNullParameter(str, "query");
        Intrinsics.checkNotNullParameter(str2, "level");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        boolean zAreEqual = Intrinsics.areEqual(str2, ManagerLanguageKt.LOG_LEVEL_ALL);
        String str3 = str;
        boolean zIsBlank = StringsKt.isBlank(str3);
        if (zAreEqual && zIsBlank) {
            return list;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            DiagnosticRecord diagnosticRecord = (DiagnosticRecord) obj;
            if (zAreEqual || Intrinsics.areEqual(diagnosticRecord.getLevel(), str2)) {
                if (!zIsBlank) {
                    if (StringsKt.contains(diagnosticRecord.getComponent() + " " + diagnosticRecord.getCode() + " " + diagnosticRecord.getFields(), str3, true) || StringsKt.contains(summary(diagnosticRecord, managerLanguage), str3, true)) {
                    }
                }
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final String summary(DiagnosticRecord diagnosticRecord, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(diagnosticRecord, "<this>");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String code = diagnosticRecord.getCode();
        switch (code.hashCode()) {
            case -2144820150:
                if (code.equals("MODEL_IMPORT_VALIDATED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型校验已通过", "Model import validated", "モデルの検証に成功");
                }
                break;
            case -2008310144:
                if (code.equals("TIMED_EXIT_ACCEPTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "定时退出已接受", "Timed exit accepted", "終了タイマーの要求を受理");
                }
                break;
            case -1997853912:
                if (code.equals("EXPORT_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "诊断日志导出失败", "Export failed", "診断ログの書き出しに失敗");
                }
                break;
            case -1957320006:
                if (code.equals("HOOK_COORDS")) {
                    return ManagerLanguageKt.tr(managerLanguage, "Hook 牌面坐标", "Hook coords", "Hook の牌座標");
                }
                break;
            case -1956786607:
                if (code.equals("OPT_IN")) {
                    return ManagerLanguageKt.tr(managerLanguage, "自动匹配设置已更新", "Opt in", "自動マッチングの設定を更新");
                }
                break;
            case -1943975371:
                if (code.equals("CAPTURE_ENDPOINT_LOST")) {
                    return ManagerLanguageKt.tr(managerLanguage, "采集连接已断开", "Capture endpoint lost", "取得先との接続が切断");
                }
                break;
            case -1941992146:
                if (code.equals("PAUSED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "自动操作已暂停", "Paused", "自動操作を一時停止");
                }
                break;
            case -1897636405:
                if (code.equals("BUTTON_COORDS")) {
                    return ManagerLanguageKt.tr(managerLanguage, "操作按钮坐标", "Button coords", "操作ボタンの座標");
                }
                break;
            case -1895367309:
                if (code.equals("QUEUED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "自动操作已排队", "Queued", "自動操作をキューに追加");
                }
                break;
            case -1779280119:
                if (code.equals("REPLAY_BUTTONS")) {
                    return ManagerLanguageKt.tr(managerLanguage, "恢复操作按钮状态", "Replay buttons", "操作ボタンの状態を復元");
                }
                break;
            case -1778651228:
                if (code.equals("RESULT_CONFIRMATION_INVOKED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已触发结算确认按钮", "Result confirmation invoked", "精算確認ボタンを実行しました");
                }
                break;
            case -1773787601:
                if (code.equals("GAME_REJECTED_REPEAT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏重复拒绝操作", "Game rejected repeat", "ゲームによる操作拒否が再発");
                }
                break;
            case -1723724907:
                if (code.equals("TIMED_LOCK_SETTLEMENT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "定时退出正在处理结算", "Timed lock settlement", "終了タイマーによる精算を処理中");
                }
                break;
            case -1722422966:
                if (code.equals("TIMED_EXIT_READY")) {
                    return ManagerLanguageKt.tr(managerLanguage, "定时退出已就绪", "Timed exit ready", "終了タイマーの準備完了");
                }
                break;
            case -1715149920:
                if (code.equals("TRAMPOLINE_START")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已请求中转启动助手", "Trampoline start", "中継画面からアシストの起動を要求");
                }
                break;
            case -1713615677:
                if (code.equals("MODEL_DELETED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "自定义模型已删除", "Model deleted", "カスタムモデルを削除しました");
                }
                break;
            case -1619442864:
                if (code.equals("EXPORT_SHARED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已打开诊断包分享面板", "Export shared", "診断パッケージの共有画面を表示");
                }
                break;
            case -1615306569:
                if (code.equals("SERVICE_STARTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手服务已启动", "Service started", "アシストサービスを起動しました");
                }
                break;
            case -1602440701:
                if (code.equals("SERVICE_STOPPED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手服务已停止", "Service stopped", "アシストサービスを停止しました");
                }
                break;
            case -1591494531:
                if (code.equals("CAPTURE_COUNTS")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌局采集统计", "Capture counts", "対局情報の取得件数");
                }
                break;
            case -1576449508:
                if (code.equals("EXPORT_SAVED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "诊断包已保存", "Export saved", "診断パッケージを保存しました");
                }
                break;
            case -1532046687:
                if (code.equals("OVERLAY_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "悬浮窗不可用", "Overlay unavailable", "フローティングウィンドウを利用できません");
                }
                break;
            case -1527871626:
                if (code.equals("HINT_ORDER")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌面提示顺序", "Hint order", "牌ヒントの順序");
                }
                break;
            case -1516920134:
                if (code.equals("GAME_HOOK_CONNECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏 Hook 已连接", "Game hook connected", "ゲームの Hook に接続しました");
                }
                break;
            case -1512536838:
                if (code.equals("MODEL_STARTUP_FALLBACK")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型启动失败，已回退", "Model startup fallback", "モデルの起動に失敗し代替モデルへ切り替え");
                }
                break;
            case -1333679400:
                if (code.equals("HOST_BIND_RECOVERED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手绑定已恢复", "Host bind recovered", "アシストへの接続が復旧");
                }
                break;
            case -1320899807:
                if (code.equals("HOST_WAKE_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手唤醒失败", "Host wake failed", "アシストの起動に失敗");
                }
                break;
            case -1315573179:
                if (code.equals("EMBEDDING_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模块嵌入失败", "Embedding failed", "モジュールの埋め込みに失敗");
                }
                break;
            case -1300355656:
                if (code.equals("GAME_SETTINGS_OPENED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已打开游戏设置", "Game settings opened", "ゲーム設定を開きました");
                }
                break;
            case -1264901199:
                if (code.equals("HAND_SHAPE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "手牌布局", "Hand shape", "手牌の配置");
                }
                break;
            case -1236325592:
                if (code.equals("MANAGER_ACTION")) {
                    return ManagerLanguageKt.tr(managerLanguage, "管理应用操作", "Manager action", "管理アプリの操作");
                }
                break;
            case -1143674195:
                if (code.equals("CATALOG_UPDATE_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "解锁清单更新失败", "Catalog update failed", "カタログの更新に失敗");
                }
                break;
            case -991505645:
                if (code.equals("CATALOG_CURRENT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "解锁清单已是最新", "Catalog current", "カタログは最新です");
                }
                break;
            case -949503252:
                if (code.equals("ROUND_CONTINUED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已继续下一局", "Round continued", "次の局へ進みました");
                }
                break;
            case -917277742:
                if (code.equals("RECOMMENDATION_PANEL_UPDATE_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "推荐面板更新失败", "Recommendation panel update failed", "推奨パネルの更新に失敗");
                }
                break;
            case -896207433:
                if (code.equals("FOREGROUND_START_REFUSED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "前台服务启动被拒绝", "Foreground start refused", "フォアグラウンド起動を拒否されました");
                }
                break;
            case -892517845:
                if (code.equals("GAME_REJECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏拒绝操作", "Game rejected", "ゲームが操作を拒否");
                }
                break;
            case -891611359:
                if (code.equals("ENABLED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "无人值守模式已开启", "Enabled", "放置モードをオンにしました");
                }
                break;
            case -827880845:
                if (code.equals("MODEL_CUSTOM_SELECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已选择自定义模型", "Model custom selected", "カスタムモデルを選択しました");
                }
                break;
            case -786653717:
                if (code.equals("ACK_OVERSIZE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "操作反馈超出大小限制", "Ack oversize", "操作フィードバックがサイズ上限超過");
                }
                break;
            case -757796327:
                if (code.equals("RESULT_CONFIRMATION_TIMEOUT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "结算确认超时", "Result confirmation timeout", "精算確認がタイムアウト");
                }
                break;
            case -732526492:
                if (code.equals("CONFIG_STARTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "开始应用配置", "Config started", "設定の適用を開始");
                }
                break;
            case -601684161:
                if (code.equals("DISPLAY_DECIDED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "显示模式已确定", "Display decided", "表示モードを決定しました");
                }
                break;
            case -570392094:
                if (code.equals("HOST_BIND_ATTEMPT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "正在尝试绑定助手", "Host bind attempt", "アシストへの接続を試行中");
                }
                break;
            case -542286459:
                if (code.equals("LOG_DROPPED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "部分日志已丢弃", "Log dropped", "一部のログを破棄しました");
                }
                break;
            case -541081282:
                if (code.equals("COORD_UNSTABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌面坐标不稳定", "Coord unstable", "牌座標が不安定です");
                }
                break;
            case -527832417:
                if (code.equals("HOOK_BATCH_REJECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "Hook 事件批次被拒绝", "Hook batch rejected", "Hook イベントの一括受信を拒否");
                }
                break;
            case -518599387:
                if (code.equals("ACK_UNMATCHED_REPEAT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "操作确认重复未匹配", "Ack unmatched repeat", "操作確認の不一致が再発");
                }
                break;
            case -499632529:
                if (code.equals("GAME_LAUNCH_REQUESTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已请求启动游戏", "Game launch requested", "ゲームの起動を要求");
                }
                break;
            case -449333537:
                if (code.equals("SYNC_READY")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌局同步已就绪", "Sync ready", "対局同期の準備完了");
                }
                break;
            case -447962675:
                if (code.equals("SYNC_STATE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌局同步状态", "Sync state", "対局の同期状態");
                }
                break;
            case -364790110:
                if (code.equals("MODEL_IMPORT_REJECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型导入被拒绝", "Model import rejected", "モデルの取り込みを拒否");
                }
                break;
            case -358084565:
                if (code.equals("RESULT_AGAIN_INVOKED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已触发再次匹配按钮", "Result again invoked", "再マッチングボタンを実行しました");
                }
                break;
            case -327319066:
                if (code.equals("BADGE_HIDDEN")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌面提示已隐藏", "Badge hidden", "牌ヒントを非表示");
                }
                break;
            case -235457224:
                if (code.equals("MODULE_LOADED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模块已加载", "Module loaded", "モジュールを読み込みました");
                }
                break;
            case -132525682:
                if (code.equals("NATIVE_LOAD_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "本地组件加载失败", "Native load failed", "ネイティブ部品の読み込みに失敗");
                }
                break;
            case -128468846:
                if (code.equals("CAPTURE_ENDPOINT_READY")) {
                    return ManagerLanguageKt.tr(managerLanguage, "采集连接已就绪", "Capture endpoint ready", "取得先の準備完了");
                }
                break;
            case -126104065:
                if (code.equals("MODEL_RUNTIME_FALLBACK")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型运行失败，已回退", "Model runtime fallback", "モデルの実行に失敗し代替モデルへ切り替え");
                }
                break;
            case -95605639:
                if (code.equals("BADGE_PLACED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌面提示已定位", "Badge placed", "牌ヒントの位置を設定");
                }
                break;
            case -95283377:
                if (code.equals("RECOMMENDATION_PANEL_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "推荐面板不可用", "Recommendation panel unavailable", "推奨パネルを利用できません");
                }
                break;
            case -82893943:
                if (code.equals("RESULT_MANUAL_CONFIRM")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已手动确认结算", "Result manual confirm", "精算を手動で確認しました");
                }
                break;
            case -53016137:
                if (code.equals("MODE_SELECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已选择显示模式", "Mode selected", "表示モードを選択しました");
                }
                break;
            case -42254935:
                if (code.equals("ACTIVITY_HOOK_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "界面 Hook 安装失败", "Activity hook failed", "画面の Hook 設定に失敗");
                }
                break;
            case 10411042:
                if (code.equals("OVERLAY_SHOWN")) {
                    return ManagerLanguageKt.tr(managerLanguage, "悬浮窗已显示", "Overlay shown", "フローティングウィンドウを表示");
                }
                break;
            case 133951694:
                if (code.equals("GAME_SUBMITTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "操作已提交给游戏", "Game submitted", "操作をゲームに送信しました");
                }
                break;
            case 173705838:
                if (code.equals("ACTIVITY_HOOK_INSTALLED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "界面 Hook 已安装", "Activity hook installed", "画面の Hook を設定しました");
                }
                break;
            case 268406214:
                if (code.equals("HOST_PROCESS_GONE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏进程已退出", "Host process gone", "ゲームのプロセスが終了しました");
                }
                break;
            case 305094303:
                if (code.equals("RESULT_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "结算自动操作失败", "Result failed", "精算の自動操作に失敗");
                }
                break;
            case 327433661:
                if (code.equals("MODEL_IMPORT_STARTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "开始导入模型", "Model import started", "モデルの取り込みを開始");
                }
                break;
            case 332699939:
                if (code.equals("SERVER_ACCEPTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "服务器已接受操作", "Server accepted", "サーバーが操作を受理");
                }
                break;
            case 336864229:
                if (code.equals("BADGE_OVERLAY_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "牌面提示浮层不可用", "Badge overlay unavailable", "牌ヒントの表示を利用できません");
                }
                break;
            case 388998920:
                if (code.equals("DIAGNOSTICS_REFRESH")) {
                    return ManagerLanguageKt.tr(managerLanguage, "诊断状态已刷新", "Diagnostics refresh", "診断状態を更新しました");
                }
                break;
            case 390259701:
                if (code.equals("ACK_UNMATCHED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "操作确认未匹配", "Ack unmatched", "操作確認が一致しません");
                }
                break;
            case 410683691:
                if (code.equals("LEGACY_OVERLAY_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "独立悬浮窗不可用", "Legacy overlay unavailable", "独立ウィンドウを利用できません");
                }
                break;
            case 441017645:
                if (code.equals("NATIVE_LOADED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "本地组件已加载", "Native loaded", "ネイティブ部品を読み込みました");
                }
                break;
            case 463767421:
                if (code.equals("TIMED_LOCK_ACK")) {
                    return ManagerLanguageKt.tr(managerLanguage, "定时退出操作反馈", "Timed lock ack", "終了タイマーの操作フィードバック");
                }
                break;
            case 476412863:
                if (code.equals("MODEL_IMPORT_VALIDATION_STARTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "开始校验模型", "Model import validation started", "モデルの検証を開始");
                }
                break;
            case 518792998:
                if (code.equals("MODEL_IMPORT_FORMAT_DETECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型格式已识别", "Model import format detected", "モデルの形式を判別しました");
                }
                break;
            case 532718741:
                if (code.equals("UPLINK_CONFIRMED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已确认游戏发送操作", "Uplink confirmed", "ゲームによる操作送信を確認");
                }
                break;
            case 555872208:
                if (code.equals("MODEL_ACTIVATION_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型启用失败", "Model activation failed", "モデルの有効化に失敗");
                }
                break;
            case 591750032:
                if (code.equals("RESULT_PAUSED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "结算自动操作已暂停", "Result paused", "精算の自動操作を一時停止");
                }
                break;
            case 617346992:
                if (code.equals("RESULT_STEP_TIMEOUT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "结算步骤超时", "Result step timeout", "精算手順がタイムアウト");
                }
                break;
            case 645482909:
                if (code.equals("RESULT_CONFIRMED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "结算已确认", "Result confirmed", "精算を確認しました");
                }
                break;
            case 677130353:
                if (code.equals("RESULT_MANUAL_CANCEL")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已手动取消自动匹配", "Result manual cancel", "自動マッチングを手動で中止");
                }
                break;
            case 695255002:
                if (code.equals("CONFIG_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "配置应用失败", "Config failed", "設定の適用に失敗");
                }
                break;
            case 784801219:
                if (code.equals("HANDOVER")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已接管自动操作", "Handover", "自動操作を引き継ぎました");
                }
                break;
            case 794159594:
                if (code.equals("HOST_WAKE_REQUESTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已请求唤醒助手", "Host wake requested", "アシストの起動を要求");
                }
                break;
            case 856025719:
                if (code.equals("TOP_CONTROL_READY")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏内控制已就绪", "Top control ready", "ゲーム内操作の準備完了");
                }
                break;
            case 957900773:
                if (code.equals("EXPORT_SHARE_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "诊断包分享不可用", "Export share unavailable", "診断パッケージを共有できません");
                }
                break;
            case 1032481957:
                if (code.equals("BADGE_PARTIAL")) {
                    return ManagerLanguageKt.tr(managerLanguage, "仅显示部分牌面提示", "Badge partial", "一部の牌ヒントのみ表示");
                }
                break;
            case 1093046855:
                if (code.equals("EXPORT_URI_UNREADABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "诊断包分享文件无法读取", "Export uri unreadable", "共有用の診断パッケージを読み取れません");
                }
                break;
            case 1103418130:
                if (code.equals("HOST_BIND_ACCEPTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手绑定请求已接受", "Host bind accepted", "アシストの接続要求を受理");
                }
                break;
            case 1245086137:
                if (code.equals("MODEL_INFERENCE_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型推理失败", "Model inference failed", "モデルの推論に失敗");
                }
                break;
            case 1261848781:
                if (code.equals("MODEL_BUILTIN")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已选择内置模型", "Model builtin", "内蔵モデルを選択しました");
                }
                break;
            case 1273483156:
                if (code.equals("OVERLAY_RECOVERED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "悬浮窗已恢复", "Overlay recovered", "フローティングウィンドウが復旧");
                }
                break;
            case 1317594686:
                if (code.equals("CONFIGURED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "配置已应用", "Configured", "設定を適用しました");
                }
                break;
            case 1325990430:
                if (code.equals("HOST_BIND_ACK")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手绑定已确认", "Host bind ack", "アシストの接続を確認");
                }
                break;
            case 1378377133:
                if (code.equals("CLAIM_PROBE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "鸣牌操作检查", "Claim probe", "鳴き操作の確認");
                }
                break;
            case 1384787166:
                if (code.equals("HOST_BIND_CONNECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手绑定已连接", "Host bind connected", "アシストに接続しました");
                }
                break;
            case 1406235132:
                if (code.equals("REMATCH_ACK")) {
                    return ManagerLanguageKt.tr(managerLanguage, "自动匹配操作反馈", "Rematch ack", "自動マッチングの操作フィードバック");
                }
                break;
            case 1470407546:
                if (code.equals("MODEL_IMPORTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型已导入", "Model imported", "モデルを取り込みました");
                }
                break;
            case 1522793184:
                if (code.equals("GAME_WAITING")) {
                    return ManagerLanguageKt.tr(managerLanguage, "等待游戏响应", "Game waiting", "ゲームの応答待ち");
                }
                break;
            case 1561998879:
                if (code.equals("GAME_GEOMETRY")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏画面布局", "Game geometry", "ゲーム画面の配置");
                }
                break;
            case 1628108535:
                if (code.equals("RUN_MODE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "本次运行的显示模式", "Run mode", "今回の表示モード");
                }
                break;
            case 1628108662:
                if (code.equals("REPLAY_COORDS")) {
                    return ManagerLanguageKt.tr(managerLanguage, "恢复牌面坐标", "Replay coords", "牌の座標を復元");
                }
                break;
            case 1639284286:
                if (code.equals("REPLAY_FLOATING_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "悬浮窗状态恢复失败", "Replay floating failed", "ウィンドウ状態の復元に失敗");
                }
                break;
            case 1680443094:
                if (code.equals("EXPORT_STARTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "开始打包诊断日志", "Export started", "診断ログのパッケージ作成を開始");
                }
                break;
            case 1685912131:
                if (code.equals("MODEL_IMPORT_FILE_COPIED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "模型文件已复制", "Model import file copied", "モデルファイルをコピーしました");
                }
                break;
            case 1711481757:
                if (code.equals("RESYNC_REQUESTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已请求重新同步", "Resync requested", "再同期を要求しました");
                }
                break;
            case 1729146162:
                if (code.equals("GAME_RELAUNCHED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏已重新启动", "Game relaunched", "ゲームを再起動しました");
                }
                break;
            case 1776143909:
                if (code.equals("UNKNOWN_EVENT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "未知事件", "Unknown event", "不明なイベント");
                }
                break;
            case 1834295853:
                if (code.equals("WAITING")) {
                    return ManagerLanguageKt.tr(managerLanguage, "等待自动操作条件", "Waiting", "自動操作の条件待ち");
                }
                break;
            case 1907993192:
                if (code.equals("HOST_BIND_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "助手绑定失败", "Host bind failed", "アシストへの接続に失敗");
                }
                break;
            case 1941037637:
                if (code.equals("ATTACH")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已附加到目标进程", "Attach", "対象プロセスに接続しました");
                }
                break;
            case 1942091349:
                if (code.equals("CATALOG_UPDATED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "解锁清单已更新", "Catalog updated", "カタログを更新しました");
                }
                break;
            case 1965540521:
                if (code.equals("GAME_RELAUNCH_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏重新启动失败", "Game relaunch failed", "ゲームの再起動に失敗");
                }
                break;
            case 1982367096:
                if (code.equals("EXPORT_INTENT_UNAVAILABLE")) {
                    return ManagerLanguageKt.tr(managerLanguage, "无法交付诊断包", "Export intent unavailable", "診断パッケージを送信できません");
                }
                break;
            case 2034094429:
                if (code.equals("UI_LANGUAGE_REFRESH_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "界面语言刷新失败", "Ui language refresh failed", "表示言語の更新に失敗");
                }
                break;
            case 2048433013:
                if (code.equals("REPLAY_RESULT")) {
                    return ManagerLanguageKt.tr(managerLanguage, "恢复分析结果", "Replay result", "分析結果を復元");
                }
                break;
            case 2056872546:
                if (code.equals("RESULT_NEXT_INVOKED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "已触发下一局按钮", "Result next invoked", "次局ボタンを実行しました");
                }
                break;
            case 2072746186:
                if (code.equals("GAME_HOOK_DISCONNECTED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "游戏 Hook 已断开", "Game hook disconnected", "ゲームの Hook が切断されました");
                }
                break;
            case 2092464470:
                if (code.equals("TIMED_EXIT_FAILED")) {
                    return ManagerLanguageKt.tr(managerLanguage, "定时退出失败", "Timed exit failed", "終了タイマーの処理に失敗");
                }
                break;
        }
        return diagnosticRecord.getCode();
    }
}
