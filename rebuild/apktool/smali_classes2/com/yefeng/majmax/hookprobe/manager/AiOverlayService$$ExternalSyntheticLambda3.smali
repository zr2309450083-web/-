.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lorg/json/JSONArray;

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$1:J

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$2:Lorg/json/JSONArray;

    iput p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$3:I

    iput p6, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$0:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$1:J

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$2:Lorg/json/JSONArray;

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$3:I

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$$ExternalSyntheticLambda3;->f$4:I

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->$r8$lambda$vzFekIOBnOhW_9YaEVSpWbl4Zz4(Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;JLorg/json/JSONArray;II)V

    return-void
.end method
