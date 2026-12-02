.class public abstract Lorg/lsposed/patch/util/Logger;
.super Ljava/lang/Object;
.source "Logger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lsposed/patch/util/Logger$Stage;
    }
.end annotation


# instance fields
.field public verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lorg/lsposed/patch/util/Logger;->verbose:Z

    return-void
.end method


# virtual methods
.method public abstract d(Ljava/lang/String;)V
.end method

.method public abstract e(Ljava/lang/String;)V
.end method

.method public abstract i(Ljava/lang/String;)V
.end method

.method public stage(Lorg/lsposed/patch/util/Logger$Stage;II)V
    .locals 0

    return-void
.end method
