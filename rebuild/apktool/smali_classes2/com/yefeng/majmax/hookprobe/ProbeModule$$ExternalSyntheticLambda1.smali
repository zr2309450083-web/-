.class public final synthetic Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/ProbeModule;

.field public final synthetic f$1:Ljava/lang/Class;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/ProbeModule;Ljava/lang/Class;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;->f$0:Lcom/yefeng/majmax/hookprobe/ProbeModule;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;->f$0:Lcom/yefeng/majmax/hookprobe/ProbeModule;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Class;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->$r8$lambda$yx-oi9aNIoAhZS4Ra0H7KIT7Jx8(Lcom/yefeng/majmax/hookprobe/ProbeModule;Ljava/lang/Class;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
