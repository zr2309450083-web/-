package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.ActivityResult;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.State;
import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.File;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u001a\u0015\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001¢\u0006\u0002\u0010\u0004\u001a\u0018\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\u000bH\u0000\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f²\u0006\n\u0010\r\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\n\u0010\u000f\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\f\u0010\u0011\u001a\u0004\u0018\u00010\bX\u008a\u008e\u0002"}, d2 = {"ApkUpdateActions", "", BuildConfig.BUILD_TYPE, "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;", "(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Landroidx/compose/runtime/Composer;I)V", "apkCopy", "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;", "localizedApkMessage", "", "raw", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "MajsoulHookProbe_arm64Release", "transfer", "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;", "installing", "", "installError"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ApkUpdatesKt {
    private static final SettingsCopyTable apkCopy;

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ApkUpdateActions$lambda$22(ApkRelease apkRelease, int i, Composer composer, int i2) {
        ApkUpdateActions(apkRelease, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r2v2 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.dex.visitors.ModVisitor.anonymousCallArgMod(ModVisitor.java:535)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.dex.visitors.ModVisitor.processAnonymousConstructor(ModVisitor.java:528)
        	at jadx.core.dex.visitors.ModVisitor.replaceStep(ModVisitor.java:111)
        	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:96)
        */
    public static final void ApkUpdateActions(final com.yefeng.majmax.hookprobe.manager.ApkRelease r46, androidx.compose.runtime.Composer r47, final int r48) {
        /*
            Method dump skipped, instruction units count: 1556
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ApkUpdatesKt.ApkUpdateActions(com.yefeng.majmax.hookprobe.manager.ApkRelease, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ApkUpdateActions$lambda$3(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ApkUpdateActions$lambda$4(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final String ApkUpdateActions$lambda$6(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    private static final void ApkUpdateActions$install(ApkTransfer apkTransfer, CoroutineScope coroutineScope, MutableState<Boolean> mutableState, MutableState<String> mutableState2, ApkRelease apkRelease, Context context) {
        File file = apkTransfer.getFile();
        if (file == null) {
            return;
        }
        ApkUpdateActions$lambda$4(mutableState, true);
        mutableState2.setValue(null);
        BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new ApkUpdatesKt$ApkUpdateActions$install$1(apkRelease, context, file, mutableState2, mutableState, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ApkUpdateActions$lambda$9$lambda$8(Context context, ApkTransfer apkTransfer, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, ApkRelease apkRelease, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(activityResult, "it");
        if (context.getPackageManager().canRequestPackageInstalls()) {
            ApkUpdateActions$install(apkTransfer, coroutineScope, mutableState, mutableState2, apkRelease, context);
        } else {
            mutableState2.setValue("尚未允许安装应用，可再次点击安装更新。");
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float ApkUpdateActions$lambda$11$lambda$10(ApkTransfer apkTransfer) {
        return RangesKt.coerceIn(apkTransfer.getBytes() / apkTransfer.getTotal(), 0.0f, 1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ApkUpdateActions$lambda$13$lambda$12() {
        ApkUpdates.INSTANCE.cancel();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ApkUpdateActions$lambda$17$lambda$16(Context context, MutableState mutableState, ApkTransfer apkTransfer, CoroutineScope coroutineScope, MutableState mutableState2, ApkRelease apkRelease, ManagedActivityResultLauncher managedActivityResultLauncher) {
        Object objM3584constructorimpl;
        mutableState.setValue(null);
        if (context.getPackageManager().canRequestPackageInstalls()) {
            ApkUpdateActions$install(apkTransfer, coroutineScope, mutableState2, mutableState, apkRelease, context);
        } else {
            try {
                Result.Companion companion = Result.INSTANCE;
                managedActivityResultLauncher.launch(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + context.getPackageName())));
                objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                mutableState.setValue("无法打开安装权限设置，请在系统设置中允许此应用安装更新。");
            }
            Result.m3583boximpl(objM3584constructorimpl);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ApkUpdateActions$lambda$19$lambda$18(Context context, ApkRelease apkRelease) {
        ApkUpdates.INSTANCE.download(context, apkRelease);
        return Unit.INSTANCE;
    }

    static {
        SettingsCopyTable settingsCopyTable = new SettingsCopyTable();
        settingsCopyTable.put("安装包必须来自当前仓库的发布附件", "The APK must be a release asset from the current repository", "APK は現在のリポジトリのリリース添付ファイルである必要があります");
        settingsCopyTable.put("无法创建更新目录", "Cannot create the update directory", "更新フォルダを作成できません");
        settingsCopyTable.put("无法替换安装包", "Cannot replace the APK", "APK を置き換えられません");
        settingsCopyTable.put("无法保存安装包", "Cannot save the APK", "APK を保存できません");
        settingsCopyTable.put("下载失败，请重试", "Download failed; please retry", "ダウンロードに失敗しました。再試行してください");
        settingsCopyTable.put("缓存安装包已失效，请重新下载。", "The cached APK is no longer valid. Download it again.", "キャッシュ済み APK が無効になりました。再ダウンロードしてください。");
        settingsCopyTable.put("安装包为空或大小无效", "The APK is empty or has an invalid size", "APK が空か、サイズが不正です");
        settingsCopyTable.put("安装包大小与发布记录不一致", "The APK size does not match the release record", "APK のサイズがリリース情報と一致しません");
        settingsCopyTable.put("安装包校验失败，请重新下载", "APK verification failed; download it again", "APK の検証に失敗しました。再ダウンロードしてください");
        settingsCopyTable.put("下载内容不是有效的 APK 安装包", "The download is not a valid APK", "ダウンロードしたファイルは有効な APK ではありません");
        settingsCopyTable.put("安装包签名与当前应用不一致，无法覆盖更新", "The APK signature differs from this app; the update cannot be installed over it", "APK の署名が現在のアプリと異なるため、上書き更新できません");
        settingsCopyTable.put("安装包不属于当前应用", "The APK does not belong to this app", "APK は現在のアプリのものではありません");
        settingsCopyTable.put("安装包版本与更新信息不一致，或不是更新版本", "The APK version does not match the update information or is not newer", "APK のバージョンが更新情報と一致しないか、新しいバージョンではありません");
        settingsCopyTable.put("当前 Android 版本不支持此更新", "This Android version does not support the update", "現在の Android バージョンはこの更新に対応していません");
        settingsCopyTable.put("无法打开系统安装界面", "Cannot open the system installer", "システムのインストール画面を開けません");
        settingsCopyTable.put("尚未允许安装应用，可再次点击安装更新。", "App installation is not allowed yet. You can tap Install update again.", "アプリのインストールがまだ許可されていません。「更新をインストール」をもう一度押せます。");
        settingsCopyTable.put("无法打开安装权限设置，请在系统设置中允许此应用安装更新。", "Cannot open installation permissions. Allow this app to install updates in system settings.", "インストール権限の設定を開けません。システム設定でこのアプリによる更新のインストールを許可してください。");
        settingsCopyTable.put("故障包无法通过分享组件读取，请稍后重试或使用“保存到下载”", "The archive cannot be read through the sharing component; retry later or use “Save to Downloads”", "共有コンポーネント経由でアーカイブを読み込めません。後で再試行するか「ダウンロードに保存」を使ってください");
        apkCopy = settingsCopyTable;
    }

    public static final String localizedApkMessage(String str, ManagerLanguage managerLanguage) {
        Intrinsics.checkNotNullParameter(str, "raw");
        Intrinsics.checkNotNullParameter(managerLanguage, "language");
        String strTranslate = apkCopy.translate(str, managerLanguage);
        if (strTranslate != null) {
            return strTranslate;
        }
        String str2 = GitHubConnectionKt.settingsMessageArgument(str, "更新组件未就绪（{value}），请重装模块", "The update component is not ready ({value}); reinstall the module", "更新コンポーネントの準備ができていません（{value}）。モジュールを再インストールしてください");
        if (str2 != null) {
            return ManagerLanguageKt.tr(managerLanguage, "更新组件未就绪（" + str2 + "），请重装模块", "The update component is not ready (" + str2 + "); reinstall the module", "更新コンポーネントの準備ができていません（" + str2 + "）。モジュールを再インストールしてください");
        }
        String str3 = GitHubConnectionKt.settingsMessageArgument(str, "安装包 URI 指向了错误的组件：{value}", "The APK URI points to the wrong component: {value}", "APK の URI が誤ったコンポーネントを指しています：{value}");
        if (str3 != null) {
            return ManagerLanguageKt.tr(managerLanguage, "安装包 URI 指向了错误的组件：" + str3, "The APK URI points to the wrong component: " + str3, "APK の URI が誤ったコンポーネントを指しています：" + str3);
        }
        return GitHubConnectionKt.localizedGitHubMessage(str, managerLanguage);
    }

    private static final ApkTransfer ApkUpdateActions$lambda$0(State<ApkTransfer> state) {
        return (ApkTransfer) state.getValue();
    }
}
