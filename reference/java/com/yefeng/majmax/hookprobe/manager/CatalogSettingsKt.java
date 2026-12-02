package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.os.SystemClock;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.ScrollState;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.text.KeyboardActions;
import androidx.compose.foundation.text.KeyboardOptions;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.filled.ExpandMoreKt;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.IconKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.OutlinedTextFieldKt;
import androidx.compose.material3.ProgressIndicatorKt;
import androidx.compose.material3.SwitchColors;
import androidx.compose.material3.SwitchKt;
import androidx.compose.material3.TextFieldColors;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.input.KeyboardType;
import androidx.compose.ui.text.input.PlatformImeOptions;
import androidx.compose.ui.text.input.VisualTransformation;
import androidx.compose.ui.text.intl.LocaleList;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.window.PopupProperties;
import androidx.core.app.NotificationCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.compose.FlowExtKt;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: CatalogSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\t\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0001¢\u0006\u0002\u0010\u0002\u001a\r\u0010\u0003\u001a\u00020\u0001H\u0001¢\u0006\u0002\u0010\u0002¨\u0006\u0004²\u0006\n\u0010\u0005\u001a\u00020\u0006X\u008a\u0084\u0002²\u0006\n\u0010\u0007\u001a\u00020\bX\u008a\u0084\u0002²\u0006\n\u0010\t\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010\u000b\u001a\u00020\fX\u008a\u008e\u0002²\u0006\n\u0010\r\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\n\u0010\u000f\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\n\u0010\u0010\u001a\u00020\fX\u008a\u008e\u0002²\u0006\n\u0010\u0011\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\n\u0010\u0012\u001a\u00020\fX\u008a\u008e\u0002²\u0006\n\u0010\u0013\u001a\u00020\u0014X\u008a\u008e\u0002"}, d2 = {"UnlockCatalogCard", "", "(Landroidx/compose/runtime/Composer;I)V", "GitHubConnectionCard", "MajsoulHookProbe_arm64Release", NotificationCompat.CATEGORY_STATUS, "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;", "speed", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;", "saved", "Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;", "enabled", "", "source", "", "prefix", "expanded", "message", "error", "clock", ""}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class CatalogSettingsKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit GitHubConnectionCard$lambda$32(int i, Composer composer, int i2) {
        GitHubConnectionCard(composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit UnlockCatalogCard$lambda$1(int i, Composer composer, int i2) {
        UnlockCatalogCard(composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    public static final /* synthetic */ GitHubSpeedStatus access$GitHubConnectionCard$lambda$2(State state) {
        return GitHubConnectionCard$lambda$2(state);
    }

    public static final void UnlockCatalogCard(Composer composer, final int i) {
        Composer composerStartRestartGroup = composer.startRestartGroup(1963689874);
        if (i != 0 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1963689874, i, -1, "com.yefeng.majmax.hookprobe.manager.UnlockCatalogCard (CatalogSettings.kt:34)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context context = (Context) objConsume;
            ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            State stateCollectAsStateWithLifecycle = FlowExtKt.collectAsStateWithLifecycle(CatalogUpdates.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(727396113, true, new AnonymousClass1(managerLanguage, context, UnlockCatalogCard$lambda$0(stateCollectAsStateWithLifecycle).getSkins() == 0 ? UnlockCatalogStoreKt.localizedCatalogVersion(UnlockCatalogCard$lambda$0(stateCollectAsStateWithLifecycle).getVersion(), managerLanguage) : UnlockCatalogCard$lambda$0(stateCollectAsStateWithLifecycle).getVersion(), stateCollectAsStateWithLifecycle), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$$ExternalSyntheticLambda0
                public final Object invoke(Object obj, Object obj2) {
                    return CatalogSettingsKt.UnlockCatalogCard$lambda$1(i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$UnlockCatalogCard$1, reason: invalid class name */
    /* JADX INFO: compiled from: CatalogSettings.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
        final /* synthetic */ Context $context;
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ State<CatalogUpdateStatus> $status$delegate;
        final /* synthetic */ String $versionLabel;

        AnonymousClass1(ManagerLanguage managerLanguage, Context context, String str, State<CatalogUpdateStatus> state) {
            this.$language = managerLanguage;
            this.$context = context;
            this.$versionLabel = str;
            this.$status$delegate = state;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(ColumnScope columnScope, Composer composer, int i) {
            long j;
            String strTr;
            Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
            if ((i & 17) != 16 || !composer.getSkipping()) {
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(727396113, i, -1, "com.yefeng.majmax.hookprobe.manager.UnlockCatalogCard.<anonymous> (CatalogSettings.kt:40)");
                }
                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                ManagerLanguage managerLanguage = this.$language;
                String str = this.$versionLabel;
                State<CatalogUpdateStatus> state = this.$status$delegate;
                ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer.startReusableNode();
                if (composer.getInserting()) {
                    composer.createNode(constructor);
                } else {
                    composer.useNode();
                }
                Composer composer2 = Updater.constructor-impl(composer);
                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "皮肤与装扮解锁清单", "Unlock catalog", "スキン・装飾カタログ"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                ManagerLayoutKt.ManagerBadge(ManagerLanguageKt.tr(managerLanguage, str + " · " + CatalogSettingsKt.UnlockCatalogCard$lambda$0(state).getSkins() + " 套", str + " · " + CatalogSettingsKt.UnlockCatalogCard$lambda$0(state).getSkins() + " skins", str + " · " + CatalogSettingsKt.UnlockCatalogCard$lambda$0(state).getSkins() + " 件"), false, null, composer, 0, 6);
                ComposerKt.sourceInformationMarkerEnd(composer);
                composer.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer);
                ComposerKt.sourceInformationMarkerEnd(composer);
                ComposerKt.sourceInformationMarkerEnd(composer);
                composer.startReplaceGroup(-1852751100);
                if (CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getChecking()) {
                    ProgressIndicatorKt.LinearProgressIndicator-rIrjwxo(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0L, 0L, 0, 0.0f, composer, 6, 30);
                }
                composer.endReplaceGroup();
                String strLocalizedCatalogMessage = UnlockCatalogStoreKt.localizedCatalogMessage(CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getMessage(), this.$language);
                if (CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getError()) {
                    composer.startReplaceGroup(-1852744828);
                    j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composer.startReplaceGroup(-1852743640);
                    j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurface-0d7_KjU();
                }
                composer.endReplaceGroup();
                TextKt.Text--4IGK_g(strLocalizedCatalogMessage, (Modifier) null, j, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                composer.startReplaceGroup(-1852742718);
                if (CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getCheckedAt() > 0) {
                    String managerDateTime = ManagerLanguageKt.formatManagerDateTime(CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getCheckedAt(), this.$language);
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "上次检查：" + managerDateTime, "Last checked: " + managerDateTime, "最終確認：" + managerDateTime), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                }
                composer.endReplaceGroup();
                if (CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getRestartRequired()) {
                    strTr = ManagerLanguageKt.tr(this.$language, "完全退出并重新启动雀魂后载入最新清单。", "Fully exit and restart Majsoul to load the latest catalog.", "雀魂を完全終了して再起動すると最新カタログが読み込まれます。");
                } else {
                    strTr = ManagerLanguageKt.tr(this.$language, "最新清单已在游戏启动时载入。", "The latest catalog was loaded when the game started.", "最新カタログはゲーム起動時に読み込み済みです。");
                }
                TextKt.Text--4IGK_g(strTr, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                composer.startReplaceGroup(-1852716416);
                boolean zChangedInstance = composer.changedInstance(this.$context);
                final Context context = this.$context;
                Object objRememberedValue = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$UnlockCatalogCard$1$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return CatalogSettingsKt.AnonymousClass1.invoke$lambda$2$lambda$1(context);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                Function0 function0 = (Function0) objRememberedValue;
                composer.endReplaceGroup();
                boolean z = !CatalogSettingsKt.UnlockCatalogCard$lambda$0(this.$status$delegate).getChecking();
                final ManagerLanguage managerLanguage2 = this.$language;
                final State<CatalogUpdateStatus> state2 = this.$status$delegate;
                ManagerLayoutKt.ManagerButton(function0, null, z, ComposableLambdaKt.rememberComposableLambda(1077680424, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.UnlockCatalogCard.1.3
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerButton");
                        if ((i2 & 17) != 16 || !composer3.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1077680424, i2, -1, "com.yefeng.majmax.hookprobe.manager.UnlockCatalogCard.<anonymous>.<anonymous> (CatalogSettings.kt:63)");
                            }
                            TextKt.Text--4IGK_g(CatalogSettingsKt.UnlockCatalogCard$lambda$0(state2).getChecking() ? ManagerLanguageKt.tr(managerLanguage2, "正在检查清单…", "Checking catalog…", "カタログを確認中…") : ManagerLanguageKt.tr(managerLanguage2, "立即更新解锁清单", "Update unlock catalog", "カタログを今すぐ更新"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                                return;
                            }
                            return;
                        }
                        composer3.skipToGroupEnd();
                    }
                }, composer, 54), composer, 3072, 2);
                String strTr2 = ManagerLanguageKt.tr(this.$language, "清单更新说明", "How catalog updates work", "カタログ更新の仕組み");
                final ManagerLanguage managerLanguage3 = this.$language;
                ManagerLayoutKt.m3560ManagerDisclosure3IgeMak(strTr2, 0L, ComposableLambdaKt.rememberComposableLambda(1132499380, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.UnlockCatalogCard.1.4
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope columnScope2, Composer composer3, int i2) {
                        Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerDisclosure");
                        if ((i2 & 17) == 16 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1132499380, i2, -1, "com.yefeng.majmax.hookprobe.manager.UnlockCatalogCard.<anonymous>.<anonymous> (CatalogSettings.kt:67)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "每次应用启动自动检查仓库版本；有新版本时自动下载并校验。离线或检查失败会保留本地清单，不影响角色、皮肤选择和 MOD 设置。", "Checks the repository version on startup and downloads verified updates automatically. Offline or failed checks keep the local catalog and never affect your character, skin or MOD settings.", "アプリ起動時にリポジトリのバージョンを自動確認し、更新があれば検証して保存します。オフラインや確認失敗時はローカルのカタログを保持し、キャラ・スキン・MOD 設定には影響しません。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getBodySmall(), composer3, 0, 0, 65534);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                    return;
                }
                return;
            }
            composer.skipToGroupEnd();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$2$lambda$1(Context context) {
            CatalogUpdates.INSTANCE.check(context);
            return Unit.INSTANCE;
        }
    }

    public static final void GitHubConnectionCard(Composer composer, final int i) {
        Object next;
        String strTr;
        Object obj;
        String strTr2;
        Object next2;
        String prefix;
        Composer composerStartRestartGroup = composer.startRestartGroup(2031570682);
        if (i != 0 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2031570682, i, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard (CatalogSettings.kt:76)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context context = (Context) objConsume;
            ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            State stateCollectAsStateWithLifecycle = FlowExtKt.collectAsStateWithLifecycle(GitHubSpeedTests.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            composerStartRestartGroup.startReplaceGroup(-350497675);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotStateKt.mutableStateOf$default(GitHubConnection.INSTANCE.settings(context), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            MutableState mutableState = (MutableState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350495036);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = SnapshotStateKt.mutableStateOf$default(Boolean.valueOf(GitHubConnectionCard$lambda$4(mutableState).getAccelerated()), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            MutableState mutableState2 = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350492794);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                Iterator<T> it = GitHubConnection.INSTANCE.getPresets().iterator();
                do {
                    if (!it.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it.next();
                } while (!Intrinsics.areEqual(((GitHubConnection.Preset) next2).getPrefix(), GitHubConnectionCard$lambda$4(mutableState).getPrefix()));
                GitHubConnection.Preset preset = (GitHubConnection.Preset) next2;
                if (preset == null || (prefix = preset.getPrefix()) == null) {
                    prefix = StringsKt.isBlank(GitHubConnectionCard$lambda$4(mutableState).getPrefix()) ? ((GitHubConnection.Preset) CollectionsKt.first(GitHubConnection.INSTANCE.getPresets())).getPrefix() : "";
                }
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(prefix, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            MutableState mutableState3 = (MutableState) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350485671);
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                objRememberedValue4 = SnapshotStateKt.mutableStateOf$default(GitHubConnection.INSTANCE.customPrefix(context), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            MutableState mutableState4 = (MutableState) objRememberedValue4;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350482888);
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                objRememberedValue5 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            }
            MutableState mutableState5 = (MutableState) objRememberedValue5;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350481163);
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                objRememberedValue6 = SnapshotStateKt.mutableStateOf$default("", (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            MutableState mutableState6 = (MutableState) objRememberedValue6;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350479592);
            Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue7 == Composer.Companion.getEmpty()) {
                objRememberedValue7 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue7);
            }
            MutableState mutableState7 = (MutableState) objRememberedValue7;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-350477904);
            Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue8 == Composer.Companion.getEmpty()) {
                objRememberedValue8 = SnapshotStateKt.mutableStateOf$default(Long.valueOf(SystemClock.elapsedRealtime()), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue8);
            }
            MutableState mutableState8 = (MutableState) objRememberedValue8;
            composerStartRestartGroup.endReplaceGroup();
            Long lValueOf = Long.valueOf(GitHubConnectionCard$lambda$2(stateCollectAsStateWithLifecycle).getCooldownUntil());
            composerStartRestartGroup.startReplaceGroup(-350474641);
            boolean zChanged = composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle);
            CatalogSettingsKt$GitHubConnectionCard$1$1 catalogSettingsKt$GitHubConnectionCard$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChanged || catalogSettingsKt$GitHubConnectionCard$1$1RememberedValue == Composer.Companion.getEmpty()) {
                catalogSettingsKt$GitHubConnectionCard$1$1RememberedValue = new CatalogSettingsKt$GitHubConnectionCard$1$1(mutableState8, stateCollectAsStateWithLifecycle, null);
                composerStartRestartGroup.updateRememberedValue(catalogSettingsKt$GitHubConnectionCard$1$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(lValueOf, (Function2) catalogSettingsKt$GitHubConnectionCard$1$1RememberedValue, composerStartRestartGroup, 0);
            Long lValueOf2 = Long.valueOf(GitHubConnectionCard$lambda$2(stateCollectAsStateWithLifecycle).getCompletedAt());
            composerStartRestartGroup.startReplaceGroup(-350468315);
            boolean zChanged2 = composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle) | composerStartRestartGroup.changedInstance(context);
            CatalogSettingsKt$GitHubConnectionCard$2$1 catalogSettingsKt$GitHubConnectionCard$2$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChanged2 || catalogSettingsKt$GitHubConnectionCard$2$1RememberedValue == Composer.Companion.getEmpty()) {
                catalogSettingsKt$GitHubConnectionCard$2$1RememberedValue = new CatalogSettingsKt$GitHubConnectionCard$2$1(context, stateCollectAsStateWithLifecycle, mutableState, mutableState2, mutableState3, mutableState4, null);
                composerStartRestartGroup.updateRememberedValue(catalogSettingsKt$GitHubConnectionCard$2$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(lValueOf2, (Function2) catalogSettingsKt$GitHubConnectionCard$2$1RememberedValue, composerStartRestartGroup, 0);
            long jCoerceAtLeast = RangesKt.coerceAtLeast(((GitHubConnectionCard$lambda$2(stateCollectAsStateWithLifecycle).getCooldownUntil() - GitHubConnectionCard$lambda$26(mutableState8)) + ((long) 999)) / ((long) 1000), 0L);
            Iterator<T> it2 = GitHubConnection.INSTANCE.getPresets().iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!Intrinsics.areEqual(((GitHubConnection.Preset) next).getPrefix(), GitHubConnectionCard$lambda$4(mutableState).getPrefix()));
            GitHubConnection.Preset preset2 = (GitHubConnection.Preset) next;
            if (preset2 == null || (strTr = preset2.label(managerLanguage)) == null) {
                strTr = ManagerLanguageKt.tr(managerLanguage, "自定义加速地址", "Custom mirror", "カスタムミラー");
            }
            String str = strTr;
            Iterator<T> it3 = GitHubConnection.INSTANCE.getPresets().iterator();
            while (true) {
                if (!it3.hasNext()) {
                    obj = null;
                    break;
                }
                Object next3 = it3.next();
                if (Intrinsics.areEqual(((GitHubConnection.Preset) next3).getPrefix(), GitHubConnectionCard$lambda$11(mutableState3))) {
                    obj = next3;
                    break;
                }
            }
            GitHubConnection.Preset preset3 = (GitHubConnection.Preset) obj;
            if (preset3 == null || (strTr2 = preset3.label(managerLanguage)) == null) {
                strTr2 = ManagerLanguageKt.tr(managerLanguage, "自定义地址（备选）", "Custom address (fallback)", "カスタムアドレス（予備）");
            }
            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(948699931, true, new AnonymousClass3(managerLanguage, str, mutableState2, stateCollectAsStateWithLifecycle, mutableState, mutableState5, strTr2, mutableState3, mutableState4, context, mutableState6, mutableState7, jCoerceAtLeast), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$$ExternalSyntheticLambda1
                public final Object invoke(Object obj2, Object obj3) {
                    return CatalogSettingsKt.GitHubConnectionCard$lambda$32(i, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GitHubRoute GitHubConnectionCard$lambda$4(MutableState<GitHubRoute> mutableState) {
        return (GitHubRoute) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GitHubConnectionCard$lambda$7(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$8(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String GitHubConnectionCard$lambda$11(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String GitHubConnectionCard$lambda$14(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GitHubConnectionCard$lambda$17(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$18(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String GitHubConnectionCard$lambda$20(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GitHubConnectionCard$lambda$23(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$24(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final long GitHubConnectionCard$lambda$26(MutableState<Long> mutableState) {
        return ((Number) ((State) mutableState).getValue()).longValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$27(MutableState<Long> mutableState, long j) {
        mutableState.setValue(Long.valueOf(j));
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3, reason: invalid class name */
    /* JADX INFO: compiled from: CatalogSettings.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    static final class AnonymousClass3 implements Function3<ColumnScope, Composer, Integer, Unit> {
        final /* synthetic */ Context $context;
        final /* synthetic */ long $cooldownSeconds;
        final /* synthetic */ MutableState<Boolean> $enabled$delegate;
        final /* synthetic */ MutableState<Boolean> $error$delegate;
        final /* synthetic */ MutableState<Boolean> $expanded$delegate;
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ MutableState<String> $message$delegate;
        final /* synthetic */ MutableState<String> $prefix$delegate;
        final /* synthetic */ MutableState<GitHubRoute> $saved$delegate;
        final /* synthetic */ String $savedName;
        final /* synthetic */ String $selectedName;
        final /* synthetic */ MutableState<String> $source$delegate;
        final /* synthetic */ State<GitHubSpeedStatus> $speed$delegate;

        AnonymousClass3(ManagerLanguage managerLanguage, String str, MutableState<Boolean> mutableState, State<GitHubSpeedStatus> state, MutableState<GitHubRoute> mutableState2, MutableState<Boolean> mutableState3, String str2, MutableState<String> mutableState4, MutableState<String> mutableState5, Context context, MutableState<String> mutableState6, MutableState<Boolean> mutableState7, long j) {
            this.$language = managerLanguage;
            this.$savedName = str;
            this.$enabled$delegate = mutableState;
            this.$speed$delegate = state;
            this.$saved$delegate = mutableState2;
            this.$expanded$delegate = mutableState3;
            this.$selectedName = str2;
            this.$source$delegate = mutableState4;
            this.$prefix$delegate = mutableState5;
            this.$context = context;
            this.$message$delegate = mutableState6;
            this.$error$delegate = mutableState7;
            this.$cooldownSeconds = j;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX WARN: Code duplicated, block: B:90:0x0706  */
        /* JADX WARN: Code duplicated, block: B:92:0x070c  */
        /* JADX WARN: Code duplicated, block: B:93:0x0711  */
        public final void invoke(ColumnScope columnScope, Composer composer, int i) {
            boolean z;
            String error;
            String strTr;
            long j;
            long j2;
            Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
            int i2 = (i & 6) == 0 ? i | (composer.changed(columnScope) ? 4 : 2) : i;
            if ((i2 & 19) == 18 && composer.getSkipping()) {
                composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(948699931, i2, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous> (CatalogSettings.kt:109)");
            }
            Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
            Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
            ManagerLanguage managerLanguage = this.$language;
            final MutableState<Boolean> mutableState = this.$enabled$delegate;
            State<GitHubSpeedStatus> state = this.$speed$delegate;
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
            Modifier modifier = Modifier.Companion;
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifier);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor);
            } else {
                composer.useNode();
            }
            Composer composer2 = Updater.constructor-impl(composer);
            Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "GitHub 仓库加速", "GitHub mirror acceleration", "GitHub ミラー高速化"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
            boolean zGitHubConnectionCard$lambda$7 = CatalogSettingsKt.GitHubConnectionCard$lambda$7(mutableState);
            composer.startReplaceGroup(-1097534172);
            Object objRememberedValue = composer.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj) {
                        return CatalogSettingsKt.AnonymousClass3.invoke$lambda$2$lambda$1$lambda$0(mutableState, ((Boolean) obj).booleanValue());
                    }
                };
                composer.updateRememberedValue(objRememberedValue);
            }
            composer.endReplaceGroup();
            SwitchKt.Switch(zGitHubConnectionCard$lambda$7, (Function1) objRememberedValue, (Modifier) null, (Function2) null, !CatalogSettingsKt.GitHubConnectionCard$lambda$2(state).getTesting(), (SwitchColors) null, (MutableInteractionSource) null, composer, 48, 108);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            TextKt.Text--4IGK_g(CatalogSettingsKt.GitHubConnectionCard$lambda$4(this.$saved$delegate).getAccelerated() ? ManagerLanguageKt.tr(this.$language, "已保存：" + this.$savedName, "Saved: " + this.$savedName, "保存済み：" + this.$savedName) : ManagerLanguageKt.tr(this.$language, "默认直接连接 GitHub", "Direct connection to GitHub by default", "既定は GitHub へ直接接続"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
            State<GitHubSpeedStatus> state2 = this.$speed$delegate;
            final MutableState<Boolean> mutableState2 = this.$expanded$delegate;
            final String str = this.$selectedName;
            ManagerLanguage managerLanguage2 = this.$language;
            MutableState<String> mutableState3 = this.$source$delegate;
            ComposerKt.sourceInformationMarkerStart(composer, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
            Modifier modifier2 = Modifier.Companion;
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer, modifier2);
            Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor2);
            } else {
                composer.useNode();
            }
            Composer composer3 = Updater.constructor-impl(composer);
            Updater.set-impl(composer3, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            boolean z2 = !CatalogSettingsKt.GitHubConnectionCard$lambda$2(state2).getTesting();
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            composer.startReplaceGroup(-1097520249);
            Object objRememberedValue2 = composer.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$$ExternalSyntheticLambda1
                    public final Object invoke() {
                        return CatalogSettingsKt.AnonymousClass3.invoke$lambda$7$lambda$4$lambda$3(mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue2);
            }
            composer.endReplaceGroup();
            ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue2, modifierFillMaxWidth$default, z2, false, ComposableLambdaKt.rememberComposableLambda(-870460405, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$2$2
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(RowScope rowScope, Composer composer4, int i3) {
                    int i4;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                    if ((i3 & 6) == 0) {
                        i4 = i3 | (composer4.changed(rowScope) ? 4 : 2);
                    } else {
                        i4 = i3;
                    }
                    if ((i4 & 19) != 18 || !composer4.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-870460405, i4, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous>.<anonymous> (CatalogSettings.kt:119)");
                        }
                        TextKt.Text--4IGK_g(str, RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer4, 0, 0, 131068);
                        IconKt.Icon-ww6aTOc(ExpandMoreKt.getExpandMore(Icons.INSTANCE.getDefault()), (String) null, (Modifier) null, 0L, composer4, 48, 12);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer4.skipToGroupEnd();
                }
            }, composer, 54), composer, 24630, 8);
            boolean zGitHubConnectionCard$lambda$17 = CatalogSettingsKt.GitHubConnectionCard$lambda$17(mutableState2);
            composer.startReplaceGroup(-1097510840);
            Object objRememberedValue3 = composer.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$$ExternalSyntheticLambda2
                    public final Object invoke() {
                        return CatalogSettingsKt.AnonymousClass3.invoke$lambda$7$lambda$6$lambda$5(mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue3);
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenu-IlH_yew(zGitHubConnectionCard$lambda$17, (Function0) objRememberedValue3, (Modifier) null, 0L, (ScrollState) null, (PopupProperties) null, (Shape) null, 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(-1544512186, true, new CatalogSettingsKt$GitHubConnectionCard$3$2$4(managerLanguage2, mutableState3, mutableState2), composer, 54), composer, 48, 48, 2044);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.startReplaceGroup(1913898613);
            if (StringsKt.isBlank(CatalogSettingsKt.GitHubConnectionCard$lambda$11(this.$source$delegate))) {
                String strGitHubConnectionCard$lambda$14 = CatalogSettingsKt.GitHubConnectionCard$lambda$14(this.$prefix$delegate);
                boolean z3 = !CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getTesting();
                KeyboardOptions keyboardOptions = new KeyboardOptions(0, (Boolean) null, KeyboardType.INSTANCE.m2705getUriPjHm6EE(), 0, (PlatformImeOptions) null, (Boolean) null, (LocaleList) null, 123, (DefaultConstructorMarker) null);
                Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                composer.startReplaceGroup(1913900612);
                final MutableState<String> mutableState4 = this.$prefix$delegate;
                Object objRememberedValue4 = composer.rememberedValue();
                if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                    objRememberedValue4 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$$ExternalSyntheticLambda3
                        public final Object invoke(Object obj) {
                            return CatalogSettingsKt.AnonymousClass3.invoke$lambda$9$lambda$8(mutableState4, (String) obj);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue4);
                }
                composer.endReplaceGroup();
                final ManagerLanguage managerLanguage3 = this.$language;
                OutlinedTextFieldKt.OutlinedTextField(strGitHubConnectionCard$lambda$14, (Function1) objRememberedValue4, modifierFillMaxWidth$default2, z3, false, (TextStyle) null, ComposableLambdaKt.rememberComposableLambda(-1031504688, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.GitHubConnectionCard.3.4
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer4, int i3) {
                        if ((i3 & 3) == 2 && composer4.getSkipping()) {
                            composer4.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1031504688, i3, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:135)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "加速站地址（HTTPS）", "Mirror URL prefix (HTTPS)", "ミラー URL プレフィックス（HTTPS）"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer4, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), (Function2) null, (Function2) null, (Function2) null, (Function2) null, (Function2) null, (Function2) null, false, (VisualTransformation) null, keyboardOptions, (KeyboardActions) null, true, 0, 0, (MutableInteractionSource) null, (Shape) null, (TextFieldColors) null, composer, 1573296, 12779520, 0, 8224688);
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "填写 HTTPS 地址前缀，应用会在后面追加完整 GitHub 链接。", "Enter an HTTPS prefix; the full GitHub URL will be appended to it.", "HTTPS プレフィックスを入力すると、後ろに完全な GitHub URL が付加されます。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
            }
            composer.endReplaceGroup();
            composer.startReplaceGroup(1913922776);
            if (CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getTesting()) {
                z = true;
                ProgressIndicatorKt.LinearProgressIndicator-rIrjwxo(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0L, 0L, 0, 0.0f, composer, 6, 30);
            } else {
                z = true;
            }
            composer.endReplaceGroup();
            ManagerLayoutKt.ManagerActions(ComposableLambdaKt.rememberComposableLambda(-1661996703, z, new AnonymousClass5(columnScope, this.$context, this.$speed$delegate, this.$enabled$delegate, this.$source$delegate, this.$prefix$delegate, this.$saved$delegate, this.$message$delegate, this.$error$delegate, this.$language), composer, 54), ComposableLambdaKt.rememberComposableLambda(-1398299678, z, new AnonymousClass6(this.$cooldownSeconds, this.$context, this.$speed$delegate, this.$message$delegate, this.$error$delegate, this.$prefix$delegate, this.$language), composer, 54), composer, 54);
            composer.startReplaceGroup(1913964477);
            if (!StringsKt.isBlank(CatalogSettingsKt.GitHubConnectionCard$lambda$20(this.$message$delegate))) {
                String strLocalizedGitHubMessage = GitHubConnectionKt.localizedGitHubMessage(CatalogSettingsKt.GitHubConnectionCard$lambda$20(this.$message$delegate), this.$language);
                if (CatalogSettingsKt.GitHubConnectionCard$lambda$23(this.$error$delegate)) {
                    composer.startReplaceGroup(1913968442);
                    j2 = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composer.startReplaceGroup(1913969628);
                    j2 = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composer.endReplaceGroup();
                TextKt.Text--4IGK_g(strLocalizedGitHubMessage, (Modifier) null, j2, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
            }
            composer.endReplaceGroup();
            composer.startReplaceGroup(1913972209);
            if (!StringsKt.isBlank(CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getMessage())) {
                String strLocalizedSpeedMessage = GitHubSpeedTestsKt.localizedSpeedMessage(CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getMessage(), this.$language);
                if (CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getFailed()) {
                    composer.startReplaceGroup(1913976730);
                    j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composer.startReplaceGroup(1913977918);
                    j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurface-0d7_KjU();
                }
                composer.endReplaceGroup();
                TextKt.Text--4IGK_g(strLocalizedSpeedMessage, (Modifier) null, j, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
            }
            composer.endReplaceGroup();
            composer.startReplaceGroup(1913980637);
            if (CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getCompletedAt() > 0) {
                String managerDateTime = ManagerLanguageKt.formatManagerDateTime(CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getCompletedAt(), this.$language);
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "上次测速：" + managerDateTime, "Last speed test: " + managerDateTime, "最終測定：" + managerDateTime), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
            }
            composer.endReplaceGroup();
            Composer composer4 = composer;
            composer4.startReplaceGroup(1913991942);
            List<GitHubSpeedResult> results = CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getResults();
            ManagerLanguage managerLanguage4 = this.$language;
            for (GitHubSpeedResult gitHubSpeedResult : results) {
                Long latencyMs = gitHubSpeedResult.getLatencyMs();
                if (latencyMs != null) {
                    strTr = latencyMs.longValue() + " ms";
                    if (strTr == null) {
                        error = gitHubSpeedResult.getError();
                        if (error != null) {
                            strTr = GitHubSpeedTestsKt.localizedSpeedMessage(error, managerLanguage4);
                        } else {
                            strTr = ManagerLanguageKt.tr(managerLanguage4, "测试中…", "Testing…", "テスト中…");
                        }
                    }
                } else {
                    error = gitHubSpeedResult.getError();
                    if (error != null) {
                        strTr = GitHubSpeedTestsKt.localizedSpeedMessage(error, managerLanguage4);
                    } else {
                        strTr = ManagerLanguageKt.tr(managerLanguage4, "测试中…", "Testing…", "テスト中…");
                    }
                }
                String strLabel = gitHubSpeedResult.getSource().label(managerLanguage4);
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, strLabel + "：" + strTr, strLabel + ": " + strTr, strLabel + "：" + strTr), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65534);
                composer4 = composer;
                managerLanguage4 = managerLanguage4;
            }
            composer.endReplaceGroup();
            String strTr2 = ManagerLanguageKt.tr(this.$language, "加速与测速说明", "Mirror and speed-test details", "ミラーと速度測定の説明");
            final ManagerLanguage managerLanguage5 = this.$language;
            ManagerLayoutKt.m3560ManagerDisclosure3IgeMak(strTr2, 0L, ComposableLambdaKt.rememberComposableLambda(522025368, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.GitHubConnectionCard.3.8
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(ColumnScope columnScope2, Composer composer5, int i3) {
                    Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerDisclosure");
                    if ((i3 & 17) == 16 && composer5.getSkipping()) {
                        composer5.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(522025368, i3, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:182)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage5, "保存后同时用于解锁清单、更新检查和 APK 下载。优先使用所选加速源，失败后自动尝试直连 GitHub。公共加速服务由第三方提供，可按网络情况切换。", "Applies to the unlock catalog, update checks and APK downloads. The selected mirror is tried first and falls back to direct GitHub on failure. Public mirrors are third-party services.", "保存するとカタログ、更新確認、APK ダウンロードに共通適用されます。選択したミラーを優先し、失敗時は GitHub へ直接接続します。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer5, MaterialTheme.$stable).getBodySmall(), composer5, 0, 0, 65534);
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage5, "测速会比较所有预设和有效自定义地址的清单请求耗时，完成后自动启用并保存最快线路；全部失败保留原设置。两次测试至少间隔 30 秒。", "Speed testing compares catalog latency across all presets and any valid custom URL, then enables and saves the fastest route; if all fail, previous settings are kept. Minimum 30 s between tests.", "速度測定はすべてのプリセットと有効なカスタム URL の応答時間を比較し、最速の経路を自動で有効化・保存します。すべて失敗した場合は元の設定を保持します（再測定は 30 秒間隔）。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer5, MaterialTheme.$stable).getBodySmall(), composer5, 0, 0, 65534);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54), composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$2$lambda$1$lambda$0(MutableState mutableState, boolean z) {
            CatalogSettingsKt.GitHubConnectionCard$lambda$8(mutableState, z);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$7$lambda$4$lambda$3(MutableState mutableState) {
            CatalogSettingsKt.GitHubConnectionCard$lambda$18(mutableState, true);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$7$lambda$6$lambda$5(MutableState mutableState) {
            CatalogSettingsKt.GitHubConnectionCard$lambda$18(mutableState, false);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$9$lambda$8(MutableState mutableState, String str) {
            Intrinsics.checkNotNullParameter(str, "it");
            CatalogSettingsKt.GitHubConnectionCard$lambda$15(mutableState, str);
            return Unit.INSTANCE;
        }

        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$5, reason: invalid class name */
        /* JADX INFO: compiled from: CatalogSettings.kt */
        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
        static final class AnonymousClass5 implements Function3<Modifier, Composer, Integer, Unit> {
            final /* synthetic */ Context $context;
            final /* synthetic */ MutableState<Boolean> $enabled$delegate;
            final /* synthetic */ MutableState<Boolean> $error$delegate;
            final /* synthetic */ ManagerLanguage $language;
            final /* synthetic */ MutableState<String> $message$delegate;
            final /* synthetic */ MutableState<String> $prefix$delegate;
            final /* synthetic */ MutableState<GitHubRoute> $saved$delegate;
            final /* synthetic */ MutableState<String> $source$delegate;
            final /* synthetic */ State<GitHubSpeedStatus> $speed$delegate;
            final /* synthetic */ ColumnScope $this_ManagerCard;

            AnonymousClass5(ColumnScope columnScope, Context context, State<GitHubSpeedStatus> state, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<String> mutableState3, MutableState<GitHubRoute> mutableState4, MutableState<String> mutableState5, MutableState<Boolean> mutableState6, ManagerLanguage managerLanguage) {
                this.$this_ManagerCard = columnScope;
                this.$context = context;
                this.$speed$delegate = state;
                this.$enabled$delegate = mutableState;
                this.$source$delegate = mutableState2;
                this.$prefix$delegate = mutableState3;
                this.$saved$delegate = mutableState4;
                this.$message$delegate = mutableState5;
                this.$error$delegate = mutableState6;
                this.$language = managerLanguage;
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
                jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r6v4 ??, still in use, count: 1, list:
                  (r6v4 ?? I:java.lang.Object) from 0x0081: INVOKE (r18v0 ?? I:androidx.compose.runtime.Composer), (r6v4 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:198)
                	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
                	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
                	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
                	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
                	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
                	at jadx.core.dex.visitors.ConstructorVisitor.visit(ConstructorVisitor.java:42)
                */
            public final void invoke(
            /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
                jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r6v4 ??, still in use, count: 1, list:
                  (r6v4 ?? I:java.lang.Object) from 0x0081: INVOKE (r18v0 ?? I:androidx.compose.runtime.Composer), (r6v4 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:198)
                	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
                	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
                	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
                	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
                	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
                */
            /*  JADX ERROR: Method generation error
                jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r17v0 ??
                	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
                	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:215)
                	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:150)
                	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:415)
                	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                */

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit invoke$lambda$5$lambda$4(ColumnScope columnScope, Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, MutableState mutableState4, MutableState mutableState5, MutableState mutableState6) {
                Object objM3584constructorimpl;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    GitHubConnection gitHubConnection = GitHubConnection.INSTANCE;
                    boolean zGitHubConnectionCard$lambda$7 = CatalogSettingsKt.GitHubConnectionCard$lambda$7(mutableState);
                    String strGitHubConnectionCard$lambda$11 = CatalogSettingsKt.GitHubConnectionCard$lambda$11(mutableState2);
                    if (StringsKt.isBlank(strGitHubConnectionCard$lambda$11)) {
                        strGitHubConnectionCard$lambda$11 = CatalogSettingsKt.GitHubConnectionCard$lambda$14(mutableState3);
                    }
                    gitHubConnection.save(context, zGitHubConnectionCard$lambda$7, strGitHubConnectionCard$lambda$11, CatalogSettingsKt.GitHubConnectionCard$lambda$14(mutableState3));
                    objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
                    CatalogSettingsKt.GitHubConnectionCard$lambda$5(mutableState4, GitHubConnection.INSTANCE.settings(context));
                    CatalogSettingsKt.GitHubConnectionCard$lambda$21(mutableState5, "连接设置已保存，下次检查和下载时使用");
                    CatalogSettingsKt.GitHubConnectionCard$lambda$24(mutableState6, false);
                }
                Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
                if (thM3587exceptionOrNullimpl != null) {
                    String message = thM3587exceptionOrNullimpl.getMessage();
                    if (message == null) {
                        message = "地址无效";
                    }
                    CatalogSettingsKt.GitHubConnectionCard$lambda$21(mutableState5, message);
                    CatalogSettingsKt.GitHubConnectionCard$lambda$24(mutableState6, true);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$6, reason: invalid class name */
        /* JADX INFO: compiled from: CatalogSettings.kt */
        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
        static final class AnonymousClass6 implements Function3<Modifier, Composer, Integer, Unit> {
            final /* synthetic */ Context $context;
            final /* synthetic */ long $cooldownSeconds;
            final /* synthetic */ MutableState<Boolean> $error$delegate;
            final /* synthetic */ ManagerLanguage $language;
            final /* synthetic */ MutableState<String> $message$delegate;
            final /* synthetic */ MutableState<String> $prefix$delegate;
            final /* synthetic */ State<GitHubSpeedStatus> $speed$delegate;

            AnonymousClass6(long j, Context context, State<GitHubSpeedStatus> state, MutableState<String> mutableState, MutableState<Boolean> mutableState2, MutableState<String> mutableState3, ManagerLanguage managerLanguage) {
                this.$cooldownSeconds = j;
                this.$context = context;
                this.$speed$delegate = state;
                this.$message$delegate = mutableState;
                this.$error$delegate = mutableState2;
                this.$prefix$delegate = mutableState3;
                this.$language = managerLanguage;
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(Modifier modifier, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(modifier, "modifier");
                if ((i & 6) == 0) {
                    i |= composer.changed(modifier) ? 4 : 2;
                }
                if ((i & 19) == 18 && composer.getSkipping()) {
                    composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1398299678, i, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:153)");
                }
                boolean z = !CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getTesting() && this.$cooldownSeconds == 0;
                composer.startReplaceGroup(-1097444845);
                boolean zChangedInstance = composer.changedInstance(this.$context);
                final Context context = this.$context;
                final MutableState<String> mutableState = this.$message$delegate;
                final MutableState<Boolean> mutableState2 = this.$error$delegate;
                final MutableState<String> mutableState3 = this.$prefix$delegate;
                Object objRememberedValue = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$6$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return CatalogSettingsKt.AnonymousClass3.AnonymousClass6.invoke$lambda$1$lambda$0(context, mutableState, mutableState2, mutableState3);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                final ManagerLanguage managerLanguage = this.$language;
                final long j = this.$cooldownSeconds;
                final State<GitHubSpeedStatus> state = this.$speed$delegate;
                ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue, modifier, z, false, ComposableLambdaKt.rememberComposableLambda(137109964, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.GitHubConnectionCard.3.6.2
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                        String strTr;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                        if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(137109964, i2, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous>.<anonymous> (CatalogSettings.kt:157)");
                            }
                            if (CatalogSettingsKt.GitHubConnectionCard$lambda$2(state).getTesting()) {
                                strTr = ManagerLanguageKt.tr(managerLanguage, "正在测速…", "Testing…", "測定中…");
                            } else {
                                long j2 = j;
                                if (j2 > 0) {
                                    strTr = ManagerLanguageKt.tr(managerLanguage, j2 + " 秒后可重测", "Retry in " + j + "s", j + "秒後に再測定");
                                } else {
                                    strTr = ManagerLanguageKt.tr(managerLanguage, "测速并自动选择", "Test & auto-select", "速度測定して自動選択");
                                }
                            }
                            TextKt.Text--4IGK_g(strTr, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                                return;
                            }
                            return;
                        }
                        composer2.skipToGroupEnd();
                    }
                }, composer, 54), composer, ((i << 3) & 112) | 24576, 8);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit invoke$lambda$1$lambda$0(Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3) {
                CatalogSettingsKt.GitHubConnectionCard$lambda$21(mutableState, "");
                CatalogSettingsKt.GitHubConnectionCard$lambda$24(mutableState2, false);
                GitHubSpeedTests.INSTANCE.start(context, CatalogSettingsKt.GitHubConnectionCard$lambda$14(mutableState3));
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CatalogUpdateStatus UnlockCatalogCard$lambda$0(State<CatalogUpdateStatus> state) {
        return (CatalogUpdateStatus) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GitHubSpeedStatus GitHubConnectionCard$lambda$2(State<GitHubSpeedStatus> state) {
        return (GitHubSpeedStatus) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$5(MutableState<GitHubRoute> mutableState, GitHubRoute gitHubRoute) {
        mutableState.setValue(gitHubRoute);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$15(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GitHubConnectionCard$lambda$21(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }
}
