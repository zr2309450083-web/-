.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lai/onnxruntime/OrtSession$RunOptions;


# direct methods
.method public synthetic constructor <init>(Lai/onnxruntime/OrtSession$RunOptions;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda2;->f$0:Lai/onnxruntime/OrtSession$RunOptions;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$$ExternalSyntheticLambda2;->f$0:Lai/onnxruntime/OrtSession$RunOptions;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;->$r8$lambda$3HRFhW1bNlI9hX3XqhYhbtatAa4(Lai/onnxruntime/OrtSession$RunOptions;)V

    return-void
.end method
