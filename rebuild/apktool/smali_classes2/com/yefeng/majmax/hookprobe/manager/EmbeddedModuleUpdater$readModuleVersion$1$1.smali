.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;
.super Lpxb/android/axml/AxmlVisitor;
.source "EmbeddedModuleUpdater.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;->readModuleVersion(Ljava/io/InputStream;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001e\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1",
        "Lpxb/android/axml/AxmlVisitor;",
        "child",
        "Lpxb/android/axml/NodeVisitor;",
        "ns",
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


# instance fields
.field final synthetic $version:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;->$version:Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 138
    invoke-direct {p0}, Lpxb/android/axml/AxmlVisitor;-><init>()V

    return-void
.end method


# virtual methods
.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 0

    .line 140
    const-string p1, "manifest"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;->$version:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;)V

    check-cast p1, Lpxb/android/axml/NodeVisitor;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
