package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.core.view.GravityCompat;
import com.google.common.net.HttpHeaders;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.helper.GameMenuText;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiFloatingWindow.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u009c\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b(\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b2\n\u0002\u0018\u0002\n\u0002\b0\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0010\u0006\n\u0002\b\u000b\n\u0002\u0010\f\n\u0002\b\u0004\b\u0001\u0018\u00002\u00020\u0001BO\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0014\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\t\u0012\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0005¢\u0006\u0004\b\r\u0010\u000eJ\u0012\u0010\u008d\u0001\u001a\u00020\u00062\u0007\u0010\u008e\u0001\u001a\u00020\nH\u0002J\u0007\u0010\u008f\u0001\u001a\u00020\u0006J\t\u0010\u0090\u0001\u001a\u00020\nH\u0002J\u0010\u0010\u0091\u0001\u001a\u00020\u00062\u0007\u0010\u0092\u0001\u001a\u00020*J\u0007\u0010\u0093\u0001\u001a\u00020\u0006J\u0007\u0010\u0094\u0001\u001a\u00020\u0006J\u0010\u0010\u0095\u0001\u001a\u00020\u00062\u0007\u0010\u0092\u0001\u001a\u00020'J\u0010\u0010\u0096\u0001\u001a\u00020\u00062\u0007\u0010\u0092\u0001\u001a\u00020\fJ\u0010\u0010\u0097\u0001\u001a\u00020\u00062\u0007\u0010\u0098\u0001\u001a\u00020[J\t\u0010\u0099\u0001\u001a\u00020\u0006H\u0002J\t\u0010\u009a\u0001\u001a\u00020qH\u0002J(\u0010\u009b\u0001\u001a\u00020b2\u0007\u0010\u009c\u0001\u001a\u00020b2\t\b\u0002\u0010\u009d\u0001\u001a\u00020b2\t\b\u0002\u0010\u009e\u0001\u001a\u00020bH\u0002J$\u0010\u009f\u0001\u001a\u00020b2\u0007\u0010\u009c\u0001\u001a\u00020b2\u0007\u0010\u009d\u0001\u001a\u00020b2\u0007\u0010\u009e\u0001\u001a\u00020bH\u0002J\u0007\u0010 \u0001\u001a\u00020\nJ\u0012\u0010¡\u0001\u001a\u00020\u00182\u0007\u0010\u0092\u0001\u001a\u00020\u0018H\u0002J\t\u0010¢\u0001\u001a\u00020\u0018H\u0002J\t\u0010£\u0001\u001a\u00020\u0018H\u0002J\t\u0010¤\u0001\u001a\u00020\nH\u0002J\t\u0010¥\u0001\u001a\u00020\nH\u0002J\t\u0010¦\u0001\u001a\u00020\nH\u0002J\t\u0010§\u0001\u001a\u00020bH\u0002J\t\u0010¨\u0001\u001a\u00020\u0018H\u0002J\t\u0010©\u0001\u001a\u00020bH\u0002J\t\u0010ª\u0001\u001a\u00020bH\u0002J\t\u0010«\u0001\u001a\u00020bH\u0002J\u0012\u0010¬\u0001\u001a\u00020b2\u0007\u0010\u00ad\u0001\u001a\u00020\nH\u0002J\t\u0010®\u0001\u001a\u00020bH\u0002J\u001b\u0010¯\u0001\u001a\u00020G2\u0007\u0010\u00ad\u0001\u001a\u00020\n2\u0007\u0010°\u0001\u001a\u00020bH\u0002J(\u0010±\u0001\u001a\u00020\u00062\t\u0010²\u0001\u001a\u0004\u0018\u00010G2\u0007\u0010\u00ad\u0001\u001a\u00020\n2\t\b\u0002\u0010\u008e\u0001\u001a\u00020\nH\u0002J\u0013\u0010³\u0001\u001a\u00020\u00062\b\u0010´\u0001\u001a\u00030µ\u0001H\u0002J\u001d\u0010¶\u0001\u001a\u0002022\u0007\u0010·\u0001\u001a\u00020b2\t\b\u0002\u0010¸\u0001\u001a\u00020\u0018H\u0002J\t\u0010¹\u0001\u001a\u00020\u0006H\u0002J\t\u0010º\u0001\u001a\u00020\u0018H\u0002J\t\u0010»\u0001\u001a\u00020\u0018H\u0002J\n\u0010¼\u0001\u001a\u00030½\u0001H\u0002J\t\u0010¾\u0001\u001a\u00020\u0006H\u0002J\t\u0010¿\u0001\u001a\u00020\u0006H\u0002J\t\u0010À\u0001\u001a\u00020\u0006H\u0002J\u0013\u0010Á\u0001\u001a\u00020\u00062\b\u0010Â\u0001\u001a\u00030Ã\u0001H\u0002J\t\u0010Ä\u0001\u001a\u00020\u0006H\u0002J\t\u0010Å\u0001\u001a\u00020\u0018H\u0002J\u001b\u0010Æ\u0001\u001a\u00020\u00062\u0007\u0010Ç\u0001\u001a\u00020-2\u0007\u0010È\u0001\u001a\u00020\nH\u0002J\u0012\u0010É\u0001\u001a\u00020\u00062\u0007\u0010Ç\u0001\u001a\u00020-H\u0002J\u0012\u0010Ê\u0001\u001a\u00020\u00062\u0007\u0010Ç\u0001\u001a\u00020-H\u0002J\u001b\u0010Ë\u0001\u001a\u00020\u00062\u0006\u0010,\u001a\u00020-2\b\u0010Ì\u0001\u001a\u00030½\u0001H\u0002J\t\u0010Í\u0001\u001a\u00020\u0006H\u0002J\u0014\u0010Î\u0001\u001a\u00020b2\t\b\u0002\u0010È\u0001\u001a\u00020\nH\u0002J\t\u0010Ï\u0001\u001a\u00020bH\u0002J\t\u0010Ð\u0001\u001a\u00020\u0006H\u0002J\u000f\u0010Ñ\u0001\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005H\u0002J\u000f\u0010Ò\u0001\u001a\b\u0012\u0004\u0012\u00020\n0\u0005H\u0002J\u0012\u0010Ó\u0001\u001a\u00020\u00062\u0007\u0010Ç\u0001\u001a\u00020-H\u0002J\t\u0010Ô\u0001\u001a\u00020-H\u0002J\t\u0010Õ\u0001\u001a\u00020\u0006H\u0002J\t\u0010Ö\u0001\u001a\u00020\u0006H\u0002J\t\u0010×\u0001\u001a\u00020\u0006H\u0002J\t\u0010Ø\u0001\u001a\u00020\u0006H\u0002J\t\u0010Ù\u0001\u001a\u00020\u0006H\u0002J\u001b\u0010Ú\u0001\u001a\u00020\u00062\u0007\u0010Û\u0001\u001a\u00020-2\u0007\u0010Ü\u0001\u001a\u00020\u0018H\u0002J\t\u0010Ý\u0001\u001a\u00020-H\u0002J\t\u0010Þ\u0001\u001a\u00020bH\u0002J\t\u0010ß\u0001\u001a\u00020\u0006H\u0002J\t\u0010à\u0001\u001a\u00020\u0006H\u0002J\t\u0010á\u0001\u001a\u00020-H\u0002J\t\u0010â\u0001\u001a\u00020bH\u0002J\t\u0010ã\u0001\u001a\u00020-H\u0002J\u0012\u0010ä\u0001\u001a\u00020\u00062\u0007\u0010\u00ad\u0001\u001a\u00020\nH\u0002J\u0012\u0010å\u0001\u001a\u00020\n2\u0007\u0010æ\u0001\u001a\u00020\nH\u0002J\t\u0010ç\u0001\u001a\u00020bH\u0002J\u0012\u0010ç\u0001\u001a\u00020b2\u0007\u0010æ\u0001\u001a\u00020\nH\u0002J\t\u0010è\u0001\u001a\u00020-H\u0002J\u0012\u0010é\u0001\u001a\u00020-2\u0007\u0010ê\u0001\u001a\u00020\nH\u0002J\u001b\u0010ë\u0001\u001a\u00020\u00062\u0007\u0010ê\u0001\u001a\u00020\n2\u0007\u0010ì\u0001\u001a\u00020\u0018H\u0002J\u0012\u0010í\u0001\u001a\u00020\u00062\u0007\u0010æ\u0001\u001a\u00020\nH\u0002J\u0012\u0010î\u0001\u001a\u00020b2\u0007\u0010ï\u0001\u001a\u00020dH\u0002J\u001d\u0010ð\u0001\u001a\u00020\u00062\t\u0010ñ\u0001\u001a\u0004\u0018\u0001022\u0007\u0010\u0092\u0001\u001a\u00020bH\u0002J\u001d\u0010ò\u0001\u001a\u00020\u00062\t\u0010ñ\u0001\u001a\u0004\u0018\u0001022\u0007\u0010ó\u0001\u001a\u00020\u0018H\u0002J\t\u0010ô\u0001\u001a\u00020\u0006H\u0002J\n\u0010õ\u0001\u001a\u00030ö\u0001H\u0002J\t\u0010÷\u0001\u001a\u00020-H\u0002J\u0013\u0010ø\u0001\u001a\u00020b2\b\u0010ù\u0001\u001a\u00030\u0082\u0001H\u0002J\u0013\u0010ú\u0001\u001a\u00020b2\b\u0010ù\u0001\u001a\u00030\u0082\u0001H\u0002J\u0012\u0010û\u0001\u001a\u00020b2\u0007\u0010ü\u0001\u001a\u00020\u0018H\u0002J\u0013\u0010ý\u0001\u001a\u00020\u00062\b\u0010þ\u0001\u001a\u00030ö\u0001H\u0002J\u0013\u0010ÿ\u0001\u001a\u00020b2\b\u0010þ\u0001\u001a\u00030ö\u0001H\u0002J\u0013\u0010\u0080\u0002\u001a\u00020\u00062\b\u0010ù\u0001\u001a\u00030\u0082\u0001H\u0002J\t\u0010\u0081\u0002\u001a\u00020\u0006H\u0002J\u001b\u0010\u0082\u0002\u001a\u00020\u00062\u0007\u0010²\u0001\u001a\u00020G2\u0007\u0010\u00ad\u0001\u001a\u00020\nH\u0002J\t\u0010\u0083\u0002\u001a\u00020\u0006H\u0002J\u0012\u0010\u0084\u0002\u001a\u00020\u00062\u0007\u0010\u00ad\u0001\u001a\u00020\nH\u0002J\t\u0010\u0085\u0002\u001a\u000202H\u0002J\u0012\u0010\u0086\u0002\u001a\u00020\u00062\u0007\u0010\u0087\u0002\u001a\u00020-H\u0002J\u0019\u0010\u0088\u0002\u001a\u00020-2\u0006\u00107\u001a\u00020b2\u0006\u00109\u001a\u00020bH\u0002J\t\u0010\u0089\u0002\u001a\u00020\u0006H\u0002J5\u0010\u008a\u0002\u001a\u00020-2\u0007\u0010\u008b\u0002\u001a\u00020b2\u0007\u0010\u0092\u0001\u001a\u00020b2\u0007\u0010\u008c\u0002\u001a\u00020\u00182\t\u0010\u008d\u0002\u001a\u0004\u0018\u00010\u0018H\u0002¢\u0006\u0003\u0010\u008e\u0002J\t\u0010\u008f\u0002\u001a\u000202H\u0002J\u0012\u0010\u0090\u0002\u001a\u00020\u00062\u0007\u0010\u0087\u0002\u001a\u00020-H\u0002J\t\u0010\u0091\u0002\u001a\u00020-H\u0002J$\u0010\u0092\u0002\u001a\u00020-2\u0007\u0010\u008b\u0002\u001a\u00020b2\u0007\u0010\u0093\u0002\u001a\u00020b2\u0007\u0010\u0094\u0002\u001a\u00020\u0018H\u0002J\t\u0010\u0095\u0002\u001a\u00020\u0006H\u0002J\t\u0010\u0096\u0002\u001a\u00020-H\u0002J\u0012\u0010\u0097\u0002\u001a\u00020\u00062\u0007\u0010\u0087\u0002\u001a\u00020-H\u0002J\t\u0010\u0098\u0002\u001a\u00020-H\u0002J\u001b\u0010\u0099\u0002\u001a\u0002022\u0007\u0010\u0087\u0002\u001a\u00020-2\u0007\u0010\u009a\u0002\u001a\u00020\nH\u0002J\u0012\u0010\u009b\u0002\u001a\u00020b2\u0007\u0010\u009a\u0002\u001a\u00020\nH\u0002J\u0012\u0010\u009c\u0002\u001a\u00020\u00062\u0007\u0010\u009a\u0002\u001a\u00020\nH\u0002J\u0012\u0010\u009d\u0002\u001a\u00020\u00062\u0007\u0010\u009a\u0002\u001a\u00020\nH\u0002J\u001b\u0010\u009e\u0002\u001a\u00020\u00062\u0007\u0010\u009f\u0002\u001a\u0002022\u0007\u0010 \u0002\u001a\u00020\nH\u0002J[\u0010¡\u0002\u001a\u00020\u00062\u0007\u0010\u0087\u0002\u001a\u00020-2\u0007\u0010\u008b\u0002\u001a\u00020b2\u0007\u0010¢\u0002\u001a\u00020\u001e2\u0007\u0010£\u0002\u001a\u00020\u00182\u0007\u0010¤\u0002\u001a\u00020\u00182\u0007\u0010¥\u0002\u001a\u00020b2\u001a\u0010¦\u0002\u001a\u0015\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00060§\u0002H\u0002JI\u0010¨\u0002\u001a\u00020\u00062\u0007\u0010\u0087\u0002\u001a\u00020-2\u0007\u0010©\u0002\u001a\u00020b2\u000e\u0010ª\u0002\u001a\t\u0012\u0004\u0012\u00020\u00180\u0081\u00012\u0007\u0010 \u0002\u001a\u00020\u00182\u0013\u0010«\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00060\tH\u0002Jk\u0010¬\u0002\u001a\u0002022\u0007\u0010\u0087\u0002\u001a\u00020-2\u0007\u0010\u008b\u0002\u001a\u00020b2\u0007\u0010£\u0002\u001a\u00020\u00182\u0007\u0010¤\u0002\u001a\u00020\u00182\u0007\u0010\u0092\u0001\u001a\u00020\u00182\u0013\u0010\u00ad\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020b0\t2\t\b\u0002\u0010®\u0002\u001a\u00020\n2\u0013\u0010¯\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00060\tH\u0002J4\u0010°\u0002\u001a\u00020\u00062\u0007\u0010ñ\u0001\u001a\u00020/2\r\u0010±\u0002\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0011\b\u0002\u0010²\u0002\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u0005H\u0002J\t\u0010³\u0002\u001a\u00020\u0006H\u0002J\t\u0010´\u0002\u001a\u00020\u0006H\u0002J\t\u0010µ\u0002\u001a\u00020\u0018H\u0002J\t\u0010¶\u0002\u001a\u00020\u0018H\u0002J\t\u0010·\u0002\u001a\u00020\u0006H\u0002J\t\u0010¸\u0002\u001a\u00020\u0006H\u0002J\u001d\u0010¹\u0002\u001a\u0004\u0018\u00010*2\u0007\u0010º\u0002\u001a\u00020*2\u0007\u0010»\u0002\u001a\u00020bH\u0002J\u0012\u0010¼\u0002\u001a\u00020b2\u0007\u0010½\u0002\u001a\u00020*H\u0002J\u001d\u0010¾\u0002\u001a\u00020b2\t\u0010½\u0002\u001a\u0004\u0018\u00010*2\u0007\u0010¿\u0002\u001a\u00020bH\u0002J\u0013\u0010À\u0002\u001a\u00020b2\b\u0010\u0092\u0001\u001a\u00030Á\u0002H\u0002J$\u0010Â\u0002\u001a\u00020b2\u0007\u0010Ã\u0002\u001a\u00020\u00182\u0007\u0010Ä\u0002\u001a\u00020\u00182\u0007\u0010Å\u0002\u001a\u00020\u0018H\u0002J\u001b\u0010Æ\u0002\u001a\u00020b2\u0007\u0010Ü\u0001\u001a\u00020b2\u0007\u0010»\u0002\u001a\u00020bH\u0002J\t\u0010Ç\u0002\u001a\u00020bH\u0002J\u001b\u0010È\u0002\u001a\u00020b2\u0007\u0010É\u0002\u001a\u00020b2\u0007\u0010Å\u0002\u001a\u00020\u0018H\u0002J\u0012\u0010Ê\u0002\u001a\u00020b2\u0007\u0010»\u0002\u001a\u00020bH\u0002J\u001c\u0010Ë\u0002\u001a\u00020b2\u0007\u0010Ì\u0002\u001a\u00020\u00182\b\u0010\u0094\u0002\u001a\u00030Í\u0002H\u0002J\u001b\u0010Î\u0002\u001a\u00020b2\u0007\u0010Ï\u0002\u001a\u00020\u00182\u0007\u0010»\u0002\u001a\u00020bH\u0002J\u0012\u0010Ð\u0002\u001a\u00020\u00182\u0007\u0010»\u0002\u001a\u00020bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020'X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010)\u001a\n \u0013*\u0004\u0018\u00010*0*X\u0082\u000e¢\u0006\u0004\n\u0002\u0010+R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010:\u001a\u0004\u0018\u00010;X\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010<\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001020=X\u0082\u0004¢\u0006\u0004\n\u0002\u0010>R\u0018\u0010?\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0=X\u0082\u0004¢\u0006\u0004\n\u0002\u0010@R\u0010\u0010A\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010B\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010C\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010D\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010H\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010I\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010J\u001a\u0004\u0018\u00010GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010L\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010M\u001a\u0004\u0018\u00010GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010N\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010O\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010P\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0004\n\u0002\u0010QR\u000e\u0010R\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010S\u001a\u0004\u0018\u00010GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010T\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010U\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010V\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010W\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010X\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010Y\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020[X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010^\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u00020bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010c\u001a\u00020dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010e\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010f\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010g\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010h\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010i\u001a\u0004\u0018\u00010GX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010j\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010k\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001020=X\u0082\u0004¢\u0006\u0004\n\u0002\u0010>R\u0010\u0010l\u001a\u0004\u0018\u00010[X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010m\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010n\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010o\u001a\u00020bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010p\u001a\u0004\u0018\u00010qX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010r\u001a\u00020dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010s\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010t\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010u\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010v\u001a\u0004\u0018\u000102X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010w\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010x\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010y\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010z\u001a\u0012\u0012\u0004\u0012\u0002020{j\b\u0012\u0004\u0012\u000202`|X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010}\u001a\u0012\u0012\u0004\u0012\u00020~0{j\b\u0012\u0004\u0012\u00020~`|X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\u007f\u001a\u0012\u0012\u0004\u0012\u0002020{j\b\u0012\u0004\u0012\u000202`|X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u0080\u0001\u001a\n\u0012\u0005\u0012\u00030\u0082\u00010\u0081\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000f\u0010\u0083\u0001\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\u0084\u0001\u001a\u0004\u0018\u00010bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\u0085\u0001\u001a\u0004\u0018\u00010bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000f\u0010\u0086\u0001\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\u0087\u0001\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\u0088\u0001\u001a\u0004\u0018\u00010-X\u0082\u000e¢\u0006\u0002\n\u0000R\u000f\u0010\u0089\u0001\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000f\u0010\u008a\u0001\u001a\u00020qX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u008b\u0001\u001a\u00030\u008c\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006Ñ\u0002"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;", "", "context", "Landroid/content/Context;", "stop", "Lkotlin/Function0;", "", "toggleAuto", "setRematch", "Lkotlin/Function1;", "", "rematch", "Lcom/yefeng/majmax/hookprobe/manager/RematchState;", "<init>", "(Landroid/content/Context;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V", "windows", "Landroid/view/WindowManager;", "preferences", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "Landroid/content/SharedPreferences;", "style", "Lcom/yefeng/majmax/hookprobe/manager/FloatingStyle;", "tab", "", "helpOpen", "detailsOpen", "opacity", "width", "delayRange", "Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;", "randomnessLevel", "machine", "Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;", "handler", "Landroid/os/Handler;", "idleStep", "Ljava/lang/Runnable;", "auto", "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;", "rematchState", "result", "Lorg/json/JSONObject;", "Lorg/json/JSONObject;", "root", "Landroid/widget/LinearLayout;", "bubble", "Landroid/view/View;", "bubbleDot", "bubbleCaption", "Landroid/widget/TextView;", "capsule", "capsuleDot", "capsuleText", "titleDot", "title", "statusPill", "body", "scroll", "Landroid/widget/ScrollView;", "tabButtons", "", "[Landroid/widget/TextView;", "paintedTabSelection", "[Ljava/lang/Boolean;", "settingsPane", "opacityTag", "widthTag", "opacityLabel", "widthLabel", "autoSwitch", "Landroid/widget/Switch;", "autoName", "autoCaption", "rematchSwitch", "rematchName", "rematchCaption", "panelSwitch", "panelName", "panelCaption", "appliedPanelEnabled", "Ljava/lang/Boolean;", "ballHidden", "hideSwitch", "hideName", "hideCaption", "hideChoiceVisible", "hideChoiceHidden", "hideNote", "hideWriting", "timedLock", "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;", "timedLockHours", "timedLockMinutes", "timedLockDraft", "timedLockWriting", "timedLockPainting", "timedLockNotice", "", "timedLockReceivedAt", "", "timedLockName", "timedLockCaption", "timedLockHoursValue", "timedLockMinutesValue", "timedLockSwitch", "timedLockStatus", "timedLockSteps", "paintedTimedLock", "paintedTimedLockHours", "paintedTimedLockMinutes", "paintedTimedLockNotice", "paintedTimedLockLanguage", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "paintedTimedLockSeconds", "namingName", "namingState", "namingNote", "namingSave", "namingEditor", "namingChoices", "namingExpanded", "namingCells", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "namingInputs", "Landroid/widget/EditText;", "namingLabels", "namingModes", "", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;", "namingWriting", "namingNotice", "appliedNamingKey", "imeInputActive", "dragHandle", "labelGroup", "dragging", "language", "layout", "Landroid/view/WindowManager$LayoutParams;", "setImeInputActive", "active", "show", "panelOpen", "update", "value", "close", "configurationChanged", "updateAuto", "updateRematch", "updateTimedLock", "state", "releaseTimedLockViews", "currentLanguage", "t", "zh", "en", "ja", "ui", "refreshLanguage", "dp", "screenWidth", "screenHeight", "isDemo", "statusIsGame", AssistLaunch.RUNNING, "capsuleLabel", "liveDotColor", "assistantTitle", "pillText", "subCaption", "onOff", "checked", "rematchSummary", "switchOn", NodeValue.Application.DESCRIPTION, "switchColors", "toggle", "seekColors", "bar", "Landroid/widget/SeekBar;", "chrome", "glyph", "size", "rebuild", "maxPanelHeight", "maxPanelWidth", "loadInitialShape", "Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;", "scheduleIdle", "cancelIdle", "onIdleStep", "dispatch", "action", "Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;", "applyShapeChange", "shapeOpacity", "buildBubble", "panel", "parked", "buildCapsule", "paintHiddenBall", "paintCollapsedRoot", "shape", "paintBallVisibility", "bubbleDescription", "capsuleDescription", "collapseToBall", "bubbleClick", "bubbleLongPress", "buildPanel", "buildHeader", "styleTabs", "renderHeader", "renderCapsule", "showTab", "renderControl", "addCardMark", "row", "kind", "autoCard", "autoCaptionText", "renderState", "renderAutoCard", "rematchCard", "rematchCaptionText", "recommendationPanelCard", "onPanelTap", "applyPanel", "enabled", "panelCaptionText", "timedLockCard", "timedLockDurationRow", "hours", "adjustTimedLock", "step", "configureTimedLock", "timedLockStatusText", "seconds", "timedLockText", "view", "timedLockColor", "color", "paintTimedLock", "storedNaming", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;", "namingCard", "namingModeLabel", "mode", "namingModeState", "namingSlotLabel", "slot", "applyNaming", "stored", "namingNoteText", "onNamingMode", "onNamingSave", "applyChecked", "applyRematch", "onRematchTap", "stopButton", "renderHelp", "parent", "helpBlock", "renderStatusPane", "factRow", "name", "valueColor", "dotColor", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Integer;)Landroid/widget/LinearLayout;", "detailsExpander", "renderDetails", "recommendationHeader", "recommendationRow", "chance", "rank", "renderSettings", "settingsCard", "addThemeChoices", "ballVisibilityCard", "hideChoiceCell", "hidden", "hideSwitchDescription", "onBallVisibilityTap", "applyBallVisibility", "paintHideCell", "cell", "selected", "addRangeTrack", "range", "min", "max", "suffix", "onChange", "Lkotlin/Function2;", "addChoiceButtons", "label", "values", "onSelect", "addSlider", "format", "live", "change", "makeDraggable", "click", "longPress", "finishDrag", "placeOnScreen", "defaultWidthPx", "defaultHeightPx", "clampPosition", "save", "discardResult", "analysis", "tile", "handDescription", "hand", "mainDetail", "risk", "number", "", "relativeSeat", "seat", "own", "players", "actionName", "seatJoiner", "localizeRound", "round", "tileName", "suitName", "suit", "", "honorName", "index", "tileIndex", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AiFloatingWindow {
    public static final int $stable = 8;
    private String appliedNamingKey;
    private Boolean appliedPanelEnabled;
    private AutoDiscardStatus auto;
    private TextView autoCaption;
    private TextView autoName;
    private Switch autoSwitch;
    private boolean ballHidden;
    private LinearLayout body;
    private View bubble;
    private TextView bubbleCaption;
    private View bubbleDot;
    private View capsule;
    private View capsuleDot;
    private TextView capsuleText;
    private final Context context;
    private AutoDelayRange delayRange;
    private boolean detailsOpen;
    private View dragHandle;
    private boolean dragging;
    private final Handler handler;
    private boolean helpOpen;
    private TextView hideCaption;
    private TextView hideChoiceHidden;
    private TextView hideChoiceVisible;
    private TextView hideName;
    private TextView hideNote;
    private Switch hideSwitch;
    private boolean hideWriting;
    private final Runnable idleStep;
    private boolean imeInputActive;
    private LinearLayout labelGroup;
    private ManagerLanguage language;
    private final WindowManager.LayoutParams layout;
    private final FloatingShapeMachine machine;
    private final ArrayList<TextView> namingCells;
    private LinearLayout namingChoices;
    private LinearLayout namingEditor;
    private boolean namingExpanded;
    private final ArrayList<EditText> namingInputs;
    private final ArrayList<TextView> namingLabels;
    private final List<OpponentNamingMode> namingModes;
    private TextView namingName;
    private TextView namingNote;
    private String namingNotice;
    private TextView namingSave;
    private TextView namingState;
    private boolean namingWriting;
    private int opacity;
    private TextView opacityLabel;
    private TextView opacityTag;
    private final Boolean[] paintedTabSelection;
    private TimedLockSnapshot paintedTimedLock;
    private int paintedTimedLockHours;
    private ManagerLanguage paintedTimedLockLanguage;
    private int paintedTimedLockMinutes;
    private String paintedTimedLockNotice;
    private long paintedTimedLockSeconds;
    private TextView panelCaption;
    private TextView panelName;
    private Switch panelSwitch;
    private final SharedPreferences preferences;
    private int randomnessLevel;
    private final Function0<RematchState> rematch;
    private TextView rematchCaption;
    private TextView rematchName;
    private RematchState rematchState;
    private Switch rematchSwitch;
    private JSONObject result;
    private LinearLayout root;
    private ScrollView scroll;
    private final Function1<Boolean, Boolean> setRematch;
    private LinearLayout settingsPane;
    private TextView statusPill;
    private final Function0<Unit> stop;
    private final FloatingStyle style;
    private int tab;
    private final TextView[] tabButtons;
    private TimedLockSnapshot timedLock;
    private TextView timedLockCaption;
    private boolean timedLockDraft;
    private int timedLockHours;
    private TextView timedLockHoursValue;
    private int timedLockMinutes;
    private TextView timedLockMinutesValue;
    private TextView timedLockName;
    private String timedLockNotice;
    private boolean timedLockPainting;
    private long timedLockReceivedAt;
    private TextView timedLockStatus;
    private final TextView[] timedLockSteps;
    private Switch timedLockSwitch;
    private boolean timedLockWriting;
    private TextView title;
    private View titleDot;
    private final Function0<Unit> toggleAuto;
    private int width;
    private TextView widthLabel;
    private TextView widthTag;
    private final WindowManager windows;

    /* JADX INFO: compiled from: AiFloatingWindow.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;
        public static final /* synthetic */ int[] $EnumSwitchMapping$2;

        static {
            int[] iArr = new int[FloatingShape.values().length];
            try {
                iArr[FloatingShape.PANEL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[FloatingShape.CAPSULE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[FloatingShape.BUBBLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[FloatingShape.PARKED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[OpponentNamingMode.values().length];
            try {
                iArr2[OpponentNamingMode.ABC.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[OpponentNamingMode.CUSTOM.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$1 = iArr2;
            int[] iArr3 = new int[ManagerLanguage.values().length];
            try {
                iArr3[ManagerLanguage.SIMPLIFIED.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr3[ManagerLanguage.TRADITIONAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr3[ManagerLanguage.ENGLISH.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr3[ManagerLanguage.JAPANESE.ordinal()] = 4;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$2 = iArr3;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public AiFloatingWindow(Context context, Function0<Unit> function0, Function0<Unit> function1, Function1<? super Boolean, Boolean> function2, Function0<RematchState> function3) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Object objM3584constructorimpl3;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(function0, "stop");
        Intrinsics.checkNotNullParameter(function1, "toggleAuto");
        Intrinsics.checkNotNullParameter(function2, "setRematch");
        Intrinsics.checkNotNullParameter(function3, "rematch");
        this.context = context;
        this.stop = function0;
        this.toggleAuto = function1;
        this.setRematch = function2;
        this.rematch = function3;
        Object systemService = context.getSystemService((Class<Object>) WindowManager.class);
        if (systemService == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        this.windows = (WindowManager) systemService;
        SharedPreferences sharedPreferences = context.getSharedPreferences(FloatingBallVisibility.PREFS, 0);
        this.preferences = sharedPreferences;
        this.style = new FloatingStyle(context);
        this.opacity = RangesKt.coerceIn(sharedPreferences.contains("opacity") ? sharedPreferences.getInt("opacity", 100) : 100, 25, 100);
        this.width = RangesKt.coerceIn(sharedPreferences.getInt("width", OnnxModelStore.MAX_MODEL_MIB), 220, 420);
        this.delayRange = AutoDelaySettings.INSTANCE.read(context);
        this.randomnessLevel = RandomnessSettings.INSTANCE.read(context);
        this.machine = new FloatingShapeMachine(loadInitialShape());
        this.handler = new Handler(Looper.getMainLooper());
        this.idleStep = new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                this.f$0.onIdleStep();
            }
        };
        this.auto = new AutoDiscardStatus(false, null, 3, null);
        this.rematchState = new RematchState(false, false, false, 7, null);
        this.result = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting").put("message", "等待牌局连接");
        this.tabButtons = new TextView[3];
        this.paintedTabSelection = new Boolean[3];
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(FloatingBallVisibility.hidden(this.context)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        this.ballHidden = ((Boolean) (Result.m3590isFailureimpl(objM3584constructorimpl) ? false : objM3584constructorimpl)).booleanValue();
        try {
            Result.Companion companion3 = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow2 = this;
            objM3584constructorimpl2 = Result.m3584constructorimpl(TimedLockSettings.INSTANCE.snapshot(this.context));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
        TimedLockSnapshot timedLockSnapshot = (TimedLockSnapshot) (Result.m3590isFailureimpl(objM3584constructorimpl2) ? new TimedLockSnapshot(0, 0, false, null, 0L, null, false, null, 255, null) : objM3584constructorimpl2);
        this.timedLock = timedLockSnapshot;
        this.timedLockHours = timedLockSnapshot.getHours();
        this.timedLockMinutes = this.timedLock.getMinutes();
        this.timedLockNotice = "";
        this.timedLockReceivedAt = SystemClock.elapsedRealtime();
        this.timedLockSteps = new TextView[4];
        this.paintedTimedLockHours = -1;
        this.paintedTimedLockMinutes = -1;
        this.paintedTimedLockNotice = "";
        this.paintedTimedLockSeconds = -1L;
        this.namingCells = new ArrayList<>();
        this.namingInputs = new ArrayList<>();
        this.namingLabels = new ArrayList<>();
        this.namingModes = CollectionsKt.listOf(new OpponentNamingMode[]{OpponentNamingMode.NORMAL, OpponentNamingMode.ABC, OpponentNamingMode.CUSTOM});
        try {
            Result.Companion companion5 = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow3 = this;
            objM3584constructorimpl3 = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(this.context).effective(ManagerSystemLanguage.INSTANCE.current()));
        } catch (Throwable th3) {
            Result.Companion companion6 = Result.INSTANCE;
            objM3584constructorimpl3 = Result.m3584constructorimpl(ResultKt.createFailure(th3));
        }
        this.language = (ManagerLanguage) (Result.m3590isFailureimpl(objM3584constructorimpl3) ? ManagerLanguage.SIMPLIFIED : objM3584constructorimpl3);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(dp(this.width), -2, 2038, 40, -3);
        layoutParams.gravity = 8388659;
        layoutParams.x = this.preferences.getInt("x", dp(16));
        layoutParams.y = this.preferences.getInt("y", dp(76));
        this.layout = layoutParams;
    }

    private final void setImeInputActive(boolean active) {
        if (this.imeInputActive == active) {
            return;
        }
        this.imeInputActive = active;
        LinearLayout linearLayout = this.root;
        if (linearLayout == null) {
            return;
        }
        this.layout.flags = (active ? 0 : 8) | 32;
        this.layout.softInputMode = active ? 16 : 48;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            this.windows.updateViewLayout(linearLayout, this.layout);
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (active) {
            linearLayout.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    AiFloatingWindow.setImeInputActive$lambda$8(this.f$0);
                }
            }, 120L);
            return;
        }
        Object systemService = this.context.getSystemService("input_method");
        InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(linearLayout.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setImeInputActive$lambda$8(AiFloatingWindow aiFloatingWindow) {
        Object next;
        Iterator<T> it = aiFloatingWindow.namingInputs.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!((EditText) next).hasFocus());
        EditText editText = (EditText) next;
        if (editText != null) {
            editText.requestFocus();
            Object systemService = aiFloatingWindow.context.getSystemService("input_method");
            InputMethodManager inputMethodManager = systemService instanceof InputMethodManager ? (InputMethodManager) systemService : null;
            if (inputMethodManager != null) {
                inputMethodManager.showSoftInput(editText, 1);
            }
        }
    }

    public final void show() throws JSONException {
        rebuild();
    }

    private final boolean panelOpen() {
        return this.machine.getShape() == FloatingShape.PANEL;
    }

    public final void update(JSONObject value) {
        Intrinsics.checkNotNullParameter(value, "value");
        this.result = value;
        renderState();
        LinearLayout linearLayout = this.root;
        if (linearLayout != null) {
            linearLayout.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    AiFloatingWindow.update$lambda$11(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void update$lambda$11(AiFloatingWindow aiFloatingWindow) {
        aiFloatingWindow.clampPosition();
        LinearLayout linearLayout = aiFloatingWindow.root;
        if (linearLayout != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                aiFloatingWindow.windows.updateViewLayout(linearLayout, aiFloatingWindow.layout);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    public final void close() {
        Object objM3584constructorimpl;
        cancelIdle();
        if (this.imeInputActive) {
            setImeInputActive(false);
        }
        LinearLayout linearLayout = this.root;
        if (linearLayout != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AiFloatingWindow aiFloatingWindow = this;
                this.windows.removeView(linearLayout);
                objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            Result.m3583boximpl(objM3584constructorimpl);
        }
        this.root = null;
        this.bubble = null;
        this.bubbleDot = null;
        this.bubbleCaption = null;
        this.capsule = null;
        this.capsuleDot = null;
        this.capsuleText = null;
        this.titleDot = null;
        this.title = null;
        this.statusPill = null;
        this.body = null;
        this.scroll = null;
        ArraysKt.fill$default(this.tabButtons, (Object) null, 0, 0, 6, (Object) null);
        ArraysKt.fill$default(this.paintedTabSelection, (Object) null, 0, 0, 6, (Object) null);
        this.settingsPane = null;
        this.opacityTag = null;
        this.widthTag = null;
        this.opacityLabel = null;
        this.widthLabel = null;
        this.autoSwitch = null;
        this.autoName = null;
        this.autoCaption = null;
        this.rematchSwitch = null;
        this.rematchName = null;
        this.rematchCaption = null;
        this.panelSwitch = null;
        this.panelName = null;
        this.panelCaption = null;
        this.appliedPanelEnabled = null;
        this.hideSwitch = null;
        this.hideName = null;
        this.hideCaption = null;
        this.hideChoiceVisible = null;
        this.hideChoiceHidden = null;
        this.hideNote = null;
        releaseTimedLockViews();
        this.namingName = null;
        this.namingState = null;
        this.namingNote = null;
        this.namingSave = null;
        this.namingEditor = null;
        this.namingChoices = null;
        this.namingCells.clear();
        this.namingInputs.clear();
        this.namingLabels.clear();
        this.appliedNamingKey = null;
        this.dragHandle = null;
        this.labelGroup = null;
    }

    public final void configurationChanged() {
        rebuild();
    }

    public final void updateAuto(AutoDiscardStatus value) throws JSONException {
        Intrinsics.checkNotNullParameter(value, "value");
        if (Intrinsics.areEqual(this.auto, value)) {
            refreshLanguage();
            return;
        }
        this.auto = value;
        if (refreshLanguage()) {
            return;
        }
        renderState();
    }

    public final void updateRematch(RematchState value) throws JSONException {
        Intrinsics.checkNotNullParameter(value, "value");
        refreshLanguage();
        applyPanel(RecommendationPanelSettings.read(this.context));
        if (Intrinsics.areEqual(this.rematchState, value)) {
            return;
        }
        this.rematchState = value;
        applyRematch();
    }

    public final void updateTimedLock(TimedLockSnapshot state) throws JSONException {
        Intrinsics.checkNotNullParameter(state, "state");
        if (state.getEnabled() != this.timedLock.getEnabled() || !Intrinsics.areEqual(state.getPhase(), this.timedLock.getPhase()) || (!this.timedLockDraft && (state.getHours() != this.timedLock.getHours() || state.getMinutes() != this.timedLock.getMinutes()))) {
            this.timedLockNotice = "";
        }
        this.timedLock = state;
        this.timedLockReceivedAt = SystemClock.elapsedRealtime();
        if (!this.timedLockDraft || state.getEnabled()) {
            this.timedLockHours = state.getHours();
            this.timedLockMinutes = state.getMinutes();
            this.timedLockDraft = false;
        }
        refreshLanguage();
        if (!panelOpen() || this.helpOpen) {
            return;
        }
        paintTimedLock();
    }

    private final void releaseTimedLockViews() {
        this.timedLockName = null;
        this.timedLockCaption = null;
        this.timedLockHoursValue = null;
        this.timedLockMinutesValue = null;
        this.timedLockSwitch = null;
        this.timedLockStatus = null;
        ArraysKt.fill$default(this.timedLockSteps, (Object) null, 0, 0, 6, (Object) null);
        this.paintedTimedLock = null;
        this.paintedTimedLockLanguage = null;
        this.paintedTimedLockSeconds = -1L;
    }

    private final ManagerLanguage currentLanguage() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(this.context).effective(ManagerSystemLanguage.INSTANCE.current()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        ManagerLanguage managerLanguage = ManagerLanguage.SIMPLIFIED;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = managerLanguage;
        }
        return (ManagerLanguage) objM3584constructorimpl;
    }

    private final String t(String zh, String en, String ja) {
        return ManagerLanguageKt.tr(this.language, zh, en, ja);
    }

    static /* synthetic */ String t$default(AiFloatingWindow aiFloatingWindow, String str, String str2, String str3, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = str;
        }
        if ((i & 4) != 0) {
            str3 = str;
        }
        return aiFloatingWindow.t(str, str2, str3);
    }

    private final String ui(String zh, String en, String ja) {
        return UiLanguage.text(zh, en, ja);
    }

    public final boolean refreshLanguage() throws JSONException {
        ManagerLanguage managerLanguageCurrentLanguage = currentLanguage();
        if (managerLanguageCurrentLanguage == this.language) {
            return false;
        }
        this.language = managerLanguageCurrentLanguage;
        this.appliedPanelEnabled = null;
        this.appliedNamingKey = null;
        this.namingNotice = null;
        renderHeader();
        if (this.root == null || !panelOpen()) {
            return true;
        }
        showTab();
        applyRematch();
        applyPanel(RecommendationPanelSettings.read(this.context));
        return true;
    }

    private final int dp(int value) {
        return this.style.dp(value);
    }

    private final int screenWidth() {
        return this.context.getResources().getDisplayMetrics().widthPixels;
    }

    private final int screenHeight() {
        return this.context.getResources().getDisplayMetrics().heightPixels;
    }

    private final boolean isDemo() {
        return Intrinsics.areEqual(this.result.optString(NotificationCompat.CATEGORY_STATUS), "demo");
    }

    private final boolean statusIsGame() {
        return Intrinsics.areEqual(this.result.optString(NotificationCompat.CATEGORY_STATUS), "live") || isDemo();
    }

    private final boolean running() {
        return this.auto.getEnabled() && !isDemo();
    }

    private final String capsuleLabel() {
        if (isDemo()) {
            return t("助手自检中", "Assistant self-test", "アシスタント自動テスト");
        }
        if (this.auto.getEnabled()) {
            return t("助手运行中", "Assistant running", "アシスタント実行中");
        }
        return statusIsGame() ? t("助手待命", "Assistant standby", "アシスタント待機") : t("助手未连接", "Assistant offline", "アシスタント未接続");
    }

    private final int liveDotColor() {
        return running() ? this.style.getGood() : Color.rgb(96, 108, 128);
    }

    private final String assistantTitle() {
        return ui("雀魂助手", "Majsoul Assistant", "雀魂アシスタント");
    }

    private final String pillText() {
        if (isDemo()) {
            return t("自检中", "Self-test", "セルフテスト");
        }
        if (this.auto.getEnabled()) {
            return t("运行中", "Running", "実行中");
        }
        return statusIsGame() ? t("待命", "Standby", "待機中") : t("未连接", "Offline", "未接続");
    }

    private final String subCaption() {
        if (this.auto.getEnabled() && isDemo()) {
            return t("自检中，不会操作游戏", "Self-test — game untouched", "セルフテスト中・操作なし");
        }
        if (this.auto.getEnabled()) {
            return t("无人值守运行中", "Unattended running", "無人運転中");
        }
        if (statusIsGame() && isDemo()) {
            return t("样例数据，仅供自检", "Sample data, self-test only", "サンプルデータ");
        }
        return statusIsGame() ? t("对局已同步，等待操作", "Synced, waiting for a turn", "同期済み・操作待ち") : t("等待牌局连接", "Waiting for a game", "対局接続待ち");
    }

    private final String onOff(boolean checked) {
        return t(checked ? "开" : "关", checked ? "On" : "Off", checked ? "オン" : "オフ");
    }

    private final String rematchSummary() {
        if (this.rematchState.getEnabled()) {
            return this.rematchState.getActive() ? onOff(true) : t("待开启", "Armed", "待機");
        }
        return onOff(false);
    }

    private final Switch switchOn(boolean checked, String description) {
        Switch r0 = new Switch(this.context);
        r0.setChecked(checked);
        r0.setSaveEnabled(false);
        r0.setContentDescription(description);
        r0.setShowText(false);
        r0.setPadding(0, 0, 0, 0);
        r0.setMinimumWidth(dp(46));
        r0.setMinimumHeight(dp(this.style.getTouchTarget()));
        r0.setThumbDrawable(this.style.switchThumb());
        r0.setTrackDrawable(this.style.switchTrack());
        r0.setSplitTrack(false);
        r0.setSwitchMinWidth(dp(40));
        r0.refreshDrawableState();
        return r0;
    }

    static /* synthetic */ void switchColors$default(AiFloatingWindow aiFloatingWindow, Switch r1, boolean z, boolean z2, int i, Object obj) {
        if ((i & 4) != 0) {
            z2 = z;
        }
        aiFloatingWindow.switchColors(r1, z, z2);
    }

    private final void switchColors(Switch toggle, boolean checked, boolean active) {
        int iRgb;
        if (toggle == null) {
            return;
        }
        toggle.setThumbTintList(ColorStateList.valueOf(checked ? Color.rgb(255, 248, 236) : this.style.getMuted()));
        if (!checked) {
            iRgb = this.style.getTrackOff();
        } else if (active) {
            iRgb = this.style.getAccent();
        } else {
            iRgb = Color.rgb(166, 145, 111);
        }
        toggle.setTrackTintList(ColorStateList.valueOf(iRgb));
    }

    private final void seekColors(SeekBar bar) {
        bar.setThumbTintList(ColorStateList.valueOf(this.style.getAccent()));
        bar.setProgressTintList(ColorStateList.valueOf(this.style.getAccent()));
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(this.style.getTrackOff()));
    }

    static /* synthetic */ TextView chrome$default(AiFloatingWindow aiFloatingWindow, String str, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 32;
        }
        return aiFloatingWindow.chrome(str, i);
    }

    private final TextView chrome(String glyph, int size) {
        FloatingStyle floatingStyle = this.style;
        TextView textViewText = floatingStyle.text(glyph, 14.0f, floatingStyle.getInkSoft(), true);
        textViewText.setGravity(17);
        textViewText.setClickable(true);
        textViewText.setFocusable(true);
        textViewText.setPadding(0, 0, 0, 0);
        textViewText.setMinimumWidth(dp(this.style.getTouchTarget()));
        textViewText.setMinimumHeight(dp(this.style.getTouchTarget()));
        textViewText.setBackground(this.style.chromeButton(size));
        textViewText.setLayoutParams(new LinearLayout.LayoutParams(dp(this.style.getTouchTarget()), dp(this.style.getTouchTarget())));
        return textViewText;
    }

    private final void rebuild() throws JSONException {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        GradientDrawable gradientDrawableCircle;
        int iCoerceAtMost;
        close();
        this.dragging = false;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl((RematchState) this.rematch.invoke());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        RematchState rematchState = (RematchState) objM3584constructorimpl;
        if (rematchState == null) {
            rematchState = this.rematchState;
        }
        this.rematchState = rematchState;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow2 = this;
            objM3584constructorimpl2 = Result.m3584constructorimpl(Boolean.valueOf(FloatingBallVisibility.hidden(this.context)));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
        Boolean boolValueOf = Boolean.valueOf(this.ballHidden);
        if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
            objM3584constructorimpl2 = boolValueOf;
        }
        this.ballHidden = ((Boolean) objM3584constructorimpl2).booleanValue();
        final FloatingShape shape = this.machine.getShape();
        boolean z = shape != FloatingShape.PANEL;
        final LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        if (!z) {
            gradientDrawableCircle = this.style.panelBackground(this.opacity, false);
        } else {
            FloatingStyle floatingStyle = this.style;
            gradientDrawableCircle = floatingStyle.circle(floatingStyle.bubbleColor(shapeOpacity()), Integer.valueOf(this.style.panelStroke()), 1);
        }
        linearLayout.setBackground(gradientDrawableCircle);
        linearLayout.setElevation(this.style.dp(z ? 3.0f : 8.0f));
        int i = WhenMappings.$EnumSwitchMapping$0[shape.ordinal()];
        if (i == 1) {
            buildPanel(linearLayout);
        } else if (i == 2) {
            buildCapsule(linearLayout);
        } else if (i == 3) {
            buildBubble(linearLayout, false);
        } else {
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            buildBubble(linearLayout, true);
        }
        this.root = linearLayout;
        if (z) {
            paintBallVisibility();
        }
        WindowManager.LayoutParams layoutParams = this.layout;
        int i2 = WhenMappings.$EnumSwitchMapping$0[shape.ordinal()];
        if (i2 == 1) {
            iCoerceAtMost = RangesKt.coerceAtMost(RangesKt.coerceAtMost(dp(this.width), screenWidth() - dp(12)), maxPanelWidth());
        } else if (i2 == 2) {
            iCoerceAtMost = -2;
        } else {
            if (i2 != 3 && i2 != 4) {
                throw new NoWhenBranchMatchedException();
            }
            iCoerceAtMost = dp(52);
        }
        layoutParams.width = iCoerceAtMost;
        placeOnScreen();
        this.windows.addView(linearLayout, this.layout);
        linearLayout.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                AiFloatingWindow.rebuild$lambda$21(this.f$0, linearLayout, shape);
            }
        });
        scheduleIdle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void rebuild$lambda$21(AiFloatingWindow aiFloatingWindow, LinearLayout linearLayout, FloatingShape floatingShape) {
        if (aiFloatingWindow.root == linearLayout && aiFloatingWindow.machine.getShape() == floatingShape) {
            aiFloatingWindow.placeOnScreen();
            try {
                Result.Companion companion = Result.INSTANCE;
                aiFloatingWindow.windows.updateViewLayout(linearLayout, aiFloatingWindow.layout);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int maxPanelHeight() {
        return RangesKt.coerceAtLeast(MathKt.roundToInt(screenHeight() * 0.92f) - dp(120), dp(100));
    }

    private final int maxPanelWidth() {
        return RangesKt.coerceAtMost(dp(420), MathKt.roundToInt(screenWidth() * 0.92f));
    }

    private final FloatingShape loadInitialShape() {
        return this.preferences.getBoolean("collapsed", true) ? FloatingShape.CAPSULE : FloatingShape.PANEL;
    }

    private final void scheduleIdle() {
        cancelIdle();
        Long idleDelay = this.machine.getIdleDelay();
        if (idleDelay != null) {
            long jLongValue = idleDelay.longValue();
            if (this.root == null) {
                return;
            }
            this.handler.postDelayed(this.idleStep, jLongValue);
        }
    }

    private final void cancelIdle() {
        this.handler.removeCallbacks(this.idleStep);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onIdleStep() throws JSONException {
        if (this.root == null || this.dragging || !this.machine.getWantsIdleTimer()) {
            return;
        }
        if (this.machine.apply(FloatingAction.IDLE) == this.machine.getShape()) {
            return;
        }
        applyShapeChange();
    }

    private final void dispatch(FloatingAction action) throws JSONException {
        if (this.machine.apply(action) != this.machine.getShape()) {
            applyShapeChange();
        }
    }

    private final void applyShapeChange() throws JSONException {
        save();
        rebuild();
    }

    private final int shapeOpacity() {
        if (this.machine.getShape() == FloatingShape.PARKED) {
            return 65;
        }
        return this.opacity;
    }

    private final void buildBubble(LinearLayout panel, boolean parked) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setPadding(0, 0, 0, 0);
        linearLayout.setBackground(null);
        linearLayout.setContentDescription(bubbleDescription(parked));
        linearLayout.setClickable(true);
        linearLayout.setFocusable(true);
        FloatingStyle floatingStyle = this.style;
        TextView textViewText = floatingStyle.text("雀", 17.0f, floatingStyle.getInk(), true);
        textViewText.setGravity(17);
        textViewText.setMaxLines(1);
        textViewText.setIncludeFontPadding(false);
        this.bubbleCaption = textViewText;
        linearLayout.addView(textViewText, new LinearLayout.LayoutParams(-2, -2));
        View viewStatusDot = this.style.statusDot(running());
        this.bubbleDot = viewStatusDot;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(8), dp(8));
        layoutParams.gravity = 1;
        layoutParams.topMargin = dp(2);
        Unit unit = Unit.INSTANCE;
        linearLayout.addView(viewStatusDot, layoutParams);
        LinearLayout linearLayout2 = linearLayout;
        panel.addView(linearLayout2, new LinearLayout.LayoutParams(dp(52), dp(52)));
        this.bubble = linearLayout2;
        makeDraggable(linearLayout2, bubbleClick(), bubbleLongPress());
    }

    private final void buildCapsule(LinearLayout panel) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(11), 0, dp(14), 0);
        linearLayout.setBackground(null);
        linearLayout.setContentDescription(capsuleDescription());
        linearLayout.setClickable(true);
        linearLayout.setFocusable(true);
        linearLayout.setMinimumHeight(dp(38));
        View viewStatusDot = this.style.statusDot(running());
        this.capsuleDot = viewStatusDot;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(8), dp(8));
        layoutParams.rightMargin = dp(7);
        Unit unit = Unit.INSTANCE;
        linearLayout.addView(viewStatusDot, layoutParams);
        TextView textViewText = this.style.text(capsuleLabel(), 12.0f, this.style.getInk(), true);
        textViewText.setGravity(17);
        textViewText.setMaxLines(1);
        textViewText.setSingleLine(true);
        this.capsuleText = textViewText;
        linearLayout.addView(textViewText, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout linearLayout2 = linearLayout;
        panel.addView(linearLayout2, new LinearLayout.LayoutParams(-2, dp(38)));
        this.capsule = linearLayout2;
        makeDraggable(linearLayout2, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda21
            public final Object invoke() {
                return AiFloatingWindow.buildCapsule$lambda$28(this.f$0);
            }
        }, bubbleLongPress());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit buildCapsule$lambda$28(AiFloatingWindow aiFloatingWindow) throws JSONException {
        aiFloatingWindow.dispatch(FloatingAction.TAP);
        return Unit.INSTANCE;
    }

    private final void paintHiddenBall(LinearLayout panel) {
        panel.setBackground(null);
        panel.setElevation(0.0f);
    }

    private final void paintCollapsedRoot(LinearLayout root, FloatingShape shape) {
        GradientDrawable background;
        if (shape == FloatingShape.PANEL) {
            return;
        }
        if (this.ballHidden) {
            paintHiddenBall(root);
            return;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[shape.ordinal()];
        if (i == 1) {
            background = root.getBackground();
        } else if (i == 2) {
            FloatingStyle floatingStyle = this.style;
            background = floatingStyle.pill(floatingStyle.bubbleColor(shapeOpacity()), dp(19));
        } else {
            if (i != 3 && i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            FloatingStyle floatingStyle2 = this.style;
            background = floatingStyle2.circle(floatingStyle2.bubbleColor(shapeOpacity()), Integer.valueOf(this.style.panelStroke()), 1);
        }
        root.setBackground(background);
        root.setElevation(shape == FloatingShape.CAPSULE ? 0.0f : this.style.dp(3.0f));
    }

    private final void paintBallVisibility() {
        LinearLayout linearLayout = this.root;
        if (linearLayout == null || this.machine.getShape() == FloatingShape.PANEL) {
            return;
        }
        paintCollapsedRoot(linearLayout, this.machine.getShape());
        renderHeader();
    }

    private final String bubbleDescription(boolean parked) {
        if (this.ballHidden) {
            return t("雀魂助手浮标已隐身，点击打开设置面板，长按切换无人值守，可拖动", "The Majsoul Assistant ball is hidden. Tap to open settings, long-press toggles unattended, drag to move", "雀魂アシスタントのボールは非表示です。タップで設定を展開、長押しで無人運転切替、ドラッグで移動");
        }
        if (parked) {
            return t("雀魂助手已原地淡化，点击显示运行状态，再点开设置面板，长按切换无人值守，可拖动", "Majsoul Assistant is dimmed at its saved position. Tap to show the live state, tap again to open settings, long-press toggles unattended, drag to move", "雀魂アシスタントはその場で減光中。タップで状態表示、もう一度タップで設定を展開、長押しで無人運転切替、ドラッグで移動");
        }
        return t("雀魂助手，运行状态；点击展开面板，长按切换无人值守，可拖动", "Majsoul Assistant, live status. Tap to open, long-press to toggle unattended, drag to move", "雀魂アシスタント。タップで展開、長押しで無人運転切替、ドラッグで移動");
    }

    static /* synthetic */ String bubbleDescription$default(AiFloatingWindow aiFloatingWindow, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        return aiFloatingWindow.bubbleDescription(z);
    }

    private final String capsuleDescription() {
        if (this.ballHidden) {
            return t(capsuleLabel() + "；浮标已隐身，点击打开设置面板，长按切换无人值守，可拖动", capsuleLabel() + ". The ball is hidden. Tap to open settings, long-press toggles unattended, drag to move", capsuleLabel() + "。ボールは非表示です。タップで設定を展開、長押しで無人運転切替、ドラッグで移動");
        }
        return t(capsuleLabel() + "；点击打开设置面板，长按切换无人值守，可拖动", capsuleLabel() + ". Tap to open settings, long-press toggles unattended, drag to move", capsuleLabel() + "。タップで設定を展開、長押しで無人運転切替、ドラッグで移動");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void collapseToBall() throws JSONException {
        this.helpOpen = false;
        dispatch(FloatingAction.COLLAPSE);
    }

    private final Function0<Unit> bubbleClick() {
        return new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda13
            public final Object invoke() {
                return AiFloatingWindow.bubbleClick$lambda$29(this.f$0);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit bubbleClick$lambda$29(AiFloatingWindow aiFloatingWindow) throws JSONException {
        if (aiFloatingWindow.machine.getShape() != FloatingShape.PANEL) {
            aiFloatingWindow.tab = 0;
            aiFloatingWindow.helpOpen = false;
        }
        aiFloatingWindow.dispatch(FloatingAction.TAP);
        return Unit.INSTANCE;
    }

    private final Function0<Boolean> bubbleLongPress() {
        return new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda23
            public final Object invoke() {
                return Boolean.valueOf(AiFloatingWindow.bubbleLongPress$lambda$30(this.f$0));
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean bubbleLongPress$lambda$30(AiFloatingWindow aiFloatingWindow) throws JSONException {
        aiFloatingWindow.toggleAuto.invoke();
        aiFloatingWindow.renderHeader();
        if (aiFloatingWindow.panelOpen()) {
            aiFloatingWindow.renderState();
            return true;
        }
        aiFloatingWindow.renderCapsule();
        return true;
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$buildPanel$scroller$1] */
    private final void buildPanel(LinearLayout panel) throws JSONException {
        panel.addView(buildHeader());
        final Context context = this.context;
        ?? r1 = new ScrollView(context) { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$buildPanel$scroller$1
            @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
            protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
                super.onMeasure(widthMeasureSpec, View.MeasureSpec.makeMeasureSpec(this.this$0.maxPanelHeight(), Integer.MIN_VALUE));
            }
        };
        r1.setVerticalScrollBarEnabled(false);
        r1.setFillViewport(false);
        r1.setClipToPadding(false);
        this.scroll = (ScrollView) r1;
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12), dp(2), dp(12), dp(12));
        this.body = linearLayout;
        r1.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        panel.addView((View) r1, new LinearLayout.LayoutParams(-1, -2));
        showTab();
    }

    private final LinearLayout buildHeader() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(10), dp(8), dp(8), dp(8));
        FloatingStyle floatingStyle = this.style;
        LinearLayout linearLayoutRow = floatingStyle.row(floatingStyle.getTouchTarget());
        linearLayoutRow.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(this.style.getTouchTarget())));
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setMinimumWidth(0);
        FloatingSymbolView floatingSymbolView = new FloatingSymbolView(this.context, 0, this.style.getAccent());
        floatingSymbolView.setVisibility(floatingSymbolView.getWidth() >= 270 ? 0 : 8);
        FloatingStyle floatingStyle2 = this.style;
        floatingSymbolView.setBackground(FloatingStyle.shape$default(floatingStyle2, floatingStyle2.getAccentSoft(), dp(9), Integer.valueOf(this.style.cardStroke()), 0, 8, null));
        floatingSymbolView.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(30), dp(30));
        layoutParams.rightMargin = dp(9);
        Unit unit = Unit.INSTANCE;
        linearLayout2.addView(floatingSymbolView, layoutParams);
        this.titleDot = null;
        TextView textViewText = this.style.text(assistantTitle(), 13.5f, this.style.getInk(), true);
        textViewText.setMaxLines(1);
        textViewText.setSingleLine(true);
        textViewText.setEllipsize(TextUtils.TruncateAt.END);
        textViewText.setMinimumWidth(0);
        this.title = textViewText;
        LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(1);
        if (this.width < 270) {
            textViewText.setTextSize(12.0f);
        }
        linearLayout3.addView(textViewText);
        FloatingStyle floatingStyle3 = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle3, "MAJSOUL ASSISTANT", 6.0f, floatingStyle3.getMuted(), false, 8, null);
        textViewText$default.setPadding(0, dp(4), 0, 0);
        linearLayout3.addView(textViewText$default);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.rightMargin = dp(4);
        Unit unit2 = Unit.INSTANCE;
        linearLayout2.addView(linearLayout3, layoutParams2);
        TextView textViewText2 = this.style.text(pillText(), 9.5f, this.style.getGood(), true);
        textViewText2.setGravity(17);
        textViewText2.setPadding(dp(6), dp(1), dp(6), dp(1));
        textViewText2.setBackground(this.style.statusPill(running()));
        textViewText2.setMaxLines(1);
        textViewText2.setEllipsize(TextUtils.TruncateAt.END);
        textViewText2.setMaxWidth(dp(84));
        this.statusPill = textViewText2;
        linearLayout2.addView(textViewText2, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout linearLayout4 = linearLayout2;
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams3.rightMargin = dp(4);
        Unit unit3 = Unit.INSTANCE;
        linearLayoutRow.addView(linearLayout4, layoutParams3);
        this.labelGroup = linearLayout2;
        makeDraggable$default(this, linearLayout4, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda1
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        }, null, 4, null);
        TextView textViewChrome = chrome("-", 26);
        textViewChrome.setTextSize(20.0f);
        textViewChrome.setSingleLine(true);
        textViewChrome.setPadding(0, 0, 0, 0);
        textViewChrome.setContentDescription(t("收起成状态胶囊", "Collapse to the status capsule", "状態カプセルに折りたたむ"));
        textViewChrome.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                this.f$0.collapseToBall();
            }
        });
        linearLayoutRow.addView(textViewChrome, new LinearLayout.LayoutParams(dp(this.style.getTouchTarget()), dp(this.style.getTouchTarget())));
        linearLayout.addView(linearLayoutRow);
        LinearLayout linearLayout5 = new LinearLayout(this.context);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.setBackground(this.style.tabTrackBar());
        linearLayout5.setPadding(dp(3), dp(3), dp(3), dp(3));
        String[] strArr = {t("控制", "Control", "操作"), t("状态", "Status", "状態"), t("设置", "Settings", "設定")};
        for (final int i = 0; i < 3; i++) {
            FloatingStyle floatingStyle4 = this.style;
            TextView textViewText3 = floatingStyle4.text(strArr[i], 12.5f, floatingStyle4.getTabText(), true);
            textViewText3.setGravity(17);
            textViewText3.setClickable(true);
            textViewText3.setFocusable(true);
            textViewText3.setMaxLines(1);
            textViewText3.setEllipsize(TextUtils.TruncateAt.END);
            textViewText3.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws JSONException {
                    AiFloatingWindow.buildHeader$lambda$49$lambda$48(this.f$0, i, view);
                }
            });
            this.tabButtons[i] = textViewText3;
            TextView textView = textViewText3;
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, dp(40), 1.0f);
            if (i > 0) {
                layoutParams4.leftMargin = dp(4);
            }
            Unit unit4 = Unit.INSTANCE;
            linearLayout5.addView(textView, layoutParams4);
        }
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, dp(46));
        layoutParams5.topMargin = dp(2);
        Unit unit5 = Unit.INSTANCE;
        linearLayout.addView(linearLayout5, layoutParams5);
        styleTabs();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void buildHeader$lambda$49$lambda$48(AiFloatingWindow aiFloatingWindow, int i, View view) throws JSONException {
        aiFloatingWindow.tab = i;
        aiFloatingWindow.helpOpen = false;
        aiFloatingWindow.detailsOpen = false;
        aiFloatingWindow.dragging = false;
        aiFloatingWindow.showTab();
    }

    private final void styleTabs() {
        String strT;
        int i = 0;
        while (i < 3) {
            TextView textView = this.tabButtons[i];
            if (textView != null) {
                boolean z = this.tab == i;
                if (!Intrinsics.areEqual(this.paintedTabSelection[i], Boolean.valueOf(z))) {
                    textView.setBackground(this.style.tabBackground(z));
                    this.paintedTabSelection[i] = Boolean.valueOf(z);
                }
                FloatingStyle floatingStyle = this.style;
                floatingStyle.textColor(textView, z ? floatingStyle.getOnAccent() : floatingStyle.getTabText());
                if (i != 0) {
                    if (i != 1) {
                        if (z) {
                            strT = t("设置分区，已选中", "Settings tab, selected", "設定タブ・選択中");
                        } else {
                            strT = t("设置分区", "Settings tab", "設定タブ");
                        }
                    } else if (z) {
                        strT = t("状态分区，已选中", "Status tab, selected", "状態タブ・選択中");
                    } else {
                        strT = t("状态分区", "Status tab", "状態タブ");
                    }
                } else if (z) {
                    strT = t("控制分区，已选中", "Control tab, selected", "操作タブ・選択中");
                } else {
                    strT = t("控制分区", "Control tab", "操作タブ");
                }
                textView.setContentDescription(strT);
            }
            i++;
        }
    }

    private final void renderHeader() {
        TextView textView;
        View view;
        int good;
        TextView textView2 = this.bubbleCaption;
        if (textView2 != null) {
            textView2.setText("雀");
        }
        TextView textView3 = this.bubbleCaption;
        if (textView3 != null) {
            textView3.setTextColor(this.style.getInk());
        }
        int i = this.ballHidden ? 4 : 0;
        TextView textView4 = this.bubbleCaption;
        if ((textView4 == null || textView4.getVisibility() != i) && (textView = this.bubbleCaption) != null) {
            textView.setVisibility(i);
        }
        View view2 = this.bubbleDot;
        if ((view2 == null || view2.getVisibility() != i) && (view = this.bubbleDot) != null) {
            view.setVisibility(i);
        }
        View view3 = this.bubbleDot;
        if (view3 != null) {
            view3.setBackground(FloatingStyle.circle$default(this.style, liveDotColor(), null, 0, 6, null));
        }
        View view4 = this.bubble;
        if (view4 != null) {
            view4.setContentDescription(bubbleDescription(this.machine.getShape() == FloatingShape.PARKED));
        }
        renderCapsule();
        View view5 = this.titleDot;
        if (view5 != null) {
            view5.setBackground(FloatingStyle.circle$default(this.style, liveDotColor(), null, 0, 6, null));
        }
        TextView textView5 = this.title;
        if (textView5 != null) {
            textView5.setText(assistantTitle());
        }
        TextView textView6 = this.statusPill;
        if (textView6 != null) {
            textView6.setText(pillText());
        }
        TextView textView7 = this.statusPill;
        if (textView7 != null) {
            textView7.setBackground(this.style.statusPill(running()));
        }
        TextView textView8 = this.statusPill;
        if (textView8 != null) {
            FloatingStyle floatingStyle = this.style;
            if (isDemo()) {
                good = this.style.getWarn();
            } else {
                good = running() ? this.style.getGood() : this.style.getMuted();
            }
            floatingStyle.textColor(textView8, good);
        }
        View view6 = this.dragHandle;
        if (view6 != null) {
            view6.setContentDescription(t("拖动悬浮窗", "Drag the window", "ウィンドウを移動"));
        }
        LinearLayout linearLayout = this.labelGroup;
        if (linearLayout != null) {
            linearLayout.setContentDescription(t("拖动悬浮窗", "Drag the window", "ウィンドウを移動"));
        }
        if (panelOpen()) {
            styleTabs();
        }
    }

    private final void renderCapsule() {
        View view;
        TextView textView;
        View view2 = this.capsuleDot;
        if (view2 != null) {
            view2.setBackground(FloatingStyle.circle$default(this.style, liveDotColor(), null, 0, 6, null));
        }
        TextView textView2 = this.capsuleText;
        if (textView2 != null) {
            textView2.setText(capsuleLabel());
        }
        int i = this.ballHidden ? 4 : 0;
        View view3 = this.capsuleDot;
        if ((view3 == null || view3.getVisibility() != i) && (view = this.capsuleDot) != null) {
            view.setVisibility(i);
        }
        TextView textView3 = this.capsuleText;
        if ((textView3 == null || textView3.getVisibility() != i) && (textView = this.capsuleText) != null) {
            textView.setVisibility(i);
        }
        View view4 = this.capsule;
        if (view4 != null) {
            view4.setContentDescription(capsuleDescription());
        }
    }

    private final void showTab() throws JSONException {
        LinearLayout linearLayout;
        ScrollView scrollView = this.scroll;
        if (scrollView == null || (linearLayout = this.body) == null) {
            return;
        }
        scrollView.scrollTo(0, 0);
        linearLayout.removeAllViews();
        releaseTimedLockViews();
        this.settingsPane = null;
        if (this.helpOpen) {
            renderHelp(linearLayout);
            styleTabs();
            return;
        }
        int i = this.tab;
        if (i == 0) {
            renderControl();
        } else if (i == 1) {
            renderStatusPane();
        } else {
            renderSettings();
        }
        styleTabs();
    }

    private final void renderControl() throws JSONException {
        LinearLayout linearLayout = this.body;
        if (linearLayout == null) {
            return;
        }
        if (this.helpOpen) {
            showTab();
            return;
        }
        linearLayout.removeAllViews();
        releaseTimedLockViews();
        linearLayout.addView(autoCard());
        linearLayout.addView(this.style.spacer(8));
        linearLayout.addView(rematchCard());
        linearLayout.addView(this.style.spacer(8));
        linearLayout.addView(recommendationPanelCard());
        linearLayout.addView(this.style.spacer(8));
        linearLayout.addView(namingCard());
        linearLayout.addView(this.style.spacer(8));
        linearLayout.addView(timedLockCard());
        linearLayout.addView(this.style.spacer(12));
        linearLayout.addView(stopButton());
    }

    private final void addCardMark(LinearLayout row, int kind) {
        if (this.width < 290) {
            return;
        }
        FloatingSymbolView floatingSymbolView = new FloatingSymbolView(this.context, kind, this.style.getAccent());
        FloatingStyle floatingStyle = this.style;
        floatingSymbolView.setBackground(FloatingStyle.shape$default(floatingStyle, floatingStyle.getAccentSoft(), dp(8), null, 0, 12, null));
        floatingSymbolView.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(28), dp(28));
        layoutParams.rightMargin = dp(10);
        Unit unit = Unit.INSTANCE;
        row.addView(floatingSymbolView, layoutParams);
    }

    private final LinearLayout autoCard() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(10));
        LinearLayout linearLayoutRow = this.style.row(52);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        TextView textViewText = this.style.text(t("无人值守", "Unattended", "無人運転"), 14.0f, this.style.getInk(), true);
        textViewText.setMaxLines(2);
        addCardMark(linearLayoutRow, 1);
        this.autoName = textViewText;
        TextView textViewText$default = FloatingStyle.text$default(this.style, autoCaptionText(), 11.0f, this.style.getMuted(), false, 8, null);
        textViewText$default.setMaxLines(2);
        textViewText$default.setPadding(0, dp(2), 0, 0);
        this.autoCaption = textViewText$default;
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.addView(textViewText$default, new LinearLayout.LayoutParams(-1, -2));
        linearLayoutRow.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Switch switchSwitchOn = switchOn(this.auto.getEnabled(), t("无人值守模式开关", "Unattended switch", "無人運転スイッチ"));
        this.autoSwitch = switchSwitchOn;
        switchSwitchOn.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda28
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) throws JSONException {
                AiFloatingWindow.autoCard$lambda$59(this.f$0, compoundButton, z);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(48), dp(this.style.getTouchTarget()));
        layoutParams.gravity = 16;
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(switchSwitchOn, layoutParams);
        linearLayout.addView(linearLayoutRow, new LinearLayout.LayoutParams(-1, -2));
        renderAutoCard();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void autoCard$lambda$59(AiFloatingWindow aiFloatingWindow, CompoundButton compoundButton, boolean z) throws JSONException {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        if (z != aiFloatingWindow.auto.getEnabled()) {
            aiFloatingWindow.toggleAuto.invoke();
        }
        aiFloatingWindow.renderState();
    }

    private final String autoCaptionText() {
        return t("按 AI 首选自动出牌，可随时暂停；手动出牌会关闭此模式", "Plays the AI's first choice; pause any time. A manual discard turns it off", "AI の第一候補で自動打牌。いつでも停止可。手動打牌で解除");
    }

    private final void renderState() throws JSONException {
        renderHeader();
        renderAutoCard();
        if (panelOpen() && this.tab == 0 && !this.helpOpen) {
            applyRematch();
            applyPanel(RecommendationPanelSettings.read(this.context));
            applyNaming(storedNaming());
        }
        if (panelOpen() && this.tab == 1 && !this.helpOpen) {
            renderStatusPane();
        }
    }

    private final void renderAutoCard() {
        Switch r0 = this.autoSwitch;
        if (r0 == null) {
            return;
        }
        applyChecked(r0, this.auto.getEnabled());
        r0.refreshDrawableState();
        switchColors(this.autoSwitch, this.auto.getEnabled(), this.auto.getEnabled() && !isDemo());
        TextView textView = this.autoName;
        if (textView != null) {
            textView.setText(t("无人值守", "Unattended", "無人運転"));
        }
        TextView textView2 = this.autoName;
        if (textView2 != null) {
            textView2.setTextColor(this.auto.getEnabled() ? this.style.getInk() : this.style.getInkSoft());
        }
        Switch r1 = this.autoSwitch;
        if (r1 != null) {
            r1.setContentDescription(t("无人值守模式开关", "Unattended switch", "無人運転スイッチ"));
        }
        TextView textView3 = this.autoCaption;
        if (textView3 != null) {
            textView3.setText((StringsKt.isBlank(this.auto.getMessage()) || !this.auto.getEnabled()) ? autoCaptionText() : ManagerLanguageText.INSTANCE.trim(this.auto.getMessage(), this.language));
        }
        TextView textView4 = this.autoCaption;
        if (textView4 != null) {
            this.style.textColor(textView4, (!this.auto.getEnabled() || isDemo()) ? this.style.getMuted() : this.style.getGood());
        }
    }

    private final LinearLayout rematchCard() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(10));
        LinearLayout linearLayoutRow = this.style.row(52);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        TextView textViewText = this.style.text(t("自动下一局", "Auto next game", "自動次局"), 14.0f, this.style.getInk(), true);
        textViewText.setMaxLines(2);
        addCardMark(linearLayoutRow, 2);
        this.rematchName = textViewText;
        TextView textViewText$default = FloatingStyle.text$default(this.style, rematchCaptionText(), 11.0f, this.style.getMuted(), false, 8, null);
        textViewText$default.setMaxLines(2);
        textViewText$default.setPadding(0, dp(2), 0, 0);
        this.rematchCaption = textViewText$default;
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.addView(textViewText$default, new LinearLayout.LayoutParams(-1, -2));
        linearLayoutRow.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewChrome = chrome(ui("ⓘ", "ⓘ", "ⓘ"), 26);
        textViewChrome.setTextSize(15.0f);
        FloatingStyle floatingStyle = this.style;
        floatingStyle.textColor(textViewChrome, floatingStyle.getMuted());
        textViewChrome.setBackground(null);
        textViewChrome.setContentDescription(t("自动下一局说明", "What auto next game does", "自動次局の説明"));
        textViewChrome.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                AiFloatingWindow.rematchCard$lambda$67$lambda$66(this.f$0, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(44), dp(44));
        layoutParams.rightMargin = dp(2);
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(textViewChrome, layoutParams);
        Switch switchSwitchOn = switchOn(this.rematchState.getEnabled(), t("整场结束后自动匹配（实验性）", "Auto rematch after a game (experimental)", "終局後の自動再戦（試験的）"));
        this.rematchSwitch = switchSwitchOn;
        switchSwitchOn.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda25
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                AiFloatingWindow.rematchCard$lambda$69(this.f$0, compoundButton, z);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(48), dp(this.style.getTouchTarget()));
        layoutParams2.gravity = 16;
        Unit unit2 = Unit.INSTANCE;
        linearLayoutRow.addView(switchSwitchOn, layoutParams2);
        linearLayout.addView(linearLayoutRow, new LinearLayout.LayoutParams(-1, -2));
        applyRematch();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void rematchCard$lambda$67$lambda$66(AiFloatingWindow aiFloatingWindow, View view) throws JSONException {
        aiFloatingWindow.helpOpen = true;
        aiFloatingWindow.showTab();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void rematchCard$lambda$69(AiFloatingWindow aiFloatingWindow, CompoundButton compoundButton, boolean z) {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        aiFloatingWindow.onRematchTap(z);
    }

    private final String rematchCaptionText() {
        return t("整场结束后调用游戏的“下一局”；与无人值守独立", "Calls the game's own “Next game” after a match; independent of unattended", "終局後にゲームの「次局」を押す。無人運転とは独立");
    }

    private final LinearLayout recommendationPanelCard() {
        Object objM3584constructorimpl;
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(10));
        LinearLayout linearLayoutRow = this.style.row(52);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        TextView textViewText = this.style.text(t("推荐与番点", "Hints & yaku", "候補と翻"), 14.0f, this.style.getInk(), true);
        textViewText.setMaxLines(2);
        addCardMark(linearLayoutRow, 0);
        this.panelName = textViewText;
        TextView textViewText$default = FloatingStyle.text$default(this.style, panelCaptionText(), 11.0f, this.style.getMuted(), false, 8, null);
        textViewText$default.setMaxLines(2);
        textViewText$default.setPadding(0, dp(2), 0, 0);
        this.panelCaption = textViewText$default;
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.addView(textViewText$default, new LinearLayout.LayoutParams(-1, -2));
        linearLayoutRow.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(RecommendationPanelSettings.read(this.context)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = true;
        }
        boolean zBooleanValue = ((Boolean) objM3584constructorimpl).booleanValue();
        Switch switchSwitchOn = switchOn(zBooleanValue, t("推荐与番点面板开关", "Hints & yaku panel switch", "候補と翻パネル"));
        this.panelSwitch = switchSwitchOn;
        this.appliedPanelEnabled = null;
        switchSwitchOn.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda11
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                AiFloatingWindow.recommendationPanelCard$lambda$76(this.f$0, compoundButton, z);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(48), dp(this.style.getTouchTarget()));
        layoutParams.gravity = 16;
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(switchSwitchOn, layoutParams);
        linearLayout.addView(linearLayoutRow, new LinearLayout.LayoutParams(-1, -2));
        applyPanel(zBooleanValue);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void recommendationPanelCard$lambda$76(AiFloatingWindow aiFloatingWindow, CompoundButton compoundButton, boolean z) {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        aiFloatingWindow.onPanelTap(z);
    }

    private final void onPanelTap(boolean checked) {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(RecommendationPanelSettings.save(this.context, checked)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        Boolean boolValueOf = Boolean.valueOf(checked);
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = boolValueOf;
        }
        boolean zBooleanValue = ((Boolean) objM3584constructorimpl).booleanValue();
        this.appliedPanelEnabled = null;
        applyPanel(zBooleanValue);
    }

    private final boolean applyPanel(boolean enabled) {
        if (this.panelSwitch == null || Intrinsics.areEqual(this.appliedPanelEnabled, Boolean.valueOf(enabled))) {
            return false;
        }
        this.appliedPanelEnabled = Boolean.valueOf(enabled);
        Switch r0 = this.panelSwitch;
        if (r0 != null) {
            applyChecked(r0, enabled);
        }
        switchColors(this.panelSwitch, enabled, enabled);
        Switch r1 = this.panelSwitch;
        if (r1 != null) {
            r1.refreshDrawableState();
        }
        TextView textView = this.panelName;
        if (textView != null) {
            textView.setText(t("推荐与番点", "Hints & yaku", "候補と翻"));
        }
        TextView textView2 = this.panelName;
        if (textView2 != null) {
            FloatingStyle floatingStyle = this.style;
            textView2.setTextColor(enabled ? floatingStyle.getInk() : floatingStyle.getInkSoft());
        }
        TextView textView3 = this.panelCaption;
        if (textView3 != null) {
            textView3.setText(panelCaptionText(enabled));
        }
        TextView textView4 = this.panelCaption;
        if (textView4 != null) {
            FloatingStyle floatingStyle2 = this.style;
            floatingStyle2.textColor(textView4, enabled ? floatingStyle2.getMuted() : floatingStyle2.getFaint());
        }
        Switch r5 = this.panelSwitch;
        if (r5 == null) {
            return true;
        }
        r5.setContentDescription(t("推荐与番点面板开关", "Hints & yaku panel switch", "候補と翻パネル"));
        return true;
    }

    private final String panelCaptionText() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(RecommendationPanelSettings.read(this.context)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = true;
        }
        return panelCaptionText(((Boolean) objM3584constructorimpl).booleanValue());
    }

    private final String panelCaptionText(boolean enabled) {
        if (enabled) {
            return t("固定面板显示建议牌与番点，可随时在此关闭", "The fixed panel shows suggested tiles and yaku; you can hide it here any time", "固定パネルに候補牌と翻を表示。ここでいつでも非表示にできます");
        }
        return t("已隐藏建议牌与番点，其他功能不受影响", "Suggested tiles and yaku are hidden; everything else keeps working", "候補牌と翻は非表示。他の機能は影響を受けません");
    }

    private final LinearLayout timedLockCard() throws JSONException {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(TimedLockSettings.INSTANCE.snapshot(this.context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        TimedLockSnapshot timedLockSnapshot = this.timedLock;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = timedLockSnapshot;
        }
        updateTimedLock((TimedLockSnapshot) objM3584constructorimpl);
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(10));
        LinearLayout linearLayoutRow = this.style.row(52);
        addCardMark(linearLayoutRow, 0);
        FloatingStyle floatingStyle = this.style;
        TextView textViewText = floatingStyle.text("", 14.0f, floatingStyle.getInk(), true);
        textViewText.setMinimumWidth(0);
        textViewText.setEllipsize(null);
        this.timedLockName = textViewText;
        linearLayoutRow.addView(textViewText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewChrome = chrome("ⓘ", 26);
        textViewChrome.setTextSize(15.0f);
        FloatingStyle floatingStyle2 = this.style;
        floatingStyle2.textColor(textViewChrome, floatingStyle2.getMuted());
        textViewChrome.setBackground(null);
        textViewChrome.setContentDescription(t("定时退出说明", "About timed exit", "タイマー終了の説明"));
        textViewChrome.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                AiFloatingWindow.timedLockCard$lambda$86$lambda$85(this.f$0, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(this.style.getTouchTarget()), -2);
        layoutParams.rightMargin = dp(2);
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(textViewChrome, layoutParams);
        Switch switchSwitchOn = switchOn(this.timedLock.getEnabled(), t("定时退出开关", "Timed exit switch", "タイマー終了のスイッチ"));
        switchSwitchOn.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda38
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) throws JSONException {
                AiFloatingWindow.timedLockCard$lambda$89$lambda$88(this.f$0, compoundButton, z);
            }
        });
        this.timedLockSwitch = switchSwitchOn;
        linearLayoutRow.addView(switchSwitchOn, new LinearLayout.LayoutParams(dp(48), -2));
        linearLayout.addView(linearLayoutRow);
        FloatingStyle floatingStyle3 = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle3, "", 11.0f, floatingStyle3.getMuted(), false, 8, null);
        textViewText$default.setEllipsize(null);
        textViewText$default.setPadding(0, dp(2), 0, dp(6));
        this.timedLockCaption = textViewText$default;
        linearLayout.addView(textViewText$default, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(timedLockDurationRow(true));
        linearLayout.addView(timedLockDurationRow(false));
        paintTimedLock();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void timedLockCard$lambda$86$lambda$85(AiFloatingWindow aiFloatingWindow, View view) throws JSONException {
        aiFloatingWindow.helpOpen = true;
        aiFloatingWindow.showTab();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void timedLockCard$lambda$89$lambda$88(AiFloatingWindow aiFloatingWindow, CompoundButton compoundButton, boolean z) throws JSONException {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        if (aiFloatingWindow.timedLockPainting || z == aiFloatingWindow.timedLock.getEnabled()) {
            return;
        }
        aiFloatingWindow.configureTimedLock(z);
    }

    private final LinearLayout timedLockDurationRow(final boolean hours) {
        String strT;
        String str;
        String strT2;
        LinearLayout linearLayoutRow = this.style.row(52);
        String strT3 = t(hours ? "小时" : "分钟", hours ? "Hours" : "Minutes", hours ? "時間" : "分");
        LinearLayout linearLayout = new LinearLayout(linearLayoutRow.getContext());
        linearLayout.setOrientation(1);
        FloatingStyle floatingStyle = this.style;
        linearLayout.addView(FloatingStyle.text$default(floatingStyle, strT3, 11.0f, floatingStyle.getMuted(), false, 8, null));
        FloatingStyle floatingStyle2 = this.style;
        TextView textViewText = floatingStyle2.text("", 14.0f, floatingStyle2.getAccent(), true);
        textViewText.setEllipsize(null);
        textViewText.setPadding(0, dp(2), 0, 0);
        if (hours) {
            this.timedLockHoursValue = textViewText;
        } else {
            this.timedLockMinutesValue = textViewText;
        }
        linearLayout.addView(textViewText);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.rightMargin = dp(6);
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(linearLayout, layoutParams);
        int i = 0;
        while (i < 2) {
            final int i2 = i == 0 ? -1 : 1;
            FloatingStyle floatingStyle3 = this.style;
            TextView textViewText2 = floatingStyle3.text(i2 < 0 ? "−" : "+", 18.0f, floatingStyle3.getInkSoft(), true);
            textViewText2.setGravity(17);
            textViewText2.setMinimumHeight(dp(this.style.getTouchTarget()));
            textViewText2.setPadding(0, dp(4), 0, dp(4));
            FloatingStyle floatingStyle4 = this.style;
            textViewText2.setBackground(FloatingStyle.tinted$default(floatingStyle4, floatingStyle4.getAccentSoft(), dp(8), null, 0, 12, null));
            if (hours) {
                if (i2 < 0) {
                    strT2 = t("减少小时", "Decrease hours", "時間を減らす");
                } else {
                    strT2 = t("增加小时", "Increase hours", "時間を増やす");
                }
                str = strT2;
            } else {
                if (i2 < 0) {
                    strT = t("减少分钟", "Decrease minutes", "分を減らす");
                } else {
                    strT = t("增加分钟", "Increase minutes", "分を増やす");
                }
                str = strT;
            }
            textViewText2.setContentDescription(str);
            textViewText2.setClickable(true);
            textViewText2.setFocusable(true);
            textViewText2.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda36
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws JSONException {
                    this.f$0.adjustTimedLock(hours, i2);
                }
            });
            this.timedLockSteps[(hours ? 0 : 2) + i] = textViewText2;
            TextView textView = textViewText2;
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(this.style.getTouchTarget()), -2);
            if (i > 0) {
                layoutParams2.leftMargin = dp(4);
            }
            Unit unit2 = Unit.INSTANCE;
            linearLayoutRow.addView(textView, layoutParams2);
            i++;
        }
        return linearLayoutRow;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void adjustTimedLock(boolean hours, int step) throws JSONException {
        if (this.timedLock.getEnabled() || this.timedLockWriting) {
            return;
        }
        int iCoerceIn = this.timedLockHours;
        if (hours) {
            iCoerceIn = RangesKt.coerceIn(iCoerceIn + step, 0, 99);
        }
        int iCoerceIn2 = hours ? this.timedLockMinutes : RangesKt.coerceIn(this.timedLockMinutes + step, 0, 59);
        if (iCoerceIn == this.timedLockHours && iCoerceIn2 == this.timedLockMinutes) {
            return;
        }
        this.timedLockHours = iCoerceIn;
        this.timedLockMinutes = iCoerceIn2;
        this.timedLockDraft = true;
        this.timedLockNotice = "";
        if (iCoerceIn + iCoerceIn2 == 0) {
            this.timedLockNotice = "时长必须大于 0 分钟";
            paintTimedLock();
        } else {
            configureTimedLock(false);
        }
    }

    private final void configureTimedLock(boolean enabled) throws JSONException {
        Object objM3584constructorimpl;
        if (this.timedLockWriting) {
            return;
        }
        if (enabled && this.timedLockHours + this.timedLockMinutes == 0) {
            this.timedLockNotice = "时长必须大于 0 分钟";
            paintTimedLock();
            return;
        }
        this.timedLockWriting = true;
        this.timedLockNotice = "";
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(TimedLockSettings.INSTANCE.configure(this.context, this.timedLockHours, this.timedLockMinutes, enabled));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        TimedLockSnapshot timedLockSnapshot = (TimedLockSnapshot) objM3584constructorimpl;
        this.timedLockWriting = false;
        if (timedLockSnapshot == null) {
            this.timedLockNotice = "定时设置保存失败";
        } else {
            this.timedLockDraft = false;
            updateTimedLock(timedLockSnapshot);
            if (timedLockSnapshot.getEnabled() != enabled || Intrinsics.areEqual(timedLockSnapshot.getPhase(), "error")) {
                String message = timedLockSnapshot.getMessage();
                if (StringsKt.isBlank(message)) {
                    message = "定时设置未生效，请检查助手状态";
                }
                this.timedLockNotice = message;
            }
        }
        paintTimedLock();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x007f, code lost:
    
        if (r0.equals("error") == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0086, code lost:
    
        if (r0.equals("done") == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x008d, code lost:
    
        if (r0.equals("executing") == false) goto L35;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final String timedLockStatusText(long seconds) {
        String phase = this.timedLock.getPhase();
        switch (phase.hashCode()) {
            case -1090974990:
                break;
            case 3089282:
                break;
            case 96784904:
                break;
            case 1116313165:
                if (phase.equals("waiting")) {
                    return t("时间已到 · 等待本场结算", "Time is up · waiting for match settlement", "時間終了 · 対局の精算待ち");
                }
                return t("已关闭", "Off", "オフ");
            case 1352226353:
                if (phase.equals("countdown")) {
                    if (this.timedLock.getEnabled()) {
                        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                        long j = 60;
                        String str = String.format(Locale.ROOT, "%02d:%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(seconds / ((long) 3600)), Long.valueOf((seconds / j) % j), Long.valueOf(seconds % j)}, 3));
                        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                        return str;
                    }
                    return t("已关闭", "Off", "オフ");
                }
                return t("已关闭", "Off", "オフ");
            default:
                return t("已关闭", "Off", "オフ");
        }
        if (!StringsKt.isBlank(this.timedLock.getMessage())) {
            return GameMenuText.INSTANCE.text(this.timedLock.getMessage(), this.language);
        }
        String phase2 = this.timedLock.getPhase();
        if (Intrinsics.areEqual(phase2, "executing")) {
            return t("正在退出雀魂并释放助手…", "Exiting Mahjong Soul and releasing the assistant…", "雀魂とアシストを終了中…");
        }
        if (Intrinsics.areEqual(phase2, "done")) {
            return t("已退出雀魂，等待系统自动息屏", "Mahjong Soul exited; waiting for system sleep", "雀魂を終了しました。システムの自動消灯待ちです");
        }
        return t("定时退出执行失败", "Timed exit failed", "タイマー終了に失敗しました");
    }

    private final void timedLockText(TextView view, String value) {
        if (view != null) {
            String str = value;
            if (TextUtils.equals(view.getText(), str)) {
                return;
            }
            view.setText(str);
        }
    }

    private final void timedLockColor(TextView view, int color) {
        if (view == null || view.getCurrentTextColor() == this.style.textInk(color)) {
            return;
        }
        this.style.textColor(view, color);
    }

    /* JADX WARN: Code restructure failed: missing block: B:118:0x0209, code lost:
    
        r4 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final void paintTimedLock() {
        long jCoerceAtLeast;
        String strTimedLockStatusText;
        String strTimedLockStatusText2;
        int danger;
        boolean z;
        Switch r0 = this.timedLockSwitch;
        if (r0 == null && this.timedLockStatus == null) {
            return;
        }
        if (r0 != null) {
            this.timedLockPainting = true;
            try {
                applyChecked(r0, this.timedLock.getEnabled());
                this.timedLockPainting = false;
            } catch (Throwable th) {
                this.timedLockPainting = false;
                throw th;
            }
        }
        TimedLockSnapshot timedLockSnapshot = this.paintedTimedLock;
        boolean z2 = (timedLockSnapshot != null && this.paintedTimedLockLanguage == this.language && timedLockSnapshot.getEnabled() == this.timedLock.getEnabled() && Intrinsics.areEqual(timedLockSnapshot.getPhase(), this.timedLock.getPhase()) && Intrinsics.areEqual(timedLockSnapshot.getMessage(), this.timedLock.getMessage()) && this.paintedTimedLockHours == this.timedLockHours && this.paintedTimedLockMinutes == this.timedLockMinutes && Intrinsics.areEqual(this.paintedTimedLockNotice, this.timedLockNotice)) ? false : true;
        if (z2) {
            timedLockText(this.timedLockName, t("定时退出", "Timed exit", "タイマー終了"));
            timedLockColor(this.timedLockName, this.timedLock.getEnabled() ? this.style.getInk() : this.style.getInkSoft());
            if (this.timedLockNotice.length() > 0) {
                strTimedLockStatusText2 = GameMenuText.INSTANCE.text(this.timedLockNotice, this.language);
            } else if (Intrinsics.areEqual(this.timedLock.getPhase(), "waiting") || Intrinsics.areEqual(this.timedLock.getPhase(), "executing") || Intrinsics.areEqual(this.timedLock.getPhase(), "done") || Intrinsics.areEqual(this.timedLock.getPhase(), "error")) {
                strTimedLockStatusText2 = timedLockStatusText(0L);
            } else {
                strTimedLockStatusText2 = this.timedLock.getEnabled() ? t("关闭后可修改时长", "Turn off to edit duration", "オフにして時間を変更") : t("到时退出，牌局中等本场结束", "Exits when due; waits for the match to end", "時間が来たら終了。対局中は終局を待ちます");
            }
            timedLockText(this.timedLockCaption, strTimedLockStatusText2);
            timedLockColor(this.timedLockCaption, (this.timedLockNotice.length() <= 0 && !Intrinsics.areEqual(this.timedLock.getPhase(), "error")) ? this.style.getMuted() : this.style.getDanger());
            TextView textView = this.timedLockHoursValue;
            if (textView != null && (timedLockSnapshot == null || this.paintedTimedLockHours != this.timedLockHours)) {
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str = String.format(Locale.ROOT, "%02d", Arrays.copyOf(new Object[]{Integer.valueOf(this.timedLockHours)}, 1));
                Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                timedLockText(textView, str);
            }
            TextView textView2 = this.timedLockMinutesValue;
            if (textView2 != null && (timedLockSnapshot == null || this.paintedTimedLockMinutes != this.timedLockMinutes)) {
                StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                String str2 = String.format(Locale.ROOT, "%02d", Arrays.copyOf(new Object[]{Integer.valueOf(this.timedLockMinutes)}, 1));
                Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                timedLockText(textView2, str2);
            }
            Switch r15 = this.timedLockSwitch;
            if (r15 != null) {
                if (timedLockSnapshot == null || timedLockSnapshot.getEnabled() != this.timedLock.getEnabled()) {
                    switchColors$default(this, r15, this.timedLock.getEnabled(), false, 4, null);
                }
                boolean z3 = (this.timedLockWriting || Intrinsics.areEqual(this.timedLock.getPhase(), "executing")) ? false : true;
                if (r15.isEnabled() != z3) {
                    r15.setEnabled(z3);
                }
            }
            boolean z4 = (this.timedLock.getEnabled() || this.timedLockWriting) ? false : true;
            int length = this.timedLockSteps.length;
            int i = 0;
            while (i < length) {
                TextView textView3 = this.timedLockSteps[i];
                if (textView3 != null) {
                    if (z4) {
                        z = i != 0 ? false : false;
                    }
                    if (textView3.isEnabled() != z) {
                        textView3.setEnabled(z);
                    }
                    float f = z ? 1.0f : 0.4f;
                    if (textView3.getAlpha() != f) {
                        textView3.setAlpha(f);
                    }
                }
                i++;
            }
            TextView textView4 = this.timedLockStatus;
            if (Intrinsics.areEqual(this.timedLock.getPhase(), "error") || this.timedLockNotice.length() > 0) {
                danger = this.style.getDanger();
            } else {
                danger = this.timedLock.getEnabled() ? this.style.getAccent() : this.style.getInkSoft();
            }
            timedLockColor(textView4, danger);
            this.paintedTimedLock = this.timedLock;
            this.paintedTimedLockHours = this.timedLockHours;
            this.paintedTimedLockMinutes = this.timedLockMinutes;
            this.paintedTimedLockNotice = this.timedLockNotice;
            this.paintedTimedLockLanguage = this.language;
        }
        if (this.timedLockStatus == null) {
            return;
        }
        if (this.timedLock.getEnabled() && Intrinsics.areEqual(this.timedLock.getPhase(), "countdown")) {
            jCoerceAtLeast = (RangesKt.coerceAtLeast(this.timedLock.getRemainingMs() - RangesKt.coerceAtLeast(SystemClock.elapsedRealtime() - this.timedLockReceivedAt, 0L), 0L) + ((long) 999)) / ((long) 1000);
        } else {
            jCoerceAtLeast = -1;
        }
        if (z2 || this.paintedTimedLockSeconds != jCoerceAtLeast) {
            TextView textView5 = this.timedLockStatus;
            if (this.timedLockNotice.length() > 0 && !this.timedLock.getEnabled()) {
                strTimedLockStatusText = GameMenuText.INSTANCE.text(this.timedLockNotice, this.language);
            } else {
                strTimedLockStatusText = timedLockStatusText(jCoerceAtLeast);
            }
            timedLockText(textView5, strTimedLockStatusText);
            this.paintedTimedLockSeconds = jCoerceAtLeast;
        }
    }

    private final OpponentNaming storedNaming() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(OpponentNamingSettings.INSTANCE.read(this.context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        OpponentNaming opponentNaming = new OpponentNaming(null, null, false, 7, null);
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = opponentNaming;
        }
        return (OpponentNaming) objM3584constructorimpl;
    }

    private final LinearLayout namingCard() {
        int i;
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(6), dp(12), dp(10));
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textViewText = this.style.text(t("对手名称", "Opponent names", "相手の名前"), 14.0f, this.style.getInk(), true);
        textViewText.setMaxLines(2);
        this.namingName = textViewText;
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        FloatingStyle floatingStyle = this.style;
        TextView textViewText2 = floatingStyle.text("", 11.0f, floatingStyle.getAccent(), true);
        textViewText2.setGravity(17);
        textViewText2.setPadding(dp(8), dp(2), dp(8), dp(2));
        textViewText2.setBackground(this.style.valueTag());
        this.namingState = textViewText2;
        linearLayout2.addView(textViewText2, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(0);
        this.namingChoices = linearLayout3;
        linearLayout2.setMinimumHeight(dp(this.style.getTouchTarget()));
        linearLayout2.setBackground(FloatingStyle.tinted$default(this.style, 0, dp(9), null, 0, 12, null));
        linearLayout2.setContentDescription(t("展开对手名称设置", "Expand opponent name settings", "相手の名前設定を開く"));
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AiFloatingWindow.namingCard$lambda$108(this.f$0, view);
            }
        });
        FloatingStyle floatingStyle2 = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle2, "›", 18.0f, floatingStyle2.getMuted(), false, 8, null);
        textViewText$default.setGravity(17);
        linearLayout2.addView(textViewText$default, new LinearLayout.LayoutParams(dp(22), dp(this.style.getTouchTarget())));
        this.namingCells.clear();
        Iterator<T> it = this.namingModes.iterator();
        int i2 = 0;
        while (true) {
            i = 36;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final OpponentNamingMode opponentNamingMode = (OpponentNamingMode) next;
            TextView textViewText3 = this.style.text(namingModeLabel(opponentNamingMode), 11.5f, this.style.getInkSoft(), true);
            textViewText3.setGravity(17);
            textViewText3.setMinimumHeight(dp(36));
            textViewText3.setPadding(dp(4), dp(4), dp(4), dp(4));
            textViewText3.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.onNamingMode(opponentNamingMode);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i2 > 0) {
                layoutParams.leftMargin = dp(4);
            }
            linearLayout3.addView(textViewText3, layoutParams);
            this.namingCells.add(textViewText3);
            i2 = i3;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(6);
        Unit unit = Unit.INSTANCE;
        linearLayout.addView(linearLayout3, layoutParams2);
        LinearLayout linearLayout4 = new LinearLayout(this.context);
        linearLayout4.setOrientation(1);
        this.namingEditor = linearLayout4;
        this.namingInputs.clear();
        this.namingLabels.clear();
        int i4 = 0;
        while (i4 < 3) {
            LinearLayout linearLayout5 = new LinearLayout(this.context);
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(16);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = dp(4);
            linearLayout5.setLayoutParams(layoutParams3);
            TextView textViewText$default2 = FloatingStyle.text$default(this.style, namingSlotLabel(i4), 11.0f, this.style.getMuted(), false, 8, null);
            textViewText$default2.setPadding(0, 0, dp(6), 0);
            this.namingLabels.add(textViewText$default2);
            linearLayout5.addView(textViewText$default2, new LinearLayout.LayoutParams(dp(i), -2));
            final EditText editText = new EditText(this.context);
            editText.setTextSize(12.0f);
            editText.setTextColor(this.style.getInk());
            editText.setSingleLine(true);
            editText.setInputType(1);
            editText.setFocusable(true);
            editText.setFocusableInTouchMode(true);
            editText.setShowSoftInputOnFocus(true);
            editText.setImeOptions(6);
            editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda31
                @Override // android.widget.TextView.OnEditorActionListener
                public final boolean onEditorAction(TextView textView, int i5, KeyEvent keyEvent) {
                    return AiFloatingWindow.namingCard$lambda$121$lambda$117(editText, textView, i5, keyEvent);
                }
            });
            editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda32
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    AiFloatingWindow.namingCard$lambda$121$lambda$120(this.f$0, view, z);
                }
            });
            FloatingStyle floatingStyle3 = this.style;
            editText.setBackground(FloatingStyle.shape$default(floatingStyle3, floatingStyle3.cardColor(this.opacity), dp(8), Integer.valueOf(this.style.cardStroke()), 0, 8, null));
            editText.setPadding(dp(8), dp(6), dp(8), dp(6));
            linearLayout5.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
            LinearLayout linearLayout6 = this.namingEditor;
            if (linearLayout6 != null) {
                linearLayout6.addView(linearLayout5);
            }
            this.namingInputs.add(editText);
            i4++;
            i = 36;
        }
        linearLayout.addView(this.namingEditor);
        TextView textViewText4 = this.style.text(t("保存名称", "Save names", "名前を保存"), 12.0f, this.style.getInk(), true);
        textViewText4.setGravity(17);
        textViewText4.setMinimumHeight(dp(this.style.getTouchTarget()));
        FloatingStyle floatingStyle4 = this.style;
        textViewText4.setBackground(FloatingStyle.tinted$default(floatingStyle4, floatingStyle4.getAccentSoft(), dp(12), null, 0, 12, null));
        textViewText4.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.onNamingSave();
            }
        });
        this.namingSave = textViewText4;
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = dp(4);
        Unit unit2 = Unit.INSTANCE;
        linearLayout.addView(textViewText4, layoutParams4);
        FloatingStyle floatingStyle5 = this.style;
        TextView textViewText$default3 = FloatingStyle.text$default(floatingStyle5, "", 11.0f, floatingStyle5.getMuted(), false, 8, null);
        textViewText$default3.setMaxLines(3);
        this.namingNote = textViewText$default3;
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = dp(4);
        Unit unit3 = Unit.INSTANCE;
        linearLayout.addView(textViewText$default3, layoutParams5);
        this.appliedNamingKey = null;
        applyNaming(storedNaming());
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void namingCard$lambda$108(AiFloatingWindow aiFloatingWindow, View view) {
        aiFloatingWindow.namingExpanded = !aiFloatingWindow.namingExpanded;
        aiFloatingWindow.applyNaming(aiFloatingWindow.storedNaming());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean namingCard$lambda$121$lambda$117(EditText editText, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        editText.clearFocus();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void namingCard$lambda$121$lambda$120(final AiFloatingWindow aiFloatingWindow, View view, boolean z) {
        if (z) {
            aiFloatingWindow.setImeInputActive(true);
        } else {
            view.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    AiFloatingWindow.namingCard$lambda$121$lambda$120$lambda$119(this.f$0);
                }
            }, 120L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void namingCard$lambda$121$lambda$120$lambda$119(AiFloatingWindow aiFloatingWindow) {
        ArrayList<EditText> arrayList = aiFloatingWindow.namingInputs;
        if (!(arrayList instanceof Collection) || !arrayList.isEmpty()) {
            Iterator<T> it = arrayList.iterator();
            while (it.hasNext()) {
                if (((EditText) it.next()).hasFocus()) {
                    return;
                }
            }
        }
        aiFloatingWindow.setImeInputActive(false);
        aiFloatingWindow.onNamingSave();
    }

    private final String namingModeLabel(OpponentNamingMode mode) {
        int i = WhenMappings.$EnumSwitchMapping$1[mode.ordinal()];
        if (i == 1) {
            return t("预设昵称", "Preset names", "プリセット名");
        }
        if (i == 2) {
            return t("自定义", "Custom", "カスタム");
        }
        return t("正常", "Normal", "通常");
    }

    private final String namingModeState(OpponentNamingMode mode) {
        int i = WhenMappings.$EnumSwitchMapping$1[mode.ordinal()];
        if (i == 1) {
            return t("预设昵称", "Preset names", "プリセット名");
        }
        if (i == 2) {
            return t("自定义", "Custom", "カスタム");
        }
        return t("正常显示", "Server names", "通常表示");
    }

    private final String namingSlotLabel(int slot) {
        if (slot == 1) {
            return t("对家", "Top", "対面");
        }
        if (slot == 2) {
            return t("右家", "Right", "下家");
        }
        return t("左家", "Left", "上家");
    }

    private final void applyNaming(OpponentNaming stored) {
        Drawable drawableTinted$default;
        int i = 0;
        boolean z = stored.getMode() == OpponentNamingMode.CUSTOM;
        TextView textView = this.namingName;
        if (textView != null) {
            textView.setText(t("对手名称", "Opponent names", "相手の名前"));
        }
        TextView textView2 = this.namingState;
        if (textView2 != null) {
            textView2.setText(namingModeState(stored.getMode()));
        }
        TextView textView3 = this.namingState;
        if (textView3 != null) {
            textView3.setTextColor(this.namingNotice != null ? this.style.getWarn() : this.style.getAccent());
        }
        int i2 = 0;
        for (Object obj : this.namingCells) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            TextView textView4 = (TextView) obj;
            OpponentNamingMode opponentNamingMode = this.namingModes.get(i2);
            boolean z2 = opponentNamingMode == stored.getMode();
            textView4.setText(namingModeLabel(opponentNamingMode));
            FloatingStyle floatingStyle = this.style;
            textView4.setTextColor(z2 ? floatingStyle.getOnAccent() : floatingStyle.getInkSoft());
            if (!Intrinsics.areEqual(textView4.getTag(), Boolean.valueOf(z2))) {
                if (z2) {
                    FloatingStyle floatingStyle2 = this.style;
                    drawableTinted$default = FloatingStyle.tinted$default(floatingStyle2, floatingStyle2.getAccent(), dp(10), null, 0, 12, null);
                } else {
                    FloatingStyle floatingStyle3 = this.style;
                    drawableTinted$default = FloatingStyle.tinted$default(floatingStyle3, floatingStyle3.getTabTrack(), dp(10), null, 0, 12, null);
                }
                textView4.setBackground(drawableTinted$default);
                textView4.setTag(Boolean.valueOf(z2));
            }
            textView4.setContentDescription(namingModeLabel(opponentNamingMode));
            i2 = i3;
        }
        LinearLayout linearLayout = this.namingChoices;
        if (linearLayout != null) {
            linearLayout.setVisibility(this.namingExpanded ? 0 : 8);
        }
        LinearLayout linearLayout2 = this.namingEditor;
        if (linearLayout2 != null) {
            linearLayout2.setVisibility((z && this.namingExpanded) ? 0 : 8);
        }
        TextView textView5 = this.namingSave;
        if (textView5 != null) {
            textView5.setVisibility((z && this.namingExpanded) ? 0 : 8);
        }
        TextView textView6 = this.namingSave;
        if (textView6 != null) {
            textView6.setText(t("保存名称", "Save names", "名前を保存"));
        }
        TextView textView7 = this.namingSave;
        if (textView7 != null) {
            textView7.setContentDescription(t("保存名称", "Save names", "名前を保存"));
        }
        String string = stored.toJson().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        if (z && !Intrinsics.areEqual(this.appliedNamingKey, string)) {
            int i4 = 0;
            for (Object obj2 : this.namingInputs) {
                int i5 = i4 + 1;
                if (i4 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                EditText editText = (EditText) obj2;
                editText.setHint(t("留空保留原名", "Empty keeps the name", "空欄なら元の名前"));
                if (!editText.hasFocus()) {
                    String strNameAt = stored.nameAt(i4);
                    if (!Intrinsics.areEqual(editText.getText().toString(), strNameAt)) {
                        editText.setText(strNameAt);
                    }
                }
                i4 = i5;
            }
            int i6 = 0;
            for (Object obj3 : this.namingLabels) {
                int i7 = i6 + 1;
                if (i6 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                ((TextView) obj3).setText(namingSlotLabel(i6));
                i6 = i7;
            }
        }
        this.appliedNamingKey = string;
        TextView textView8 = this.namingNote;
        if (textView8 != null) {
            if (!this.namingExpanded && this.namingNotice == null) {
                i = 8;
            }
            textView8.setVisibility(i);
        }
        TextView textView9 = this.namingNote;
        if (textView9 != null) {
            textView9.setText(namingNoteText(stored));
        }
        TextView textView10 = this.namingNote;
        if (textView10 != null) {
            FloatingStyle floatingStyle4 = this.style;
            floatingStyle4.textColor(textView10, this.namingNotice != null ? floatingStyle4.getWarn() : floatingStyle4.getMuted());
        }
    }

    private final String namingNoteText(OpponentNaming stored) {
        String str = this.namingNotice;
        if (str != null) {
            return str;
        }
        int i = WhenMappings.$EnumSwitchMapping$1[stored.getMode().ordinal()];
        if (i == 1) {
            return t("三位对手显示预设昵称 · 当前牌桌立即生效", "Opponents show preset names; applies to the current table", "相手はプリセット名で表示。現在の対局に反映");
        }
        if (i == 2) {
            return t("留空的一席保留原名 · 当前牌桌立即生效", "An empty field keeps that seat's name; applies to the current table", "空欄の席は元の名前のまま。現在の対局に反映");
        }
        return t("保留对手原名 · 当前牌桌立即生效", "Server names are kept; applies to the current table", "元の名前のまま。現在の対局に反映");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onNamingMode(OpponentNamingMode mode) {
        Object objM3584constructorimpl;
        OpponentNaming opponentNamingStoredNaming = storedNaming();
        if (this.namingWriting || mode == opponentNamingStoredNaming.getMode()) {
            return;
        }
        this.namingWriting = true;
        this.namingNotice = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(OpponentNamingSettings.applyPatch$default(OpponentNamingSettings.INSTANCE, this.context, mode.getWire(), null, null, 8, null));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        OpponentNaming opponentNamingStoredNaming2 = (OpponentNaming) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
        this.namingWriting = false;
        if (opponentNamingStoredNaming2 == null) {
            this.namingNotice = t("名称模式未保存", "The mode was not saved", "モードを保存できません");
        }
        if (opponentNamingStoredNaming2 == null) {
            opponentNamingStoredNaming2 = storedNaming();
        }
        applyNaming(opponentNamingStoredNaming2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onNamingSave() {
        Object objM3584constructorimpl;
        String strT;
        if (this.namingWriting || this.namingEditor == null) {
            return;
        }
        OpponentNaming opponentNamingStoredNaming = storedNaming();
        ArrayList<EditText> arrayList = this.namingInputs;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList, 10));
        Iterator<T> it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((EditText) it.next()).getText().toString());
        }
        ArrayList arrayList3 = arrayList2;
        if (opponentNamingStoredNaming.getMode() == OpponentNamingMode.CUSTOM) {
            Iterable iterableUntil = RangesKt.until(0, 3);
            ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
            IntIterator it2 = iterableUntil.iterator();
            while (it2.hasNext()) {
                arrayList4.add(opponentNamingStoredNaming.nameAt(it2.nextInt()));
            }
            if (Intrinsics.areEqual(arrayList3, arrayList4)) {
                return;
            }
        }
        this.namingWriting = true;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(OpponentNamingSettings.applyPatch$default(OpponentNamingSettings.INSTANCE, this.context, OpponentNamingMode.CUSTOM.getWire(), arrayList3, null, 8, null));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        OpponentNaming opponentNamingStoredNaming2 = (OpponentNaming) objM3584constructorimpl;
        this.namingWriting = false;
        if (opponentNamingStoredNaming2 == null) {
            strT = t("名称未保存", "The names were not saved", "名前を保存できません");
        } else {
            strT = t("已保存 · 当前牌桌立即生效", "Saved; applies to the current table", "保存しました。現在の対局に反映");
        }
        this.namingNotice = strT;
        if (opponentNamingStoredNaming2 == null) {
            opponentNamingStoredNaming2 = storedNaming();
        }
        applyNaming(opponentNamingStoredNaming2);
    }

    private final void applyChecked(Switch toggle, boolean checked) {
        if (toggle.isChecked() != checked) {
            toggle.setChecked(checked);
        }
    }

    private final void applyRematch() {
        int good;
        String strT;
        Switch r0 = this.rematchSwitch;
        if (r0 != null) {
            applyChecked(r0, this.rematchState.getEnabled());
        }
        switchColors(this.rematchSwitch, this.rematchState.getEnabled(), this.rematchState.getActive());
        Switch r1 = this.rematchSwitch;
        if (r1 != null) {
            r1.refreshDrawableState();
        }
        TextView textView = this.rematchName;
        if (textView != null) {
            textView.setText(t("自动下一局", "Auto next game", "自動次局"));
        }
        TextView textView2 = this.rematchName;
        if (textView2 != null) {
            textView2.setTextColor(this.rematchState.getEnabled() ? this.style.getInk() : this.style.getInkSoft());
        }
        TextView textView3 = this.rematchCaption;
        if (textView3 != null) {
            if (this.rematchState.getEnabled()) {
                strT = rematchSummary() + " · " + rematchCaptionText();
            } else {
                strT = t("整场结束后调用游戏“下一局”，默认关闭", "Calls the game's “Next game” after a match; off by default", "終局後にゲームの「次局」を押す。既定は無効");
            }
            textView3.setText(strT);
        }
        TextView textView4 = this.rematchCaption;
        if (textView4 != null) {
            FloatingStyle floatingStyle = this.style;
            if (this.rematchState.getEnabled()) {
                good = this.rematchState.getActive() ? this.style.getGood() : this.style.getWarn();
            } else {
                good = this.style.getMuted();
            }
            floatingStyle.textColor(textView4, good);
        }
        Switch r2 = this.rematchSwitch;
        if (r2 != null) {
            r2.setContentDescription(t("整场结束后自动匹配（实验性）", "Auto rematch after a game (experimental)", "終局後の自動再戦（試験的）"));
        }
    }

    private final void onRematchTap(boolean checked) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        RematchState rematchStateCopy$default;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl((Boolean) this.setRematch.invoke(Boolean.valueOf(checked)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        Boolean bool = (Boolean) objM3584constructorimpl;
        if (bool != null) {
            rematchStateCopy$default = RematchState.copy$default(this.rematchState, bool.booleanValue(), false, false, 6, null);
        } else {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                AiFloatingWindow aiFloatingWindow2 = this;
                objM3584constructorimpl2 = Result.m3584constructorimpl((RematchState) this.rematch.invoke());
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
            rematchStateCopy$default = (RematchState) (Result.m3590isFailureimpl(objM3584constructorimpl2) ? null : objM3584constructorimpl2);
            if (rematchStateCopy$default == null) {
                rematchStateCopy$default = this.rematchState;
            }
        }
        this.rematchState = rematchStateCopy$default;
        applyRematch();
    }

    private final TextView stopButton() {
        TextView textViewText = this.style.text(t("停止助手", "Stop assistant", "アシスト停止"), 13.5f, this.style.getDanger(), true);
        textViewText.setGravity(17);
        textViewText.setClickable(true);
        textViewText.setFocusable(true);
        textViewText.setContentDescription(t("停止助手：关闭无人值守并收起悬浮窗", "Stop the assistant: turns unattended off and collapses the panel", "アシスト停止：無人運転を解除しウィンドウを折りたたむ"));
        textViewText.setBackground(this.style.dangerOutline());
        textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AiFloatingWindow.stopButton$lambda$141$lambda$140(this.f$0, view);
            }
        });
        textViewText.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(46)));
        return textViewText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void stopButton$lambda$141$lambda$140(AiFloatingWindow aiFloatingWindow, View view) {
        aiFloatingWindow.stop.invoke();
    }

    private final void renderHelp(LinearLayout parent) {
        parent.addView(this.style.text(t("使用帮助", "Help", "使い方"), 14.0f, this.style.getInk(), true));
        parent.addView(this.style.spacer(6));
        parent.addView(helpBlock(t("无人值守", "Unattended", "無人運転"), t("开启后，助手按 AI 的第一推荐自动出牌、碰杠并立直。开关随时可以关掉；只要手动打出一张牌，模式也会自动关闭。它只影响出牌操作，不会修改卡组、牌谱或账号数据。", "When it is on, the assistant plays the AI's first choice, calls pon/kan and riichi for you. Turn it off any time from its switch; a manual discard also switches it off. It only touches play actions — it never edits your deck, logs or account data.", "オンにすると、AI の第一候補で自動打牌し、ポン・カン・リーチも行います。スイッチでいつでも解除でき、手動で打牌すると自動的に解除されます。打牌操作のみで、デッキ・牌譜・アカウントは変更しません。")));
        parent.addView(helpBlock(t("自动下一局", "Auto next game", "自動次局"), t("整场对局结束后，调用游戏自带的“下一局”按钮继续匹配，不会新建房间或伪造请求。它与无人值守彼此独立：关掉无人值守时，自动下一局仍保持你上次的选择。若模型自检中，不会触发自动匹配。", "After a match ends it presses the game's own “Next game” button to keep matching. It never creates a room or fabricates requests, and it is independent of unattended mode: turning unattended off keeps your last choice here. It does not fire while the model is self-testing.", "対局終了後、ゲーム標準の「次局」を押して再マッチします。独自の部屋作成やリクエスト偽装は行いません。無人運転とは独立しており、モデルのセルフテスト中は動作しません。")));
        parent.addView(helpBlock(t("推荐与番点", "Hints & yaku", "候補と翻"), t("只控制点击穿透固定面板上显示的内容：建议牌、番点与防守参考。关掉后其他功能照常，猫头提示与顶部控制各自独立。", "Only controls the contents of the click-through panel: suggested tiles, yaku and the defence hint. Turning it off leaves everything else running; the cat hint and the top control are separate.", "クリック透過の固定パネルの内容（候補牌・翻・防守参考）だけを制御します。オフでも他の機能は動作し、猫のヒントと上部コントロールは独立しています。")));
        LinearLayout linearLayoutHelpBlock = helpBlock(t("定时退出", "Timed exit", "タイマー終了"), t("到时后，等待整场牌局结算；不在牌局时立即退出雀魂并释放助手。息屏和锁屏沿用系统设置，无需额外权限。关闭定时后可修改时长。", "When due, waits for the whole match to settle, or exits immediately outside a match, then releases the assistant. Sleep and lock follow system settings; no extra permissions are needed. Turn the timer off to edit its duration.", "時間が来たら対局全体の精算を待ち、対局中でなければすぐに雀魂とアシストを終了します。消灯・ロックはシステム設定に従い、追加権限は不要です。時間の変更はタイマーをオフにして行います。"));
        View childAt = linearLayoutHelpBlock.getChildAt(1);
        Intrinsics.checkNotNull(childAt, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView = (TextView) childAt;
        textView.setMaxLines(Integer.MAX_VALUE);
        textView.setEllipsize(null);
        parent.addView(linearLayoutHelpBlock);
        parent.addView(helpBlock(t("浮标与停止", "Ball & stopping", "ボールと停止"), t("点“–”把面板收成状态胶囊（绿点 + 运行状态）；点胶囊打开面板。停留 3 秒，胶囊会变成完整圆球，再停 3 秒会在原地淡化（约 65% 不透明），不会自动贴边。点一下淡化的球先恢复胶囊状态，再点一下才打开面板。拖动圆球会移动窗口，松手后停在当前位置。长按可直接切换无人值守。“停止助手”会关闭无人值守并隐藏悬浮窗。", "“–” folds the panel into a status capsule (green dot + live state); tap it to open the panel. After 3 s the capsule becomes the full ball, after 3 s more the ball dims in place to about 65 % opacity without snapping to an edge. A tap on the parked ball first shows the capsule again; the next tap opens the panel. Dragging moves the window and keeps it at the drop position. Long-press toggles unattended. “Stop assistant” turns unattended off and hides the window.", "「–」でパネルを状態カプセル（緑の点＋実行状態）に折りたたみ、タップで再展開します。3 秒でカプセルが通常のボールになり、さらに 3 秒でその場で減光します（約 65% 不透明）。端には吸着しません。減光したボールは、1 回目のタップで状態表示に戻り、もう一度タップで設定が開きます。ドラッグで移動し、離した位置に留まります。長押しで無人運転を切替。「アシスト停止」は無人運転を解除しウィンドウを隠します。")));
        parent.addView(this.style.spacer(10));
        TextView textViewText = this.style.text(t("返回控制", "Back to controls", "操作に戻る"), 13.0f, this.style.getOnAccent(), true);
        textViewText.setGravity(17);
        textViewText.setClickable(true);
        textViewText.setFocusable(true);
        FloatingStyle floatingStyle = this.style;
        textViewText.setBackground(FloatingStyle.tinted$default(floatingStyle, floatingStyle.getAccent(), this.style.capsuleRadius(), null, 0, 12, null));
        textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                AiFloatingWindow.renderHelp$lambda$145$lambda$144(this.f$0, view);
            }
        });
        textViewText.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(46)));
        parent.addView(textViewText);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderHelp$lambda$145$lambda$144(AiFloatingWindow aiFloatingWindow, View view) throws JSONException {
        aiFloatingWindow.helpOpen = false;
        aiFloatingWindow.tab = 0;
        aiFloatingWindow.showTab();
    }

    private final LinearLayout helpBlock(String title, String body) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(12), dp(10), dp(12), dp(10));
        FloatingStyle floatingStyle = this.style;
        linearLayout.addView(floatingStyle.text(title, 12.5f, floatingStyle.getAccent(), true));
        FloatingStyle floatingStyle2 = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle2, body, 11.5f, floatingStyle2.getInkSoft(), false, 8, null);
        textViewText$default.setMaxLines(12);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(4);
        Unit unit = Unit.INSTANCE;
        linearLayout.addView(textViewText$default, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = dp(8);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    private final void renderStatusPane() throws JSONException {
        int accent;
        LinearLayout linearLayout = this.body;
        if (linearLayout == null) {
            return;
        }
        if (this.helpOpen) {
            showTab();
            return;
        }
        linearLayout.removeAllViews();
        releaseTimedLockViews();
        this.result.optString(NotificationCompat.CATEGORY_STATUS);
        String strUi = ui("状态", "Status", "状態");
        String strSubCaption = subCaption();
        if (!this.auto.getEnabled() || isDemo()) {
            accent = statusIsGame() ? this.style.getAccent() : this.style.getMuted();
        } else {
            accent = this.style.getGood();
        }
        linearLayout.addView(factRow(strUi, strSubCaption, accent, (this.auto.getEnabled() || statusIsGame()) ? Integer.valueOf(this.style.getGood()) : null));
        linearLayout.addView(factRow(ui("连接", HttpHeaders.CONNECTION, "接続"), statusIsGame() ? ui("对局同步", "In a game", "対局同期中") : ui("等待牌局", "Waiting", "対局待ち"), statusIsGame() ? this.style.getInkSoft() : this.style.getMuted(), statusIsGame() ? Integer.valueOf(this.style.getAccent()) : null));
        linearLayout.addView(factRow(ui("模式", "Mode", "モード"), onOff(this.auto.getEnabled()), this.style.getInkSoft(), this.auto.getEnabled() ? Integer.valueOf(this.style.getGood()) : null));
        linearLayout.addView(factRow(ui("续局", "Next game", "次局"), rematchSummary(), this.style.getInkSoft(), this.rematchState.getActive() ? Integer.valueOf(this.style.getAccent()) : null));
        LinearLayout linearLayoutFactRow = factRow(t("距离退出", "Exit in", "終了まで"), "", this.style.getInkSoft(), null);
        View childAt = linearLayoutFactRow.getChildAt(0);
        Intrinsics.checkNotNull(childAt, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView = (TextView) childAt;
        textView.setMaxLines(Integer.MAX_VALUE);
        textView.setEllipsize(null);
        View childAt2 = linearLayoutFactRow.getChildAt(linearLayoutFactRow.getChildCount() - 1);
        Intrinsics.checkNotNull(childAt2, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView2 = (TextView) childAt2;
        textView2.setMaxLines(Integer.MAX_VALUE);
        textView2.setEllipsize(null);
        this.timedLockStatus = textView2;
        linearLayout.addView(linearLayoutFactRow);
        paintTimedLock();
        linearLayout.addView(this.style.spacer(8));
        linearLayout.addView(detailsExpander());
        if (this.detailsOpen) {
            linearLayout.addView(this.style.spacer(6));
            renderDetails(linearLayout);
        }
    }

    private final LinearLayout factRow(String name, String value, int valueColor, Integer dotColor) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(2), dp(6), dp(2), dp(6));
        linearLayout.setMinimumHeight(dp(this.style.getTouchTarget()));
        FloatingStyle floatingStyle = this.style;
        TextView textViewText = floatingStyle.text(name, 11.5f, floatingStyle.getMuted(), true);
        textViewText.setMaxLines(2);
        linearLayout.addView(textViewText, new LinearLayout.LayoutParams(dp(76), -2));
        if (dotColor != null) {
            View view = new View(linearLayout.getContext());
            view.setBackground(FloatingStyle.circle$default(this.style, dotColor.intValue(), null, 0, 6, null));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(7), dp(7));
            layoutParams.rightMargin = dp(6);
            Unit unit = Unit.INSTANCE;
            linearLayout.addView(view, layoutParams);
        }
        TextView textViewText$default = FloatingStyle.text$default(this.style, value, 12.5f, valueColor, false, 8, null);
        textViewText$default.setMaxLines(2);
        linearLayout.addView(textViewText$default, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private final TextView detailsExpander() {
        TextView textViewText = this.style.text(t("详细信息", "Details", "詳細"), 12.5f, this.style.getAccent(), true);
        textViewText.setGravity(16);
        textViewText.setClickable(true);
        textViewText.setFocusable(true);
        textViewText.setPadding(dp(10), 0, dp(10), 0);
        FloatingStyle floatingStyle = this.style;
        textViewText.setBackground(FloatingStyle.tinted$default(floatingStyle, floatingStyle.getAccentSoft(), this.style.capsuleRadius(), null, 0, 12, null));
        textViewText.setContentDescription(this.detailsOpen ? t("收起详细信息", "Hide details", "詳細を閉じる") : t("展开详细信息", "Show details", "詳細を開く"));
        textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws JSONException {
                AiFloatingWindow.detailsExpander$lambda$158$lambda$157(this.f$0, view);
            }
        });
        textViewText.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(44)));
        return textViewText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void detailsExpander$lambda$158$lambda$157(AiFloatingWindow aiFloatingWindow, View view) throws JSONException {
        aiFloatingWindow.detailsOpen = !aiFloatingWindow.detailsOpen;
        aiFloatingWindow.renderStatusPane();
    }

    /* JADX WARN: Code duplicated, block: B:75:0x03fb  */
    private final void renderDetails(LinearLayout parent) throws JSONException {
        JSONObject jSONObject;
        String str;
        boolean z;
        String strOptString = this.result.optString(NotificationCompat.CATEGORY_STATUS);
        ManagerLanguageText managerLanguageText = ManagerLanguageText.INSTANCE;
        String strOptString2 = this.result.optString("message", "等待牌局");
        String str2 = StringsKt.isBlank(strOptString2) ? "等待牌局" : strOptString2;
        Intrinsics.checkNotNullExpressionValue(str2, "ifBlank(...)");
        String strTrim = managerLanguageText.trim(str2, this.language);
        FloatingStyle floatingStyle = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle, strTrim, 11.5f, floatingStyle.getInkSoft(), false, 8, null);
        textViewText$default.setMaxLines(4);
        parent.addView(textViewText$default);
        String str3 = "demo";
        if (!Intrinsics.areEqual(strOptString, "live") && !Intrinsics.areEqual(strOptString, "demo")) {
            TextView textViewText$default2 = FloatingStyle.text$default(this.style, t("先开启助手，再启动雀魂进入对局。中途开启或重连后，需等待完整牌局同步。", "Turn the assistant on, then start Majsoul and enter a game. If you enable it mid-game or after a reconnect, wait for a full hand sync.", "アシストを起動してから雀魂で対局に入ってください。途中で起動・再接続した場合は完全な同期を待つ必要があります。"), 11.0f, this.style.getFaint(), false, 8, null);
            textViewText$default2.setMaxLines(4);
            textViewText$default2.setPadding(0, dp(6), 0, 0);
            parent.addView(textViewText$default2);
            return;
        }
        FloatingStyle floatingStyle2 = this.style;
        String strOptString3 = this.result.optString("round");
        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
        TextView textViewText$default3 = FloatingStyle.text$default(floatingStyle2, localizeRound(strOptString3, this.result.optInt("players", 4)), 11.0f, this.style.getMuted(), false, 8, null);
        textViewText$default3.setPadding(0, dp(4), 0, 0);
        parent.addView(textViewText$default3);
        JSONObject jSONObjectOptJSONObject = this.result.optJSONObject("analysis");
        if (jSONObjectOptJSONObject == null) {
            return;
        }
        if (this.result.optBoolean("modelExperimental")) {
            TextView textViewText$default4 = FloatingStyle.text$default(this.style, t("实验性 Mortal v4 · 特征含近似计算", "Experimental Mortal v4 · approximate features", "実験的 Mortal v4・近似特徴"), 10.0f, this.style.getFaint(), false, 8, null);
            textViewText$default4.setPadding(0, dp(4), 0, 0);
            parent.addView(textViewText$default4);
        }
        parent.addView(this.style.spacer(6));
        parent.addView(recommendationHeader());
        JSONArray jSONArrayOptJSONArray = this.result.optJSONArray("recommendations");
        if (jSONArrayOptJSONArray == null) {
            jSONArrayOptJSONArray = new JSONArray();
        }
        if (jSONArrayOptJSONArray.length() == 0) {
            TextView textViewText = this.style.text(t("等待操作机会", "Waiting for your turn", "操作機会を待機中"), 16.0f, this.style.getAccent(), true);
            textViewText.setPadding(dp(2), dp(6), dp(2), dp(2));
            parent.addView(textViewText);
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("hand13");
            if (jSONObjectOptJSONObject2 != null) {
                TextView textViewText$default5 = FloatingStyle.text$default(this.style, handDescription(jSONObjectOptJSONObject2), 11.0f, this.style.getMuted(), false, 8, null);
                textViewText$default5.setPadding(dp(2), 0, dp(2), 0);
                parent.addView(textViewText$default5);
            }
        }
        int iMin = Math.min(3, jSONArrayOptJSONArray.length());
        int i = 0;
        while (true) {
            String str4 = "";
            if (i >= iMin) {
                break;
            }
            JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i);
            String strOptString4 = jSONObject2.optString("tile");
            String strOptString5 = jSONObject2.optString("kind");
            Intrinsics.checkNotNull(strOptString5);
            Intrinsics.checkNotNull(strOptString4);
            String strActionName = actionName(strOptString5, strOptString4);
            int i2 = iMin;
            String str5 = str3;
            double dOptDouble = jSONObject2.optDouble("weight", -1.0d);
            if (dOptDouble > 0.0d) {
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                str4 = String.format(Locale.ROOT, "%.1f%%", Arrays.copyOf(new Object[]{Double.valueOf(dOptDouble * ((double) 100))}, 1));
                Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
            }
            parent.addView(recommendationRow(strActionName, str4, i));
            if (Intrinsics.areEqual(strOptString5, "discard") || Intrinsics.areEqual(strOptString5, "riichi")) {
                int iTileIndex = tileIndex(strOptString4);
                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("mixed_risk");
                String strNumber = (iTileIndex < 0 || jSONArrayOptJSONArray2 == null || iTileIndex >= jSONArrayOptJSONArray2.length()) ? "—" : number(jSONArrayOptJSONArray2.optDouble(iTileIndex));
                JSONObject jSONObjectDiscardResult = discardResult(jSONObjectOptJSONObject, strOptString4);
                if (i == 0) {
                    TextView textViewText$default6 = FloatingStyle.text$default(this.style, mainDetail(jSONObjectDiscardResult, strNumber), 10.5f, this.style.getMuted(), false, 8, null);
                    textViewText$default6.setPadding(dp(6), 0, dp(2), dp(2));
                    parent.addView(textViewText$default6);
                } else {
                    TextView textViewText$default7 = FloatingStyle.text$default(this.style, ((jSONObjectDiscardResult == null || jSONObjectDiscardResult.optInt("shanten") != 0) ? t((jSONObjectDiscardResult != null ? Integer.valueOf(jSONObjectDiscardResult.optInt("shanten")) : "—") + "向听", (jSONObjectDiscardResult != null ? Integer.valueOf(jSONObjectDiscardResult.optInt("shanten")) : "—") + " shanten", (jSONObjectDiscardResult != null ? Integer.valueOf(jSONObjectDiscardResult.optInt("shanten")) : "—") + " 向聴") : t("估计和率 " + number(jSONObjectDiscardResult.optDouble("avg_agari_rate")) + "%", "Win est. " + number(jSONObjectDiscardResult.optDouble("avg_agari_rate")) + "%", "和了率 推定 " + number(jSONObjectDiscardResult.optDouble("avg_agari_rate")) + "%")) + " · " + t("风险 " + strNumber, "Risk " + strNumber, "リスク " + strNumber), 10.5f, this.style.getMuted(), false, 8, null);
                    textViewText$default7.setPadding(dp(6), 0, dp(2), dp(2));
                    parent.addView(textViewText$default7);
                }
            }
            if (i < i2 - 1) {
                View viewDivider = this.style.divider();
                z = true;
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(1));
                layoutParams.topMargin = dp(2);
                layoutParams.bottomMargin = dp(2);
                layoutParams.leftMargin = dp(4);
                layoutParams.rightMargin = dp(4);
                viewDivider.setLayoutParams(layoutParams);
                parent.addView(viewDivider);
            } else {
                z = true;
            }
            i++;
            str3 = str5;
            iMin = i2;
        }
        String str6 = str3;
        if (iMin > 0) {
            parent.addView(this.style.divider());
        }
        String strOptString6 = jSONObjectOptJSONObject.optString("best_defence_discard");
        if (Intrinsics.areEqual(strOptString6, "null")) {
            strOptString6 = null;
        } else {
            Intrinsics.checkNotNull(strOptString6);
            if (StringsKt.isBlank(strOptString6)) {
                strOptString6 = null;
            }
        }
        JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("mixed_risk");
        if (jSONArrayOptJSONArray3 == null) {
            jSONArrayOptJSONArray3 = new JSONArray();
        }
        if (strOptString6 != null && jSONArrayOptJSONArray.length() > 0) {
            Iterable iterableUntil = RangesKt.until(0, jSONArrayOptJSONArray3.length());
            if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                IntIterator it = iterableUntil.iterator();
                while (it.hasNext()) {
                    if (jSONArrayOptJSONArray3.optDouble(it.nextInt()) > 0.0d) {
                        TextView textViewText$default8 = FloatingStyle.text$default(this.style, t("🛡️ 防守参考", "🛡️ Defence hint", "🛡️ 防守参考") + "  " + tileName(strOptString6), 11.0f, this.style.getInkSoft(), false, 8, null);
                        textViewText$default8.setPadding(0, dp(2), 0, 0);
                        parent.addView(textViewText$default8);
                        break;
                    }
                }
            }
        }
        JSONArray jSONArrayOptJSONArray4 = jSONObjectOptJSONObject.optJSONArray("opponents");
        if (jSONArrayOptJSONArray4 == null) {
            jSONArrayOptJSONArray4 = new JSONArray();
        }
        Iterable iterableUntil2 = RangesKt.until(0, jSONArrayOptJSONArray4.length());
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil2, 10));
        IntIterator it2 = iterableUntil2.iterator();
        while (it2.hasNext()) {
            arrayList.add(jSONArrayOptJSONArray4.getJSONObject(it2.nextInt()));
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((JSONObject) obj).optBoolean("is_riichi")) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList3, 10));
        Iterator it3 = arrayList3.iterator();
        while (it3.hasNext()) {
            arrayList4.add(relativeSeat(((JSONObject) it3.next()).optInt("seat"), this.result.optInt("seat"), this.result.optInt("players", 4)));
        }
        ArrayList arrayList5 = arrayList4;
        if (!arrayList5.isEmpty()) {
            parent.addView(FloatingStyle.text$default(this.style, t("⚠️ 已立直：", "⚠️ Riichi: ", "⚠️ リーチ：") + CollectionsKt.joinToString$default(arrayList5, seatJoiner(), (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null), 11.0f, this.style.getWarn(), false, 8, null));
        }
        TextView textViewText$default9 = FloatingStyle.text$default(this.style, t("和牌率为听牌后的估计；风险指数越低越好，含打点权重，并非实际放铳概率。", "Win rates are estimates after tenpai; a lower risk index is better. It includes value weights and is not a real deal-in probability.", "和了率は聴牌後の推定値。リスク指数は低いほど良く、打点の重みを含みますが実際の放銃率ではありません。"), 9.5f, this.style.getFaint(), false, 8, null);
        textViewText$default9.setPadding(0, dp(6), 0, 0);
        parent.addView(textViewText$default9);
        if (Intrinsics.areEqual(strOptString, str6)) {
            jSONObject = this.result;
            str = "loadAndInferenceMs";
        } else {
            jSONObject = this.result;
            str = "elapsedMs";
        }
        TextView textViewText$default10 = FloatingStyle.text$default(this.style, t("手机本地计算 · ", "On-device · ", "端末内計算・") + jSONObject.optLong(str) + " ms" + (Intrinsics.areEqual(strOptString, str6) ? t("（含模型加载）", " (incl. model load)", "（モデル読込含む）") : ""), 9.5f, this.style.getFaint(), false, 8, null);
        textViewText$default10.setPadding(0, dp(2), 0, 0);
        parent.addView(textViewText$default10);
    }

    private final LinearLayout recommendationHeader() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(2), dp(4), dp(2), dp(4));
        linearLayout.addView(this.style.text(t("🎯 推荐切牌", "🎯 Suggested discard", "🎯 打牌候補"), 12.0f, this.style.getAccent(), true));
        linearLayout.addView(this.style.spacer(4));
        return linearLayout;
    }

    private final LinearLayout recommendationRow(String name, String chance, int rank) {
        GradientDrawable gradientDrawablePill;
        int accent;
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(4), dp(4), dp(4), dp(4));
        linearLayout.setMinimumHeight(dp(this.style.getTouchTarget()));
        boolean z = rank == 0;
        boolean z2 = rank == 1;
        if (rank == 0) {
            FloatingStyle floatingStyle = this.style;
            gradientDrawablePill = floatingStyle.pill(floatingStyle.getAccent(), dp(12));
        } else if (rank == 1) {
            FloatingStyle floatingStyle2 = this.style;
            gradientDrawablePill = floatingStyle2.pill(floatingStyle2.getAccentSoft(), dp(12));
        } else {
            gradientDrawablePill = this.style.pill(0, dp(12));
        }
        linearLayout.setBackground(gradientDrawablePill);
        FloatingStyle floatingStyle3 = this.style;
        String strT = rank == 0 ? t("首选", "Best", "第一候補") : String.valueOf(rank + 1);
        FloatingStyle floatingStyle4 = this.style;
        TextView textViewText = floatingStyle3.text(strT, 10.0f, z ? floatingStyle4.getOnAccent() : floatingStyle4.getAccent(), true);
        textViewText.setGravity(17);
        textViewText.setLayoutParams(new LinearLayout.LayoutParams(dp(38), -2));
        linearLayout.addView(textViewText);
        FloatingStyle floatingStyle5 = this.style;
        TextView textViewText2 = floatingStyle5.text(name, 14.0f, z ? floatingStyle5.getOnAccent() : floatingStyle5.getInk(), true);
        textViewText2.setMaxLines(2);
        textViewText2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(textViewText2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (!StringsKt.isBlank(chance)) {
            FloatingStyle floatingStyle6 = this.style;
            if (z) {
                accent = floatingStyle6.getOnAccent();
            } else {
                accent = z2 ? floatingStyle6.getAccent() : floatingStyle6.getInkSoft();
            }
            TextView textViewText3 = floatingStyle6.text(chance, 12.0f, accent, true);
            textViewText3.setGravity(GravityCompat.END);
            textViewText3.setMaxLines(1);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = dp(6);
            Unit unit = Unit.INSTANCE;
            linearLayout.addView(textViewText3, layoutParams);
        }
        return linearLayout;
    }

    private final void renderSettings() {
        LinearLayout linearLayout = this.body;
        if (linearLayout == null) {
            return;
        }
        if (this.helpOpen) {
            showTab();
            return;
        }
        linearLayout.removeAllViews();
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        this.settingsPane = linearLayout2;
        linearLayout.addView(linearLayout2);
        final LinearLayout linearLayout3 = settingsCard();
        this.delayRange = AutoDelaySettings.INSTANCE.read(this.context);
        addRangeTrack(linearLayout3, t("操作延迟", "Action delay", "操作遅延"), this.delayRange, 0, 50, " s", new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda4
            public final Object invoke(Object obj, Object obj2) {
                return AiFloatingWindow.renderSettings$lambda$186(this.f$0, ((Integer) obj).intValue(), ((Integer) obj2).intValue());
            }
        });
        TextView textViewText$default = FloatingStyle.text$default(this.style, t("0–5 秒 · 0.1 秒步进 · 两端相同为固定延迟", "0–5 s · 0.1 s steps · equal ends give a fixed delay", "0～5秒・0.1秒刻み・両端が同じなら固定遅延"), 9.5f, this.style.getFaint(), false, 8, null);
        textViewText$default.setPadding(0, dp(10), 0, 0);
        linearLayout3.addView(textViewText$default);
        linearLayout2.addView(linearLayout3);
        linearLayout2.addView(this.style.spacer(14));
        linearLayout2.addView(this.style.section(t("训练对手", "Training opponent", "トレーニング対戦相手")));
        final LinearLayout linearLayout4 = settingsCard();
        this.randomnessLevel = RandomnessSettings.INSTANCE.read(this.context);
        addChoiceButtons(linearLayout4, t("出牌随机性", "Discard randomness", "打牌ランダム性"), CollectionsKt.toList(new IntRange(0, 10)), this.randomnessLevel, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda5
            public final Object invoke(Object obj) {
                return AiFloatingWindow.renderSettings$lambda$188(this.f$0, ((Integer) obj).intValue());
            }
        });
        TextView textViewText$default2 = FloatingStyle.text$default(this.style, t("0 级使用首选；提高等级可扩大候选范围，10 级从当前手牌随机选择。", "0 uses the top choice; higher levels widen candidates; 10 picks from the hand.", "0は第一候補。上げるほど候補が広がり、10は手牌全体から選びます。"), 9.5f, this.style.getFaint(), false, 8, null);
        textViewText$default2.setPadding(0, dp(10), 0, 0);
        linearLayout4.addView(textViewText$default2);
        linearLayout2.addView(linearLayout4);
        linearLayout2.addView(this.style.spacer(14));
        linearLayout2.addView(this.style.section(t("窗口外观", "Window appearance", "ウィンドウの外観")));
        final LinearLayout linearLayout5 = settingsCard();
        addThemeChoices(linearLayout5);
        this.opacityTag = addSlider(linearLayout5, t("背景不透明度", "Panel opacity", "背景の不透明度"), 25, 100, this.opacity, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda6
            public final Object invoke(Object obj) {
                return AiFloatingWindow.renderSettings$lambda$190(((Integer) obj).intValue());
            }
        }, true, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda7
            public final Object invoke(Object obj) {
                return AiFloatingWindow.renderSettings$lambda$191(this.f$0, linearLayout3, linearLayout4, linearLayout5, ((Integer) obj).intValue());
            }
        });
        this.widthTag = addSlider(linearLayout5, t("窗口宽度", "Window width", "ウィンドウ幅"), 220, 420, this.width, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda8
            public final Object invoke(Object obj) {
                return AiFloatingWindow.renderSettings$lambda$193(((Integer) obj).intValue());
            }
        }, false, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda9
            public final Object invoke(Object obj) {
                return AiFloatingWindow.renderSettings$lambda$196(this.f$0, ((Integer) obj).intValue());
            }
        });
        linearLayout2.addView(linearLayout5);
        linearLayout2.addView(ballVisibilityCard());
        linearLayout2.addView(this.style.spacer(12));
        TextView textViewText$default3 = FloatingStyle.text$default(this.style, t("拖动标题移动窗口 · 点 – 或 × 收起 · 设置即时生效", "Drag the title to move · – or × to fold · changes apply immediately", "タイトルをドラッグして移動・– または × で折りたたみ・即時反映"), 10.0f, this.style.getFaint(), false, 8, null);
        textViewText$default3.setPadding(dp(2), 0, dp(2), dp(12));
        linearLayout2.addView(textViewText$default3);
        linearLayout2.addView(stopButton());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit renderSettings$lambda$186(AiFloatingWindow aiFloatingWindow, int i, int i2) {
        aiFloatingWindow.delayRange = new AutoDelayRange(i, i2);
        AutoDelaySettings.INSTANCE.save(aiFloatingWindow.context, aiFloatingWindow.delayRange);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit renderSettings$lambda$188(AiFloatingWindow aiFloatingWindow, int i) {
        aiFloatingWindow.randomnessLevel = i;
        RandomnessSettings.INSTANCE.write(aiFloatingWindow.context, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String renderSettings$lambda$190(int i) {
        return i + "%";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit renderSettings$lambda$191(AiFloatingWindow aiFloatingWindow, LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, int i) {
        aiFloatingWindow.opacity = i;
        aiFloatingWindow.style.setBackgroundOpacity(i);
        LinearLayout linearLayout4 = aiFloatingWindow.root;
        if (linearLayout4 != null) {
            linearLayout4.setBackground(aiFloatingWindow.style.panelBackground(aiFloatingWindow.opacity, false));
        }
        linearLayout.setBackground(aiFloatingWindow.style.card(aiFloatingWindow.opacity));
        linearLayout2.setBackground(aiFloatingWindow.style.card(aiFloatingWindow.opacity));
        linearLayout3.setBackground(aiFloatingWindow.style.card(aiFloatingWindow.opacity));
        aiFloatingWindow.save();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String renderSettings$lambda$193(int i) {
        return i + " dp";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit renderSettings$lambda$196(final AiFloatingWindow aiFloatingWindow, int i) {
        aiFloatingWindow.width = i;
        aiFloatingWindow.layout.width = RangesKt.coerceAtMost(RangesKt.coerceAtMost(aiFloatingWindow.dp(i), aiFloatingWindow.screenWidth() - aiFloatingWindow.dp(12)), aiFloatingWindow.maxPanelWidth());
        aiFloatingWindow.clampPosition();
        LinearLayout linearLayout = aiFloatingWindow.root;
        if (linearLayout != null) {
            aiFloatingWindow.windows.updateViewLayout(linearLayout, aiFloatingWindow.layout);
        }
        aiFloatingWindow.save();
        LinearLayout linearLayout2 = aiFloatingWindow.root;
        if (linearLayout2 != null) {
            linearLayout2.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() throws JSONException {
                    AiFloatingWindow.renderSettings$lambda$196$lambda$195(this.f$0);
                }
            });
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void renderSettings$lambda$196$lambda$195(AiFloatingWindow aiFloatingWindow) throws JSONException {
        if (aiFloatingWindow.panelOpen()) {
            aiFloatingWindow.rebuild();
        }
    }

    private final LinearLayout settingsCard() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(14), dp(14), dp(14), dp(14));
        return linearLayout;
    }

    private final void addThemeChoices(LinearLayout parent) {
        String strT;
        parent.addView(this.style.text(t("界面配色", "Colour palette", "カラーパレット"), 12.0f, this.style.getInk(), true));
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        int i = 0;
        for (Object obj : FloatingTheme.getEntries()) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            final FloatingTheme floatingTheme = (FloatingTheme) obj;
            if (floatingTheme == FloatingTheme.NAVY) {
                strT = t("深海鎏金", "Midnight gold", "ネイビーゴールド");
            } else {
                strT = t("烟紫香槟", "Violet champagne", "バイオレット");
            }
            boolean z = this.style.getTheme() == floatingTheme;
            FloatingStyle floatingStyle = this.style;
            TextView textViewText = floatingStyle.text(strT, 11.0f, z ? floatingStyle.getOnAccent() : floatingStyle.getInkSoft(), z);
            textViewText.setGravity(17);
            textViewText.setMinimumHeight(dp(this.style.getTouchTarget()));
            FloatingStyle floatingStyle2 = this.style;
            textViewText.setBackground(FloatingStyle.tinted$default(floatingStyle2, z ? floatingTheme.getAccent() : floatingStyle2.getTabTrack(), dp(9), null, 0, 12, null));
            textViewText.setSelected(z);
            textViewText.setContentDescription(strT);
            textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws JSONException {
                    AiFloatingWindow.addThemeChoices$lambda$204$lambda$202$lambda$201(this.f$0, floatingTheme, view);
                }
            });
            TextView textView = textViewText;
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(this.style.getTouchTarget()), 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = dp(6);
            }
            Unit unit = Unit.INSTANCE;
            linearLayout.addView(textView, layoutParams);
            i = i2;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(8);
        layoutParams2.bottomMargin = dp(4);
        Unit unit2 = Unit.INSTANCE;
        parent.addView(linearLayout, layoutParams2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addThemeChoices$lambda$204$lambda$202$lambda$201(AiFloatingWindow aiFloatingWindow, FloatingTheme floatingTheme, View view) throws JSONException {
        if (aiFloatingWindow.style.getTheme() != floatingTheme) {
            aiFloatingWindow.style.setTheme(floatingTheme);
            aiFloatingWindow.preferences.edit().putString(NodeValue.Application.THEME, floatingTheme.getKey()).apply();
            aiFloatingWindow.rebuild();
        }
    }

    private final LinearLayout ballVisibilityCard() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(this.style.card(this.opacity));
        linearLayout.setPadding(dp(14), dp(6), dp(14), dp(10));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(8);
        linearLayout.setLayoutParams(layoutParams);
        LinearLayout linearLayoutRow = this.style.row(52);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        TextView textViewText = this.style.text(t("隐身浮标", "Hidden ball", "ボール非表示"), 13.0f, this.style.getInk(), true);
        textViewText.setMaxLines(2);
        this.hideName = textViewText;
        FloatingStyle floatingStyle = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle, "", 11.0f, floatingStyle.getMuted(), false, 8, null);
        textViewText$default.setMaxLines(3);
        textViewText$default.setPadding(0, dp(2), 0, 0);
        this.hideCaption = textViewText$default;
        linearLayout2.addView(this.hideName, new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.addView(this.hideCaption, new LinearLayout.LayoutParams(-1, -2));
        linearLayoutRow.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Switch switchSwitchOn = switchOn(this.ballHidden, hideSwitchDescription(true));
        this.hideSwitch = switchSwitchOn;
        switchSwitchOn.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda18
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                AiFloatingWindow.ballVisibilityCard$lambda$211(this.f$0, compoundButton, z);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(48), dp(this.style.getTouchTarget()));
        layoutParams2.gravity = 16;
        Unit unit = Unit.INSTANCE;
        linearLayoutRow.addView(switchSwitchOn, layoutParams2);
        linearLayout.addView(linearLayoutRow, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout3 = new LinearLayout(this.context);
        linearLayout3.setOrientation(0);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = dp(6);
        linearLayout3.setLayoutParams(layoutParams3);
        this.hideChoiceVisible = hideChoiceCell(linearLayout3, false);
        this.hideChoiceHidden = hideChoiceCell(linearLayout3, true);
        linearLayout.addView(linearLayout3);
        FloatingStyle floatingStyle2 = this.style;
        TextView textViewText$default2 = FloatingStyle.text$default(floatingStyle2, "", 9.5f, floatingStyle2.getFaint(), false, 8, null);
        textViewText$default2.setMaxLines(4);
        textViewText$default2.setPadding(0, dp(8), 0, 0);
        this.hideNote = textViewText$default2;
        linearLayout.addView(textViewText$default2);
        applyBallVisibility(this.ballHidden);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ballVisibilityCard$lambda$211(AiFloatingWindow aiFloatingWindow, CompoundButton compoundButton, boolean z) {
        Intrinsics.checkNotNullParameter(compoundButton, "<unused var>");
        aiFloatingWindow.onBallVisibilityTap(z);
    }

    private final TextView hideChoiceCell(LinearLayout parent, final boolean hidden) {
        String str;
        String str2;
        String str3;
        FloatingStyle floatingStyle = this.style;
        if (hidden) {
            str = "Hidden";
            str2 = "非表示";
            str3 = "隐身";
        } else {
            str = "Visible";
            str2 = "表示";
            str3 = "显示";
        }
        TextView textViewText = floatingStyle.text(t(str3, str, str2), 11.5f, this.style.getInkSoft(), true);
        textViewText.setGravity(17);
        textViewText.setMinimumHeight(dp(this.style.getTouchTarget()));
        textViewText.setClickable(true);
        textViewText.setFocusable(true);
        textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AiFloatingWindow.hideChoiceCell$lambda$218$lambda$216(hidden, this, view);
            }
        });
        TextView textView = textViewText;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        if (hidden) {
            layoutParams.leftMargin = dp(4);
        }
        Unit unit = Unit.INSTANCE;
        parent.addView(textView, layoutParams);
        return textViewText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hideChoiceCell$lambda$218$lambda$216(boolean z, AiFloatingWindow aiFloatingWindow, View view) {
        if (z != aiFloatingWindow.ballHidden) {
            aiFloatingWindow.onBallVisibilityTap(z);
        }
    }

    private final String hideSwitchDescription(boolean hidden) {
        String str;
        String str2;
        String str3 = hidden ? "隐身浮标开关：已隐身，点按恢复显示" : "隐身浮标开关：正常显示，点按隐藏浮标";
        if (hidden) {
            str = "Hidden ball switch: hidden, tap to show it again";
        } else {
            str = "Hidden ball switch: visible, tap to hide the ball";
        }
        if (hidden) {
            str2 = "ボール非表示スイッチ：非表示中。タップで再表示";
        } else {
            str2 = "ボール非表示スイッチ：表示中。タップで非表示";
        }
        return t(str3, str, str2);
    }

    private final void onBallVisibilityTap(boolean hidden) {
        Object objM3584constructorimpl;
        if (this.hideWriting) {
            return;
        }
        this.hideWriting = true;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(FloatingBallVisibility.save(this.context, hidden)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        Boolean boolValueOf = Boolean.valueOf(this.ballHidden);
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = boolValueOf;
        }
        boolean zBooleanValue = ((Boolean) objM3584constructorimpl).booleanValue();
        this.hideWriting = false;
        boolean z = zBooleanValue != this.ballHidden;
        this.ballHidden = zBooleanValue;
        applyBallVisibility(zBooleanValue);
        if (z) {
            paintBallVisibility();
        }
    }

    private final void applyBallVisibility(boolean hidden) {
        String strT;
        Switch r0 = this.hideSwitch;
        if (r0 != null) {
            applyChecked(r0, hidden);
        }
        switchColors$default(this, this.hideSwitch, hidden, false, 4, null);
        Switch r1 = this.hideSwitch;
        if (r1 != null) {
            r1.refreshDrawableState();
        }
        Switch r2 = this.hideSwitch;
        if (r2 != null) {
            r2.setContentDescription(hideSwitchDescription(hidden));
        }
        TextView textView = this.hideName;
        if (textView != null) {
            textView.setText(t("隐身浮标", "Hidden ball", "ボール非表示"));
        }
        TextView textView2 = this.hideName;
        if (textView2 != null) {
            textView2.setTextColor(this.style.getInk());
        }
        TextView textView3 = this.hideCaption;
        if (textView3 != null) {
            if (hidden) {
                strT = t("浮标与胶囊完全透明，原位置仍可点击开菜单、长按、拖动", "Ball and capsule are fully transparent; the same spot still opens the menu, long-presses and drags", "ボールとカプセルは完全に透明。同じ位置でタップ・長押し・ドラッグができます");
            } else {
                strT = t("浮标与胶囊正常显示，关闭后才会隐身", "Ball and capsule are shown; turn this on to hide them", "ボールとカプセルは通常表示。オンにすると非表示になります");
            }
            textView3.setText(strT);
        }
        TextView textView4 = this.hideCaption;
        if (textView4 != null) {
            FloatingStyle floatingStyle = this.style;
            floatingStyle.textColor(textView4, hidden ? floatingStyle.getAccent() : floatingStyle.getMuted());
        }
        TextView textView5 = this.hideChoiceVisible;
        if (textView5 != null) {
            paintHideCell(textView5, !hidden);
        }
        TextView textView6 = this.hideChoiceHidden;
        if (textView6 != null) {
            paintHideCell(textView6, hidden);
        }
        TextView textView7 = this.hideNote;
        if (textView7 != null) {
            textView7.setText(t("隐身只作用于收起后的浮标与状态胶囊：触摸区域、拖动和菜单都不变，面板本身照常显示；停止助手后浮标同样隐藏。", "Only the collapsed ball and status capsule are affected: touch area, dragging and the menu stay the same, and the panel itself is always visible; stopping the assistant hides the ball too.", "非表示になるのは折りたたみ時のボールと状態カプセルだけです。タッチ範囲・ドラッグ・メニューは変わらず、パネルは常に表示されます。アシスト停止時もボールは非表示のままです。"));
        }
    }

    private final void paintHideCell(TextView cell, boolean selected) {
        cell.setText(cell == this.hideChoiceHidden ? t("隐身", "Hidden", "非表示") : t("显示", "Visible", "表示"));
        if (!Intrinsics.areEqual(cell.getTag(), Boolean.valueOf(selected))) {
            FloatingStyle floatingStyle = this.style;
            cell.setBackground(FloatingStyle.tinted$default(floatingStyle, selected ? floatingStyle.getAccent() : floatingStyle.getTrackOff(), dp(9), null, 0, 12, null));
            cell.setTag(Boolean.valueOf(selected));
        }
        FloatingStyle floatingStyle2 = this.style;
        cell.setTextColor(selected ? floatingStyle2.getOnAccent() : floatingStyle2.getInkSoft());
        cell.setSelected(selected);
        cell.setContentDescription(cell.getText().toString());
    }

    private final void addRangeTrack(LinearLayout parent, String name, AutoDelayRange range, int min, int max, final String suffix, final Function2<? super Integer, ? super Integer, Unit> onChange) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setGravity(16);
        FloatingStyle floatingStyle = this.style;
        linearLayout.addView(FloatingStyle.text$default(floatingStyle, name, 12.0f, floatingStyle.getInkSoft(), false, 8, null), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textViewText = this.style.text((((double) range.getMinTenths()) / 10.0d) + "–" + (((double) range.getMaxTenths()) / 10.0d) + suffix, 12.0f, this.style.getAccent(), true);
        textViewText.setGravity(17);
        textViewText.setPadding(dp(8), dp(3), dp(8), dp(3));
        textViewText.setBackground(this.style.valueTag());
        linearLayout.addView(textViewText);
        parent.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setGravity(16);
        final TextView textViewText$default = FloatingStyle.text$default(this.style, t("最小", "Min", "最小") + " " + new AutoDelayRange(0, 0, 3, null).seconds(range.getMinTenths()), 11.0f, this.style.getMuted(), false, 8, null);
        final TextView textViewText$default2 = FloatingStyle.text$default(this.style, t("最大", "Max", "最大") + " " + new AutoDelayRange(0, 0, 3, null).seconds(range.getMaxTenths()) + suffix, 11.0f, this.style.getMuted(), false, 8, null);
        textViewText$default2.setGravity(GravityCompat.END);
        linearLayout2.addView(textViewText$default, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(textViewText$default2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        RangeTrackView rangeTrackView = new RangeTrackView(this.context, min, max, range.getMinTenths(), range.getMaxTenths(), this.style.getAccent(), this.style.getTrackOff());
        rangeTrackView.setContentDescription(name);
        rangeTrackView.setOnRangeChangedListener(new RangeTrackView.OnRangeChanged() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda39
            @Override // com.yefeng.majmax.hookprobe.manager.RangeTrackView.OnRangeChanged
            public final void onChanged(int i, int i2, boolean z) {
                AiFloatingWindow.addRangeTrack$lambda$229$lambda$228(textViewText, suffix, textViewText$default, this, textViewText$default2, onChange, i, i2, z);
            }
        });
        parent.addView(rangeTrackView, new LinearLayout.LayoutParams(-1, dp(56)));
        parent.addView(linearLayout2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addRangeTrack$lambda$229$lambda$228(TextView textView, String str, TextView textView2, AiFloatingWindow aiFloatingWindow, TextView textView3, Function2 function2, int i, int i2, boolean z) {
        textView.setText(new AutoDelayRange(0, 0, 3, null).seconds(i) + "–" + new AutoDelayRange(0, 0, 3, null).seconds(i2) + str);
        textView2.setText(aiFloatingWindow.t("最小", "Min", "最小") + " " + new AutoDelayRange(0, 0, 3, null).seconds(i));
        textView3.setText(aiFloatingWindow.t("最大", "Max", "最大") + " " + new AutoDelayRange(0, 0, 3, null).seconds(i2) + str);
        function2.invoke(Integer.valueOf(i), Integer.valueOf(i2));
    }

    private final void addChoiceButtons(LinearLayout parent, String label, List<Integer> values, int selected, final Function1<? super Integer, Unit> onSelect) {
        Drawable drawableTinted$default;
        LinearLayout linearLayout = new LinearLayout(this.context);
        int i = 16;
        linearLayout.setGravity(16);
        FloatingStyle floatingStyle = this.style;
        float f = 12.0f;
        boolean z = true;
        linearLayout.addView(floatingStyle.text(label, 12.0f, floatingStyle.getInk(), true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textViewText$default = FloatingStyle.text$default(this.style, selected + " / 10", 10.0f, this.style.getAccent(), false, 8, null);
        textViewText$default.setBackground(this.style.valueTag());
        int i2 = 8;
        int i3 = 4;
        textViewText$default.setPadding(dp(8), dp(4), dp(8), dp(4));
        linearLayout.addView(textViewText$default);
        parent.addView(linearLayout);
        parent.addView(this.style.spacer(10));
        LinearLayout linearLayout2 = new LinearLayout(this.context);
        linearLayout2.setOrientation(1);
        int iCoerceIn = RangesKt.coerceIn((int) (((RangesKt.coerceAtMost(RangesKt.coerceAtMost(dp(this.width), screenWidth() - dp(12)), maxPanelWidth()) / this.context.getResources().getDisplayMetrics().density) - 48.0f) / (this.style.getTouchTarget() + 4)), 3, 6);
        for (List list : CollectionsKt.chunked(values, iCoerceIn)) {
            LinearLayout linearLayout3 = new LinearLayout(this.context);
            linearLayout3.setGravity(i);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                final int iIntValue = ((Number) it.next()).intValue();
                final TextView textViewText = this.style.text(String.valueOf(iIntValue), f, this.style.getInkSoft(), z);
                textViewText.setGravity(17);
                textViewText.setMinimumHeight(dp(this.style.getTouchTarget()));
                if (iIntValue == selected) {
                    FloatingStyle floatingStyle2 = this.style;
                    drawableTinted$default = FloatingStyle.tinted$default(floatingStyle2, floatingStyle2.getAccent(), dp(i2), null, 0, 12, null);
                } else {
                    FloatingStyle floatingStyle3 = this.style;
                    drawableTinted$default = FloatingStyle.tinted$default(floatingStyle3, floatingStyle3.getTabTrack(), dp(i2), null, 0, 12, null);
                }
                textViewText.setBackground(drawableTinted$default);
                textViewText.setSelected(iIntValue == selected ? z : false);
                LinearLayout linearLayout4 = linearLayout3;
                int i4 = iCoerceIn;
                int i5 = i2;
                textViewText.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda17
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        AiFloatingWindow.addChoiceButtons$lambda$241$lambda$237$lambda$235$lambda$234(onSelect, iIntValue, textViewText$default, textViewText, this, view);
                    }
                });
                textViewText.setTextColor(iIntValue == selected ? this.style.getOnAccent() : this.style.getInkSoft());
                TextView textView = textViewText;
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                if (linearLayout4.getChildCount() > 0) {
                    layoutParams.leftMargin = dp(4);
                }
                Unit unit = Unit.INSTANCE;
                linearLayout4.addView(textView, layoutParams);
                linearLayout3 = linearLayout4;
                i3 = 4;
                iCoerceIn = i4;
                i2 = i5;
                f = 12.0f;
                z = true;
            }
            LinearLayout linearLayout5 = linearLayout3;
            int i6 = iCoerceIn;
            int i7 = i3;
            int i8 = i2;
            int size = i6 - list.size();
            for (int i9 = 0; i9 < size; i9++) {
                View view = new View(this.context);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, 1, 1.0f);
                layoutParams2.leftMargin = dp(i7);
                Unit unit2 = Unit.INSTANCE;
                linearLayout5.addView(view, layoutParams2);
            }
            LinearLayout linearLayout6 = linearLayout5;
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            if (linearLayout2.getChildCount() > 0) {
                layoutParams3.topMargin = dp(5);
            }
            Unit unit3 = Unit.INSTANCE;
            linearLayout2.addView(linearLayout6, layoutParams3);
            i3 = i7;
            iCoerceIn = i6;
            i = 16;
            f = 12.0f;
            z = true;
            i2 = i8;
        }
        parent.addView(linearLayout2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addChoiceButtons$lambda$241$lambda$237$lambda$235$lambda$234(Function1 function1, int i, TextView textView, TextView textView2, AiFloatingWindow aiFloatingWindow, View view) {
        Drawable drawableTinted$default;
        function1.invoke(Integer.valueOf(i));
        textView.setText(i + " / 10");
        ViewParent parent = textView2.getParent();
        ViewParent parent2 = parent != null ? parent.getParent() : null;
        LinearLayout linearLayout = parent2 instanceof LinearLayout ? (LinearLayout) parent2 : null;
        if (linearLayout == null) {
            return;
        }
        int childCount = linearLayout.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = linearLayout.getChildAt(i2);
            LinearLayout linearLayout2 = childAt instanceof LinearLayout ? (LinearLayout) childAt : null;
            if (linearLayout2 != null) {
                int childCount2 = linearLayout2.getChildCount();
                for (int i3 = 0; i3 < childCount2; i3++) {
                    View childAt2 = linearLayout2.getChildAt(i3);
                    TextView textView3 = childAt2 instanceof TextView ? (TextView) childAt2 : null;
                    if (textView3 != null) {
                        Integer intOrNull = StringsKt.toIntOrNull(textView3.getText().toString());
                        boolean z = intOrNull != null && intOrNull.intValue() == i;
                        if (z) {
                            FloatingStyle floatingStyle = aiFloatingWindow.style;
                            drawableTinted$default = FloatingStyle.tinted$default(floatingStyle, floatingStyle.getAccent(), aiFloatingWindow.dp(8), null, 0, 12, null);
                        } else {
                            FloatingStyle floatingStyle2 = aiFloatingWindow.style;
                            drawableTinted$default = FloatingStyle.tinted$default(floatingStyle2, floatingStyle2.getTabTrack(), aiFloatingWindow.dp(8), null, 0, 12, null);
                        }
                        textView3.setBackground(drawableTinted$default);
                        FloatingStyle floatingStyle3 = aiFloatingWindow.style;
                        textView3.setTextColor(z ? floatingStyle3.getOnAccent() : floatingStyle3.getInkSoft());
                        textView3.setSelected(z);
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final TextView addSlider(LinearLayout parent, String name, final int min, int max, int value, final Function1<? super Integer, String> format, final boolean live, final Function1<? super Integer, Unit> change) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(dp(this.style.getTouchTarget()));
        FloatingStyle floatingStyle = this.style;
        TextView textViewText$default = FloatingStyle.text$default(floatingStyle, name, 12.0f, floatingStyle.getInkSoft(), false, 8, null);
        textViewText$default.setMaxLines(2);
        textViewText$default.setSingleLine(false);
        linearLayout.addView(textViewText$default, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView textViewText = this.style.text((String) format.invoke(Integer.valueOf(value)), 12.0f, this.style.getAccent(), true);
        textViewText.setGravity(17);
        textViewText.setPadding(dp(8), dp(3), dp(8), dp(3));
        textViewText.setBackground(this.style.valueTag());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(8);
        Unit unit = Unit.INSTANCE;
        linearLayout.addView(textViewText, layoutParams);
        parent.addView(linearLayout);
        SeekBar seekBar = new SeekBar(this.context);
        seekBar.setMax(max - min);
        seekBar.setProgress(value - min);
        seekBar.setContentDescription(name);
        seekBar.setPadding(0, 0, 0, 0);
        seekBar.setMinimumHeight(dp(this.style.getTouchTarget()));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$addSlider$bar$1$1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int progress, boolean fromUser) {
                if (fromUser) {
                    textViewText.setText((CharSequence) format.invoke(Integer.valueOf(min + progress)));
                    if (live) {
                        change.invoke(Integer.valueOf(progress + min));
                    }
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                if (live || seekBar2 == null) {
                    return;
                }
                textViewText.setText((CharSequence) format.invoke(Integer.valueOf(seekBar2.getProgress() + min)));
                change.invoke(Integer.valueOf(seekBar2.getProgress() + min));
            }
        });
        seekColors(seekBar);
        parent.addView(seekBar, new LinearLayout.LayoutParams(-1, dp(44)));
        return textViewText;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void makeDraggable$default(AiFloatingWindow aiFloatingWindow, View view, Function0 function0, Function0 function1, int i, Object obj) {
        if ((i & 4) != 0) {
            function1 = null;
        }
        aiFloatingWindow.makeDraggable(view, function0, function1);
    }

    private final void makeDraggable(View view, final Function0<Unit> click, final Function0<Boolean> longPress) {
        final Ref.FloatRef floatRef = new Ref.FloatRef();
        final Ref.FloatRef floatRef2 = new Ref.FloatRef();
        final Ref.IntRef intRef = new Ref.IntRef();
        final Ref.IntRef intRef2 = new Ref.IntRef();
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        final int scaledTouchSlop = ViewConfiguration.get(this.context).getScaledTouchSlop();
        view.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                click.invoke();
            }
        });
        view.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda33
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return AiFloatingWindow.makeDraggable$lambda$248(longPress, view2);
            }
        });
        view.setOnTouchListener(new View.OnTouchListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiFloatingWindow$$ExternalSyntheticLambda35
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return AiFloatingWindow.makeDraggable$lambda$250(floatRef, floatRef2, intRef, this, intRef2, booleanRef, scaledTouchSlop, view2, motionEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean makeDraggable$lambda$248(Function0 function0, View view) {
        if (function0 != null) {
            return ((Boolean) function0.invoke()).booleanValue();
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean makeDraggable$lambda$250(Ref.FloatRef floatRef, Ref.FloatRef floatRef2, Ref.IntRef intRef, AiFloatingWindow aiFloatingWindow, Ref.IntRef intRef2, Ref.BooleanRef booleanRef, int i, View view, MotionEvent motionEvent) throws JSONException {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            floatRef.element = motionEvent.getRawX();
            floatRef2.element = motionEvent.getRawY();
            intRef.element = aiFloatingWindow.layout.x;
            intRef2.element = aiFloatingWindow.layout.y;
            booleanRef.element = false;
            aiFloatingWindow.dragging = false;
        } else if (actionMasked == 1) {
            boolean z = booleanRef.element;
            booleanRef.element = false;
            aiFloatingWindow.dragging = false;
            if (z) {
                aiFloatingWindow.finishDrag();
            } else {
                view.performClick();
            }
        } else if (actionMasked == 2) {
            float f = i;
            if (Math.abs(motionEvent.getRawX() - floatRef.element) > f || Math.abs(motionEvent.getRawY() - floatRef2.element) > f) {
                booleanRef.element = true;
            }
            if (booleanRef.element) {
                if (!aiFloatingWindow.dragging) {
                    aiFloatingWindow.dragging = true;
                    aiFloatingWindow.cancelIdle();
                }
                aiFloatingWindow.layout.x = intRef.element + MathKt.roundToInt(motionEvent.getRawX() - floatRef.element);
                aiFloatingWindow.layout.y = intRef2.element + MathKt.roundToInt(motionEvent.getRawY() - floatRef2.element);
                aiFloatingWindow.clampPosition();
                LinearLayout linearLayout = aiFloatingWindow.root;
                if (linearLayout != null) {
                    aiFloatingWindow.windows.updateViewLayout(linearLayout, aiFloatingWindow.layout);
                }
            }
        } else {
            if (actionMasked != 3) {
                return false;
            }
            booleanRef.element = false;
            aiFloatingWindow.dragging = false;
            aiFloatingWindow.finishDrag();
        }
        return true;
    }

    private final void finishDrag() throws JSONException {
        if (this.root == null) {
            return;
        }
        FloatingShape shape = this.machine.getShape();
        this.machine.apply(FloatingAction.DRAG);
        if (this.machine.getShape() != shape) {
            applyShapeChange();
            return;
        }
        LinearLayout linearLayout = this.root;
        if (linearLayout == null) {
            return;
        }
        paintCollapsedRoot(linearLayout, this.machine.getShape());
        placeOnScreen();
        try {
            Result.Companion companion = Result.INSTANCE;
            AiFloatingWindow aiFloatingWindow = this;
            this.windows.updateViewLayout(linearLayout, this.layout);
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        scheduleIdle();
    }

    private final void placeOnScreen() {
        clampPosition();
        LinearLayout linearLayout = this.root;
        if (linearLayout != null) {
            linearLayout.setAlpha(1.0f);
        }
        save();
    }

    private final int defaultWidthPx() {
        int i = WhenMappings.$EnumSwitchMapping$0[this.machine.getShape().ordinal()];
        if (i == 1) {
            return dp(this.width);
        }
        if (i == 2) {
            return dp(96);
        }
        if (i == 3 || i == 4) {
            return dp(52);
        }
        throw new NoWhenBranchMatchedException();
    }

    private final int defaultHeightPx() {
        int i = WhenMappings.$EnumSwitchMapping$0[this.machine.getShape().ordinal()];
        if (i == 1) {
            return dp(200);
        }
        if (i == 2) {
            return dp(38);
        }
        if (i == 3 || i == 4) {
            return dp(52);
        }
        throw new NoWhenBranchMatchedException();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0046  */
    private final void clampPosition() {
        int iDefaultHeightPx;
        DisplayMetrics displayMetrics = this.context.getResources().getDisplayMetrics();
        Integer numValueOf = Integer.valueOf(this.layout.width);
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : defaultWidthPx();
        LinearLayout linearLayout = this.root;
        if (linearLayout != null) {
            Integer numValueOf2 = Integer.valueOf(linearLayout.getHeight());
            Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
            if (num != null) {
                iDefaultHeightPx = num.intValue();
            } else {
                iDefaultHeightPx = defaultHeightPx();
            }
        } else {
            iDefaultHeightPx = defaultHeightPx();
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast(displayMetrics.widthPixels - iIntValue, 0);
        WindowManager.LayoutParams layoutParams = this.layout;
        layoutParams.x = RangesKt.coerceIn(layoutParams.x, 0, iCoerceAtLeast);
        WindowManager.LayoutParams layoutParams2 = this.layout;
        layoutParams2.y = RangesKt.coerceIn(layoutParams2.y, 0, RangesKt.coerceAtLeast((displayMetrics.heightPixels - iDefaultHeightPx) - dp(32), 0));
    }

    private final void save() {
        this.preferences.edit().putInt("x", this.layout.x).putInt("y", this.layout.y).putInt("opacity", this.opacity).putInt("width", this.width).putBoolean("collapsed", this.machine.getShape() != FloatingShape.PANEL).apply();
    }

    private final JSONObject discardResult(JSONObject analysis, String tile) throws JSONException {
        JSONObject jSONObjectOptJSONObject = analysis.optJSONObject("hand14");
        if (jSONObjectOptJSONObject == null) {
            return null;
        }
        Iterator it = CollectionsKt.listOf(new String[]{"maintain", "backwards"}).iterator();
        while (it.hasNext()) {
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray((String) it.next());
            if (jSONArrayOptJSONArray != null) {
                int length = jSONArrayOptJSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i);
                    String strOptString = jSONObject.optString("discard");
                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                    if (Intrinsics.areEqual(StringsKt.removeSuffix(strOptString, "r"), StringsKt.removeSuffix(tile, "r"))) {
                        return jSONObject.optJSONObject("result");
                    }
                }
            }
        }
        return null;
    }

    private final String handDescription(JSONObject hand) {
        String strT;
        String strT2;
        String str;
        int iOptInt = hand.optInt("shanten", 99);
        if (iOptInt == 0) {
            strT = t("听牌", "Tenpai", "聴牌");
        } else if (iOptInt < 0) {
            strT = t("和牌形", "Winning shape", "和了形");
        } else {
            strT = t(iOptInt + "向听", iOptInt + " shanten", iOptInt + " 向聴");
        }
        if (iOptInt == 0) {
            strT2 = t("估计和牌率 " + number(hand.optDouble("avg_agari_rate")) + "%", "Win rate est. " + number(hand.optDouble("avg_agari_rate")) + "%", "和了率 推定 " + number(hand.optDouble("avg_agari_rate")) + "%");
        } else {
            strT2 = t("和牌率 —（未听牌）", "Win rate — (not tenpai)", "和了率 —（未聴牌）");
        }
        String strT3 = t("进张 " + hand.optInt("waits_total") + " 枚", "Draws " + hand.optInt("waits_total"), "有効牌 " + hand.optInt("waits_total") + " 枚");
        if (hand.optBoolean("is_furiten")) {
            str = " · " + t("振听", "Furiten", "振聴");
        } else {
            str = "";
        }
        return strT + " · " + strT3 + "\n" + strT2 + str;
    }

    private final String mainDetail(JSONObject hand, String risk) {
        String strT;
        if (hand == null) {
            return t("放铳风险指数 " + risk, "Deal-in risk index " + risk, "放銃リスク指数 " + risk);
        }
        int iOptInt = hand.optInt("shanten", 99);
        if (iOptInt == 0) {
            strT = t("听牌", "Tenpai", "聴牌");
        } else if (iOptInt < 0) {
            strT = t("和牌形", "Winning shape", "和了形");
        } else {
            strT = t(iOptInt + "向听", iOptInt + " shanten", iOptInt + " 向聴");
        }
        return CollectionsKt.joinToString$default(CollectionsKt.listOfNotNull(new String[]{strT, t("进张 " + hand.optInt("waits_total") + " 枚", "Draws " + hand.optInt("waits_total"), "有効牌 " + hand.optInt("waits_total") + " 枚"), iOptInt == 0 ? t("和率 " + number(hand.optDouble("avg_agari_rate")) + "%", "Win " + number(hand.optDouble("avg_agari_rate")) + "%", "和了 " + number(hand.optDouble("avg_agari_rate")) + "%") : null, hand.optBoolean("is_furiten") ? t("振听", "Furiten", "振聴") : null, t("风险 " + risk, "Risk " + risk, "リスク " + risk)}), " · ", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
    }

    private final String number(double value) {
        if (Double.isInfinite(value) || Double.isNaN(value)) {
            return "—";
        }
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.ROOT, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(value)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private final String relativeSeat(int seat, int own, int players) {
        int i = ((seat - own) + players) % players;
        if (i == 1) {
            return t("下家", "right", "下家");
        }
        if (i != 2) {
            return t("上家", "left", "上家");
        }
        return players == 3 ? t("上家", "left", "上家") : t("对家", "across", "対面");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:10:0x0056, code lost:
    
        if (r4.equals("kakan") == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0060, code lost:
    
        if (r4.equals("ankan") == false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00e9, code lost:
    
        if (r4.equals("kan") == false) goto L45;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final String actionName(String kind, String tile) {
        String strTileName = tileName(tile);
        boolean zIsBlank = StringsKt.isBlank(tile);
        switch (kind.hashCode()) {
            case -931047854:
                if (kind.equals("riichi")) {
                    return zIsBlank ? t("立直", "Riichi", "リーチ") : t("立直 · 切 " + strTileName, "Riichi · discard " + strTileName, "リーチ・打 " + strTileName);
                }
                return t("跳过", "Pass", "パス");
            case 98468:
                if (kind.equals("chi")) {
                    return t("吃 " + strTileName, "Chi " + strTileName, "チー " + strTileName);
                }
                return t("跳过", "Pass", "パス");
            case 105944:
                break;
            case 111183:
                if (kind.equals("pon")) {
                    return t("碰 " + strTileName, "Pon " + strTileName, "ポン " + strTileName);
                }
                return t("跳过", "Pass", "パス");
            case 3208566:
                if (kind.equals("hora")) {
                    return t("和牌", "Win", "和了");
                }
                return t("跳过", "Pass", "パス");
            case 3292235:
                if (kind.equals("kita")) {
                    return t("拔北", "Kita", "北抜き");
                }
                return t("跳过", "Pass", "パス");
            case 92611376:
                if (kind.equals("abort")) {
                    return t("九种九牌流局", "Nine terminals draw", "九種九牌流局");
                }
                return t("跳过", "Pass", "パス");
            case 92964491:
                break;
            case 101812418:
                break;
            case 1671366814:
                if (kind.equals("discard")) {
                    return t("切 " + strTileName, "Discard " + strTileName, "打 " + strTileName);
                }
                return t("跳过", "Pass", "パス");
            default:
                return t("跳过", "Pass", "パス");
        }
        return t("杠 " + strTileName, "Kan " + strTileName, "カン " + strTileName);
    }

    private final String seatJoiner() {
        return this.language == ManagerLanguage.ENGLISH ? ", " : "、";
    }

    private final String localizeRound(String round, int players) {
        String strReplace$default;
        int i = WhenMappings.$EnumSwitchMapping$2[this.language.ordinal()];
        if (i == 1) {
            strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(round, "E", "东", false, 4, (Object) null), "S", "南", false, 4, (Object) null), "W", "西", false, 4, (Object) null), "N", "北", false, 4, (Object) null);
        } else if (i == 2) {
            strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(round, "E", "東", false, 4, (Object) null), "S", "南", false, 4, (Object) null), "W", "西", false, 4, (Object) null), "N", "北", false, 4, (Object) null);
        } else if (i == 3) {
            strReplace$default = round;
        } else {
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(round, "E", "東", false, 4, (Object) null), "S", "南", false, 4, (Object) null), "W", "西", false, 4, (Object) null), "N", "北", false, 4, (Object) null);
        }
        return strReplace$default + " · " + t(players + " 人", players + " players", players + " 人");
    }

    private final String tileName(String tile) {
        int i = 1;
        Integer num = (Integer) MapsKt.mapOf(new Pair[]{TuplesKt.to("E", 0), TuplesKt.to("S", 1), TuplesKt.to("W", 2), TuplesKt.to("N", 3), TuplesKt.to("P", 4), TuplesKt.to("F", 5), TuplesKt.to("C", 6)}).get(tile);
        if (num != null) {
            return honorName(num.intValue(), tile);
        }
        if (tile.length() < 2) {
            return "—";
        }
        char cCharAt = tile.charAt(0);
        char cCharAt2 = tile.charAt(1);
        if (cCharAt2 == 'm') {
            i = 0;
        } else if (cCharAt2 != 'p') {
            if (cCharAt2 != 's') {
                return "—";
            }
            i = 2;
        }
        return (StringsKt.endsWith$default(tile, "r", false, 2, (Object) null) ? t("赤", "Red ", "赤") : "") + suitName(i, cCharAt);
    }

    private final String suitName(int suit, char rank) {
        String str;
        int i = WhenMappings.$EnumSwitchMapping$2[this.language.ordinal()];
        String str2 = "索";
        if (i == 1) {
            if (suit == 0) {
                str2 = "万";
            } else if (suit == 1) {
                str2 = "筒";
            }
            return rank + str2;
        }
        if (i == 2) {
            if (suit == 0) {
                str2 = "萬";
            } else if (suit == 1) {
                str2 = "筒";
            }
            return rank + str2;
        }
        if (i == 3) {
            if (suit != 0) {
                str = suit != 1 ? "s" : "p";
            } else {
                str = "m";
            }
            return rank + str;
        }
        if (i != 4) {
            throw new NoWhenBranchMatchedException();
        }
        if (suit == 0) {
            str2 = "萬";
        } else if (suit == 1) {
            str2 = "筒";
        }
        return rank + str2 + "子";
    }

    private final String honorName(int index, String tile) {
        int i = WhenMappings.$EnumSwitchMapping$2[this.language.ordinal()];
        if (i == 1) {
            return (String) CollectionsKt.listOf(new String[]{"东", "南", "西", "北", "白", "发", "中"}).get(index);
        }
        if (i == 2) {
            return (String) CollectionsKt.listOf(new String[]{"東", "南", "西", "北", "白", "發", "中"}).get(index);
        }
        if (i == 3) {
            return tile;
        }
        if (i == 4) {
            return (String) CollectionsKt.listOf(new String[]{"東", "南", "西", "北", "白", "發", "中"}).get(index);
        }
        throw new NoWhenBranchMatchedException();
    }

    private final int tileIndex(String tile) {
        Integer numDigitToIntOrNull;
        int iIndexOf = CollectionsKt.listOf(new String[]{"E", "S", "W", "N", "P", "F", "C"}).indexOf(tile);
        if (iIndexOf >= 0) {
            return iIndexOf + 27;
        }
        if (tile.length() < 2 || (numDigitToIntOrNull = CharsKt.digitToIntOrNull(tile.charAt(0))) == null) {
            return -1;
        }
        int iIntValue = numDigitToIntOrNull.intValue();
        if (1 > iIntValue || iIntValue >= 10) {
            numDigitToIntOrNull = null;
        }
        if (numDigitToIntOrNull == null) {
            return -1;
        }
        int iIntValue2 = numDigitToIntOrNull.intValue();
        char cCharAt = tile.charAt(1);
        if (cCharAt == 'm') {
            return iIntValue2 - 1;
        }
        if (cCharAt == 'p') {
            return iIntValue2 + 8;
        }
        if (cCharAt != 's') {
            return -1;
        }
        return iIntValue2 + 17;
    }
}
