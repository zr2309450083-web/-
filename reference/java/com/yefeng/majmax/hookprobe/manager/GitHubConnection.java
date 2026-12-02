package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;
import com.google.common.net.HttpHeaders;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URI;
import java.net.URL;
import java.net.URLConnection;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: GitHubConnection.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001:\u00014B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\f\u001a\u00020\rJ*\u0010\u0010\u001a\u00020\u00112\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00052\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0005J\u001f\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00052\b\u0010\u0018\u001a\u0004\u0018\u00010\u0005H\u0000¢\u0006\u0002\b\u0019J*\u0010\u001a\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\u00052\b\b\u0002\u0010\u001c\u001a\u00020\u00052\b\b\u0002\u0010\u001d\u001a\u00020\u001eJA\u0010\u001f\u001a\u0002H \"\u0004\b\u0000\u0010 2\u0006\u0010!\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u00052\u001a\u0010\"\u001a\u0016\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u0002H 0#H\u0000¢\u0006\u0004\b$\u0010%J\u001d\u0010&\u001a\u00020\u00052\u0006\u0010'\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0000¢\u0006\u0002\b(J;\u0010\"\u001a\u00020\u00052\u0006\u0010'\u001a\u00020\u00052\u0006\u0010\u001c\u001a\u00020\u00052\u0006\u0010\u001d\u001a\u00020\u001e2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010)\u001a\u0004\u0018\u00010*H\u0002¢\u0006\u0002\u0010+J\u0016\u0010,\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\u0005JL\u0010-\u001a\u00020\u00112\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010.\u001a\u00020/2\u0018\u00100\u001a\u0014\u0012\u0004\u0012\u00020*\u0012\u0004\u0012\u00020*\u0012\u0004\u0012\u00020\u00110#2\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u00020/\u0012\u0004\u0012\u00020\u001102J<\u00103\u001a\u00020\u00112\u0006\u0010'\u001a\u00020\u00052\b\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u0006\u0010.\u001a\u00020/2\u0018\u00100\u001a\u0014\u0012\u0004\u0012\u00020*\u0012\u0004\u0012\u00020*\u0012\u0004\u0012\u00020\u00110#H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u00065"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection;", "", "<init>", "()V", "PREFS", "", "presets", "", "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;", "getPresets", "()Ljava/util/List;", "customPrefix", "context", "Landroid/content/Context;", "settings", "Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;", "save", "", "enabled", "", "prefix", "isOrigin", "value", "allowedRedirect", "proxy", "allowedRedirect$MajsoulHookProbe_arm64Release", "requestJson", HttpHeaders.ReferrerPolicyValues.ORIGIN, "accept", "limit", "", "requestWithFallback", "T", "route", "read", "Lkotlin/Function2;", "requestWithFallback$MajsoulHookProbe_arm64Release", "(Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "probeJson", "url", "probeJson$MajsoulHookProbe_arm64Release", "deadline", "", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Long;)Ljava/lang/String;", "downloadUrl", "downloadApk", "target", "Ljava/io/File;", NotificationCompat.CATEGORY_PROGRESS, "validate", "Lkotlin/Function1;", "streamApk", "Preset", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GitHubConnection {
    private static final String PREFS = "github-connection";
    public static final GitHubConnection INSTANCE = new GitHubConnection();
    private static final List<Preset> presets = CollectionsKt.listOf(new Preset[]{new Preset("GH-Proxy · gh-proxy.com", "https://gh-proxy.com/"), new Preset("LLKK · gh.llkk.cc", "https://gh.llkk.cc/"), new Preset("GHFast · ghfast.top", "https://ghfast.top/"), new Preset("GH-Proxy 备用 · gh-proxy.org", "https://gh-proxy.org/"), new Preset("iSteed · cors.isteed.cc", "https://cors.isteed.cc/")});
    public static final int $stable = 8;

    private GitHubConnection() {
    }

    /* JADX INFO: compiled from: GitHubConnection.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u000e\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\fJ\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;", "", "name", "", "prefix", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getPrefix", "label", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Preset {
        public static final int $stable = 0;
        private final String name;
        private final String prefix;

        public static /* synthetic */ Preset copy$default(Preset preset, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = preset.name;
            }
            if ((i & 2) != 0) {
                str2 = preset.prefix;
            }
            return preset.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getPrefix() {
            return this.prefix;
        }

        public final Preset copy(String name, String prefix) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(prefix, "prefix");
            return new Preset(name, prefix);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Preset)) {
                return false;
            }
            Preset preset = (Preset) other;
            return Intrinsics.areEqual(this.name, preset.name) && Intrinsics.areEqual(this.prefix, preset.prefix);
        }

        public int hashCode() {
            return (this.name.hashCode() * 31) + this.prefix.hashCode();
        }

        public String toString() {
            return "Preset(name=" + this.name + ", prefix=" + this.prefix + ")";
        }

        public Preset(String str, String str2) {
            Intrinsics.checkNotNullParameter(str, "name");
            Intrinsics.checkNotNullParameter(str2, "prefix");
            this.name = str;
            this.prefix = str2;
        }

        public final String getName() {
            return this.name;
        }

        public final String getPrefix() {
            return this.prefix;
        }

        public final String label(ManagerLanguage language) {
            Intrinsics.checkNotNullParameter(language, "language");
            String strTranslate = GitHubConnectionKt.githubCopy.translate(this.name, language);
            return strTranslate == null ? this.name : strTranslate;
        }
    }

    public final List<Preset> getPresets() {
        return presets;
    }

    public final String customPrefix(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        String str = null;
        String string = context.getSharedPreferences(PREFS, 0).getString("custom-prefix", null);
        if (string != null) {
            return string;
        }
        String prefix = settings(context).getPrefix();
        List<Preset> list = presets;
        if ((list instanceof Collection) && list.isEmpty()) {
            str = prefix;
        } else {
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                if (Intrinsics.areEqual(((Preset) it.next()).getPrefix(), prefix)) {
                }
            }
            str = prefix;
        }
        return str == null ? "" : str;
    }

    public final GitHubRoute settings(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        boolean z = sharedPreferences.getBoolean("accelerated", false);
        String string = sharedPreferences.getString("prefix", "");
        String str = string != null ? string : "";
        if (z) {
            try {
                Result.Companion companion = Result.INSTANCE;
                GitHubConnection gitHubConnection = this;
                objM3584constructorimpl = Result.m3584constructorimpl(GitHubRoute.INSTANCE.validatePrefix(str));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
                return new GitHubRoute(true, str);
            }
        }
        return new GitHubRoute(false, str);
    }

    public static /* synthetic */ void save$default(GitHubConnection gitHubConnection, Context context, boolean z, String str, String str2, int i, Object obj) {
        if ((i & 8) != 0) {
            str2 = null;
        }
        gitHubConnection.save(context, z, str, str2);
    }

    public final void save(Context context, boolean enabled, String prefix, String customPrefix) {
        Object objM3584constructorimpl;
        String strValidatePrefix;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(prefix, "prefix");
        if (enabled && StringsKt.isBlank(prefix)) {
            throw new IllegalArgumentException("请先填写加速地址".toString());
        }
        if (enabled) {
            strValidatePrefix = GitHubRoute.INSTANCE.validatePrefix(prefix);
        } else {
            try {
                Result.Companion companion = Result.INSTANCE;
                GitHubConnection gitHubConnection = this;
                objM3584constructorimpl = Result.m3584constructorimpl(GitHubRoute.INSTANCE.validatePrefix(prefix));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                objM3584constructorimpl = "";
            }
            strValidatePrefix = (String) objM3584constructorimpl;
        }
        SharedPreferences.Editor editorPutString = context.getSharedPreferences(PREFS, 0).edit().putBoolean("accelerated", enabled).putString("prefix", strValidatePrefix);
        if (customPrefix != null) {
            editorPutString.putString("custom-prefix", StringsKt.trim(customPrefix).toString());
        } else if (!StringsKt.isBlank(strValidatePrefix)) {
            List<Preset> list = presets;
            if ((list instanceof Collection) && list.isEmpty()) {
                editorPutString.putString("custom-prefix", strValidatePrefix);
            } else {
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((Preset) it.next()).getPrefix(), strValidatePrefix)) {
                    }
                }
                editorPutString.putString("custom-prefix", strValidatePrefix);
            }
        }
        editorPutString.apply();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x007a  */
    public final boolean isOrigin(String value) {
        Object objM3584constructorimpl;
        boolean z;
        Intrinsics.checkNotNullParameter(value, "value");
        try {
            Result.Companion companion = Result.INSTANCE;
            GitHubConnection gitHubConnection = this;
            URI uri = new URI(value);
            String host = uri.getHost();
            if (host != null) {
                String lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    if (Intrinsics.areEqual(uri.getScheme(), "https") && uri.getRawUserInfo() == null && uri.getRawFragment() == null) {
                        z = true;
                        if (!CollectionsKt.listOf(new Integer[]{-1, 443}).contains(Integer.valueOf(uri.getPort())) || (!Intrinsics.areEqual(lowerCase, "github.com") && !Intrinsics.areEqual(lowerCase, "api.github.com") && !StringsKt.endsWith$default(lowerCase, ".githubusercontent.com", false, 2, (Object) null))) {
                            z = false;
                        }
                    } else {
                        z = false;
                    }
                    objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(z));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                    objM3584constructorimpl = false;
                }
                return ((Boolean) objM3584constructorimpl).booleanValue();
            }
            return false;
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final boolean allowedRedirect$MajsoulHookProbe_arm64Release(String value, String proxy) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(value, "value");
        boolean z = true;
        if (isOrigin(value)) {
            return true;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            GitHubConnection gitHubConnection = this;
            URI uri = new URI(value);
            if (proxy == null) {
                return false;
            }
            URI uri2 = new URI(proxy);
            if (!Intrinsics.areEqual(uri.getScheme(), "https") || uri.getRawUserInfo() != null || uri.getRawFragment() != null || !StringsKt.equals(uri.getHost(), uri2.getHost(), true) || uri.getPort() != uri2.getPort()) {
                z = false;
            }
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(z));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = false;
        }
        return ((Boolean) objM3584constructorimpl).booleanValue();
    }

    public static /* synthetic */ String requestJson$default(GitHubConnection gitHubConnection, Context context, String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            str2 = "application/json";
        }
        if ((i2 & 8) != 0) {
            i = 2097152;
        }
        return gitHubConnection.requestJson(context, str, str2, i);
    }

    public final String requestJson(Context context, String origin, final String accept, final int limit) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        Intrinsics.checkNotNullParameter(accept, "accept");
        return (String) requestWithFallback$MajsoulHookProbe_arm64Release(settings(context), origin, new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.GitHubConnection$$ExternalSyntheticLambda0
            public final Object invoke(Object obj, Object obj2) {
                return GitHubConnection.requestJson$lambda$8(accept, limit, (String) obj, (String) obj2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String requestJson$lambda$8(String str, int i, String str2, String str3) {
        Intrinsics.checkNotNullParameter(str2, "url");
        String str4 = read$default(INSTANCE, str2, str, i, str3, null, 16, null);
        Character chFirstOrNull = StringsKt.firstOrNull(StringsKt.trimStart(str4).toString());
        if (chFirstOrNull != null && chFirstOrNull.charValue() == '{') {
            new JSONObject(str4);
        } else {
            if (chFirstOrNull == null || chFirstOrNull.charValue() != '[') {
                throw new IllegalStateException("下载内容不是 JSON 清单".toString());
            }
            new JSONArray(str4);
        }
        return str4;
    }

    public final <T> T requestWithFallback$MajsoulHookProbe_arm64Release(GitHubRoute route, String origin, Function2<? super String, ? super String, ? extends T> read) {
        Intrinsics.checkNotNullParameter(route, "route");
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        Intrinsics.checkNotNullParameter(read, "read");
        Iterator<String> it = route.urls(origin).iterator();
        Exception e = null;
        while (it.hasNext()) {
            String next = it.next();
            try {
                return (T) read.invoke(next, Intrinsics.areEqual(next, origin) ? null : route.getPrefix());
            } catch (CancellationException e2) {
                throw e2;
            } catch (Exception e3) {
                e = e3;
            }
        }
        throw new IllegalStateException("无法连接 GitHub 更新源，请检查网络或加速设置", e);
    }

    public final String probeJson$MajsoulHookProbe_arm64Release(String url, String proxy) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(proxy, "proxy");
        return read(url, "application/json", 16384, proxy, Long.valueOf(SystemClock.elapsedRealtime() + ((long) 8000)));
    }

    static /* synthetic */ String read$default(GitHubConnection gitHubConnection, String str, String str2, int i, String str3, Long l, int i2, Object obj) {
        if ((i2 & 16) != 0) {
            l = null;
        }
        return gitHubConnection.read(str, str2, i, str3, l);
    }

    private static final int read$remaining(Long l) throws SocketTimeoutException {
        if (l == null) {
            return 8000;
        }
        long jLongValue = l.longValue() - SystemClock.elapsedRealtime();
        if (jLongValue <= 0) {
            throw new SocketTimeoutException("请求超时");
        }
        return (int) RangesKt.coerceAtMost(jLongValue, 8000L);
    }

    private final String read(String url, String accept, int limit, String proxy, Long deadline) throws IOException {
        String strUtf8;
        for (int i = 0; i < 6; i++) {
            if (!INSTANCE.allowedRedirect$MajsoulHookProbe_arm64Release(url, proxy)) {
                throw new IllegalArgumentException("更新源跳转到不受支持的地址".toString());
            }
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(read$remaining(deadline));
            httpURLConnection.setReadTimeout(read$remaining(deadline));
            httpURLConnection.setInstanceFollowRedirects(false);
            if (deadline != null) {
                httpURLConnection.setUseCaches(false);
            }
            httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT, accept);
            httpURLConnection.setRequestProperty(HttpHeaders.USER_AGENT, "MajsoulMax-Hook/0.9.8");
            try {
                int responseCode = httpURLConnection.getResponseCode();
                if (deadline != null) {
                    read$remaining(deadline);
                }
                if (!CollectionsKt.listOf(new Integer[]{301, 302, 303, 307, 308}).contains(Integer.valueOf(responseCode))) {
                    if (200 > responseCode || responseCode >= 300) {
                        throw new IllegalStateException(("更新源返回 HTTP " + responseCode).toString());
                    }
                    if (httpURLConnection.getContentLengthLong() > limit) {
                        throw new IllegalArgumentException("下载内容超过大小限制".toString());
                    }
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        InputStream inputStream2 = inputStream;
                        if (deadline == null) {
                            strUtf8 = UnlockCatalogData.utf8(UnlockCatalogData.readBounded(inputStream2, limit));
                        } else {
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            byte[] bArr = new byte[4096];
                            while (true) {
                                httpURLConnection.setReadTimeout(read$remaining(deadline));
                                int i2 = inputStream2.read(bArr);
                                read$remaining(deadline);
                                if (i2 != -1) {
                                    if (byteArrayOutputStream.size() + i2 > limit) {
                                        throw new IllegalArgumentException("下载内容超过大小限制".toString());
                                    }
                                    byteArrayOutputStream.write(bArr, 0, i2);
                                } else {
                                    strUtf8 = UnlockCatalogData.utf8(byteArrayOutputStream.toByteArray());
                                    break;
                                }
                            }
                        }
                        CloseableKt.closeFinally(inputStream, (Throwable) null);
                        Intrinsics.checkNotNullExpressionValue(strUtf8, "use(...)");
                        httpURLConnection.disconnect();
                        return strUtf8;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(inputStream, th);
                            throw th2;
                        }
                    }
                }
                String headerField = httpURLConnection.getHeaderField(HttpHeaders.LOCATION);
                if (headerField == null) {
                    throw new IllegalStateException("更新源跳转地址为空".toString());
                }
                url = new URI(url).resolve(headerField).toASCIIString();
                httpURLConnection.disconnect();
            } catch (Throwable th3) {
                httpURLConnection.disconnect();
                throw th3;
            }
        }
        throw new IllegalStateException("更新源跳转次数过多".toString());
    }

    public final String downloadUrl(Context context, String origin) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        return (String) CollectionsKt.first(settings(context).urls(origin));
    }

    public final void downloadApk(Context context, String origin, final File target, final Function2<? super Long, ? super Long, Unit> progress, final Function1<? super File, Unit> validate) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        Intrinsics.checkNotNullParameter(target, "target");
        Intrinsics.checkNotNullParameter(progress, NotificationCompat.CATEGORY_PROGRESS);
        Intrinsics.checkNotNullParameter(validate, "validate");
        requestWithFallback$MajsoulHookProbe_arm64Release(settings(context), origin, new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.GitHubConnection$$ExternalSyntheticLambda1
            public final Object invoke(Object obj, Object obj2) {
                return GitHubConnection.downloadApk$lambda$17(target, progress, validate, (String) obj, (String) obj2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit downloadApk$lambda$17(File file, Function2 function2, Function1 function1, String str, String str2) throws IOException {
        Intrinsics.checkNotNullParameter(str, "url");
        file.delete();
        INSTANCE.streamApk(str, str2, file, function2);
        function1.invoke(file);
        return Unit.INSTANCE;
    }

    private final void streamApk(String url, String proxy, File target, Function2<? super Long, ? super Long, Unit> progress) throws IOException {
        String aSCIIString = url;
        for (int i = 0; i < 6; i++) {
            progress.invoke(0L, 0L);
            if (!INSTANCE.allowedRedirect$MajsoulHookProbe_arm64Release(aSCIIString, proxy)) {
                throw new IllegalArgumentException("安装包跳转到不受支持的地址".toString());
            }
            URLConnection uRLConnectionOpenConnection = new URL(aSCIIString).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT, "application/octet-stream");
            httpURLConnection.setRequestProperty(HttpHeaders.ACCEPT_ENCODING, "identity");
            httpURLConnection.setRequestProperty(HttpHeaders.USER_AGENT, "MajsoulMax-Hook/0.9.8");
            try {
                int responseCode = httpURLConnection.getResponseCode();
                if (CollectionsKt.listOf(new Integer[]{301, 302, 303, 307, 308}).contains(Integer.valueOf(responseCode))) {
                    URI uri = new URI(aSCIIString);
                    String headerField = httpURLConnection.getHeaderField(HttpHeaders.LOCATION);
                    if (headerField == null) {
                        throw new IllegalStateException("安装包跳转地址为空".toString());
                    }
                    aSCIIString = uri.resolve(headerField).toASCIIString();
                    httpURLConnection.disconnect();
                } else {
                    if (responseCode != 200) {
                        throw new IllegalStateException(("安装包下载返回 HTTP " + responseCode).toString());
                    }
                    long contentLengthLong = httpURLConnection.getContentLengthLong();
                    if (contentLengthLong > 536870912) {
                        throw new IllegalArgumentException("安装包超过 512 MiB 限制".toString());
                    }
                    Ref.LongRef longRef = new Ref.LongRef();
                    InputStream inputStream = httpURLConnection.getInputStream();
                    try {
                        InputStream inputStream2 = inputStream;
                        OutputStream fileOutputStream = new FileOutputStream(target);
                        BufferedOutputStream bufferedOutputStream = fileOutputStream instanceof BufferedOutputStream ? (BufferedOutputStream) fileOutputStream : new BufferedOutputStream(fileOutputStream, 8192);
                        try {
                            BufferedOutputStream bufferedOutputStream2 = bufferedOutputStream;
                            byte[] bArr = new byte[65536];
                            while (true) {
                                int i2 = inputStream2.read(bArr);
                                if (i2 >= 0) {
                                    longRef.element += (long) i2;
                                    if (longRef.element > 536870912) {
                                        throw new IllegalArgumentException("安装包超过 512 MiB 限制".toString());
                                    }
                                    progress.invoke(Long.valueOf(longRef.element), Long.valueOf(RangesKt.coerceAtLeast(contentLengthLong, 0L)));
                                    bufferedOutputStream2.write(bArr, 0, i2);
                                } else {
                                    Unit unit = Unit.INSTANCE;
                                    CloseableKt.closeFinally(bufferedOutputStream, (Throwable) null);
                                    Unit unit2 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(inputStream, (Throwable) null);
                                    if (longRef.element <= 0 || (contentLengthLong >= 0 && contentLengthLong != longRef.element)) {
                                        throw new IllegalStateException("安装包下载不完整，请重试".toString());
                                    }
                                    httpURLConnection.disconnect();
                                    return;
                                }
                            }
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(bufferedOutputStream, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(inputStream, th3);
                            throw th4;
                        }
                    }
                }
            } catch (Throwable th5) {
                httpURLConnection.disconnect();
                throw th5;
            }
        }
        throw new IllegalStateException("安装包跳转次数过多".toString());
    }
}
