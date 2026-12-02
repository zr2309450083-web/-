.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt$$ExternalSyntheticLambda2;->f$0:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt$$ExternalSyntheticLambda2;->f$0:Z

    check-cast p1, Landroid/content/res/Resources;

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->$r8$lambda$agx9vlgyxrVH_vkGUSU9O21Z32g(ZLandroid/content/res/Resources;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
