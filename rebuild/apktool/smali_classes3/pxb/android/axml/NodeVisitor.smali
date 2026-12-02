.class public abstract Lpxb/android/axml/NodeVisitor;
.super Ljava/lang/Object;
.source "NodeVisitor.java"


# static fields
.field public static final TYPE_FIRST_INT:I = 0x10

.field public static final TYPE_INT_BOOLEAN:I = 0x12

.field public static final TYPE_INT_HEX:I = 0x11

.field public static final TYPE_REFERENCE:I = 0x1

.field public static final TYPE_STRING:I = 0x3


# instance fields
.field protected nv:Lpxb/android/axml/NodeVisitor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 6

    .line 48
    iget-object v0, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz v0, :cond_0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 49
    invoke-virtual/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 0

    .line 61
    iget-object p0, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz p0, :cond_0

    .line 62
    invoke-virtual {p0, p1, p2}, Lpxb/android/axml/NodeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public end()V
    .locals 0

    .line 71
    iget-object p0, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz p0, :cond_0

    .line 72
    invoke-virtual {p0}, Lpxb/android/axml/NodeVisitor;->end()V

    :cond_0
    return-void
.end method

.method public line(I)V
    .locals 0

    .line 82
    iget-object p0, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz p0, :cond_0

    .line 83
    invoke-virtual {p0, p1}, Lpxb/android/axml/NodeVisitor;->line(I)V

    :cond_0
    return-void
.end method

.method public text(ILjava/lang/String;)V
    .locals 0

    .line 93
    iget-object p0, p0, Lpxb/android/axml/NodeVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0, p1, p2}, Lpxb/android/axml/NodeVisitor;->text(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
