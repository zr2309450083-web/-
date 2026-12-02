.class public Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "ApplicationComponentTagVisitor.java"


# instance fields
.field private final authorityMapper:Lcom/wind/meditor/property/AttributeMapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final permissionMapper:Lcom/wind/meditor/property/PermissionMapper;


# direct methods
.method public static synthetic $r8$lambda$03LZh9qKn5PCW2MKQ308eOKAkdc(Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->lambda$mapAuthorities$0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/PermissionMapper;Lcom/wind/meditor/property/AttributeMapper;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Lcom/wind/meditor/property/PermissionMapper;",
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 21
    iput-object p2, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    .line 22
    iput-object p3, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    return-void
.end method

.method private isPermissionTag(Ljava/lang/String;)Z
    .locals 0

    .line 44
    const-string p0, "permission"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "readPermission"

    .line 45
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "writePermission"

    .line 46
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private synthetic lambda$mapAuthorities$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/wind/meditor/property/AttributeMapper;->map(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private mapAuthorities(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 39
    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    invoke-interface {p0, p1}, Lcom/wind/meditor/property/AttributeMapper;->map(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    .line 40
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor$$ExternalSyntheticLambda0;-><init>(Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string p1, "; "

    invoke-static {p1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 6

    .line 27
    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 28
    invoke-direct {p0, p2}, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->isPermissionTag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    if-eqz v0, :cond_0

    .line 29
    sget-object v1, Lcom/wind/meditor/utils/PermissionType;->COMPONENT_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    check-cast p5, Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Lcom/wind/meditor/property/PermissionMapper;->map(Lcom/wind/meditor/utils/PermissionType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 31
    :cond_0
    const-string v0, "authorities"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    if-eqz v0, :cond_1

    .line 32
    check-cast p5, Ljava/lang/String;

    invoke-direct {p0, p5}, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;->mapAuthorities(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p5

    :cond_1
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 35
    invoke-super/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method
