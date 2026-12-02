.class public Lpxb/android/axml/Axml$Ns;
.super Ljava/lang/Object;
.source "Axml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lpxb/android/axml/Axml;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ns"
.end annotation


# instance fields
.field public ln:I

.field public prefix:Ljava/lang/String;

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lpxb/android/axml/AxmlVisitor;)V
    .locals 2

    .line 109
    iget-object v0, p0, Lpxb/android/axml/Axml$Ns;->prefix:Ljava/lang/String;

    iget-object v1, p0, Lpxb/android/axml/Axml$Ns;->uri:Ljava/lang/String;

    iget p0, p0, Lpxb/android/axml/Axml$Ns;->ln:I

    invoke-virtual {p1, v0, v1, p0}, Lpxb/android/axml/AxmlVisitor;->ns(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
