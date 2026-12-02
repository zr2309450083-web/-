.class public final synthetic Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->$r8$lambda$i4nfVPGsCSTgrSMH27AMUFSleLw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
