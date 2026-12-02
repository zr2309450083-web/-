.class public final synthetic Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;->f$1:Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;->f$1:Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->lambda$install$0(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
