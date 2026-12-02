.class public final Lcom/wind/meditor/utils/NodeValue$Application;
.super Ljava/lang/Object;
.source "NodeValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/utils/NodeValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Application"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/wind/meditor/utils/NodeValue$Application$Activity;,
        Lcom/wind/meditor/utils/NodeValue$Application$Service;,
        Lcom/wind/meditor/utils/NodeValue$Application$Receiver;,
        Lcom/wind/meditor/utils/NodeValue$Application$Provider;,
        Lcom/wind/meditor/utils/NodeValue$Application$Component;
    }
.end annotation


# static fields
.field public static final ALLOWBACKUP:Ljava/lang/String; = "allowBackup"

.field public static final COMPONENT_TAGS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEBUGGABLE:Ljava/lang/String; = "debuggable"

.field public static final DESCRIPTION:Ljava/lang/String; = "description"

.field public static final ENABLED:Ljava/lang/String; = "enabled"

.field public static final EXTRACTNATIVELIBS:Ljava/lang/String; = "extractNativeLibs"

.field public static final FULLBACKUPONLY:Ljava/lang/String; = "fullBackupOnly"

.field public static final HARDWAREACCELERATED:Ljava/lang/String; = "hardwareAccelerated"

.field public static final ICON:Ljava/lang/String; = "icon"

.field public static final LABEL:Ljava/lang/String; = "label"

.field public static final LARGEHEAP:Ljava/lang/String; = "largeHeap"

.field public static final NAME:Ljava/lang/String; = "name"

.field public static final PERSISTENT:Ljava/lang/String; = "persistent"

.field public static final PROCESS:Ljava/lang/String; = "process"

.field public static final TAG_NAME:Ljava/lang/String; = "application"

.field public static final THEME:Ljava/lang/String; = "theme"

.field public static final VALUE:Ljava/lang/String; = "value"

.field public static final VMSAFEMODE:Ljava/lang/String; = "vmSafeMode"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    .line 104
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "activity"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "service"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "receiver"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "provider"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/wind/meditor/utils/NodeValue$Application;->COMPONENT_TAGS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
