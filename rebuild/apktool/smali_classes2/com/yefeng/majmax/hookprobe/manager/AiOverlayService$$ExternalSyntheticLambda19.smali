.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$1:J

    iput-wide p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$2:J

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$1:J

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$2:J

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda19;->f$3:Lorg/json/JSONObject;

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->$r8$lambda$GEvD9c9SfjOak8ltBl1Dwa8F7pw(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JJLorg/json/JSONObject;)V

    return-void
.end method
