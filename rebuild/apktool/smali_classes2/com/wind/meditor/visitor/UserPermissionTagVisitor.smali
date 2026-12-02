.class Lcom/wind/meditor/visitor/UserPermissionTagVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "UserPermissionTagVisitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;
    }
.end annotation


# instance fields
.field private permissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

.field private permissionMapper:Lcom/wind/meditor/property/PermissionMapper;


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;Ljava/lang/String;Lcom/wind/meditor/property/PermissionMapper;)V
    .locals 6

    .line 17
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 18
    iput-object p2, p0, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;->permissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    .line 19
    iput-object p4, p0, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    .line 21
    invoke-static {p3}, Lcom/wind/meditor/utils/Utils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 22
    new-instance p1, Lcom/wind/meditor/property/AttributeItem;

    const-string p2, "name"

    invoke-direct {p1, p2, p3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 23
    invoke-virtual {p1}, Lcom/wind/meditor/property/AttributeItem;->getNamespace()Ljava/lang/String;

    move-result-object v1

    .line 24
    invoke-virtual {p1}, Lcom/wind/meditor/property/AttributeItem;->getName()Ljava/lang/String;

    move-result-object v2

    .line 25
    invoke-virtual {p1}, Lcom/wind/meditor/property/AttributeItem;->getResourceId()I

    move-result v3

    .line 26
    invoke-virtual {p1}, Lcom/wind/meditor/property/AttributeItem;->getType()I

    move-result v4

    .line 27
    invoke-virtual {p1}, Lcom/wind/meditor/property/AttributeItem;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v0, p0

    .line 23
    invoke-super/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 8

    .line 33
    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;->permissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    if-eqz v0, :cond_1

    .line 34
    const-string v0, "name"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    if-eqz v0, :cond_0

    .line 35
    sget-object v1, Lcom/wind/meditor/utils/PermissionType;->USES_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    check-cast p5, Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Lcom/wind/meditor/property/PermissionMapper;->map(Lcom/wind/meditor/utils/PermissionType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;->permissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    move-object v1, p5

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;->onPermissionGetted(Ljava/lang/String;)V

    :cond_1
    move-object v7, p5

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    .line 39
    invoke-super/range {v2 .. v7}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method
