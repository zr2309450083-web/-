.class public final Lcom/wind/meditor/utils/NodeValue$Permission;
.super Ljava/lang/Object;
.source "NodeValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/utils/NodeValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Permission"
.end annotation


# static fields
.field public static final NAME:Ljava/lang/String; = "name"

.field public static final PROTECTION_LEVEL:Ljava/lang/String; = "protectionLevel"

.field public static final TAG_NAME:Ljava/lang/String; = "permission"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
