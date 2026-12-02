.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->$r8$lambda$G48O8XTlEX-SwEV52RNc0i-1Urs(Lorg/json/JSONObject;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
