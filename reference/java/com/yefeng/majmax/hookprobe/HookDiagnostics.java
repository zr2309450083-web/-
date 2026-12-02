package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import androidx.core.location.LocationRequestCompat;
import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.StandardCopyOption;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.UUID;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class HookDiagnostics {
    private static volatile Context appContext;
    private static long dropped;
    private static boolean scheduled;
    private static final Uri URI = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private static final String SESSION = UUID.randomUUID().toString();
    private static final AtomicLong SEQUENCE = new AtomicLong();
    private static final ArrayDeque<JSONObject> QUEUE = new ArrayDeque<>();
    private static final ScheduledExecutorService WRITER = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.HookDiagnostics$$ExternalSyntheticLambda1
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return HookDiagnostics.lambda$static$0(runnable);
        }
    });

    static /* synthetic */ Thread lambda$static$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-hook-diagnostics");
        thread.setDaemon(true);
        return thread;
    }

    private HookDiagnostics() {
    }

    static JSONObject fields(Object... objArr) {
        JSONObject jSONObject = new JSONObject();
        int i = 0;
        while (true) {
            int i2 = i + 1;
            try {
                if (i2 >= objArr.length) {
                    break;
                }
                jSONObject.put(String.valueOf(objArr[i]), objArr[i2]);
                i += 2;
            } catch (Exception unused) {
            }
        }
        return jSONObject;
    }

    static synchronized void start(Context context) {
        appContext = context.getApplicationContext();
        loadSpool();
        if (!scheduled) {
            scheduled = true;
            WRITER.scheduleWithFixedDelay(new Runnable() { // from class: com.yefeng.majmax.hookprobe.HookDiagnostics$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    HookDiagnostics.flush();
                }
            }, 0L, 2L, TimeUnit.SECONDS);
        }
    }

    static synchronized void event(String str, String str2, String str3, JSONObject jSONObject) {
        ArrayDeque<JSONObject> arrayDeque = QUEUE;
        if (arrayDeque.size() >= 128) {
            arrayDeque.removeFirst();
            dropped++;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("schema", 1);
            jSONObject2.put("timeUtcMs", System.currentTimeMillis());
            jSONObject2.put("session", SESSION);
            jSONObject2.put("seq", SEQUENCE.incrementAndGet());
            jSONObject2.put("level", str);
            jSONObject2.put("component", str2);
            jSONObject2.put("code", str3);
            if (jSONObject == null) {
                jSONObject = new JSONObject();
            }
            jSONObject2.put("fields", jSONObject);
            arrayDeque.addLast(jSONObject2);
            if (appContext != null && !scheduled) {
                start(appContext);
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void flush() {
        Context context = appContext;
        if (context == null) {
            return;
        }
        synchronized (HookDiagnostics.class) {
            if (dropped > 0 && QUEUE.size() < 128) {
                long j = dropped;
                dropped = 0L;
                event("WARN", "hook.capture", "LOG_DROPPED", fields("count", Long.valueOf(j)));
            }
            ArrayDeque<JSONObject> arrayDeque = QUEUE;
            if (arrayDeque.isEmpty()) {
                return;
            }
            ArrayList arrayList = new ArrayList(arrayDeque);
            persist(context);
            try {
                JSONArray jSONArray = new JSONArray();
                for (int i = 0; i < Math.min(64, arrayList.size()); i++) {
                    jSONArray.put(arrayList.get(i));
                }
                if (jSONArray.toString().getBytes(StandardCharsets.UTF_8).length > 65536) {
                    return;
                }
                Bundle bundle = new Bundle();
                bundle.putString("records", jSONArray.toString());
                Bundle bundleCall = context.getContentResolver().call(URI, "hookDiagnostics", (String) null, bundle);
                long j2 = -1;
                if (bundleCall != null) {
                    j2 = bundleCall.getLong("ackSeq", -1L);
                }
                if (j2 < 0) {
                    return;
                }
                synchronized (HookDiagnostics.class) {
                    while (true) {
                        try {
                            ArrayDeque<JSONObject> arrayDeque2 = QUEUE;
                            if (arrayDeque2.isEmpty() || arrayDeque2.peekFirst().optLong("seq", LocationRequestCompat.PASSIVE_INTERVAL) > j2) {
                                break;
                            } else {
                                arrayDeque2.removeFirst();
                            }
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                    persist(context);
                }
            } catch (Throwable unused) {
            }
        }
    }

    private static void loadSpool() {
        Context context = appContext;
        if (context == null) {
            return;
        }
        File fileSpool = spool(context);
        if (fileSpool.isFile()) {
            try {
                JSONArray jSONArray = new JSONArray(new String(Files.readAllBytes(fileSpool.toPath()), StandardCharsets.UTF_8));
                synchronized (HookDiagnostics.class) {
                    for (int i = 0; i < jSONArray.length(); i++) {
                        try {
                            ArrayDeque<JSONObject> arrayDeque = QUEUE;
                            if (arrayDeque.size() >= 128) {
                                break;
                            }
                            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("schema", -1) == 1) {
                                arrayDeque.addLast(jSONObjectOptJSONObject);
                                AtomicLong atomicLong = SEQUENCE;
                                atomicLong.set(Math.max(atomicLong.get(), jSONObjectOptJSONObject.optLong("seq", 0L)));
                            }
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                }
            } catch (Throwable unused) {
                fileSpool.delete();
            }
        }
    }

    private static void persist(Context context) {
        try {
            JSONArray jSONArray = new JSONArray();
            Iterator<JSONObject> it = QUEUE.iterator();
            while (it.hasNext()) {
                jSONArray.put(it.next());
            }
            File fileSpool = spool(context);
            File file = new File(context.getFilesDir(), "hook-diagnostics.tmp");
            Files.write(file.toPath(), jSONArray.toString().getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
            try {
                Files.move(file.toPath(), fileSpool.toPath(), StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
            } catch (AtomicMoveNotSupportedException unused) {
                Files.move(file.toPath(), fileSpool.toPath(), StandardCopyOption.REPLACE_EXISTING);
            }
        } catch (Throwable unused2) {
        }
    }

    private static File spool(Context context) {
        return new File(context.getFilesDir(), "hook-diagnostics.json");
    }
}
