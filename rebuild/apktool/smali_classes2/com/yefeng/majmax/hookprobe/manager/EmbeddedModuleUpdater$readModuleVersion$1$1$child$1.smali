.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1;
.super Lpxb/android/axml/NodeVisitor;
.source "EmbeddedModuleUpdater.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J6\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1",
        "Lpxb/android/axml/NodeVisitor;",
        "attr",
        "",
        "ns",
        "",
        "name",
        "resourceId",
        "",
        "type",
        "value",
        "",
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

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1;->$version:Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 140
    invoke-direct {p0}, Lpxb/android/axml/NodeVisitor;-><init>()V

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0

    .line 142
    const-string p1, "versionName"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const p1, 0x101021c

    if-ne p3, p1, :cond_2

    :cond_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater$readModuleVersion$1$1$child$1;->$version:Lkotlin/jvm/internal/Ref$ObjectRef;

    instance-of p1, p5, Ljava/lang/String;

    if-eqz p1, :cond_1

    check-cast p5, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p5, 0x0

    :goto_0
    iput-object p5, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    :cond_2
    return-void
.end method
