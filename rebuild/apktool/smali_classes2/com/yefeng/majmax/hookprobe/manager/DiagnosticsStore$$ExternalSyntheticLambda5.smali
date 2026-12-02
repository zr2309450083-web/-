.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;->f$1:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;->f$0:Ljava/util/List;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore$$ExternalSyntheticLambda5;->f$1:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->$r8$lambda$ma9I0w66QDjcIKV4bIz5vh8lOKA(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
