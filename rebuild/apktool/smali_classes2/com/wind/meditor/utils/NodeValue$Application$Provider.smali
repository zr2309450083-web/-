.class public final Lcom/wind/meditor/utils/NodeValue$Application$Provider;
.super Lcom/wind/meditor/utils/NodeValue$Application$Component;
.source "NodeValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/utils/NodeValue$Application;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Provider"
.end annotation


# static fields
.field public static final AUTHORITIES:Ljava/lang/String; = "authorities"

.field public static final READ_PERMISSION:Ljava/lang/String; = "readPermission"

.field public static final TAG_NAME:Ljava/lang/String; = "provider"

.field public static final WRITE_PERMISSION:Ljava/lang/String; = "writePermission"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/wind/meditor/utils/NodeValue$Application$Component;-><init>()V

    return-void
.end method
