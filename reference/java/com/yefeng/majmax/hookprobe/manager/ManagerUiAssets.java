package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.ImageDecoder;
import android.util.LruCache;
import androidx.compose.ui.graphics.AndroidImageBitmap_androidKt;
import androidx.compose.ui.graphics.ImageBitmap;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.yefeng.majmax.hookprobe.R;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;

/* JADX INFO: compiled from: ManagerUiAssets.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0000\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\n\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000b\u001a\u00020\u0006J\u0016\u0010\f\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\u0006J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0010\u001a\u00020\tJ\u001c\u0010\u0011\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u000e2\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\t0\u0013R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerUiAssets;", "", "<init>", "()V", "logos", "Landroid/util/LruCache;", "", "Landroidx/compose/ui/graphics/ImageBitmap;", "licenses", "", "cachedLogo", "pixels", "loadLogo", "context", "Landroid/content/Context;", "cachedLicense", "key", "loadLicense", "paths", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerUiAssets {
    public static final ManagerUiAssets INSTANCE = new ManagerUiAssets();
    private static final LruCache<Integer, ImageBitmap> logos = new LruCache<>(4);
    private static final LruCache<String, String> licenses = new LruCache<>(4);
    public static final int $stable = 8;

    private ManagerUiAssets() {
    }

    public final ImageBitmap cachedLogo(int pixels) {
        return logos.get(Integer.valueOf(RangesKt.coerceIn(pixels, 1, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP)));
    }

    public final synchronized ImageBitmap loadLogo(Context context, int pixels) {
        Intrinsics.checkNotNullParameter(context, "context");
        final int iCoerceIn = RangesKt.coerceIn(pixels, 1, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
        LruCache<Integer, ImageBitmap> lruCache = logos;
        ImageBitmap imageBitmap = lruCache.get(Integer.valueOf(iCoerceIn));
        if (imageBitmap != null) {
            return imageBitmap;
        }
        ImageDecoder.Source sourceCreateSource = ImageDecoder.createSource(context.getResources(), R.drawable.app_logo);
        Intrinsics.checkNotNullExpressionValue(sourceCreateSource, "createSource(...)");
        Bitmap bitmapDecodeBitmap = ImageDecoder.decodeBitmap(sourceCreateSource, new ImageDecoder.OnHeaderDecodedListener() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerUiAssets$$ExternalSyntheticLambda0
            @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
            public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                ManagerUiAssets.loadLogo$lambda$1(iCoerceIn, imageDecoder, imageInfo, source);
            }
        });
        Intrinsics.checkNotNullExpressionValue(bitmapDecodeBitmap, "decodeBitmap(...)");
        ImageBitmap imageBitmapAsImageBitmap = AndroidImageBitmap_androidKt.asImageBitmap(bitmapDecodeBitmap);
        lruCache.put(Integer.valueOf(iCoerceIn), imageBitmapAsImageBitmap);
        return imageBitmapAsImageBitmap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void loadLogo$lambda$1(int i, ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        Intrinsics.checkNotNullParameter(imageDecoder, "decoder");
        Intrinsics.checkNotNullParameter(imageInfo, "info");
        Intrinsics.checkNotNullParameter(source, "<unused var>");
        float fMax = i / Math.max(imageInfo.getSize().getWidth(), imageInfo.getSize().getHeight());
        imageDecoder.setTargetSize(RangesKt.coerceAtLeast(MathKt.roundToInt(imageInfo.getSize().getWidth() * fMax), 1), RangesKt.coerceAtLeast(MathKt.roundToInt(imageInfo.getSize().getHeight() * fMax), 1));
        imageDecoder.setAllocator(1);
    }

    public final String cachedLicense(String key) {
        Intrinsics.checkNotNullParameter(key, "key");
        return licenses.get(key);
    }

    public final String loadLicense(final Context context, List<String> paths) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(paths, "paths");
        List<String> list = paths;
        String strJoinToString$default = CollectionsKt.joinToString$default(list, "|", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
        LruCache<String, String> lruCache = licenses;
        String str = lruCache.get(strJoinToString$default);
        if (str != null) {
            return str;
        }
        String strJoinToString$default2 = CollectionsKt.joinToString$default(list, "\n\n", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerUiAssets$$ExternalSyntheticLambda1
            public final Object invoke(Object obj) {
                return ManagerUiAssets.loadLicense$lambda$5(context, (String) obj);
            }
        }, 30, (Object) null);
        lruCache.put(strJoinToString$default, strJoinToString$default2);
        return strJoinToString$default2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence loadLicense$lambda$5(Context context, String str) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(str, "name");
        try {
            Result.Companion companion = Result.INSTANCE;
            InputStream inputStreamOpen = context.getAssets().open(str);
            Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
            Reader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                objM3584constructorimpl = Result.m3584constructorimpl(text);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th3));
        }
        Object obj = str;
        if (!Result.m3590isFailureimpl(objM3584constructorimpl)) {
            obj = objM3584constructorimpl;
        }
        return (CharSequence) obj;
    }
}
