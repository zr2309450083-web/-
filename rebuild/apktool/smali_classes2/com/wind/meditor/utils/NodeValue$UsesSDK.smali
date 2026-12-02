.class public final Lcom/wind/meditor/utils/NodeValue$UsesSDK;
.super Ljava/lang/Object;
.source "NodeValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/utils/NodeValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UsesSDK"
.end annotation


# static fields
.field public static final MAX_SDK_VERSION:Ljava/lang/String; = "maxSdkVersion"

.field public static final MIN_SDK_VERSION:Ljava/lang/String; = "minSdkVersion"

.field public static final TAG_NAME:Ljava/lang/String; = "uses-sdk"

.field public static final TARGET_SDK_VERSION:Ljava/lang/String; = "targetSdkVersion"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
