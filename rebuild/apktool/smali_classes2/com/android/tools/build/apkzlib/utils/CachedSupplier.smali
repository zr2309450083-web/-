.class public Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
.super Ljava/lang/Object;
.source "CachedSupplier.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private cached:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final supplier:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "TT;>;"
        }
    .end annotation
.end field

.field private valid:Z


# direct methods
.method public constructor <init>(Lcom/google/common/base/Supplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/base/Supplier<",
            "TT;>;)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z

    .line 62
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->supplier:Lcom/google/common/base/Supplier;

    return-void
.end method


# virtual methods
.method public declared-synchronized get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    monitor-enter p0

    .line 71
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->supplier:Lcom/google/common/base/Supplier;

    invoke-interface {v0}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->cached:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->cached:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isValid()Z
    .locals 1

    monitor-enter p0

    .line 107
    :try_start_0
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized precomputed(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    monitor-enter p0

    .line 97
    :try_start_0
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->cached:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 98
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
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

.method public declared-synchronized reset()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 83
    :try_start_0
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->cached:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->valid:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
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
