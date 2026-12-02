.class public final Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;
.super Ljava/lang/Object;
.source "InGameLocalizer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "State"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0008J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0003R\u0012\u0010\u0006\u001a\u00020\u00038\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u00020\u00088\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;",
        "",
        "initial",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "<init>",
        "(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V",
        "language",
        "tag",
        "",
        "apply",
        "",
        "raw",
        "force",
        "",
        "next",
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
.field public static final $stable:I = 0x8


# instance fields
.field public language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 1

    const-string v0, "initial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 77
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->tag:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 70
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/String;)Z
    .locals 2

    .line 81
    sget-object v0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-virtual {v0, p1, v1}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->languageOf(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 82
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->tag:Ljava/lang/String;

    .line 83
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    if-ne v0, p1, :cond_2

    const/4 p0, 0x0

    return p0

    .line 84
    :cond_2
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const/4 p0, 0x1

    return p0
.end method

.method public final force(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 1

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 94
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->tag:Ljava/lang/String;

    return-void
.end method
