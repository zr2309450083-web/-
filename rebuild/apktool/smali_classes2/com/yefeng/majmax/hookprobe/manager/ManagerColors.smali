.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;
.super Ljava/lang/Object;
.source "ManagerTheme.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;",
        "",
        "<init>",
        "()V",
        "light",
        "Landroidx/compose/material3/ColorScheme;",
        "getLight",
        "()Landroidx/compose/material3/ColorScheme;",
        "dark",
        "getDark",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;

.field private static final dark:Landroidx/compose/material3/ColorScheme;

.field private static final light:Landroidx/compose/material3/ColorScheme;


# direct methods
.method static constructor <clinit>()V
    .locals 158

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;

    const v0, -0xf494b6

    .line 67
    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v1

    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    const v76, -0x22101b

    .line 68
    invoke-static/range {v76 .. v76}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v5

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v7

    .line 69
    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v11

    sget-object v9, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v13

    .line 70
    invoke-static/range {v76 .. v76}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v15

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v17

    const v9, -0x6d9aeb

    .line 71
    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v19

    sget-object v9, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v21

    const v77, -0x41337

    .line 72
    invoke-static/range {v77 .. v77}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v23

    const v9, -0x7fa7f6

    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v25

    const v9, -0xb0e18

    .line 73
    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v27

    const v78, -0xe2d4d9

    invoke-static/range {v78 .. v78}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v29

    const/4 v10, -0x1

    .line 74
    invoke-static {v10}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v31

    invoke-static/range {v78 .. v78}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v33

    const v79, -0x161a29

    .line 75
    invoke-static/range {v79 .. v79}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v35

    const v37, -0xb19fa8

    invoke-static/range {v37 .. v37}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v37

    .line 76
    invoke-static/range {v79 .. v79}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v71

    invoke-static {v10}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v59

    .line 77
    invoke-static {v10}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v69

    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v67

    .line 78
    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v61

    invoke-static/range {v79 .. v79}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v63

    .line 79
    invoke-static/range {v79 .. v79}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v65

    const v9, -0x474655

    .line 80
    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v53

    const v9, -0x1b1f2c

    invoke-static {v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v55

    const v80, -0xe8dde2

    .line 81
    invoke-static/range {v80 .. v80}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v41

    const v81, -0x1c151a

    invoke-static/range {v81 .. v81}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v43

    const v82, -0x802c58

    .line 82
    invoke-static/range {v82 .. v82}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v9

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v39

    const v45, -0x51d6dc

    .line 83
    invoke-static/range {v45 .. v45}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v45

    sget-object v47, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual/range {v47 .. v47}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v47

    const v49, -0x41f23

    .line 84
    invoke-static/range {v49 .. v49}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v49

    const v51, -0x7fdee3

    invoke-static/range {v51 .. v51}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v51

    const/16 v74, 0x0

    const/16 v75, 0x0

    const-wide/16 v57, 0x0

    const/high16 v73, 0x10000000

    .line 66
    invoke-static/range {v1 .. v75}, Landroidx/compose/material3/ColorSchemeKt;->lightColorScheme-C-Xl9yA$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;->light:Landroidx/compose/material3/ColorScheme;

    .line 87
    invoke-static/range {v82 .. v82}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v83

    const v1, -0xffc7de

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v85

    const v2, -0xf4adc8

    .line 88
    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v87

    invoke-static/range {v76 .. v76}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v89

    .line 89
    invoke-static/range {v82 .. v82}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v93

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v95

    .line 90
    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v97

    invoke-static/range {v76 .. v76}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v99

    const v1, -0x174087

    .line 91
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v101

    const v1, -0xa5bef0

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v103

    .line 92
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v105

    invoke-static/range {v77 .. v77}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v107

    const v1, -0xefe5e9

    .line 93
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v109

    invoke-static/range {v81 .. v81}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v111

    .line 94
    invoke-static/range {v80 .. v80}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v113

    invoke-static/range {v81 .. v81}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v115

    const v2, -0xdaced4

    .line 95
    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v117

    const v3, -0x463640

    invoke-static {v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v119

    .line 96
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v153

    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v141

    .line 97
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v151

    invoke-static/range {v80 .. v80}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v149

    .line 98
    invoke-static/range {v80 .. v80}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v143

    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v145

    .line 99
    invoke-static {v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v147

    const v1, -0xa3949c

    .line 100
    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v135

    const v1, -0xccbec5

    invoke-static {v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v137

    .line 101
    invoke-static/range {v79 .. v79}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v123

    invoke-static/range {v78 .. v78}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v125

    .line 102
    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v91

    invoke-static/range {v82 .. v82}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v121

    const v0, -0xd474b

    .line 103
    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v127

    const v0, -0x73e2e8

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v129

    .line 104
    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v131

    const/16 v0, -0x252a

    invoke-static {v0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v133

    const/16 v156, 0x0

    const/16 v157, 0x0

    const-wide/16 v139, 0x0

    const/high16 v155, 0x10000000

    .line 86
    invoke-static/range {v83 .. v157}, Landroidx/compose/material3/ColorSchemeKt;->darkColorScheme-C-Xl9yA$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;->dark:Landroidx/compose/material3/ColorScheme;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDark()Landroidx/compose/material3/ColorScheme;
    .locals 0

    .line 86
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;->dark:Landroidx/compose/material3/ColorScheme;

    return-object p0
.end method

.method public final getLight()Landroidx/compose/material3/ColorScheme;
    .locals 0

    .line 66
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerColors;->light:Landroidx/compose/material3/ColorScheme;

    return-object p0
.end method
