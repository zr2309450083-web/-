package com.yefeng.majmax.hookprobe.manager;

import java.text.DateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000<\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\t\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a$\u0010\u0000\u001a\u00020\u0001*\u00020\u00062\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0000\u001a\b\u0010\u0007\u001a\u00020\u0002H\u0000\u001a\u0018\u0010\b\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\b\u0010\f\u001a\u00020\u0006H\u0000\u001a\u0010\u0010\r\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u0001H\u0000\u001a\u001a\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u00012\b\b\u0002\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0018\u0010\u0010\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0018\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0010\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0000\u001a\u0018\u0010\u0015\u001a\u00020\u00012\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0016\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u001a2\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\"\u0010\u001b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u001c0\u001a2\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0018\u0010\u001d\u001a\u00020\u00012\u0006\u0010\u001e\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0014\u0010\u001f\u001a\u00020\u0001*\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\u001a\u0014\u0010 \u001a\u00020\u0001*\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u0002H\u0000\"\u000e\u0010\u0018\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"tr", "", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "zh", "en", "ja", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "managerLanguage", "formatManagerDateTime", "epochMillis", "", "language", "managerLanguageChoice", "localizedTrimmed", "raw", "localizedKnown", "localizedUpdateFailure", "localizedModelStoreFailure", "formatManagerSeconds", "tenths", "", "localizedDelayLabel", "range", "Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;", "LOG_LEVEL_ALL", "logTabs", "", "logLevelFilters", "Lkotlin/Pair;", "topBarLanguageTag", "choice", "label", "describe", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ManagerLanguageKt {
    public static final String LOG_LEVEL_ALL = "ALL";

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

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
            int[] iArr2 = new int[ManagerLanguageChoice.values().length];
            try {
                iArr2[ManagerLanguageChoice.SIMPLIFIED.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[ManagerLanguageChoice.TRADITIONAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[ManagerLanguageChoice.ENGLISH.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[ManagerLanguageChoice.JAPANESE.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[ManagerLanguageChoice.SYSTEM.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    public static final String tr(ManagerLanguage managerLanguage, String str, String str2, String str3) {
        Intrinsics.checkNotNullParameter(managerLanguage, "<this>");
        Intrinsics.checkNotNullParameter(str, "zh");
        Intrinsics.checkNotNullParameter(str2, "en");
        Intrinsics.checkNotNullParameter(str3, "ja");
        int i = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
        if (i == 1) {
            return str;
        }
        if (i == 2) {
            return TraditionalChinese.INSTANCE.text(str);
        }
        if (i == 3) {
            return str2;
        }
        if (i == 4) {
            return str3;
        }
        throw new NoWhenBranchMatchedException();
    }

    public static final String tr(ManagerLanguageChoice managerLanguageChoice, String str, String str2, String str3) {
        Intrinsics.checkNotNullParameter(managerLanguageChoice, "<this>");
        Intrinsics.checkNotNullParameter(str, "zh");
        Intrinsics.checkNotNullParameter(str2, "en");
        Intrinsics.checkNotNullParameter(str3, "ja");
        return tr(managerLanguageChoice.effective(ManagerSystemLanguage.INSTANCE.current()), str, str2, str3);
    }

    public static final ManagerLanguage managerLanguage() {
        return (ManagerLanguage) ManagerLanguageState.INSTANCE.getState().getValue();
    }

    public static final String formatManagerDateTime(long j, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String str = DateFormat.getDateTimeInstance(2, 2, managerLanguage.getLocale()).format(new Date(j));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public static final ManagerLanguageChoice managerLanguageChoice() {
        return (ManagerLanguageChoice) ManagerLanguageState.INSTANCE.getChoiceState().getValue();
    }

    public static final String localizedTrimmed(String str) {
        Intrinsics.checkNotNullParameter(str, "raw");
        return ManagerLanguageText.INSTANCE.trim(str, managerLanguage());
    }

    public static /* synthetic */ String localizedKnown$default(String str, ManagerLanguage managerLanguage, int i, Object obj) {
        if ((i & 2) != 0) {
            managerLanguage = managerLanguage();
        }
        return localizedKnown(str, managerLanguage);
    }

    public static final String localizedKnown(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        return ManagerLanguageText.INSTANCE.trim(str, managerLanguage);
    }

    public static final String localizedUpdateFailure(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        if (managerLanguage == ManagerLanguage.SIMPLIFIED) {
            return str;
        }
        String string = StringsKt.trim(str).toString();
        int iHashCode = string.hashCode();
        if (iHashCode == -1623691201) {
            return !string.equals("发布中没有符合协议的 hook-update.json。") ? str : tr(managerLanguage, "发布中没有符合协议的 hook-update.json。", "The release has no hook-update.json matching the protocol.", "リリースにプロトコル準拠の hook-update.json がありません。");
        }
        if (iHashCode != -738438683) {
            return (iHashCode == 211991786 && string.equals("无法连接更新源。")) ? tr(managerLanguage, "无法连接更新源。", "Could not reach the update source.", "更新元に接続できません。") : str;
        }
        return string.equals("更新源配置无效。") ? tr(managerLanguage, "更新源配置无效。", "The update source is misconfigured.", "更新元の設定が不正です。") : str;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static final String localizedModelStoreFailure(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        if (managerLanguage == ManagerLanguage.SIMPLIFIED) {
            return str;
        }
        String string = StringsKt.trim(str).toString();
        switch (string.hashCode()) {
            case -2092497630:
                if (string.equals("不支持引用外置权重文件的 ONNX 模型")) {
                    return tr(managerLanguage, string, "ONNX models that reference external weight files are not supported", "外部重みファイルを参照する ONNX モデルには対応していません");
                }
                break;
            case -2045545429:
                if (string.equals("模型协议与 Mortal 不匹配")) {
                    return tr(managerLanguage, string, "The model contract does not match Mortal", "モデル契約が Mortal と一致しません");
                }
                break;
            case -1972245816:
                if (string.equals("无法读取所选文件")) {
                    return tr(managerLanguage, string, "Could not read the selected file", "選択したファイルを読み取れません");
                }
                break;
            case -1678845176:
                if (string.equals("请选择 .onnx、.pth 或 .pt 模型文件")) {
                    return tr(managerLanguage, string, "Select an .onnx, .pth, or .pt model file", ".onnx、.pth、または .pt のモデルファイルを選択してください");
                }
                break;
            case -1670904390:
                if (string.equals("模型合法动作输出无效")) {
                    return tr(managerLanguage, string, "A legal-action model output is invalid", "合法手に対するモデル出力が無効です");
                }
                break;
            case -1153232026:
                if (string.equals("Mortal 特征版本声明不匹配")) {
                    return tr(managerLanguage, string, "The Mortal observation version does not match", "Mortal の観測バージョンが一致しません");
                }
                break;
            case -1151216677:
                if (string.equals("模型适用人数不匹配")) {
                    return tr(managerLanguage, string, "The model is for a different player count", "モデルの対応プレイヤー数が一致しません");
                }
                break;
            case -1065592234:
                if (string.equals("请先开启实时助手，模型自检中不可启用")) {
                    return tr(managerLanguage, string, "Start the live assistant first; models cannot be enabled during self-test", "先にリアルタイムアシストを開始してください。自己診断中はモデルを有効化できません");
                }
                break;
            case -830040488:
                if (string.equals("需要唯一的 float32 观察输入 [1, C, T]")) {
                    return tr(managerLanguage, string, "Exactly one float32 observation input [1, C, T] is required", "float32 の観測入力 [1, C, T] が1つだけ必要です");
                }
                break;
            case -794313459:
                if (string.equals("Akagi 模型需要声明 akagi-policy-v1 协议")) {
                    return tr(managerLanguage, string, "Akagi models must declare the akagi-policy-v1 contract", "Akagi モデルには akagi-policy-v1 の契約宣言が必要です");
                }
                break;
            case -783571420:
                if (string.equals("支持 Akagi 及实验性 Mortal：四麻 v3 934×34 / v4 1012×34 → 46、三麻 775×34 → 44；其他结构暂不支持")) {
                    return tr(managerLanguage, string, "Supports Akagi and experimental Mortal: four-player v3 934×34 / v4 1012×34 → 46; three-player 775×34 → 44. Other architectures are not supported yet", "Akagi と試験的な Mortal に対応：四人打ち v3 934×34 / v4 1012×34 → 46、三人打ち 775×34 → 44。その他の構造は未対応です");
                }
                break;
            case -339122643:
                if (string.equals("动作编号协议不匹配")) {
                    return tr(managerLanguage, string, "The action codec does not match", "アクションコーデックが一致しません");
                }
                break;
            case -257365286:
                if (string.equals("缺少当前合法动作 mask")) {
                    return tr(managerLanguage, string, "The current legal-action mask is missing", "現在の合法手 mask がありません");
                }
                break;
            case 349407200:
                if (string.equals("Akagi 模型不支持额外输入输出")) {
                    return tr(managerLanguage, string, "Akagi models do not support extra inputs or outputs", "Akagi モデルは追加の入出力に対応していません");
                }
                break;
            case 450605517:
                if (string.equals("Mortal 最多支持一个 mask 输入")) {
                    return tr(managerLanguage, string, "Mortal supports at most one mask input", "Mortal が対応する mask 入力は最大1つです");
                }
                break;
            case 452891289:
                if (string.equals("模型文件为空")) {
                    return tr(managerLanguage, string, "The model file is empty", "モデルファイルが空です");
                }
                break;
            case 527031224:
                if (string.equals("mask 仅支持 bool 或 float32")) {
                    return tr(managerLanguage, string, "The mask must use bool or float32", "mask は bool または float32 のみ対応しています");
                }
                break;
            case 588543779:
                if (string.equals("模型人数声明不匹配")) {
                    return tr(managerLanguage, string, "The declared player count does not match", "宣言されたプレイヤー数が一致しません");
                }
                break;
            case 607291372:
                if (string.equals("请先导入有效的 .onnx 或 .pth 模型")) {
                    return tr(managerLanguage, string, "Import a valid .onnx or .pth model first", "有効な .onnx または .pth モデルを先に読み込んでください");
                }
                break;
            case 936100876:
                if (string.equals("PyTorch 权重 ZIP 无效或超出限制（文件 300 MiB、解压 600 MiB、元数据 4 MiB、条目 5000）")) {
                    return tr(managerLanguage, string, "The PyTorch weight ZIP is invalid or exceeds limits (file 300 MiB, extracted 600 MiB, metadata 4 MiB, 5000 entries)", "PyTorch 重み ZIP が無効か、上限を超えています（ファイル 300 MiB、展開後 600 MiB、メタデータ 4 MiB、5000 項目）");
                }
                break;
            case 1127554966:
                if (string.equals("特征协议版本不匹配")) {
                    return tr(managerLanguage, string, "The observation schema version does not match", "観測スキーマのバージョンが一致しません");
                }
                break;
            case 1154460068:
                if (string.equals("模型文件不存在")) {
                    return tr(managerLanguage, string, "Model file not found", "モデルファイルが見つかりません");
                }
                break;
            case 1403353113:
                if (string.equals("需要唯一的动作输出 [1, A]")) {
                    return tr(managerLanguage, string, "Exactly one action output [1, A] is required", "アクション出力 [1, A] が1つだけ必要です");
                }
                break;
            case 1461133677:
                if (string.equals("观察特征无效")) {
                    return tr(managerLanguage, string, "The observation features are invalid", "観測特徴量が無効です");
                }
                break;
            case 1613851136:
                if (string.equals("模型输出长度无效")) {
                    return tr(managerLanguage, string, "The model output length is invalid", "モデル出力の長さが無効です");
                }
                break;
            case 1627949609:
                if (string.equals("无法保存模型文件")) {
                    return tr(managerLanguage, string, "Could not save the model file", "モデルファイルを保存できませんでした");
                }
                break;
            case 1708328592:
                if (string.equals("Mortal 模型人数不匹配")) {
                    return tr(managerLanguage, string, "The Mortal player count does not match", "Mortal のプレイヤー数が一致しません");
                }
                break;
            case 2112658235:
                if (string.equals("只支持稠密张量模型")) {
                    return tr(managerLanguage, string, "Only dense tensor models are supported", "密テンソルモデルのみ対応しています");
                }
                break;
        }
        String str2 = string;
        MatchResult matchResultMatchEntire = new Regex("^模型文件超过 ([0-9]+) MiB 限制$").matchEntire(str2);
        if (matchResultMatchEntire != null) {
            String str3 = (String) matchResultMatchEntire.getGroupValues().get(1);
            return tr(managerLanguage, "模型文件超过 " + str3 + " MiB 限制", "The model file exceeds the " + str3 + " MiB limit", "モデルファイルが上限の " + str3 + " MiB を超えています");
        }
        MatchResult matchResultMatchEntire2 = new Regex("^尚未导入([34])人模型$").matchEntire(str2);
        if (matchResultMatchEntire2 != null) {
            String str4 = (String) matchResultMatchEntire2.getGroupValues().get(1);
            return tr(managerLanguage, "尚未导入" + str4 + "人模型", "No " + str4 + "-player model has been imported yet", str4 + " 人用モデルはまだ読み込まれていません");
        }
        MatchResult matchResultMatchEntire3 = new Regex("^Mortal 附加输入仅支持 \\[1,([0-9]+)] 合法动作 mask$").matchEntire(str2);
        if (matchResultMatchEntire3 != null) {
            String str5 = (String) matchResultMatchEntire3.getGroupValues().get(1);
            return tr(managerLanguage, "Mortal 附加输入仅支持 [1," + str5 + "] 合法动作 mask", "Mortal extra inputs only support a [1," + str5 + "] legal-action mask", "Mortal の追加入力は [1," + str5 + "] の合法手 mask のみ対応しています");
        }
        MatchResult matchResultMatchEntire4 = new Regex("^无法加载 Mortal \\.pth 模型 \\(状态码: (-?[0-9]+)\\)$").matchEntire(str2);
        if (matchResultMatchEntire4 != null) {
            String str6 = (String) matchResultMatchEntire4.getGroupValues().get(1);
            return tr(managerLanguage, "无法加载 Mortal .pth 模型 (状态码: " + str6 + ")", "Could not load the Mortal .pth model (status code: " + str6 + ")", "Mortal .pth モデルを読み込めません（ステータスコード: " + str6 + "）");
        }
        MatchResult matchResultMatchEntire5 = new Regex("^Mortal \\.pth 模型自检失败 \\(状态码: (-?[0-9]+)\\)$").matchEntire(str2);
        if (matchResultMatchEntire5 != null) {
            String str7 = (String) matchResultMatchEntire5.getGroupValues().get(1);
            return tr(managerLanguage, "Mortal .pth 模型自检失败 (状态码: " + str7 + ")", "Mortal .pth model self-test failed (status code: " + str7 + ")", "Mortal .pth モデルの自己診断に失敗しました（ステータスコード: " + str7 + "）");
        }
        MatchResult matchResultMatchEntire6 = new Regex("^支持实验性 Mortal 四麻 v3/v4 与三麻 v4；权重文件无效或结构不受支持 \\(状态码: (-?[0-9]+)\\)$").matchEntire(str2);
        if (matchResultMatchEntire6 == null) {
            return str;
        }
        String str8 = (String) matchResultMatchEntire6.getGroupValues().get(1);
        return tr(managerLanguage, "支持实验性 Mortal 四麻 v3/v4 与三麻 v4；权重文件无效或结构不受支持 (状态码: " + str8 + ")", "Experimental Mortal four-player v3/v4 and three-player v4 are supported; the weights are invalid or the model structure is unsupported (status code: " + str8 + ")", "試験的な Mortal 四人打ち v3/v4・三人打ち v4 に対応しています。重みが無効か、モデル構造が未対応です（ステータスコード: " + str8 + "）");
    }

    public static final String formatManagerSeconds(int i) {
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.ROOT, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) i) / 10.0d)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public static final String localizedDelayLabel(AutoDelayRange autoDelayRange, ManagerLanguage managerLanguage) {
        StringBuilder sb;
        StringBuilder sbAppend;
        StringBuilder sb2;
        StringBuilder sbAppend2;
        String str;
        StringBuilder sb3;
        StringBuilder sbAppend3;
        Intrinsics.checkNotNullParameter(autoDelayRange, "range");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String managerSeconds = formatManagerSeconds(autoDelayRange.getMinTenths());
        String managerSeconds2 = formatManagerSeconds(autoDelayRange.getMaxTenths());
        boolean z = autoDelayRange.getMinTenths() == autoDelayRange.getMaxTenths();
        int i = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
        if (i == 1) {
            return autoDelayRange.getLabel();
        }
        if (i == 2) {
            if (z) {
                sb = new StringBuilder();
                sbAppend = sb.append(managerSeconds).append(" 秒（固定）");
            } else {
                sb = new StringBuilder();
                sbAppend = sb.append(managerSeconds).append("–").append(managerSeconds2).append(" 秒（隨機）");
            }
            return sbAppend.toString();
        }
        if (i != 3) {
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            if (z) {
                sb3 = new StringBuilder();
                sbAppend3 = sb3.append(managerSeconds).append(" 秒（固定）");
            } else {
                sb3 = new StringBuilder();
                sbAppend3 = sb3.append(managerSeconds).append("–").append(managerSeconds2).append(" 秒（ランダム）");
            }
            return sbAppend3.toString();
        }
        if (z) {
            sb2 = new StringBuilder();
            sbAppend2 = sb2.append(managerSeconds);
            str = " s (fixed)";
        } else {
            sb2 = new StringBuilder();
            sbAppend2 = sb2.append(managerSeconds).append("–").append(managerSeconds2);
            str = " s (random)";
        }
        return sbAppend2.append(str).toString();
    }

    public static final List<String> logTabs(ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        return CollectionsKt.listOf(new String[]{tr(managerLanguage, "Hook 日志", "Hook log", "Hook ログ"), tr(managerLanguage, "助手日志", "Assistant log", "アシストログ")});
    }

    public static final List<Pair<String, String>> logLevelFilters(ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        return CollectionsKt.listOf(new Pair[]{TuplesKt.to(LOG_LEVEL_ALL, tr(managerLanguage, "全部", "All", "すべて")), TuplesKt.to("INFO", "INFO"), TuplesKt.to("WARN", "WARN"), TuplesKt.to("ERROR", "ERROR")});
    }

    public static final String topBarLanguageTag(ManagerLanguageChoice managerLanguageChoice, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguageChoice, "choice");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        int i = WhenMappings.$EnumSwitchMapping$1[managerLanguageChoice.ordinal()];
        if (i == 1) {
            return "中文";
        }
        if (i != 2) {
            if (i != 3) {
                if (i != 4) {
                    if (i != 5) {
                        throw new NoWhenBranchMatchedException();
                    }
                    int i2 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                    if (i2 == 1) {
                        return "中文";
                    }
                    if (i2 != 2) {
                        if (i2 != 3) {
                            if (i2 != 4) {
                                throw new NoWhenBranchMatchedException();
                            }
                        }
                    }
                }
                return "日本語";
            }
            return "EN";
        }
        return "繁體";
    }

    public static final String label(ManagerLanguageChoice managerLanguageChoice, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguageChoice, "<this>");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        int i = WhenMappings.$EnumSwitchMapping$1[managerLanguageChoice.ordinal()];
        if (i == 1) {
            return "简体中文";
        }
        if (i == 2) {
            return "繁體中文";
        }
        if (i == 3) {
            return "English";
        }
        if (i == 4) {
            return "日本語";
        }
        if (i != 5) {
            throw new NoWhenBranchMatchedException();
        }
        return tr(managerLanguage, "跟随系统", "Follow system", "システムに従う");
    }

    public static final String describe(ManagerLanguageChoice managerLanguageChoice, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(managerLanguageChoice, "<this>");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        if (WhenMappings.$EnumSwitchMapping$1[managerLanguageChoice.ordinal()] == 5) {
            int i = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
            if (i == 1) {
                return "跟随系统（" + managerLanguage.getLabel() + "）";
            }
            if (i == 2) {
                return "跟隨系統（" + managerLanguage.getLabel() + "）";
            }
            if (i == 3) {
                return "Follow system (" + managerLanguage.getLabel() + ")";
            }
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            return "システムに従う（" + managerLanguage.getLabel() + "）";
        }
        return label(managerLanguageChoice, managerLanguage);
    }
}
