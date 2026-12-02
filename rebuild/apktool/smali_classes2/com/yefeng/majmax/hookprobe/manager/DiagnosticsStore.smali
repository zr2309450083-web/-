.class public final Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;
.super Ljava/lang/Object;
.source "DiagnosticsStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDiagnosticsStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DiagnosticsStore.kt\ncom/yefeng/majmax/hookprobe/manager/DiagnosticsStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,523:1\n1#2:524\n774#3:525\n865#3,2:526\n774#3:528\n865#3,2:529\n1863#3,2:534\n1863#3,2:542\n3829#4:531\n4344#4,2:532\n434#5:536\n507#5,5:537\n*S KotlinDebug\n*F\n+ 1 DiagnosticsStore.kt\ncom/yefeng/majmax/hookprobe/manager/DiagnosticsStore\n*L\n201#1:525\n201#1:526,2\n202#1:528\n202#1:529,2\n278#1:534,2\n509#1:542,2\n276#1:531\n276#1:532,2\n432#1:536\n432#1:537,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u001e\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\"\u0010\u001b\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001d2\u0008\u0008\u0002\u0010\u001e\u001a\u00020\u0007H\u0002J0\u0010\u001f\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000e2\u0006\u0010#\u001a\u00020\u000e2\u0008\u0008\u0002\u0010$\u001a\u00020%J\u0016\u0010&\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\'\u001a\u00020\u000eJ\u001c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020*0)2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001dJ\u0018\u0010+\u001a\u0004\u0018\u00010*2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001dJ\u001a\u0010,\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001dJ\u001d\u0010-\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0008\u0010.\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010/J\u0015\u00100\u001a\u00020\u000e2\u0006\u00101\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u00082J\"\u00103\u001a\u00020\u00052\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u00020*0)2\u000c\u00105\u001a\u0008\u0012\u0004\u0012\u00020*0)J\u000e\u00106\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001aJ\u0016\u00107\u001a\u0002082\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u00109\u001a\u00020\u0018J\u001d\u0010:\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010;\u001a\u00020<H\u0000\u00a2\u0006\u0002\u0008=J\u000e\u0010>\u001a\u00020?2\u0006\u0010\u0019\u001a\u00020\u001aJ \u0010@\u001a\u0004\u0018\u00010<2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010A\u001a\u00020\u00182\u0006\u0010B\u001a\u00020\u000eJ \u0010C\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010D\u001a\u00020*H\u0002J\u0010\u0010E\u001a\u00020%2\u0006\u0010D\u001a\u00020*H\u0002J\u001a\u0010F\u001a\u0004\u0018\u00010*2\u0006\u0010G\u001a\u00020%2\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\u0010\u0010H\u001a\u00020%2\u0006\u0010I\u001a\u00020%H\u0002Jc\u0010J\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\u000e2\u0006\u0010K\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u000e2\u0008\u0008\u0002\u0010M\u001a\u00020\u000e2\n\u0008\u0002\u0010N\u001a\u0004\u0018\u00010?2\n\u0008\u0002\u0010O\u001a\u0004\u0018\u00010?2\n\u0008\u0002\u0010P\u001a\u0004\u0018\u00010?2\u0008\u0008\u0002\u0010Q\u001a\u00020\u0007\u00a2\u0006\u0002\u0010RJ\u0010\u0010V\u001a\u00020\u00072\u0006\u0010W\u001a\u00020\u000eH\u0002J\u0010\u0010X\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0010\u0010Y\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0010\u0010Z\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0018\u0010[\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000eH\u0002J\u0010\u0010\\\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001aH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\tX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006]"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;",
        "",
        "<init>",
        "()V",
        "MAX_FILE_BYTES",
        "",
        "FILE_COUNT",
        "",
        "ZIP_HEADER",
        "",
        "getZIP_HEADER$MajsoulHookProbe_arm64Release",
        "()[B",
        "hookCodes",
        "",
        "",
        "hintCodes",
        "autoplayCodes",
        "levels",
        "managerCodes",
        "structuredCode",
        "Lkotlin/text/Regex;",
        "components",
        "allowedFieldNames",
        "directory",
        "Ljava/io/File;",
        "context",
        "Landroid/content/Context;",
        "logFile",
        "kind",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;",
        "index",
        "appendAssistant",
        "",
        "level",
        "component",
        "code",
        "fields",
        "Lorg/json/JSONObject;",
        "acceptHookBatch",
        "payload",
        "read",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        "latest",
        "clear",
        "packageZip",
        "rangeMs",
        "(Landroid/content/Context;Ljava/lang/Long;)Ljava/io/File;",
        "exportFileName",
        "nowUtcMs",
        "exportFileName$MajsoulHookProbe_arm64Release",
        "estimateBytes",
        "hook",
        "assistant",
        "cleanExpiredExports",
        "shareIntent",
        "Landroid/content/Intent;",
        "file",
        "verifyReadableArchive",
        "uri",
        "Landroid/net/Uri;",
        "verifyReadableArchive$MajsoulHookProbe_arm64Release",
        "canShare",
        "",
        "saveToDownloads",
        "zip",
        "displayName",
        "append",
        "record",
        "encode",
        "parseAndSanitize",
        "value",
        "safeFields",
        "source",
        "appendAutoplay",
        "stage",
        "detail",
        "ackId",
        "wire",
        "submitted",
        "accepted",
        "suppressed",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V",
        "AUTO_REASON_LIMIT",
        "CAMERAS_LIMIT",
        "ACK_ID_LIMIT",
        "fieldLimit",
        "key",
        "safeLevel",
        "safeComponent",
        "safeCode",
        "managerCode",
        "migrateLegacy",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final ACK_ID_LIMIT:I = 0x60

.field private static final AUTO_REASON_LIMIT:I = 0x200

.field private static final CAMERAS_LIMIT:I = 0x140

.field private static final FILE_COUNT:I = 0x4

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

.field private static final MAX_FILE_BYTES:J = 0x100000L

.field private static final ZIP_HEADER:[B

.field private static final allowedFieldNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final autoplayCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final components:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final hintCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final hookCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final levels:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final managerCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final structuredCode:Lkotlin/text/Regex;


# direct methods
.method public static synthetic $r8$lambda$OLuftivwgkkxdXKdXBv01c9fq48(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$lambda$25(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hdeMUFjqNfUXlJXdLtT7lxq6gUg(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->latest$lambda$12(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kRT0TPBSi1KcwQQ17zedqBASxUg(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$lambda$24(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ma9I0w66QDjcIKV4bIz5vh8lOKA(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read$lambda$7(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$r-AHHIEiT8Ip5ZE0Mep2IzESLzw(Lkotlin/collections/ArrayDeque;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->migrateLegacy$lambda$56(Lkotlin/collections/ArrayDeque;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rF22JdPMPWektWa3PZwTVbf6N88(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->acceptHookBatch$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 25

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const/4 v0, 0x4

    .line 42
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->ZIP_HEADER:[B

    const/16 v1, 0x17

    .line 44
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "MODULE_LOADED"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "NATIVE_LOADED"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "NATIVE_LOAD_FAILED"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "ACTIVITY_HOOK_INSTALLED"

    const/4 v7, 0x3

    aput-object v3, v2, v7

    .line 45
    const-string v3, "TOP_CONTROL_READY"

    aput-object v3, v2, v0

    const-string v3, "HOST_BIND_ATTEMPT"

    const/4 v8, 0x5

    aput-object v3, v2, v8

    const-string v3, "HOST_BIND_ACCEPTED"

    const/4 v9, 0x6

    aput-object v3, v2, v9

    const-string v3, "HOST_BIND_FAILED"

    const/4 v10, 0x7

    aput-object v3, v2, v10

    const-string v3, "HOST_BIND_CONNECTED"

    const/16 v11, 0x8

    aput-object v3, v2, v11

    const-string v3, "HOST_BIND_ACK"

    const/16 v12, 0x9

    aput-object v3, v2, v12

    const-string v3, "HOST_BIND_RECOVERED"

    const/16 v13, 0xa

    aput-object v3, v2, v13

    const-string v3, "HOST_WAKE_REQUESTED"

    const/16 v14, 0xb

    aput-object v3, v2, v14

    const-string v3, "HOST_WAKE_FAILED"

    const/16 v15, 0xc

    aput-object v3, v2, v15

    const-string v3, "ATTACH"

    const/16 v1, 0xd

    aput-object v3, v2, v1

    const-string v3, "DISPLAY_DECIDED"

    const/16 v17, 0xe

    aput-object v3, v2, v17

    .line 46
    const-string v3, "ACTIVITY_HOOK_FAILED"

    const/16 v18, 0xf

    aput-object v3, v2, v18

    const-string v3, "CONFIG_STARTED"

    const/16 v19, 0x10

    aput-object v3, v2, v19

    const-string v3, "CONFIGURED"

    const/16 v20, 0x11

    aput-object v3, v2, v20

    const-string v3, "CONFIG_FAILED"

    const/16 v21, 0x12

    aput-object v3, v2, v21

    .line 47
    const-string v3, "CAPTURE_ENDPOINT_READY"

    const/16 v22, 0x13

    aput-object v3, v2, v22

    const-string v3, "CAPTURE_ENDPOINT_LOST"

    const/16 v23, 0x14

    aput-object v3, v2, v23

    const/16 v3, 0x15

    const-string v24, "LOG_DROPPED"

    aput-object v24, v2, v3

    const/16 v3, 0x16

    const-string v24, "HOOK_BATCH_REJECTED"

    aput-object v24, v2, v3

    .line 43
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->hookCodes:Ljava/util/Set;

    .line 51
    new-array v2, v11, [Ljava/lang/String;

    const-string v3, "HOOK_COORDS"

    aput-object v3, v2, v4

    const-string v3, "HAND_SHAPE"

    aput-object v3, v2, v5

    const-string v3, "BADGE_PARTIAL"

    aput-object v3, v2, v6

    const-string v3, "BADGE_HIDDEN"

    aput-object v3, v2, v7

    const-string v3, "GAME_GEOMETRY"

    aput-object v3, v2, v0

    const-string v3, "HINT_ORDER"

    aput-object v3, v2, v8

    .line 52
    const-string v3, "COORD_UNSTABLE"

    aput-object v3, v2, v9

    const-string v3, "BADGE_PLACED"

    aput-object v3, v2, v10

    .line 50
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->hintCodes:Ljava/util/Set;

    const/16 v2, 0x1d

    .line 61
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ENABLED"

    aput-object v3, v2, v4

    const-string v3, "QUEUED"

    aput-object v3, v2, v5

    const-string v3, "HANDOVER"

    aput-object v3, v2, v6

    const-string v3, "PAUSED"

    aput-object v3, v2, v7

    const-string v3, "WAITING"

    aput-object v3, v2, v0

    const-string v3, "GAME_WAITING"

    aput-object v3, v2, v8

    const-string v3, "GAME_SUBMITTED"

    aput-object v3, v2, v9

    .line 62
    const-string v3, "SERVER_ACCEPTED"

    aput-object v3, v2, v10

    const-string v3, "UPLINK_CONFIRMED"

    aput-object v3, v2, v11

    const-string v3, "GAME_REJECTED"

    aput-object v3, v2, v12

    const-string v3, "GAME_REJECTED_REPEAT"

    aput-object v3, v2, v13

    .line 63
    const-string v3, "ACK_UNMATCHED"

    aput-object v3, v2, v14

    const-string v3, "ACK_UNMATCHED_REPEAT"

    aput-object v3, v2, v15

    const-string v3, "ACK_OVERSIZE"

    aput-object v3, v2, v1

    const-string v3, "CLAIM_PROBE"

    aput-object v3, v2, v17

    const-string v3, "ROUND_CONTINUED"

    aput-object v3, v2, v18

    .line 64
    const-string v3, "RESYNC_REQUESTED"

    aput-object v3, v2, v19

    const-string v3, "GAME_RELAUNCHED"

    aput-object v3, v2, v20

    const-string v3, "GAME_RELAUNCH_FAILED"

    aput-object v3, v2, v21

    .line 65
    const-string v3, "RESULT_NEXT_INVOKED"

    aput-object v3, v2, v22

    const-string v3, "RESULT_AGAIN_INVOKED"

    aput-object v3, v2, v23

    const/16 v3, 0x15

    const-string v24, "RESULT_CONFIRMATION_INVOKED"

    aput-object v24, v2, v3

    const/16 v3, 0x16

    .line 66
    const-string v24, "RESULT_MANUAL_CANCEL"

    aput-object v24, v2, v3

    const-string v3, "RESULT_MANUAL_CONFIRM"

    const/16 v16, 0x17

    aput-object v3, v2, v16

    const/16 v3, 0x18

    const-string v24, "RESULT_PAUSED"

    aput-object v24, v2, v3

    const/16 v3, 0x19

    const-string v24, "RESULT_FAILED"

    aput-object v24, v2, v3

    const/16 v3, 0x1a

    .line 67
    const-string v24, "RESULT_CONFIRMED"

    aput-object v24, v2, v3

    const/16 v3, 0x1b

    const-string v24, "RESULT_STEP_TIMEOUT"

    aput-object v24, v2, v3

    const/16 v3, 0x1c

    const-string v24, "RESULT_CONFIRMATION_TIMEOUT"

    aput-object v24, v2, v3

    .line 60
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->autoplayCodes:Ljava/util/Set;

    .line 69
    new-array v2, v0, [Ljava/lang/String;

    const-string v3, "DEBUG"

    aput-object v3, v2, v4

    const-string v3, "INFO"

    aput-object v3, v2, v5

    const-string v3, "WARN"

    aput-object v3, v2, v6

    const-string v3, "ERROR"

    aput-object v3, v2, v7

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->levels:Ljava/util/Set;

    .line 78
    new-array v2, v14, [Ljava/lang/String;

    const-string v3, "EXPORT_FAILED"

    aput-object v3, v2, v4

    const-string v3, "EXPORT_SHARE_UNAVAILABLE"

    aput-object v3, v2, v5

    const-string v3, "EXPORT_SAVED"

    aput-object v3, v2, v6

    const-string v3, "EXPORT_SHARED"

    aput-object v3, v2, v7

    .line 79
    const-string v3, "EXPORT_INTENT_UNAVAILABLE"

    aput-object v3, v2, v0

    const-string v3, "EXPORT_URI_UNREADABLE"

    aput-object v3, v2, v8

    .line 80
    const-string v3, "EXPORT_STARTED"

    aput-object v3, v2, v9

    const-string v3, "MANAGER_ACTION"

    aput-object v3, v2, v10

    const-string v3, "GAME_LAUNCH_REQUESTED"

    aput-object v3, v2, v11

    const-string v3, "DIAGNOSTICS_REFRESH"

    aput-object v3, v2, v12

    .line 81
    const-string v3, "GAME_SETTINGS_OPENED"

    aput-object v3, v2, v13

    .line 77
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->managerCodes:Ljava/util/Set;

    .line 83
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "[A-Z][A-Z0-9]*(_[A-Z0-9]+)+"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->structuredCode:Lkotlin/text/Regex;

    .line 84
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "hook.topcontrol"

    aput-object v3, v2, v4

    const-string v3, "hook.binding"

    aput-object v3, v2, v5

    const-string v3, "hook.display"

    aput-object v3, v2, v6

    const-string v3, "hook.entry"

    aput-object v3, v2, v7

    const-string v3, "hook.native"

    aput-object v3, v2, v0

    const-string v3, "hook.capture"

    aput-object v3, v2, v8

    const-string v3, "assistant.service"

    aput-object v3, v2, v9

    const-string v3, "assistant.model"

    aput-object v3, v2, v10

    const-string v3, "assistant.engine"

    aput-object v3, v2, v11

    const-string v3, "assistant.autoplay"

    aput-object v3, v2, v12

    const-string v3, "assistant.rematch"

    aput-object v3, v2, v13

    const-string v3, "assistant.hint"

    aput-object v3, v2, v14

    const-string v3, "manager"

    aput-object v3, v2, v15

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->components:Ljava/util/Set;

    const/16 v2, 0x3f

    .line 85
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "api"

    aput-object v3, v2, v4

    const-string v3, "moduleVersion"

    aput-object v3, v2, v5

    const-string v3, "count"

    aput-object v3, v2, v6

    const-string v3, "reason"

    aput-object v3, v2, v7

    .line 86
    const-string v3, "importId"

    aput-object v3, v2, v0

    const-string v0, "stage"

    aput-object v0, v2, v8

    const-string v0, "format"

    aput-object v0, v2, v9

    const-string v0, "bytes"

    aput-object v0, v2, v10

    const-string v0, "elapsedMs"

    aput-object v0, v2, v11

    const-string v0, "nativeStatus"

    aput-object v0, v2, v12

    const-string v0, "errorClass"

    aput-object v0, v2, v13

    const-string v0, "errorMessage"

    aput-object v0, v2, v14

    .line 88
    const-string v0, "event"

    aput-object v0, v2, v15

    .line 91
    const-string v0, "kept"

    aput-object v0, v2, v1

    const-string v0, "rejected"

    aput-object v0, v2, v17

    const-string v0, "ambiguous"

    aput-object v0, v2, v18

    const-string v0, "missing"

    aput-object v0, v2, v19

    const-string v0, "placed"

    aput-object v0, v2, v20

    const-string v0, "hand"

    aput-object v0, v2, v21

    const-string v0, "views"

    aput-object v0, v2, v22

    const-string v0, "hints"

    aput-object v0, v2, v23

    const/16 v0, 0x15

    .line 92
    const-string v1, "screenW"

    aput-object v1, v2, v0

    const/16 v0, 0x16

    const-string v1, "screenH"

    aput-object v1, v2, v0

    const-string v0, "overlayW"

    const/16 v1, 0x17

    aput-object v0, v2, v1

    const/16 v0, 0x18

    const-string v1, "overlayH"

    aput-object v1, v2, v0

    const/16 v0, 0x19

    const-string v1, "open"

    aput-object v1, v2, v0

    const/16 v0, 0x1a

    const-string v1, "baida"

    aput-object v1, v2, v0

    const/16 v0, 0x1b

    const-string v1, "invalid"

    aput-object v1, v2, v0

    const/16 v0, 0x1c

    const-string v1, "ortho"

    aput-object v1, v2, v0

    const/16 v0, 0x1d

    const-string v1, "tiles"

    aput-object v1, v2, v0

    const/16 v0, 0x1e

    .line 93
    const-string v1, "order"

    aput-object v1, v2, v0

    const/16 v0, 0x1f

    const-string v1, "reds"

    aput-object v1, v2, v0

    const/16 v0, 0x20

    const-string v1, "behind"

    aput-object v1, v2, v0

    const/16 v0, 0x21

    const-string v1, "minNx"

    aput-object v1, v2, v0

    const/16 v0, 0x22

    const-string v1, "maxNx"

    aput-object v1, v2, v0

    const/16 v0, 0x23

    const-string v1, "minNy"

    aput-object v1, v2, v0

    const/16 v0, 0x24

    const-string v1, "maxNy"

    aput-object v1, v2, v0

    const/16 v0, 0x25

    const-string v1, "sample"

    aput-object v1, v2, v0

    const/16 v0, 0x26

    const-string v1, "views_n"

    aput-object v1, v2, v0

    const/16 v0, 0x27

    .line 94
    const-string v1, "cam"

    aput-object v1, v2, v0

    const/16 v0, 0x28

    const-string v1, "cams"

    aput-object v1, v2, v0

    const/16 v0, 0x29

    const-string v1, "pairs"

    aput-object v1, v2, v0

    const/16 v0, 0x2a

    const-string v1, "frame"

    aput-object v1, v2, v0

    const/16 v0, 0x2b

    const-string v1, "targets"

    aput-object v1, v2, v0

    const/16 v0, 0x2c

    .line 99
    const-string v1, "sourceW"

    aput-object v1, v2, v0

    const/16 v0, 0x2d

    const-string v1, "sourceH"

    aput-object v1, v2, v0

    const/16 v0, 0x2e

    const-string v1, "frameOrigin"

    aput-object v1, v2, v0

    const/16 v0, 0x2f

    const-string v1, "viewport"

    aput-object v1, v2, v0

    const/16 v0, 0x30

    .line 100
    const-string v1, "anchor"

    aput-object v1, v2, v0

    const/16 v0, 0x31

    const-string v1, "cardH"

    aput-object v1, v2, v0

    const/16 v0, 0x32

    const-string v1, "off"

    aput-object v1, v2, v0

    const/16 v0, 0x33

    const-string v1, "badgeH"

    aput-object v1, v2, v0

    const/16 v0, 0x34

    const-string v1, "gap"

    aput-object v1, v2, v0

    const/16 v0, 0x35

    const-string v1, "top"

    aput-object v1, v2, v0

    const/16 v0, 0x36

    const-string v1, "skipped"

    aput-object v1, v2, v0

    const/16 v0, 0x37

    const-string v1, "frameH"

    aput-object v1, v2, v0

    const/16 v0, 0x38

    .line 105
    const-string v1, "assetVersion"

    aput-object v1, v2, v0

    const/16 v0, 0x39

    .line 108
    const-string v1, "stage"

    aput-object v1, v2, v0

    const/16 v0, 0x3a

    const-string v1, "ack_id"

    aput-object v1, v2, v0

    const/16 v0, 0x3b

    const-string v1, "wire"

    aput-object v1, v2, v0

    const/16 v0, 0x3c

    const-string v1, "submitted"

    aput-object v1, v2, v0

    const/16 v0, 0x3d

    const-string v1, "accepted"

    aput-object v1, v2, v0

    const/16 v0, 0x3e

    .line 111
    const-string v1, "suppressed"

    aput-object v1, v2, v0

    .line 85
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->allowedFieldNames:Ljava/util/Set;

    sput v11, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->$stable:I

    return-void

    :array_0
    .array-data 1
        0x50t
        0x4bt
        0x3t
        0x4t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final acceptHookBatch$lambda$1(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/String;
    .locals 3

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSession()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSeq()J

    move-result-wide v1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final append(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V
    .locals 8

    .line 387
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 388
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 389
    invoke-static/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;IILjava/lang/Object;)Ljava/io/File;

    move-result-object v0

    .line 390
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x100000

    cmp-long v1, v1, v3

    if-ltz v1, :cond_2

    const/4 v1, 0x4

    :goto_0
    const/4 v2, 0x1

    if-ge v2, v1, :cond_2

    add-int/lit8 v2, v1, -0x1

    .line 392
    invoke-direct {p0, p1, p2, v2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v2

    .line 393
    invoke-direct {p0, p1, p2, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v3

    .line 394
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 395
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 398
    :cond_2
    invoke-direct {p0, p3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->encode(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Lorg/json/JSONObject;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, p0, p1}, Lkotlin/io/FilesKt;->appendText(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public static synthetic appendAssistant$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 119
    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 117
    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic appendAutoplay$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;IILjava/lang/Object;)V
    .locals 12

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_0

    .line 447
    const-string v1, ""

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object/from16 v7, p5

    :goto_0
    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v8, v2

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

    :goto_1
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_2

    move-object v9, v2

    goto :goto_2

    :cond_2
    move-object/from16 v9, p7

    :goto_2
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_3

    move-object v10, v2

    goto :goto_3

    :cond_3
    move-object/from16 v10, p8

    :goto_3
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    move v11, v0

    goto :goto_4

    :cond_4
    move/from16 v11, p9

    :goto_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v6, p4

    .line 445
    invoke-virtual/range {v2 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAutoplay(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    return-void
.end method

.method public static synthetic clear$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 186
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->clear(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V

    return-void
.end method

.method private final directory(Landroid/content/Context;)Ljava/io/File;
    .locals 1

    .line 113
    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "diagnostics"

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private final encode(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Lorg/json/JSONObject;
    .locals 3

    .line 401
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 402
    const-string v0, "schema"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "timeUtcMs"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "session"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSession()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 403
    const-string v0, "seq"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSeq()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "level"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getLevel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "component"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getComponent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 404
    const-string v0, "code"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "fields"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getFields()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0
.end method

.method private static final estimateBytes$size(Ljava/util/List;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;)J"
        }
    .end annotation

    .line 265
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    .line 266
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-direct {v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->encode(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "getBytes(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, v2

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private final fieldLimit(Ljava/lang/String;)I
    .locals 1

    .line 473
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/16 v0, 0x200

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "errorMessage"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xf0

    goto :goto_1

    :sswitch_1
    const-string p0, "views"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :sswitch_2
    const-string p0, "tiles"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :sswitch_3
    const-string p0, "pairs"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :sswitch_4
    const-string p0, "order"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :sswitch_5
    const-string p0, "cams"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x140

    goto :goto_1

    :sswitch_6
    const-string p0, "reason"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :sswitch_7
    const-string p0, "ack_id"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0x60

    goto :goto_1

    :sswitch_8
    const-string p0, "targets"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    :goto_0
    const/16 v0, 0x40

    :cond_3
    :goto_1
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x5bb03efe -> :sswitch_8
        -0x54d4bf6f -> :sswitch_7
        -0x37ba6dbc -> :sswitch_6
        0x2e7a84 -> :sswitch_5
        0x651874e -> :sswitch_4
        0x657f8d9 -> :sswitch_3
        0x6940385 -> :sswitch_2
        0x6b01a6e -> :sswitch_1
        0x47b7ecdf -> :sswitch_0
    .end sparse-switch
.end method

.method private static final latest$lambda$12(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;
    .locals 4

    const-string v0, "line"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 175
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->parseAndSanitize(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-nez p1, :cond_1

    .line 176
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 177
    :cond_1
    iget-object p2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-eqz p2, :cond_2

    .line 178
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_2

    .line 179
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSeq()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSeq()J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-ltz p2, :cond_3

    :cond_2
    iput-object p1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 180
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;
    .locals 1

    .line 115
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->getFilename()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".jsonl"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic logFile$default(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;IILjava/lang/Object;)Ljava/io/File;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    .line 114
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private final managerCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 489
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 493
    const-string p1, "assistant.autoplay"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->autoplayCodes:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p0, "UNKNOWN_EVENT"

    return-object p0

    .line 494
    :cond_0
    const-string p1, "manager"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-object p0

    .line 495
    :cond_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->managerCodes:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->hookCodes:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 496
    :cond_2
    move-object p1, p0

    check-cast p1, Ljava/lang/CharSequence;

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->structuredCode:Lkotlin/text/Regex;

    invoke-virtual {p2, p1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const-string p0, "MANAGER_ACTION"

    :cond_4
    :goto_0
    return-object p0
.end method

.method private final declared-synchronized migrateLegacy(Landroid/content/Context;)V
    .locals 18

    monitor-enter p0

    .line 501
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "manager-diagnostics.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 502
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "manager-diagnostics.migrated"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 503
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 504
    :cond_0
    new-instance v2, Lkotlin/collections/ArrayDeque;

    const/16 v3, 0x7d0

    invoke-direct {v2, v3}, Lkotlin/collections/ArrayDeque;-><init>(I)V

    .line 505
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda0;-><init>(Lkotlin/collections/ArrayDeque;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v0, v5, v3, v4, v5}, Lkotlin/io/FilesKt;->forEachLine$default(Ljava/io/File;Ljava/nio/charset/Charset;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 509
    check-cast v2, Ljava/lang/Iterable;

    .line 542
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v6, 0x2

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 510
    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    new-array v8, v4, [C

    const/4 v3, 0x0

    const/16 v9, 0x7c

    aput-char v9, v8, v3

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x4

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 511
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x4

    if-ne v8, v9, :cond_2

    .line 512
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/16 v8, 0x20

    invoke-static {v6, v8}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    new-instance v8, Lkotlin/text/Regex;

    const-string v9, "[^A-Za-z0-9_.-]"

    invoke-direct {v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v9, "_"

    invoke-virtual {v8, v6, v9}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 513
    new-instance v15, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_1

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    :goto_1
    move-wide v9, v8

    .line 514
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "legacy-"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v3, v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeLevel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v7, "manager"

    .line 515
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "toUpperCase(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0x18

    invoke-static {v6, v8}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "LEGACY_"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "reason"

    const-string v12, "migrated"

    invoke-virtual {v6, v8, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v8, "put(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v12, 0x0

    move-object v8, v15

    move-object v4, v15

    move-object v15, v7

    move-object/from16 v17, v6

    .line 513
    invoke-direct/range {v8 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 516
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    move-object/from16 v7, p1

    invoke-direct {v3, v7, v6, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->append(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V

    goto :goto_2

    :cond_2
    move-object/from16 v7, p1

    :goto_2
    const/4 v4, 0x1

    goto/16 :goto_0

    .line 519
    :cond_3
    const-string v2, "done"

    invoke-static {v1, v2, v5, v6, v5}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 520
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 521
    monitor-exit p0

    return-void

    .line 503
    :cond_4
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static final migrateLegacy$lambda$56(Lkotlin/collections/ArrayDeque;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "line"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 506
    invoke-virtual {p0}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 507
    :cond_0
    invoke-virtual {p0, p1}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 508
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final packageZip$lambda$26$entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 238
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    sget-object p1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p2, "getBytes(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method private static final packageZip$lambda$26$lambda$24(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 241
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->encode(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final packageZip$lambda$26$lambda$25(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->encode(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private final parseAndSanitize(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;
    .locals 13

    .line 408
    const-string v0, "schema"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return-object v2

    .line 409
    :cond_0
    const-string v0, "component"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 410
    const-string v0, "code"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v10}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->managerCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 411
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    if-ne p2, v0, :cond_1

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->hookCodes:Ljava/util/Set;

    invoke-interface {p2, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return-object v2

    .line 412
    :cond_1
    const-string p2, "timeUtcMs"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p2, v2

    :goto_0
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 413
    const-string p2, "session"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x40

    invoke-static {p2, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const-string p2, "seq"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string p2, "level"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeLevel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 415
    const-string p2, "fields"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_3

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_3
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeFields(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v12

    .line 412
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    move-object v3, p0

    invoke-direct/range {v3 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-object p0

    :cond_4
    return-object v2
.end method

.method private static final read$lambda$7(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "line"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->parseAndSanitize(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-eqz p1, :cond_1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final safeCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 485
    move-object p0, p1

    check-cast p0, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[A-Z0-9_]{2,48}"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "UNKNOWN_EVENT"

    :cond_1
    return-object p1
.end method

.method private final safeComponent(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 483
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->components:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "manager"

    :cond_1
    return-object p1
.end method

.method private final safeFields(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 11

    .line 418
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 419
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->allowedFieldNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 420
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 421
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 422
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 423
    :cond_1
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 431
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-direct {v3, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->fieldLimit(Ljava/lang/String;)I

    move-result v3

    .line 432
    check-cast v2, Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 536
    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v3, Ljava/lang/Appendable;

    .line 537
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    if-ge v6, v4, :cond_4

    .line 538
    invoke-interface {v2, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 432
    invoke-static {v7}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v8

    if-nez v8, :cond_2

    const-string v8, " _-./()\uff1a:@,+|;=!"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static {v8, v7, v5, v9, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 539
    :cond_2
    invoke-interface {v3, v7}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 541
    :cond_4
    check-cast v3, Ljava/lang/StringBuilder;

    .line 536
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 432
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method private final safeLevel(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 482
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->levels:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "INFO"

    :cond_1
    return-object p1
.end method


# virtual methods
.method public final declared-synchronized acceptHookBatch(Landroid/content/Context;Ljava/lang/String;)J
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "payload"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 128
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Lorg/json/JSONArray;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-wide/16 v6, 0x0

    if-nez v0, :cond_1

    monitor-exit p0

    return-wide v6

    .line 129
    :cond_1
    :try_start_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v8, 0x40

    if-gt v4, v8, :cond_e

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-string v4, "getBytes(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v3, v3

    const/high16 v4, 0x10000

    if-le v3, v4, :cond_2

    goto/16 :goto_8

    .line 132
    :cond_2
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v3

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda1;-><init>()V

    .line 133
    invoke-static {v3, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    invoke-static {v3}, Lkotlin/sequences/SequencesKt;->toHashSet(Lkotlin/sequences/Sequence;)Ljava/util/HashSet;

    move-result-object v3

    .line 134
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v8, 0x0

    move-wide v9, v6

    move-wide v11, v9

    :goto_1
    if-ge v8, v4, :cond_d

    .line 135
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_5

    :cond_3
    :goto_2
    move-object/from16 v28, v0

    :cond_4
    move/from16 p2, v4

    goto/16 :goto_7

    .line 136
    :cond_5
    const-string v14, "schema"

    const/4 v15, -0x1

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_3

    .line 137
    const-string v14, "session"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v15, v14

    check-cast v15, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "[A-Fa-f0-9-]{16,64}"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    const/4 v14, 0x0

    :goto_3
    if-nez v14, :cond_7

    goto :goto_2

    .line 138
    :cond_7
    const-string v5, "seq"

    const-wide/16 v6, -0x1

    invoke-virtual {v13, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    const-wide/16 v16, 0x0

    cmp-long v6, v6, v16

    if-ltz v6, :cond_8

    goto :goto_4

    :cond_8
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 139
    const-string v7, "code"

    invoke-virtual {v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 140
    sget-object v15, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->hookCodes:Ljava/util/Set;

    invoke-interface {v15, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 141
    const-string v15, "component"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v28, v0

    .line 142
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->components:Ljava/util/Set;

    invoke-interface {v0, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 143
    invoke-static {v11, v12, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 p2, v4

    const-string v4, ":"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 145
    const-string v0, "level"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    const-string v4, "timeUtcMs"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    const-wide/16 v16, 0x0

    cmp-long v18, v18, v16

    if-lez v18, :cond_9

    goto :goto_5

    :cond_9
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    goto :goto_6

    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    :goto_6
    move-wide/from16 v19, v18

    .line 147
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeLevel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v15}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 148
    const-string v0, "fields"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_b

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :cond_b
    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeFields(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v27

    .line 146
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    move-object/from16 v18, v0

    move-object/from16 v21, v14

    move-wide/from16 v22, v5

    move-object/from16 v26, v7

    invoke-direct/range {v18 .. v27}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 149
    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-direct {v1, v2, v4, v0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->append(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V

    .line 150
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 151
    invoke-static {v9, v10, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_c
    :goto_7
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, p2

    move-object/from16 v0, v28

    const-wide/16 v6, 0x0

    goto/16 :goto_1

    .line 153
    :cond_d
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-wide v2

    .line 129
    :cond_e
    :goto_8
    monitor-exit p0

    const-wide/16 v0, 0x0

    return-wide v0

    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public final declared-synchronized appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    monitor-enter p0

    :try_start_0
    const-string v6, "context"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "level"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "component"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "code"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "fields"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-direct {v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 121
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v10, "manager"

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    .line 122
    invoke-direct {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeLevel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v4, v14}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->managerCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->safeFields(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v16

    move-object v7, v3

    .line 121
    invoke-direct/range {v7 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;-><init>(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 123
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-direct {v1, v0, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->append(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized appendAutoplay(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stage"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ackId"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 449
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 450
    move-object v1, p4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "reason"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 451
    :cond_0
    move-object p4, p3

    check-cast p4, Ljava/lang/CharSequence;

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-lez p4, :cond_1

    const-string p4, "stage"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 452
    :cond_1
    move-object p3, p5

    check-cast p3, Ljava/lang/CharSequence;

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-lez p3, :cond_2

    const-string p3, "ack_id"

    const/16 p4, 0x60

    invoke-static {p5, p4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    if-eqz p6, :cond_3

    .line 453
    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const-string p4, "wire"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_3
    if-eqz p7, :cond_4

    .line 454
    invoke-virtual {p7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const-string p4, "submitted"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    if-eqz p8, :cond_5

    .line 455
    invoke-virtual {p8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const-string p4, "accepted"

    invoke-virtual {v0, p4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_5
    if-lez p9, :cond_6

    .line 456
    const-string p3, "suppressed"

    invoke-virtual {v0, p3, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 458
    :cond_6
    const-string p5, "INFO"

    const-string p6, "assistant.autoplay"

    move-object p3, p0

    move-object p4, p1

    move-object p7, p2

    move-object p8, v0

    invoke-virtual/range {p3 .. p8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 459
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final canShare(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 352
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "setType(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 354
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object p0, p1

    :cond_0
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final cleanExpiredExports(Landroid/content/Context;)V
    .locals 7

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xa4cb800

    sub-long/2addr v0, v2

    .line 276
    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v2, "diagnostics/share"

    invoke-direct {p0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 531
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 532
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 277
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    cmp-long v5, v5, v0

    if-gez v5, :cond_0

    .line 532
    invoke-interface {p1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 533
    :cond_1
    check-cast p1, Ljava/util/List;

    .line 276
    check-cast p1, Ljava/lang/Iterable;

    .line 534
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 278
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final declared-synchronized clear(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->migrateLegacy(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 190
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    if-nez p2, :cond_1

    :cond_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 191
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    .line 193
    invoke-direct {p0, p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v2

    .line 194
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const-string p1, "\u90e8\u5206\u65e5\u5fd7\u672a\u80fd\u6e05\u7406\uff0c\u8bf7\u91cd\u8bd5"

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 197
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final estimateBytes(Ljava/util/List;Ljava/util/List;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;)J"
        }
    .end annotation

    const-string p0, "hook"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "assistant"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->estimateBytes$size(Ljava/util/List;)J

    move-result-wide p0

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->estimateBytes$size(Ljava/util/List;)J

    move-result-wide v0

    add-long/2addr p0, v0

    const-wide/16 v0, 0x400

    add-long/2addr p0, v0

    return-wide p0
.end method

.method public final exportFileName$MajsoulHookProbe_arm64Release(J)Ljava/lang/String;
    .locals 2

    .line 258
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyyMMdd-HHmmss"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 259
    const-string v0, "UTC"

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 260
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "majmax-diagnostics-"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".zip"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getZIP_HEADER$MajsoulHookProbe_arm64Release()[B
    .locals 0

    .line 42
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->ZIP_HEADER:[B

    return-object p0
.end method

.method public final declared-synchronized latest(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;
    .locals 6

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "kind"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->migrateLegacy(Landroid/content/Context;)V

    .line 172
    new-instance v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const/4 v1, 0x4

    :goto_0
    if-lez v1, :cond_2

    .line 174
    invoke-direct {p0, p1, p2, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    move-object v2, v4

    :goto_1
    if-eqz v2, :cond_1

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V

    const/4 v5, 0x1

    invoke-static {v2, v4, v3, v5, v4}, Lkotlin/io/FilesKt;->forEachLine$default(Ljava/io/File;Ljava/nio/charset/Charset;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 182
    :cond_2
    iget-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final packageZip(Landroid/content/Context;Ljava/lang/Long;)Ljava/io/File;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "\n"

    const-string v3, "context"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 201
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {v0, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 525
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 526
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-eqz p2, :cond_1

    .line 201
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v8

    sub-long v8, v3, v8

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-gtz v8, :cond_0

    .line 526
    :cond_1
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 527
    :cond_2
    check-cast v6, Ljava/util/List;

    .line 202
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-virtual {v0, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 528
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 529
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-eqz p2, :cond_4

    .line 202
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v9

    sub-long v9, v3, v9

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    cmp-long v9, v9, v11

    if-gtz v9, :cond_3

    .line 529
    :cond_4
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 530
    :cond_5
    check-cast v7, Ljava/util/List;

    .line 203
    new-instance v5, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "diagnostics/share"

    invoke-direct {v5, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 206
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-virtual {v8, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->cleanExpiredExports(Landroid/content/Context;)V

    .line 209
    new-instance v8, Ljava/io/File;

    invoke-virtual {v0, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->exportFileName$MajsoulHookProbe_arm64Release(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 210
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 211
    const-string v0, "applicationId"

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    const-string v0, "appVersion"

    const-string v9, "0.9.8"

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 213
    const-string v0, "versionCode"

    const/16 v9, 0x4f

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 214
    const-string v0, "androidApi"

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 215
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_6
    const-string v9, "gamePackage"

    invoke-virtual {v5, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 216
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 217
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/GameClients;->packages()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/ArrayIteratorKt;->iterator([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v11, "unknown"

    const-string v12, "not_installed"

    const/4 v13, 0x0

    if-eqz v0, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    .line 218
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 219
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v14, v13}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    move-object v11, v0

    .line 218
    :goto_3
    invoke-static {v11}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 220
    :goto_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_5

    :cond_8
    move-object v12, v0

    .line 218
    :goto_5
    invoke-virtual {v9, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 222
    :cond_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 216
    const-string v0, "gameVersions"

    invoke-virtual {v5, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 223
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 224
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 225
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    invoke-virtual {v9, v0, v13}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 226
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_a

    goto :goto_6

    :cond_a
    move-object v11, v0

    .line 223
    :goto_6
    invoke-static {v11}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_7

    .line 224
    :cond_b
    const-string v0, "Required value was null."

    new-instance v9, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    .line 223
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 227
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    goto :goto_8

    :cond_c
    move-object v12, v0

    .line 223
    :goto_8
    const-string v0, "gameVersion"

    invoke-virtual {v5, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 228
    const-string v0, "exportedAtUtcMs"

    invoke-virtual {v5, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-nez p2, :cond_d

    .line 229
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_9

    :cond_d
    move-object/from16 v0, p2

    :goto_9
    const-string v3, "rangeMs"

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    const-string v0, "hookEntries"

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 231
    const-string v0, "assistantEntries"

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 232
    move-object v0, v6

    check-cast v0, Ljava/util/Collection;

    move-object v3, v7

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_e

    move-object v9, v10

    goto :goto_b

    :cond_e
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    check-cast v9, Ljava/lang/Comparable;

    :cond_f
    :goto_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    check-cast v11, Ljava/lang/Comparable;

    invoke-interface {v9, v11}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v12

    if-lez v12, :cond_f

    move-object v9, v11

    goto :goto_a

    :cond_10
    :goto_b
    check-cast v9, Ljava/lang/Long;

    if-nez v9, :cond_11

    sget-object v9, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_11
    const-string v4, "oldestUtcMs"

    invoke-virtual {v5, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 233
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_12

    move-object v3, v10

    goto :goto_d

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    :cond_13
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    check-cast v4, Ljava/lang/Comparable;

    invoke-interface {v3, v4}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v9

    if-gez v9, :cond_13

    move-object v3, v4

    goto :goto_c

    :cond_14
    :goto_d
    check-cast v3, Ljava/lang/Long;

    if-nez v3, :cond_15

    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_15
    const-string v0, "newestUtcMs"

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Hook:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_16

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    invoke-direct {v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    :cond_16
    const/4 v13, 0x1

    :cond_17
    const-string v0, "rotated"

    invoke-virtual {v5, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 236
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/OutputStream;

    instance-of v3, v1, Ljava/io/BufferedOutputStream;

    if-eqz v3, :cond_18

    check-cast v1, Ljava/io/BufferedOutputStream;

    goto :goto_e

    :cond_18
    new-instance v3, Ljava/io/BufferedOutputStream;

    const/16 v9, 0x2000

    invoke-direct {v3, v1, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object v1, v3

    :goto_e
    check-cast v1, Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;

    :try_start_2
    move-object v0, v1

    check-cast v0, Ljava/util/zip/ZipOutputStream;

    .line 240
    const-string v3, "manifest.json"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    const-string v3, "hook.jsonl"

    move-object v11, v6

    check-cast v11, Ljava/lang/Iterable;

    move-object v12, v2

    check-cast v12, Ljava/lang/CharSequence;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v5, ""

    if-nez v4, :cond_19

    move-object v4, v2

    goto :goto_f

    :cond_19
    move-object v4, v5

    :goto_f
    :try_start_3
    move-object v14, v4

    check-cast v14, Ljava/lang/CharSequence;

    new-instance v17, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda3;

    invoke-direct/range {v17 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda3;-><init>()V

    const/16 v18, 0x1a

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    const-string v3, "assistant.jsonl"

    move-object v11, v7

    check-cast v11, Ljava/lang/Iterable;

    move-object v12, v2

    check-cast v12, Ljava/lang/CharSequence;

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1a

    move-object v5, v2

    :cond_1a
    move-object v14, v5

    check-cast v14, Ljava/lang/CharSequence;

    new-instance v17, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda4;

    invoke-direct/range {v17 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda4;-><init>()V

    const/16 v18, 0x1a

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const-string v3, "README.txt"

    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v4

    .line 244
    const-string v5, "\u96c0\u9b42 Max Hook \u8bca\u65ad\u5305\u3002\u4ec5\u5305\u542b\u5e94\u7528\u4ea7\u751f\u7684\u7ed3\u6784\u5316\u4e8b\u4ef6\uff0c\u4e0d\u5305\u542b\u539f\u59cb\u7f51\u7edc\u5e27\u3001\u724c\u5c40\u6570\u636e\u3001\u8d26\u53f7\u4fe1\u606f\u6216\u6a21\u578b\u6587\u4ef6\u3002"

    .line 245
    const-string v6, "Majsoul Max Hook diagnostic package. Contains only structured events produced by the app; no raw network frames, game data, account information or model files."

    .line 246
    const-string v7, "\u96c0\u9b42 Max Hook \u306e\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u3067\u3059\u3002\u30a2\u30d7\u30ea\u304c\u751f\u6210\u3057\u305f\u69cb\u9020\u5316\u30a4\u30d9\u30f3\u30c8\u306e\u307f\u3092\u542b\u307f\u3001\u751f\u306e\u30cd\u30c3\u30c8\u30ef\u30fc\u30af\u30d5\u30ec\u30fc\u30e0\u3001\u5bfe\u5c40\u30c7\u30fc\u30bf\u3001\u30a2\u30ab\u30a6\u30f3\u30c8\u60c5\u5831\u3001\u30e2\u30c7\u30eb\u30d5\u30a1\u30a4\u30eb\u306f\u542b\u307f\u307e\u305b\u3093\u3002"

    .line 243
    invoke-static {v4, v5, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->packageZip$lambda$26$entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 236
    invoke-static {v1, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 249
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x800000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1b

    return-object v8

    .line 250
    :cond_1b
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 251
    const-string v1, "\u6545\u969c\u5305\u8d85\u8fc7 8 MiB\uff0c\u8bf7\u7f29\u77ed\u5bfc\u51fa\u65f6\u95f4\u8303\u56f4"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2
    move-exception v0

    move-object v2, v0

    .line 236
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception v0

    move-object v3, v0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public final declared-synchronized read(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "kind"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->migrateLegacy(Landroid/content/Context;)V

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x4

    :goto_0
    if-lez v1, :cond_2

    .line 161
    invoke-direct {p0, p1, p2, v1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->logFile(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    move-object v2, v4

    :goto_1
    if-eqz v2, :cond_1

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;-><init>(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V

    const/4 v5, 0x1

    invoke-static {v2, v4, v3, v5, v4}, Lkotlin/io/FilesKt;->forEachLine$default(Ljava/io/File;Ljava/nio/charset/Charset;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 165
    :cond_2
    check-cast v0, Ljava/lang/Iterable;

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$read$$inlined$compareBy$1;

    invoke-direct {p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$read$$inlined$compareBy$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    new-instance p2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$read$$inlined$thenBy$1;

    invoke-direct {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$read$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast p2, Ljava/util/Comparator;

    invoke-static {v0, p2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final saveToDownloads(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Landroid/net/Uri;
    .locals 7

    const-string v0, "is_pending"

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "zip"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "displayName"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 363
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 364
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 365
    const-string p1, "external_primary"

    invoke-static {p1}, Landroid/provider/MediaStore$Downloads;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v2, "getContentUri(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 367
    const-string v3, "_display_name"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    const-string p3, "mime_type"

    const-string v3, "application/zip"

    invoke-virtual {v2, p3, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 369
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v2, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 370
    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 366
    invoke-virtual {p0, p1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-nez p1, :cond_0

    :goto_0
    move-object p1, v1

    goto/16 :goto_2

    :cond_0
    const/4 p3, 0x0

    .line 371
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 372
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2

    if-eqz v2, :cond_1

    check-cast v2, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    move-object v3, v2

    check-cast v3, Ljava/io/OutputStream;

    new-instance v4, Ljava/io/FileInputStream;

    .line 373
    invoke-direct {v4, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    move-object p2, v4

    check-cast p2, Ljava/io/FileInputStream;

    check-cast p2, Ljava/io/InputStream;

    const/4 v5, 0x2

    invoke-static {p2, v3, p3, v5, v1}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J

    move-result-wide v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 372
    :try_start_5
    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 374
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 371
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_1

    :catchall_0
    move-exception p2

    .line 373
    :try_start_6
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_7
    invoke-static {v4, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p2

    .line 372
    :try_start_8
    throw p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v3

    :try_start_9
    invoke-static {v2, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 374
    const-string v2, "openOutputStream returned null"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception p2

    .line 371
    :try_start_a
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 376
    :goto_1
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-eqz p2, :cond_2

    .line 377
    :try_start_b
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0, p1, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_0

    :catchall_5
    move-exception p0

    :try_start_c
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 380
    :cond_2
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    .line 381
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 382
    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 380
    invoke-virtual {p0, p1, p2, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 363
    :goto_2
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_3

    :catchall_6
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 384
    :goto_3
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_4

    :cond_3
    move-object v1, p0

    :goto_4
    check-cast v1, Landroid/net/Uri;

    return-object v1
.end method

.method public final shareIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 302
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".diagnostics"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 304
    const-class v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsFileProvider;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 307
    invoke-static {p1, v0, p2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    const-string v1, "getUriForFile(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 308
    invoke-virtual {p2}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 309
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->verifyReadableArchive$MajsoulHookProbe_arm64Release(Landroid/content/Context;Landroid/net/Uri;)V

    .line 310
    new-instance p0, Landroid/content/Intent;

    const-string p1, "android.intent.action.SEND"

    invoke-direct {p0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 311
    const-string p1, "application/zip"

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 312
    const-string p1, "android.intent.extra.STREAM"

    move-object v0, p2

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 313
    const-string p1, "diagnostics"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1, p2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 p1, 0x1

    .line 314
    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object p0

    .line 308
    :cond_0
    invoke-virtual {p2}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u6545\u969c\u5305 URI \u6307\u5411\u4e86\u9519\u8bef\u7684\u7ec4\u4ef6\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    if-eqz v1, :cond_2

    .line 305
    iget-object p0, v1, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    if-nez p0, :cond_3

    :cond_2
    const-string p0, "missing"

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u6545\u969c\u5305\u5206\u4eab\u7ec4\u4ef6\u672a\u5c31\u7eea\uff08"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09\uff0c\u8bf7\u91cd\u88c5\u6a21\u5757"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 304
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final verifyReadableArchive$MajsoulHookProbe_arm64Release(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 327
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 328
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p1, p0

    check-cast p1, Ljava/io/InputStream;

    const/4 p2, 0x4

    .line 329
    new-array v1, p2, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_0

    rsub-int/lit8 v3, v2, 0x4

    .line 332
    invoke-virtual {p1, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v3, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    .line 328
    :cond_0
    :try_start_2
    invoke-static {p0, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_1
    move-object v1, v0

    .line 327
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 339
    :goto_2
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_3

    :cond_2
    move-object v0, p0

    :goto_3
    check-cast v0, [B

    if-eqz v0, :cond_3

    .line 340
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->ZIP_HEADER:[B

    invoke-static {v0, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u6545\u969c\u5305\u65e0\u6cd5\u901a\u8fc7\u5206\u4eab\u7ec4\u4ef6\u8bfb\u53d6\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\u6216\u4f7f\u7528\u201c\u4fdd\u5b58\u5230\u4e0b\u8f7d\u201d"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
