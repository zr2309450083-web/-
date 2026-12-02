.class public Lcom/wind/meditor/visitor/ActivityTagVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "ActivityTagVisitor.java"


# instance fields
.field private activityWritten:Z

.field private currentActivityName:Ljava/lang/String;

.field private nameResolved:Z

.field private replaceExistingActivity:Z

.field private replacementActivities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;"
        }
    .end annotation
.end field

.field private replacementApplied:Z

.field private targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;


# direct methods
.method public constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$Activity;)V
    .locals 1

    .line 24
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->activityWritten:Z

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->currentActivityName:Ljava/lang/String;

    .line 18
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementApplied:Z

    .line 20
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->nameResolved:Z

    .line 25
    iput-object p2, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    .line 26
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replaceExistingActivity:Z

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->activityWritten:Z

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->currentActivityName:Ljava/lang/String;

    .line 18
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementApplied:Z

    .line 20
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->nameResolved:Z

    .line 32
    iput-object p2, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementActivities:Ljava/util/Map;

    const/4 p1, 0x1

    .line 33
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replaceExistingActivity:Z

    return-void
.end method

.method private addMissingAttributes()V
    .locals 7

    .line 123
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 130
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 128
    const-string v2, "http://schemas.android.com/apk/res/android"

    const-string v3, "exported"

    const v4, 0x1010010

    const/16 v5, 0x12

    move-object v1, p0

    invoke-super/range {v1 .. v6}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private getNewAttributeValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 103
    :cond_0
    const-string v0, "exported"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 104
    iget-object p0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method private handleReplacementAttribute(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 8

    .line 46
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->nameResolved:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "name"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 47
    move-object v0, p5

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->currentActivityName:Ljava/lang/String;

    .line 48
    iget-object v2, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementActivities:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/wind/meditor/property/ModificationProperty$Activity;

    if-eqz v0, :cond_0

    .line 50
    iput-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    .line 51
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementActivities:Ljava/util/Map;

    iget-object v2, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->currentActivityName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    iput-boolean v1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->nameResolved:Z

    .line 56
    :cond_0
    invoke-direct {p0, p2}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->shouldReplaceAttribute(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 57
    invoke-direct {p0, p2}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->getNewAttributeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    .line 59
    invoke-super/range {v2 .. v7}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    .line 60
    iput-boolean v1, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementApplied:Z

    return-void

    .line 65
    :cond_1
    invoke-super/range {p0 .. p5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method private isTargetActivity()Z
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->currentActivityName:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    if-eqz p0, :cond_0

    .line 116
    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private setActivityAttributes()V
    .locals 7

    .line 138
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    .line 144
    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getName()Ljava/lang/String;

    move-result-object v6

    .line 142
    const-string v2, "http://schemas.android.com/apk/res/android"

    const-string v3, "name"

    const v4, 0x1010003

    const/4 v5, 0x3

    move-object v1, p0

    invoke-super/range {v1 .. v6}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    .line 146
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 149
    iget-object v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 147
    const-string v2, "http://schemas.android.com/apk/res/android"

    const-string v3, "exported"

    const v4, 0x1010010

    const/16 v5, 0x12

    move-object v1, p0

    invoke-super/range {v1 .. v6}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :cond_1
    const/4 v0, 0x1

    .line 151
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->activityWritten:Z

    :cond_2
    :goto_0
    return-void
.end method

.method private shouldReplaceAttribute(Ljava/lang/String;)Z
    .locals 2

    .line 84
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->isTargetActivity()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 88
    :cond_0
    const-string v0, "exported"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 89
    iget-object p0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->targetActivity:Lcom/wind/meditor/property/ModificationProperty$Activity;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getExported()Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replaceExistingActivity:Z

    if-eqz v0, :cond_0

    .line 39
    invoke-direct/range {p0 .. p5}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->handleReplacementAttribute(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    goto :goto_0

    .line 41
    :cond_0
    invoke-super/range {p0 .. p5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public end()V
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replaceExistingActivity:Z

    if-eqz v0, :cond_0

    .line 71
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->replacementApplied:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->isTargetActivity()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->addMissingAttributes()V

    goto :goto_0

    .line 74
    :cond_0
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ActivityTagVisitor;->activityWritten:Z

    if-nez v0, :cond_1

    .line 75
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->setActivityAttributes()V

    .line 77
    :cond_1
    :goto_0
    invoke-super {p0}, Lpxb/android/axml/NodeVisitor;->end()V

    return-void
.end method
