.class public Lpxb/android/axml/AxmlVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "AxmlVisitor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lpxb/android/axml/NodeVisitor;-><init>()V

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    return-void
.end method


# virtual methods
.method public ns(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 42
    iget-object v0, p0, Lpxb/android/axml/AxmlVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lpxb/android/axml/AxmlVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    instance-of v0, v0, Lpxb/android/axml/AxmlVisitor;

    if-eqz v0, :cond_0

    .line 43
    iget-object p0, p0, Lpxb/android/axml/AxmlVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    check-cast p0, Lpxb/android/axml/AxmlVisitor;

    invoke-virtual {p0, p1, p2, p3}, Lpxb/android/axml/AxmlVisitor;->ns(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
