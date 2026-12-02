.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;
.super Ljava/lang/Object;
.source "EmbeddedModuleUpdater.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmbeddedModuleUpdater.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmbeddedModuleUpdater.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 5 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 6 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,164:1\n1#2:165\n11165#3:166\n11500#3,3:167\n37#4,2:170\n1317#5,2:172\n1863#6,2:174\n1755#6,3:176\n*S KotlinDebug\n*F\n+ 1 EmbeddedModuleUpdater.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater\n*L\n69#1:166\n69#1:167,3\n69#1:170,2\n75#1:172,2\n106#1:174,2\n161#1:176,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J<\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00130\u0011J&\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0005J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0018J\u0008\u0010\u0019\u001a\u00020\u001aH\u0002J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0005H\u0002R\u0014\u0010\u0004\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;",
        "",
        "<init>",
        "()V",
        "ownModule",
        "",
        "getOwnModule",
        "()Ljava/lang/String;",
        "MAX_ORIGINAL",
        "",
        "update",
        "Ljava/io/File;",
        "source",
        "module",
        "workspace",
        "expectedPackage",
        "progress",
        "Lkotlin/Function1;",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
        "",
        "verify",
        "output",
        "readModuleVersion",
        "input",
        "Ljava/io/InputStream;",
        "signingKey",
        "Ljava/security/KeyStore$PrivateKeyEntry;",
        "signatureEntry",
        "",
        "name",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

.field private static final MAX_ORIGINAL:J = 0xffffffffL


# direct methods
.method public static synthetic $r8$lambda$5REHpoOKXVZoe-4M4V5K_zHbCMU(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->verify$lambda$19$lambda$18$lambda$15(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$94A-wweF-VgmZRojuHEreOID8KE(Ljava/util/zip/ZipEntry;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->verify$lambda$19$lambda$18$lambda$14(Ljava/util/zip/ZipEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9zjUgYtSU3ghm_Tp3ZorUr2DW8Y(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->update$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LiOo4V7ITQoCS8IoSJZ59dVHmY0(Ljava/util/zip/ZipEntry;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->verify$lambda$19$lambda$18$lambda$16(Ljava/util/zip/ZipEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$o6qhuh5_DgA8T5ddbC7LIPMDYvg(Lcom/android/tools/build/apkzlib/zip/ZFile;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->update$lambda$12$lambda$11$lambda$5(Lcom/android/tools/build/apkzlib/zip/ZFile;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yZ9Bt0fPYVxXhAkaM89TzSWPTk4(Ljava/util/zip/ZipEntry;)Z
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->update$lambda$12$lambda$11$lambda$10$lambda$6(Ljava/util/zip/ZipEntry;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getOwnModule()Ljava/lang/String;
    .locals 0

    .line 28
    const-string p0, "assets/lspatch/modules/com.yefeng.majmax.hookprobe.apk"

    return-object p0
.end method

.method private final signatureEntry(Ljava/lang/String;)Z
    .locals 6

    .line 159
    const-string p0, "META-INF/"

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, p0, v0, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    return v0

    .line 160
    :cond_0
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "ROOT"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "toUpperCase(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    move-object p1, p0

    check-cast p1, Ljava/lang/CharSequence;

    const/16 v3, 0x2f

    invoke-static {p1, v3, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "MANIFEST.MF"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v3, 0x1

    if-nez p1, :cond_3

    const/4 p1, 0x4

    new-array p1, p1, [Ljava/lang/String;

    const-string v4, ".SF"

    aput-object v4, p1, v0

    const-string v4, ".RSA"

    aput-object v4, p1, v3

    const-string v4, ".DSA"

    aput-object v4, p1, v1

    const/4 v4, 0x3

    const-string v5, ".EC"

    aput-object v5, p1, v4

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 176
    instance-of v4, p1, Ljava/util/Collection;

    if-eqz v4, :cond_1

    move-object v4, p1

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 177
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 161
    invoke-static {p0, v4, v0, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_3
    move v0, v3

    :cond_4
    :goto_0
    return v0
.end method

.method private final signingKey()Ljava/security/KeyStore$PrivateKeyEntry;
    .locals 6

    .line 152
    const-string p0, "toCharArray(...)"

    const-string v0, "123456"

    const-string v1, "PKCS12"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 153
    const-class v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const-string v4, "assets/lspatch-signing.p12"

    invoke-virtual {v2, v4}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    if-eqz v2, :cond_1

    check-cast v2, Ljava/io/Closeable;

    .line 154
    :try_start_0
    move-object v4, v2

    check-cast v4, Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    invoke-static {v5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 155
    new-instance v2, Ljava/security/KeyStore$PasswordProtection;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/security/KeyStore$PasswordProtection;-><init>([C)V

    check-cast v2, Ljava/security/KeyStore$ProtectionParameter;

    const-string p0, "key0"

    invoke-virtual {v1, p0, v2}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type java.security.KeyStore.PrivateKeyEntry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/security/KeyStore$PrivateKeyEntry;

    return-object p0

    :catchall_0
    move-exception p0

    .line 154
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 153
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic update$default(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/io/File;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 32
    new-instance p5, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda2;

    invoke-direct {p5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda2;-><init>()V

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 31
    invoke-virtual/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->update(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static final update$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final update$lambda$12$lambda$11$lambda$10$lambda$6(Ljava/util/zip/ZipEntry;)Z
    .locals 3

    .line 74
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "assets/lspatch/origin.apk"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-direct {v1}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->getOwnModule()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "getName(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->signatureEntry(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static final update$lambda$12$lambda$11$lambda$5(Lcom/android/tools/build/apkzlib/zip/ZFile;)Ljava/lang/String;
    .locals 0

    .line 71
    const-string p0, "assets/lspatch/origin.apk"

    return-object p0
.end method

.method private static final verify$lambda$19$lambda$18$lambda$14(Ljava/util/zip/ZipEntry;)Ljava/lang/String;
    .locals 0

    .line 103
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final verify$lambda$19$lambda$18$lambda$15(Ljava/lang/String;)Z
    .locals 1

    .line 103
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->signatureEntry(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static final verify$lambda$19$lambda$18$lambda$16(Ljava/util/zip/ZipEntry;)Ljava/lang/String;
    .locals 0

    .line 104
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final readModuleVersion(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6

    const-string p0, "input"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    new-instance p0, Ljava/util/zip/ZipInputStream;

    invoke-direct {p0, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast p0, Ljava/io/Closeable;

    :try_start_0
    move-object p1, p0

    check-cast p1, Ljava/util/zip/ZipInputStream;

    .line 126
    :cond_0
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {p0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v1

    .line 127
    :cond_1
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AndroidManifest.xml"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    .line 129
    new-array v2, v2, [B

    .line 131
    :goto_0
    invoke-virtual {p1, v2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_3

    .line 133
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v4, v3

    const/high16 v5, 0x100000

    if-le v4, v5, :cond_2

    invoke-static {p0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v1

    :cond_2
    const/4 v4, 0x0

    .line 134
    :try_start_2
    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 136
    :cond_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 137
    new-instance v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 138
    new-instance v2, Lpxb/android/axml/AxmlReader;

    invoke-direct {v2, p1}, Lpxb/android/axml/AxmlReader;-><init>([B)V

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;

    invoke-direct {p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    check-cast p1, Lpxb/android/axml/AxmlVisitor;

    invoke-virtual {v2, p1}, Lpxb/android/axml/AxmlReader;->accept(Lpxb/android/axml/AxmlVisitor;)V

    .line 146
    iget-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {p0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final update(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, "assets/lspatch/origin.apk"

    const-string v6, "source"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "module"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "workspace"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "expectedPackage"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "progress"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->signingKey()Ljava/security/KeyStore$PrivateKeyEntry;

    move-result-object v6

    .line 34
    new-instance v7, Lcom/android/apksig/ApkVerifier$Builder;

    invoke-direct {v7, v0}, Lcom/android/apksig/ApkVerifier$Builder;-><init>(Ljava/io/File;)V

    const/16 v8, 0x1d

    invoke-virtual {v7, v8}, Lcom/android/apksig/ApkVerifier$Builder;->setMinCheckedPlatformVersion(I)Lcom/android/apksig/ApkVerifier$Builder;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/apksig/ApkVerifier$Builder;->build()Lcom/android/apksig/ApkVerifier;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/apksig/ApkVerifier;->verify()Lcom/android/apksig/ApkVerifier$Result;

    move-result-object v7

    .line 35
    invoke-virtual {v7}, Lcom/android/apksig/ApkVerifier$Result;->isVerified()Z

    move-result v8

    const/4 v10, 0x0

    if-eqz v8, :cond_e

    invoke-virtual {v7}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v11, 0x1

    if-ne v8, v11, :cond_e

    .line 36
    invoke-virtual {v7}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object v7

    const-string v8, "getSignerCertificates(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->single(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/security/cert/X509Certificate;

    invoke-virtual {v7}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v7

    invoke-virtual {v6}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificate()Ljava/security/cert/Certificate;

    move-result-object v8

    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v8

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 39
    new-instance v7, Ljava/io/File;

    const-string v8, "update-origin.apk"

    invoke-direct {v7, v2, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    new-instance v8, Ljava/io/File;

    const-string v12, "updated-module.apk"

    invoke-direct {v8, v2, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Closeable;

    :try_start_0
    move-object v12, v2

    check-cast v12, Ljava/util/zip/ZipFile;

    .line 42
    const-string v13, "assets/lspatch/config.json"

    invoke-virtual {v12, v13}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1a

    const-string v14, "not_embedded"

    if-eqz v13, :cond_d

    .line 43
    :try_start_1
    sget-object v15, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-direct {v15}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->getOwnModule()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v15

    if-eqz v15, :cond_c

    .line 44
    invoke-virtual {v12, v13}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v13

    const-string v15, "getInputStream(...)"

    invoke-static {v13, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v15, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v11, Ljava/io/InputStreamReader;

    invoke-direct {v11, v13, v15}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v11, Ljava/io/Reader;

    instance-of v13, v11, Ljava/io/BufferedReader;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1a

    if-eqz v13, :cond_0

    :try_start_2
    check-cast v11, Ljava/io/BufferedReader;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v7, v2

    goto/16 :goto_e

    :cond_0
    :try_start_3
    new-instance v13, Ljava/io/BufferedReader;

    const/16 v15, 0x2000

    invoke-direct {v13, v11, v15}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v11, v13

    :goto_0
    check-cast v11, Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1a

    :try_start_4
    move-object v13, v11

    check-cast v13, Ljava/io/BufferedReader;

    new-instance v15, Lorg/json/JSONObject;

    check-cast v13, Ljava/io/Reader;

    invoke-static {v13}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v15, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_17

    :try_start_5
    invoke-static {v11, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 45
    const-string v11, "useManager"

    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_b

    .line 46
    invoke-virtual {v12, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1a

    const-string v13, "original"

    if-eqz v11, :cond_a

    .line 47
    :try_start_6
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    const-wide/16 v16, 0x1

    cmp-long v16, v16, v14

    if-gtz v16, :cond_9

    const-wide v16, 0x100000000L

    cmp-long v14, v14, v16

    if-gez v14, :cond_9

    .line 48
    sget-object v14, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EXTRACTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-interface {v4, v14}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    invoke-virtual {v12, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v14

    check-cast v14, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1a

    :try_start_7
    move-object v15, v14

    check-cast v15, Ljava/io/InputStream;

    new-instance v9, Ljava/io/FileOutputStream;

    .line 50
    invoke-direct {v9, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v9, Ljava/io/Closeable;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_15

    :try_start_8
    move-object v10, v9

    check-cast v10, Ljava/io/FileOutputStream;

    const/high16 v0, 0x100000

    .line 51
    new-array v0, v0, [B

    const-wide/16 v18, 0x0

    .line 54
    :goto_1
    invoke-virtual {v15, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_12

    move-object/from16 p3, v15

    const/4 v15, 0x0

    if-ltz v3, :cond_2

    move-object/from16 v20, v2

    int-to-long v1, v3

    add-long v18, v18, v1

    .line 57
    :try_start_9
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v1

    cmp-long v1, v18, v1

    if-gtz v1, :cond_1

    .line 58
    invoke-virtual {v10, v0, v15, v3}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v1, p2

    move-object/from16 v15, p3

    move-object/from16 v2, v20

    goto :goto_1

    .line 57
    :cond_1
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v13, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object/from16 v7, v20

    goto/16 :goto_b

    :cond_2
    move-object/from16 v20, v2

    .line 60
    :try_start_a
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    cmp-long v0, v18, v0

    if-nez v0, :cond_8

    .line 61
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_11

    const/4 v0, 0x0

    .line 50
    :try_start_b
    invoke-static {v9, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 62
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_f

    .line 49
    :try_start_c
    invoke-static {v14, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 63
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    const/4 v1, 0x2

    .line 64
    new-array v1, v1, [Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    const-string v2, ".so"

    const/16 v3, 0x1000

    invoke-static {v2, v3}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v2

    aput-object v2, v1, v15

    .line 65
    invoke-static {v5, v3}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 63
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->setAlignmentRule(Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    move-result-object v0

    .line 67
    invoke-static {v8, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadWrite(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_e

    :try_start_d
    move-object v0, v1

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 68
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->builder()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v2

    const/16 v3, 0x1c

    invoke-virtual {v2, v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setMinSdkVersion(I)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setV2SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v2

    .line 69
    invoke-virtual {v6}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificateChain()[Ljava/security/cert/Certificate;

    move-result-object v5

    const-string v9, "getCertificateChain(...)"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, [Ljava/lang/Object;

    .line 166
    new-instance v9, Ljava/util/ArrayList;

    array-length v10, v5

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .line 167
    array-length v10, v5
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    move v11, v15

    :goto_2
    if-ge v11, v10, :cond_3

    :try_start_e
    aget-object v13, v5, v11

    .line 168
    check-cast v13, Ljava/security/cert/Certificate;

    .line 69
    const-string v14, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/security/cert/X509Certificate;

    .line 168
    invoke-interface {v9, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object/from16 v7, v20

    goto/16 :goto_9

    .line 169
    :cond_3
    :try_start_f
    check-cast v9, Ljava/util/List;

    .line 166
    check-cast v9, Ljava/util/Collection;

    .line 171
    new-array v5, v15, [Ljava/security/cert/X509Certificate;

    invoke-interface {v9, v5}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    .line 69
    check-cast v5, [Ljava/security/cert/X509Certificate;

    array-length v9, v5

    invoke-static {v5, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/security/cert/X509Certificate;

    invoke-virtual {v2, v5}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setCertificates([Ljava/security/cert/X509Certificate;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v2

    .line 70
    invoke-virtual {v6}, Ljava/security/KeyStore$PrivateKeyEntry;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setKey(Ljava/security/PrivateKey;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->build()Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    move-result-object v2

    .line 68
    new-instance v5, Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-direct {v5, v2}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)V

    .line 70
    invoke-virtual {v5, v0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 71
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v2, v7, v15}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addNestedZip(Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;Ljava/io/File;Z)Lcom/android/tools/build/apkzlib/zip/NestedZip;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_c

    :try_start_10
    move-object v5, v2

    check-cast v5, Lcom/android/tools/build/apkzlib/zip/NestedZip;

    .line 72
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->UPDATING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-interface {v4, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v6

    const-string v7, "entries(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object v6

    invoke-static {v6}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v6

    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda1;

    invoke-direct {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v6, v7}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .line 172
    invoke-interface {v6}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    if-eqz v7, :cond_7

    :try_start_11
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 76
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object v9

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v9

    goto :goto_4

    :cond_4
    const/4 v9, 0x0

    :goto_4
    if-eqz v9, :cond_5

    .line 77
    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getCrc32()J

    move-result-wide v10

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v13

    cmp-long v10, v10, v13

    if-nez v10, :cond_5

    invoke-virtual {v9}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getUncompressedSize()J

    move-result-wide v9

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v13

    cmp-long v9, v9, v13

    if-nez v9, :cond_5

    .line 78
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v9, v7}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->addFileLink(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_3

    .line 80
    :cond_5
    invoke-virtual {v12, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v9

    check-cast v9, Ljava/io/Closeable;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    :try_start_12
    move-object v10, v9

    check-cast v10, Ljava/io/InputStream;

    .line 81
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v7

    if-eqz v7, :cond_6

    move v7, v3

    goto :goto_5

    :cond_6
    move v7, v15

    :goto_5
    invoke-virtual {v0, v11, v10, v7}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 82
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    const/4 v7, 0x0

    .line 80
    :try_start_13
    invoke-static {v9, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v3, v0

    :try_start_14
    throw v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_4

    :catchall_4
    move-exception v0

    move-object v4, v0

    :try_start_15
    invoke-static {v9, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    :catchall_5
    move-exception v0

    move-object v3, v0

    move-object/from16 v7, v20

    goto :goto_7

    .line 173
    :cond_7
    :try_start_16
    new-instance v3, Ljava/io/FileInputStream;

    move-object/from16 v5, p2

    .line 85
    invoke-direct {v3, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :try_start_17
    move-object v6, v3

    check-cast v6, Ljava/io/FileInputStream;

    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-direct {v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->getOwnModule()Ljava/lang/String;

    move-result-object v7

    check-cast v6, Ljava/io/InputStream;

    invoke-virtual {v0, v7, v6}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V

    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    const/4 v6, 0x0

    :try_start_18
    invoke-static {v3, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 86
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->realign()Z

    .line 87
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->WRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_9

    .line 71
    :try_start_19
    invoke-static {v2, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 89
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    .line 67
    :try_start_1a
    invoke-static {v1, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 90
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_e

    move-object/from16 v7, v20

    .line 41
    invoke-static {v7, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 91
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->VERIFYING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    .line 92
    invoke-virtual {v0, v1, v8, v5, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->verify(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    return-object v8

    :catchall_6
    move-exception v0

    move-object/from16 v7, v20

    move-object v4, v0

    .line 85
    :try_start_1b
    throw v4
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    :catchall_7
    move-exception v0

    move-object v5, v0

    :try_start_1c
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_6

    :catchall_9
    move-exception v0

    move-object/from16 v7, v20

    :goto_6
    move-object v3, v0

    .line 71
    :goto_7
    :try_start_1d
    throw v3
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_a

    :catchall_a
    move-exception v0

    move-object v4, v0

    :try_start_1e
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_8

    :catchall_c
    move-exception v0

    move-object/from16 v7, v20

    :goto_8
    move-object v2, v0

    .line 67
    :goto_9
    :try_start_1f
    throw v2
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_d

    :catchall_d
    move-exception v0

    move-object v3, v0

    :try_start_20
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_19

    :catchall_e
    move-exception v0

    move-object/from16 v7, v20

    goto/16 :goto_d

    :catchall_f
    move-exception v0

    move-object/from16 v7, v20

    goto :goto_c

    :cond_8
    move-object/from16 v7, v20

    .line 60
    :try_start_21
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v13, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_10

    :catchall_10
    move-exception v0

    goto :goto_a

    :catchall_11
    move-exception v0

    move-object/from16 v7, v20

    goto :goto_a

    :catchall_12
    move-exception v0

    move-object v7, v2

    :goto_a
    move-object v1, v0

    .line 50
    :goto_b
    :try_start_22
    throw v1
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_13

    :catchall_13
    move-exception v0

    move-object v2, v0

    :try_start_23
    invoke-static {v9, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_14

    :catchall_14
    move-exception v0

    goto :goto_c

    :catchall_15
    move-exception v0

    move-object v7, v2

    :goto_c
    move-object v1, v0

    .line 49
    :try_start_24
    throw v1
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_16

    :catchall_16
    move-exception v0

    move-object v2, v0

    :try_start_25
    invoke-static {v14, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_9
    move-object v7, v2

    .line 47
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v13, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    :cond_a
    move-object v7, v2

    .line 46
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v13, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    :cond_b
    move-object v7, v2

    .line 45
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v14, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_19

    :catchall_17
    move-exception v0

    move-object v7, v2

    move-object v1, v0

    .line 44
    :try_start_26
    throw v1
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_18

    :catchall_18
    move-exception v0

    move-object v2, v0

    :try_start_27
    invoke-static {v11, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_c
    move-object v7, v2

    .line 43
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v14, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    :cond_d
    move-object v7, v2

    .line 42
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v14, v2, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_19

    :catchall_19
    move-exception v0

    goto :goto_d

    :catchall_1a
    move-exception v0

    move-object v7, v2

    :goto_d
    move-object v1, v0

    .line 41
    :goto_e
    :try_start_28
    throw v1
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_1b

    :catchall_1b
    move-exception v0

    move-object v2, v0

    invoke-static {v7, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 37
    :cond_e
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    const-string v1, "update_signature"

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
.end method

.method public final verify(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .locals 10

    const-string v0, "entries(...)"

    const-string v1, "source"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "output"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "module"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "expectedPackage"

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object p1, v1

    check-cast p1, Ljava/util/zip/ZipFile;

    .line 98
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v3, v2

    check-cast v3, Ljava/util/zip/ZipFile;

    .line 99
    const-string v4, "AndroidManifest.xml"

    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v5, 0x2

    const-string v6, "verification"

    const/4 v7, 0x0

    if-eqz v4, :cond_6

    .line 100
    :try_start_2
    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    check-cast v4, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    move-object v8, v4

    check-cast v8, Ljava/io/InputStream;

    invoke-static {v8}, Lorg/lsposed/patch/util/ManifestParser;->parseManifestFile(Ljava/io/InputStream;)Lorg/lsposed/patch/util/ManifestParser$Pair;

    move-result-object v8

    iget-object v8, v8, Lorg/lsposed/patch/util/ManifestParser$Pair;->packageName:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v4, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v8, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_5

    .line 103
    invoke-virtual {p1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p4}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object p4

    invoke-static {p4}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object p4

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda3;

    invoke-direct {v4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p4, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p4

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda4;

    invoke-direct {v4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p4, v4}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p4

    invoke-static {p4}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object p4

    .line 104
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 105
    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 106
    check-cast p4, Ljava/lang/Iterable;

    .line 174
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 107
    invoke-virtual {v3, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4

    .line 108
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;

    invoke-direct {v8}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->getOwnModule()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-string v9, "getInputStream(...)"

    if-eqz v8, :cond_0

    :try_start_5
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v8, Ljava/io/InputStream;

    invoke-virtual {v0, v8}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 109
    :cond_0
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 110
    :goto_1
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;

    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->sha256(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 111
    :cond_1
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p0, v6, v7, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0

    .line 114
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 98
    :try_start_6
    invoke-static {v2, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 115
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 97
    invoke-static {v1, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 116
    new-instance p1, Lcom/android/apksig/ApkVerifier$Builder;

    invoke-direct {p1, p2}, Lcom/android/apksig/ApkVerifier$Builder;-><init>(Ljava/io/File;)V

    const/16 p2, 0x1d

    invoke-virtual {p1, p2}, Lcom/android/apksig/ApkVerifier$Builder;->setMinCheckedPlatformVersion(I)Lcom/android/apksig/ApkVerifier$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/apksig/ApkVerifier$Builder;->build()Lcom/android/apksig/ApkVerifier;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/apksig/ApkVerifier;->verify()Lcom/android/apksig/ApkVerifier$Result;

    move-result-object p1

    .line 117
    invoke-virtual {p1}, Lcom/android/apksig/ApkVerifier$Result;->isVerified()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_3

    .line 118
    invoke-virtual {p1}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object p1

    const-string p2, "getSignerCertificates(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->single(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object p1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->signingKey()Ljava/security/KeyStore$PrivateKeyEntry;

    move-result-object p0

    invoke-virtual {p0}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificate()Ljava/security/cert/Certificate;

    move-result-object p0

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_3

    return-void

    .line 119
    :cond_3
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p0, v6, v7, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0

    .line 105
    :cond_4
    :try_start_7
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p0, v6, v7, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0

    .line 101
    :cond_5
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p0, v6, v7, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_0
    move-exception p0

    .line 100
    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_9
    invoke-static {v4, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    .line 99
    :cond_6
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;

    invoke-direct {p0, v6, v7, v5, v7}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p0

    .line 98
    :try_start_a
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception p1

    :try_start_b
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception p0

    .line 97
    :try_start_c
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception p1

    invoke-static {v1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method
