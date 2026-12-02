.class public Lcom/wind/meditor/visitor/PermissionTagVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "PermissionTagVisitor.java"


# instance fields
.field private final permissionMapper:Lcom/wind/meditor/property/PermissionMapper;


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/PermissionMapper;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 13
    iput-object p2, p0, Lcom/wind/meditor/visitor/PermissionTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 6

    .line 18
    const-string v0, "name"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/wind/meditor/visitor/PermissionTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    if-eqz v0, :cond_0

    .line 19
    sget-object v1, Lcom/wind/meditor/utils/PermissionType;->DECLARED_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    check-cast p5, Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Lcom/wind/meditor/property/PermissionMapper;->map(Lcom/wind/meditor/utils/PermissionType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 21
    invoke-super/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method
