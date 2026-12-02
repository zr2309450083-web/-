.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt;
.super Ljava/lang/Object;
.source "ManagerLogQuery.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nManagerLogQuery.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ManagerLogQuery.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,147:1\n774#2:148\n865#2,2:149\n*S KotlinDebug\n*F\n+ 1 ManagerLogQuery.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt\n*L\n14#1:148\n14#1:149,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a,\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0000\u001a4\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0000\u001a\u0014\u0010\t\u001a\u00020\u0005*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u0008H\u0000\u00a8\u0006\n"
    }
    d2 = {
        "filterManagerLogs",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
        "records",
        "query",
        "",
        "level",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "summary",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final filterManagerLogs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;"
        }
    .end annotation

    const-string v0, "records"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "level"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt;->filterManagerLogs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final filterManagerLogs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;"
        }
    .end annotation

    const-string v0, "records"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "level"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    const-string v0, "ALL"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 12
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    return-object p0

    .line 14
    :cond_0
    check-cast p0, Ljava/lang/Iterable;

    .line 148
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 149
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    if-nez v0, :cond_2

    .line 15
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getLevel()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    :cond_2
    if-nez v1, :cond_3

    .line 16
    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getComponent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getFields()Lorg/json/JSONObject;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v5, p1, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_3

    .line 17
    invoke-static {v4, p3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt;->summary(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4, p1, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 149
    :cond_3
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 150
    :cond_4
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method public static final summary(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "TIMED_EXIT_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 131
    :cond_0
    const-string p0, "Timed exit failed"

    const-string v0, "\u7d42\u4e86\u30bf\u30a4\u30de\u30fc\u306e\u51e6\u7406\u306b\u5931\u6557"

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1
    const-string v1, "GAME_HOOK_DISCONNECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 63
    :cond_1
    const-string p0, "Game hook disconnected"

    const-string v0, "\u30b2\u30fc\u30e0\u306e Hook \u304c\u5207\u65ad\u3055\u308c\u307e\u3057\u305f"

    const-string v1, "\u6e38\u620f Hook \u5df2\u65ad\u5f00"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2
    const-string v1, "RESULT_NEXT_INVOKED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    .line 119
    :cond_2
    const-string p0, "Result next invoked"

    const-string v0, "\u6b21\u5c40\u30dc\u30bf\u30f3\u3092\u5b9f\u884c\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u89e6\u53d1\u4e0b\u4e00\u5c40\u6309\u94ae"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3
    const-string v1, "REPLAY_RESULT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    .line 77
    :cond_3
    const-string p0, "Replay result"

    const-string v0, "\u5206\u6790\u7d50\u679c\u3092\u5fa9\u5143"

    const-string v1, "\u6062\u590d\u5206\u6790\u7ed3\u679c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4
    const-string v1, "UI_LANGUAGE_REFRESH_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    .line 73
    :cond_4
    const-string p0, "Ui language refresh failed"

    const-string v0, "\u8868\u793a\u8a00\u8a9e\u306e\u66f4\u65b0\u306b\u5931\u6557"

    const-string v1, "\u754c\u9762\u8bed\u8a00\u5237\u65b0\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5
    const-string v1, "EXPORT_INTENT_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    .line 51
    :cond_5
    const-string p0, "Export intent unavailable"

    const-string v0, "\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u3092\u9001\u4fe1\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u65e0\u6cd5\u4ea4\u4ed8\u8bca\u65ad\u5305"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6
    const-string v1, "GAME_RELAUNCH_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    .line 117
    :cond_6
    const-string p0, "Game relaunch failed"

    const-string v0, "\u30b2\u30fc\u30e0\u306e\u518d\u8d77\u52d5\u306b\u5931\u6557"

    const-string v1, "\u6e38\u620f\u91cd\u65b0\u542f\u52a8\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_7
    const-string v1, "CATALOG_UPDATED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_0

    .line 96
    :cond_7
    const-string p0, "Catalog updated"

    const-string v0, "\u30ab\u30bf\u30ed\u30b0\u3092\u66f4\u65b0\u3057\u307e\u3057\u305f"

    const-string v1, "\u89e3\u9501\u6e05\u5355\u5df2\u66f4\u65b0"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_8
    const-string v1, "ATTACH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_0

    .line 37
    :cond_8
    const-string p0, "Attach"

    const-string v0, "\u5bfe\u8c61\u30d7\u30ed\u30bb\u30b9\u306b\u63a5\u7d9a\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u9644\u52a0\u5230\u76ee\u6807\u8fdb\u7a0b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_9
    const-string v1, "HOST_BIND_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    .line 31
    :cond_9
    const-string p0, "Host bind failed"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u3078\u306e\u63a5\u7d9a\u306b\u5931\u6557"

    const-string v1, "\u52a9\u624b\u7ed1\u5b9a\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_a
    const-string v1, "WAITING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    .line 103
    :cond_a
    const-string p0, "Waiting"

    const-string v0, "\u81ea\u52d5\u64cd\u4f5c\u306e\u6761\u4ef6\u5f85\u3061"

    const-string v1, "\u7b49\u5f85\u81ea\u52a8\u64cd\u4f5c\u6761\u4ef6"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_b
    const-string v1, "UNKNOWN_EVENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    .line 144
    :cond_b
    const-string p0, "Unknown event"

    const-string v0, "\u4e0d\u660e\u306a\u30a4\u30d9\u30f3\u30c8"

    const-string v1, "\u672a\u77e5\u4e8b\u4ef6"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_c
    const-string v1, "GAME_RELAUNCHED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    .line 116
    :cond_c
    const-string p0, "Game relaunched"

    const-string v0, "\u30b2\u30fc\u30e0\u3092\u518d\u8d77\u52d5\u3057\u307e\u3057\u305f"

    const-string v1, "\u6e38\u620f\u5df2\u91cd\u65b0\u542f\u52a8"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_d
    const-string v1, "RESYNC_REQUESTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    .line 115
    :cond_d
    const-string p0, "Resync requested"

    const-string v0, "\u518d\u540c\u671f\u3092\u8981\u6c42\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u8bf7\u6c42\u91cd\u65b0\u540c\u6b65"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_e
    const-string v1, "MODEL_IMPORT_FILE_COPIED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    .line 86
    :cond_e
    const-string p0, "Model import file copied"

    const-string v0, "\u30e2\u30c7\u30eb\u30d5\u30a1\u30a4\u30eb\u3092\u30b3\u30d4\u30fc\u3057\u307e\u3057\u305f"

    const-string v1, "\u6a21\u578b\u6587\u4ef6\u5df2\u590d\u5236"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_f
    const-string v1, "EXPORT_STARTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_0

    .line 46
    :cond_f
    const-string p0, "Export started"

    const-string v0, "\u8a3a\u65ad\u30ed\u30b0\u306e\u30d1\u30c3\u30b1\u30fc\u30b8\u4f5c\u6210\u3092\u958b\u59cb"

    const-string v1, "\u5f00\u59cb\u6253\u5305\u8bca\u65ad\u65e5\u5fd7"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_10
    const-string v1, "REPLAY_FLOATING_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    .line 74
    :cond_10
    const-string p0, "Replay floating failed"

    const-string v0, "\u30a6\u30a3\u30f3\u30c9\u30a6\u72b6\u614b\u306e\u5fa9\u5143\u306b\u5931\u6557"

    const-string v1, "\u60ac\u6d6e\u7a97\u72b6\u6001\u6062\u590d\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_11
    const-string v1, "REPLAY_COORDS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_0

    .line 75
    :cond_11
    const-string p0, "Replay coords"

    const-string v0, "\u724c\u306e\u5ea7\u6a19\u3092\u5fa9\u5143"

    const-string v1, "\u6062\u590d\u724c\u9762\u5750\u6807"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_12
    const-string v1, "RUN_MODE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_0

    .line 64
    :cond_12
    const-string p0, "Run mode"

    const-string v0, "\u4eca\u56de\u306e\u8868\u793a\u30e2\u30fc\u30c9"

    const-string v1, "\u672c\u6b21\u8fd0\u884c\u7684\u663e\u793a\u6a21\u5f0f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_13
    const-string v1, "GAME_GEOMETRY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    .line 140
    :cond_13
    const-string p0, "Game geometry"

    const-string v0, "\u30b2\u30fc\u30e0\u753b\u9762\u306e\u914d\u7f6e"

    const-string v1, "\u6e38\u620f\u753b\u9762\u5e03\u5c40"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_14
    const-string v1, "GAME_WAITING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_0

    .line 104
    :cond_14
    const-string p0, "Game waiting"

    const-string v0, "\u30b2\u30fc\u30e0\u306e\u5fdc\u7b54\u5f85\u3061"

    const-string v1, "\u7b49\u5f85\u6e38\u620f\u54cd\u5e94"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_15
    const-string v1, "MODEL_IMPORTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    .line 89
    :cond_15
    const-string p0, "Model imported"

    const-string v0, "\u30e2\u30c7\u30eb\u3092\u53d6\u308a\u8fbc\u307f\u307e\u3057\u305f"

    const-string v1, "\u6a21\u578b\u5df2\u5bfc\u5165"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_16
    const-string v1, "REMATCH_ACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_0

    .line 134
    :cond_16
    const-string p0, "Rematch ack"

    const-string v0, "\u81ea\u52d5\u30de\u30c3\u30c1\u30f3\u30b0\u306e\u64cd\u4f5c\u30d5\u30a3\u30fc\u30c9\u30d0\u30c3\u30af"

    const-string v1, "\u81ea\u52a8\u5339\u914d\u64cd\u4f5c\u53cd\u9988"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_17
    const-string v1, "HOST_BIND_CONNECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_0

    .line 32
    :cond_17
    const-string p0, "Host bind connected"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u306b\u63a5\u7d9a\u3057\u307e\u3057\u305f"

    const-string v1, "\u52a9\u624b\u7ed1\u5b9a\u5df2\u8fde\u63a5"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_18
    const-string v1, "CLAIM_PROBE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto/16 :goto_0

    .line 113
    :cond_18
    const-string p0, "Claim probe"

    const-string v0, "\u9cf4\u304d\u64cd\u4f5c\u306e\u78ba\u8a8d"

    const-string v1, "\u9e23\u724c\u64cd\u4f5c\u68c0\u67e5"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_19
    const-string v1, "HOST_BIND_ACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_0

    .line 33
    :cond_19
    const-string p0, "Host bind ack"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u306e\u63a5\u7d9a\u3092\u78ba\u8a8d"

    const-string v1, "\u52a9\u624b\u7ed1\u5b9a\u5df2\u786e\u8ba4"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1a
    const-string v1, "CONFIGURED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_0

    .line 40
    :cond_1a
    const-string p0, "Configured"

    const-string v0, "\u8a2d\u5b9a\u3092\u9069\u7528\u3057\u307e\u3057\u305f"

    const-string v1, "\u914d\u7f6e\u5df2\u5e94\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1b
    const-string v1, "OVERLAY_RECOVERED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_0

    .line 67
    :cond_1b
    const-string p0, "Overlay recovered"

    const-string v0, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u30a6\u30a3\u30f3\u30c9\u30a6\u304c\u5fa9\u65e7"

    const-string v1, "\u60ac\u6d6e\u7a97\u5df2\u6062\u590d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1c
    const-string v1, "MODEL_BUILTIN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_0

    .line 81
    :cond_1c
    const-string p0, "Model builtin"

    const-string v0, "\u5185\u8535\u30e2\u30c7\u30eb\u3092\u9078\u629e\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u9009\u62e9\u5185\u7f6e\u6a21\u578b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1d
    const-string v1, "MODEL_INFERENCE_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_0

    .line 93
    :cond_1d
    const-string p0, "Model inference failed"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u63a8\u8ad6\u306b\u5931\u6557"

    const-string v1, "\u6a21\u578b\u63a8\u7406\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1e
    const-string v1, "HOST_BIND_ACCEPTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto/16 :goto_0

    .line 30
    :cond_1e
    const-string p0, "Host bind accepted"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u306e\u63a5\u7d9a\u8981\u6c42\u3092\u53d7\u7406"

    const-string v1, "\u52a9\u624b\u7ed1\u5b9a\u8bf7\u6c42\u5df2\u63a5\u53d7"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_1f
    const-string v1, "EXPORT_URI_UNREADABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_0

    .line 52
    :cond_1f
    const-string p0, "Export uri unreadable"

    const-string v0, "\u5171\u6709\u7528\u306e\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u3092\u8aad\u307f\u53d6\u308c\u307e\u305b\u3093"

    const-string v1, "\u8bca\u65ad\u5305\u5206\u4eab\u6587\u4ef6\u65e0\u6cd5\u8bfb\u53d6"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_20
    const-string v1, "BADGE_PARTIAL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_0

    .line 138
    :cond_20
    const-string p0, "Badge partial"

    const-string v0, "\u4e00\u90e8\u306e\u724c\u30d2\u30f3\u30c8\u306e\u307f\u8868\u793a"

    const-string v1, "\u4ec5\u663e\u793a\u90e8\u5206\u724c\u9762\u63d0\u793a"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_21
    const-string v1, "EXPORT_SHARE_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_0

    .line 48
    :cond_21
    const-string p0, "Export share unavailable"

    const-string v0, "\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u3092\u5171\u6709\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u8bca\u65ad\u5305\u5206\u4eab\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_22
    const-string v1, "TOP_CONTROL_READY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_0

    .line 28
    :cond_22
    const-string p0, "Top control ready"

    const-string v0, "\u30b2\u30fc\u30e0\u5185\u64cd\u4f5c\u306e\u6e96\u5099\u5b8c\u4e86"

    const-string v1, "\u6e38\u620f\u5185\u63a7\u5236\u5df2\u5c31\u7eea"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_23
    const-string v1, "HOST_WAKE_REQUESTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_0

    .line 35
    :cond_23
    const-string p0, "Host wake requested"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u306e\u8d77\u52d5\u3092\u8981\u6c42"

    const-string v1, "\u5df2\u8bf7\u6c42\u5524\u9192\u52a9\u624b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_24
    const-string v1, "HANDOVER"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_0

    .line 101
    :cond_24
    const-string p0, "Handover"

    const-string v0, "\u81ea\u52d5\u64cd\u4f5c\u3092\u5f15\u304d\u7d99\u304e\u307e\u3057\u305f"

    const-string v1, "\u5df2\u63a5\u7ba1\u81ea\u52a8\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_25
    const-string v1, "CONFIG_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_0

    .line 41
    :cond_25
    const-string p0, "Config failed"

    const-string v0, "\u8a2d\u5b9a\u306e\u9069\u7528\u306b\u5931\u6557"

    const-string v1, "\u914d\u7f6e\u5e94\u7528\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_26
    const-string v1, "RESULT_MANUAL_CANCEL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto/16 :goto_0

    .line 122
    :cond_26
    const-string p0, "Result manual cancel"

    const-string v0, "\u81ea\u52d5\u30de\u30c3\u30c1\u30f3\u30b0\u3092\u624b\u52d5\u3067\u4e2d\u6b62"

    const-string v1, "\u5df2\u624b\u52a8\u53d6\u6d88\u81ea\u52a8\u5339\u914d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_27
    const-string v1, "RESULT_CONFIRMED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    goto/16 :goto_0

    .line 126
    :cond_27
    const-string p0, "Result confirmed"

    const-string v0, "\u7cbe\u7b97\u3092\u78ba\u8a8d\u3057\u307e\u3057\u305f"

    const-string v1, "\u7ed3\u7b97\u5df2\u786e\u8ba4"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_28
    const-string v1, "RESULT_STEP_TIMEOUT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_0

    .line 127
    :cond_28
    const-string p0, "Result step timeout"

    const-string v0, "\u7cbe\u7b97\u624b\u9806\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8"

    const-string v1, "\u7ed3\u7b97\u6b65\u9aa4\u8d85\u65f6"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_29
    const-string v1, "RESULT_PAUSED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    goto/16 :goto_0

    .line 124
    :cond_29
    const-string p0, "Result paused"

    const-string v0, "\u7cbe\u7b97\u306e\u81ea\u52d5\u64cd\u4f5c\u3092\u4e00\u6642\u505c\u6b62"

    const-string v1, "\u7ed3\u7b97\u81ea\u52a8\u64cd\u4f5c\u5df2\u6682\u505c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2a
    const-string v1, "MODEL_ACTIVATION_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    goto/16 :goto_0

    .line 94
    :cond_2a
    const-string p0, "Model activation failed"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u6709\u52b9\u5316\u306b\u5931\u6557"

    const-string v1, "\u6a21\u578b\u542f\u7528\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2b
    const-string v1, "UPLINK_CONFIRMED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto/16 :goto_0

    .line 107
    :cond_2b
    const-string p0, "Uplink confirmed"

    const-string v0, "\u30b2\u30fc\u30e0\u306b\u3088\u308b\u64cd\u4f5c\u9001\u4fe1\u3092\u78ba\u8a8d"

    const-string v1, "\u5df2\u786e\u8ba4\u6e38\u620f\u53d1\u9001\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2c
    const-string v1, "MODEL_IMPORT_FORMAT_DETECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto/16 :goto_0

    .line 85
    :cond_2c
    const-string p0, "Model import format detected"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u5f62\u5f0f\u3092\u5224\u5225\u3057\u307e\u3057\u305f"

    const-string v1, "\u6a21\u578b\u683c\u5f0f\u5df2\u8bc6\u522b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2d
    const-string v1, "MODEL_IMPORT_VALIDATION_STARTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    goto/16 :goto_0

    .line 87
    :cond_2d
    const-string p0, "Model import validation started"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u691c\u8a3c\u3092\u958b\u59cb"

    const-string v1, "\u5f00\u59cb\u6821\u9a8c\u6a21\u578b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2e
    const-string v1, "TIMED_LOCK_ACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto/16 :goto_0

    .line 133
    :cond_2e
    const-string p0, "Timed lock ack"

    const-string v0, "\u7d42\u4e86\u30bf\u30a4\u30de\u30fc\u306e\u64cd\u4f5c\u30d5\u30a3\u30fc\u30c9\u30d0\u30c3\u30af"

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u64cd\u4f5c\u53cd\u9988"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_2f
    const-string v1, "NATIVE_LOADED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    goto/16 :goto_0

    .line 24
    :cond_2f
    const-string p0, "Native loaded"

    const-string v0, "\u30cd\u30a4\u30c6\u30a3\u30d6\u90e8\u54c1\u3092\u8aad\u307f\u8fbc\u307f\u307e\u3057\u305f"

    const-string v1, "\u672c\u5730\u7ec4\u4ef6\u5df2\u52a0\u8f7d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_30
    const-string v1, "LEGACY_OVERLAY_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto/16 :goto_0

    .line 69
    :cond_30
    const-string p0, "Legacy overlay unavailable"

    const-string v0, "\u72ec\u7acb\u30a6\u30a3\u30f3\u30c9\u30a6\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u72ec\u7acb\u60ac\u6d6e\u7a97\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_31
    const-string v1, "ACK_UNMATCHED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto/16 :goto_0

    .line 110
    :cond_31
    const-string p0, "Ack unmatched"

    const-string v0, "\u64cd\u4f5c\u78ba\u8a8d\u304c\u4e00\u81f4\u3057\u307e\u305b\u3093"

    const-string v1, "\u64cd\u4f5c\u786e\u8ba4\u672a\u5339\u914d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_32
    const-string v1, "DIAGNOSTICS_REFRESH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    goto/16 :goto_0

    .line 55
    :cond_32
    const-string p0, "Diagnostics refresh"

    const-string v0, "\u8a3a\u65ad\u72b6\u614b\u3092\u66f4\u65b0\u3057\u307e\u3057\u305f"

    const-string v1, "\u8bca\u65ad\u72b6\u6001\u5df2\u5237\u65b0"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_33
    const-string v1, "BADGE_OVERLAY_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto/16 :goto_0

    .line 70
    :cond_33
    const-string p0, "Badge overlay unavailable"

    const-string v0, "\u724c\u30d2\u30f3\u30c8\u306e\u8868\u793a\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u724c\u9762\u63d0\u793a\u6d6e\u5c42\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_34
    const-string v1, "SERVER_ACCEPTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    goto/16 :goto_0

    .line 106
    :cond_34
    const-string p0, "Server accepted"

    const-string v0, "\u30b5\u30fc\u30d0\u30fc\u304c\u64cd\u4f5c\u3092\u53d7\u7406"

    const-string v1, "\u670d\u52a1\u5668\u5df2\u63a5\u53d7\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_35
    const-string v1, "MODEL_IMPORT_STARTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    goto/16 :goto_0

    .line 84
    :cond_35
    const-string p0, "Model import started"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u53d6\u308a\u8fbc\u307f\u3092\u958b\u59cb"

    const-string v1, "\u5f00\u59cb\u5bfc\u5165\u6a21\u578b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_36
    const-string v1, "RESULT_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    goto/16 :goto_0

    .line 125
    :cond_36
    const-string p0, "Result failed"

    const-string v0, "\u7cbe\u7b97\u306e\u81ea\u52d5\u64cd\u4f5c\u306b\u5931\u6557"

    const-string v1, "\u7ed3\u7b97\u81ea\u52a8\u64cd\u4f5c\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_37
    const-string v1, "HOST_PROCESS_GONE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    goto/16 :goto_0

    .line 60
    :cond_37
    const-string p0, "Host process gone"

    const-string v0, "\u30b2\u30fc\u30e0\u306e\u30d7\u30ed\u30bb\u30b9\u304c\u7d42\u4e86\u3057\u307e\u3057\u305f"

    const-string v1, "\u6e38\u620f\u8fdb\u7a0b\u5df2\u9000\u51fa"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_38
    const-string v1, "ACTIVITY_HOOK_INSTALLED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    goto/16 :goto_0

    .line 26
    :cond_38
    const-string p0, "Activity hook installed"

    const-string v0, "\u753b\u9762\u306e Hook \u3092\u8a2d\u5b9a\u3057\u307e\u3057\u305f"

    const-string v1, "\u754c\u9762 Hook \u5df2\u5b89\u88c5"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_39
    const-string v1, "GAME_SUBMITTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto/16 :goto_0

    .line 105
    :cond_39
    const-string p0, "Game submitted"

    const-string v0, "\u64cd\u4f5c\u3092\u30b2\u30fc\u30e0\u306b\u9001\u4fe1\u3057\u307e\u3057\u305f"

    const-string v1, "\u64cd\u4f5c\u5df2\u63d0\u4ea4\u7ed9\u6e38\u620f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3a
    const-string v1, "OVERLAY_SHOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    goto/16 :goto_0

    .line 66
    :cond_3a
    const-string p0, "Overlay shown"

    const-string v0, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u30a6\u30a3\u30f3\u30c9\u30a6\u3092\u8868\u793a"

    const-string v1, "\u60ac\u6d6e\u7a97\u5df2\u663e\u793a"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3b
    const-string v1, "ACTIVITY_HOOK_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    goto/16 :goto_0

    .line 27
    :cond_3b
    const-string p0, "Activity hook failed"

    const-string v0, "\u753b\u9762\u306e Hook \u8a2d\u5b9a\u306b\u5931\u6557"

    const-string v1, "\u754c\u9762 Hook \u5b89\u88c5\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3c
    const-string v1, "MODE_SELECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_0

    .line 65
    :cond_3c
    const-string p0, "Mode selected"

    const-string v0, "\u8868\u793a\u30e2\u30fc\u30c9\u3092\u9078\u629e\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u9009\u62e9\u663e\u793a\u6a21\u5f0f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3d
    const-string v1, "RESULT_MANUAL_CONFIRM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto/16 :goto_0

    .line 123
    :cond_3d
    const-string p0, "Result manual confirm"

    const-string v0, "\u7cbe\u7b97\u3092\u624b\u52d5\u3067\u78ba\u8a8d\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u624b\u52a8\u786e\u8ba4\u7ed3\u7b97"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3e
    const-string v1, "RECOMMENDATION_PANEL_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto/16 :goto_0

    .line 71
    :cond_3e
    const-string p0, "Recommendation panel unavailable"

    const-string v0, "\u63a8\u5968\u30d1\u30cd\u30eb\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u63a8\u8350\u9762\u677f\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_3f
    const-string v1, "BADGE_PLACED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    goto/16 :goto_0

    .line 143
    :cond_3f
    const-string p0, "Badge placed"

    const-string v0, "\u724c\u30d2\u30f3\u30c8\u306e\u4f4d\u7f6e\u3092\u8a2d\u5b9a"

    const-string v1, "\u724c\u9762\u63d0\u793a\u5df2\u5b9a\u4f4d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_40
    const-string v1, "MODEL_RUNTIME_FALLBACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    goto/16 :goto_0

    .line 92
    :cond_40
    const-string p0, "Model runtime fallback"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u5b9f\u884c\u306b\u5931\u6557\u3057\u4ee3\u66ff\u30e2\u30c7\u30eb\u3078\u5207\u308a\u66ff\u3048"

    const-string v1, "\u6a21\u578b\u8fd0\u884c\u5931\u8d25\uff0c\u5df2\u56de\u9000"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_41
    const-string v1, "CAPTURE_ENDPOINT_READY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    goto/16 :goto_0

    .line 42
    :cond_41
    const-string p0, "Capture endpoint ready"

    const-string v0, "\u53d6\u5f97\u5148\u306e\u6e96\u5099\u5b8c\u4e86"

    const-string v1, "\u91c7\u96c6\u8fde\u63a5\u5df2\u5c31\u7eea"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_42
    const-string v1, "NATIVE_LOAD_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    goto/16 :goto_0

    .line 25
    :cond_42
    const-string p0, "Native load failed"

    const-string v0, "\u30cd\u30a4\u30c6\u30a3\u30d6\u90e8\u54c1\u306e\u8aad\u307f\u8fbc\u307f\u306b\u5931\u6557"

    const-string v1, "\u672c\u5730\u7ec4\u4ef6\u52a0\u8f7d\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_43
    const-string v1, "MODULE_LOADED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    goto/16 :goto_0

    .line 23
    :cond_43
    const-string p0, "Module loaded"

    const-string v0, "\u30e2\u30b8\u30e5\u30fc\u30eb\u3092\u8aad\u307f\u8fbc\u307f\u307e\u3057\u305f"

    const-string v1, "\u6a21\u5757\u5df2\u52a0\u8f7d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_44
    const-string v1, "BADGE_HIDDEN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    goto/16 :goto_0

    .line 139
    :cond_44
    const-string p0, "Badge hidden"

    const-string v0, "\u724c\u30d2\u30f3\u30c8\u3092\u975e\u8868\u793a"

    const-string v1, "\u724c\u9762\u63d0\u793a\u5df2\u9690\u85cf"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_45
    const-string v1, "RESULT_AGAIN_INVOKED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45

    goto/16 :goto_0

    .line 120
    :cond_45
    const-string p0, "Result again invoked"

    const-string v0, "\u518d\u30de\u30c3\u30c1\u30f3\u30b0\u30dc\u30bf\u30f3\u3092\u5b9f\u884c\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u89e6\u53d1\u518d\u6b21\u5339\u914d\u6309\u94ae"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_46
    const-string v1, "MODEL_IMPORT_REJECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    goto/16 :goto_0

    .line 90
    :cond_46
    const-string p0, "Model import rejected"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u53d6\u308a\u8fbc\u307f\u3092\u62d2\u5426"

    const-string v1, "\u6a21\u578b\u5bfc\u5165\u88ab\u62d2\u7edd"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_47
    const-string v1, "SYNC_STATE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto/16 :goto_0

    .line 79
    :cond_47
    const-string p0, "Sync state"

    const-string v0, "\u5bfe\u5c40\u306e\u540c\u671f\u72b6\u614b"

    const-string v1, "\u724c\u5c40\u540c\u6b65\u72b6\u6001"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_48
    const-string v1, "SYNC_READY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto/16 :goto_0

    .line 80
    :cond_48
    const-string p0, "Sync ready"

    const-string v0, "\u5bfe\u5c40\u540c\u671f\u306e\u6e96\u5099\u5b8c\u4e86"

    const-string v1, "\u724c\u5c40\u540c\u6b65\u5df2\u5c31\u7eea"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_49
    const-string v1, "GAME_LAUNCH_REQUESTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    goto/16 :goto_0

    .line 54
    :cond_49
    const-string p0, "Game launch requested"

    const-string v0, "\u30b2\u30fc\u30e0\u306e\u8d77\u52d5\u3092\u8981\u6c42"

    const-string v1, "\u5df2\u8bf7\u6c42\u542f\u52a8\u6e38\u620f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4a
    const-string v1, "ACK_UNMATCHED_REPEAT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto/16 :goto_0

    .line 111
    :cond_4a
    const-string p0, "Ack unmatched repeat"

    const-string v0, "\u64cd\u4f5c\u78ba\u8a8d\u306e\u4e0d\u4e00\u81f4\u304c\u518d\u767a"

    const-string v1, "\u64cd\u4f5c\u786e\u8ba4\u91cd\u590d\u672a\u5339\u914d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4b
    const-string v1, "HOOK_BATCH_REJECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto/16 :goto_0

    .line 45
    :cond_4b
    const-string p0, "Hook batch rejected"

    const-string v0, "Hook \u30a4\u30d9\u30f3\u30c8\u306e\u4e00\u62ec\u53d7\u4fe1\u3092\u62d2\u5426"

    const-string v1, "Hook \u4e8b\u4ef6\u6279\u6b21\u88ab\u62d2\u7edd"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4c
    const-string v1, "COORD_UNSTABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    goto/16 :goto_0

    .line 142
    :cond_4c
    const-string p0, "Coord unstable"

    const-string v0, "\u724c\u5ea7\u6a19\u304c\u4e0d\u5b89\u5b9a\u3067\u3059"

    const-string v1, "\u724c\u9762\u5750\u6807\u4e0d\u7a33\u5b9a"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4d
    const-string v1, "LOG_DROPPED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    goto/16 :goto_0

    .line 44
    :cond_4d
    const-string p0, "Log dropped"

    const-string v0, "\u4e00\u90e8\u306e\u30ed\u30b0\u3092\u7834\u68c4\u3057\u307e\u3057\u305f"

    const-string v1, "\u90e8\u5206\u65e5\u5fd7\u5df2\u4e22\u5f03"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4e
    const-string v1, "HOST_BIND_ATTEMPT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    goto/16 :goto_0

    .line 29
    :cond_4e
    const-string p0, "Host bind attempt"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u3078\u306e\u63a5\u7d9a\u3092\u8a66\u884c\u4e2d"

    const-string v1, "\u6b63\u5728\u5c1d\u8bd5\u7ed1\u5b9a\u52a9\u624b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_4f
    const-string v1, "DISPLAY_DECIDED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto/16 :goto_0

    .line 38
    :cond_4f
    const-string p0, "Display decided"

    const-string v0, "\u8868\u793a\u30e2\u30fc\u30c9\u3092\u6c7a\u5b9a\u3057\u307e\u3057\u305f"

    const-string v1, "\u663e\u793a\u6a21\u5f0f\u5df2\u786e\u5b9a"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_50
    const-string v1, "CONFIG_STARTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    goto/16 :goto_0

    .line 39
    :cond_50
    const-string p0, "Config started"

    const-string v0, "\u8a2d\u5b9a\u306e\u9069\u7528\u3092\u958b\u59cb"

    const-string v1, "\u5f00\u59cb\u5e94\u7528\u914d\u7f6e"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_51
    const-string v1, "RESULT_CONFIRMATION_TIMEOUT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    goto/16 :goto_0

    .line 128
    :cond_51
    const-string p0, "Result confirmation timeout"

    const-string v0, "\u7cbe\u7b97\u78ba\u8a8d\u304c\u30bf\u30a4\u30e0\u30a2\u30a6\u30c8"

    const-string v1, "\u7ed3\u7b97\u786e\u8ba4\u8d85\u65f6"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_52
    const-string v1, "ACK_OVERSIZE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_0

    .line 112
    :cond_52
    const-string p0, "Ack oversize"

    const-string v0, "\u64cd\u4f5c\u30d5\u30a3\u30fc\u30c9\u30d0\u30c3\u30af\u304c\u30b5\u30a4\u30ba\u4e0a\u9650\u8d85\u904e"

    const-string v1, "\u64cd\u4f5c\u53cd\u9988\u8d85\u51fa\u5927\u5c0f\u9650\u5236"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_53
    const-string v1, "MODEL_CUSTOM_SELECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    goto/16 :goto_0

    .line 82
    :cond_53
    const-string p0, "Model custom selected"

    const-string v0, "\u30ab\u30b9\u30bf\u30e0\u30e2\u30c7\u30eb\u3092\u9078\u629e\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u9009\u62e9\u81ea\u5b9a\u4e49\u6a21\u578b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_54
    const-string v1, "ENABLED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    goto/16 :goto_0

    .line 99
    :cond_54
    const-string p0, "Enabled"

    const-string v0, "\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u30aa\u30f3\u306b\u3057\u307e\u3057\u305f"

    const-string v1, "\u65e0\u4eba\u503c\u5b88\u6a21\u5f0f\u5df2\u5f00\u542f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_55
    const-string v1, "GAME_REJECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto/16 :goto_0

    .line 108
    :cond_55
    const-string p0, "Game rejected"

    const-string v0, "\u30b2\u30fc\u30e0\u304c\u64cd\u4f5c\u3092\u62d2\u5426"

    const-string v1, "\u6e38\u620f\u62d2\u7edd\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_56
    const-string v1, "FOREGROUND_START_REFUSED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    goto/16 :goto_0

    .line 59
    :cond_56
    const-string p0, "Foreground start refused"

    const-string v0, "\u30d5\u30a9\u30a2\u30b0\u30e9\u30a6\u30f3\u30c9\u8d77\u52d5\u3092\u62d2\u5426\u3055\u308c\u307e\u3057\u305f"

    const-string v1, "\u524d\u53f0\u670d\u52a1\u542f\u52a8\u88ab\u62d2\u7edd"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_57
    const-string v1, "RECOMMENDATION_PANEL_UPDATE_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    goto/16 :goto_0

    .line 72
    :cond_57
    const-string p0, "Recommendation panel update failed"

    const-string v0, "\u63a8\u5968\u30d1\u30cd\u30eb\u306e\u66f4\u65b0\u306b\u5931\u6557"

    const-string v1, "\u63a8\u8350\u9762\u677f\u66f4\u65b0\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_58
    const-string v1, "ROUND_CONTINUED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58

    goto/16 :goto_0

    .line 114
    :cond_58
    const-string p0, "Round continued"

    const-string v0, "\u6b21\u306e\u5c40\u3078\u9032\u307f\u307e\u3057\u305f"

    const-string v1, "\u5df2\u7ee7\u7eed\u4e0b\u4e00\u5c40"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_59
    const-string v1, "CATALOG_CURRENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59

    goto/16 :goto_0

    .line 97
    :cond_59
    const-string p0, "Catalog current"

    const-string v0, "\u30ab\u30bf\u30ed\u30b0\u306f\u6700\u65b0\u3067\u3059"

    const-string v1, "\u89e3\u9501\u6e05\u5355\u5df2\u662f\u6700\u65b0"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5a
    const-string v1, "CATALOG_UPDATE_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    goto/16 :goto_0

    .line 98
    :cond_5a
    const-string p0, "Catalog update failed"

    const-string v0, "\u30ab\u30bf\u30ed\u30b0\u306e\u66f4\u65b0\u306b\u5931\u6557"

    const-string v1, "\u89e3\u9501\u6e05\u5355\u66f4\u65b0\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5b
    const-string v1, "MANAGER_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto/16 :goto_0

    .line 53
    :cond_5b
    const-string p0, "Manager action"

    const-string v0, "\u7ba1\u7406\u30a2\u30d7\u30ea\u306e\u64cd\u4f5c"

    const-string v1, "\u7ba1\u7406\u5e94\u7528\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5c
    const-string v1, "HAND_SHAPE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    goto/16 :goto_0

    .line 137
    :cond_5c
    const-string p0, "Hand shape"

    const-string v0, "\u624b\u724c\u306e\u914d\u7f6e"

    const-string v1, "\u624b\u724c\u5e03\u5c40"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5d
    const-string v1, "GAME_SETTINGS_OPENED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto/16 :goto_0

    .line 56
    :cond_5d
    const-string p0, "Game settings opened"

    const-string v0, "\u30b2\u30fc\u30e0\u8a2d\u5b9a\u3092\u958b\u304d\u307e\u3057\u305f"

    const-string v1, "\u5df2\u6253\u5f00\u6e38\u620f\u8bbe\u7f6e"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5e
    const-string v1, "EMBEDDING_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    goto/16 :goto_0

    .line 95
    :cond_5e
    const-string p0, "Embedding failed"

    const-string v0, "\u30e2\u30b8\u30e5\u30fc\u30eb\u306e\u57cb\u3081\u8fbc\u307f\u306b\u5931\u6557"

    const-string v1, "\u6a21\u5757\u5d4c\u5165\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_5f
    const-string v1, "HOST_WAKE_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    goto/16 :goto_0

    .line 36
    :cond_5f
    const-string p0, "Host wake failed"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u306e\u8d77\u52d5\u306b\u5931\u6557"

    const-string v1, "\u52a9\u624b\u5524\u9192\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_60
    const-string v1, "HOST_BIND_RECOVERED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto/16 :goto_0

    .line 34
    :cond_60
    const-string p0, "Host bind recovered"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u3078\u306e\u63a5\u7d9a\u304c\u5fa9\u65e7"

    const-string v1, "\u52a9\u624b\u7ed1\u5b9a\u5df2\u6062\u590d"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_61
    const-string v1, "MODEL_STARTUP_FALLBACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61

    goto/16 :goto_0

    .line 91
    :cond_61
    const-string p0, "Model startup fallback"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u8d77\u52d5\u306b\u5931\u6557\u3057\u4ee3\u66ff\u30e2\u30c7\u30eb\u3078\u5207\u308a\u66ff\u3048"

    const-string v1, "\u6a21\u578b\u542f\u52a8\u5931\u8d25\uff0c\u5df2\u56de\u9000"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_62
    const-string v1, "GAME_HOOK_CONNECTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    goto/16 :goto_0

    .line 62
    :cond_62
    const-string p0, "Game hook connected"

    const-string v0, "\u30b2\u30fc\u30e0\u306e Hook \u306b\u63a5\u7d9a\u3057\u307e\u3057\u305f"

    const-string v1, "\u6e38\u620f Hook \u5df2\u8fde\u63a5"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_63
    const-string v1, "HINT_ORDER"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    goto/16 :goto_0

    .line 141
    :cond_63
    const-string p0, "Hint order"

    const-string v0, "\u724c\u30d2\u30f3\u30c8\u306e\u9806\u5e8f"

    const-string v1, "\u724c\u9762\u63d0\u793a\u987a\u5e8f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_64
    const-string v1, "OVERLAY_UNAVAILABLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    goto/16 :goto_0

    .line 68
    :cond_64
    const-string p0, "Overlay unavailable"

    const-string v0, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u30a6\u30a3\u30f3\u30c9\u30a6\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v1, "\u60ac\u6d6e\u7a97\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_65
    const-string v1, "EXPORT_SAVED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    goto/16 :goto_0

    .line 49
    :cond_65
    const-string p0, "Export saved"

    const-string v0, "\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u3092\u4fdd\u5b58\u3057\u307e\u3057\u305f"

    const-string v1, "\u8bca\u65ad\u5305\u5df2\u4fdd\u5b58"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_66
    const-string v1, "CAPTURE_COUNTS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_66

    goto/16 :goto_0

    .line 78
    :cond_66
    const-string p0, "Capture counts"

    const-string v0, "\u5bfe\u5c40\u60c5\u5831\u306e\u53d6\u5f97\u4ef6\u6570"

    const-string v1, "\u724c\u5c40\u91c7\u96c6\u7edf\u8ba1"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_67
    const-string v1, "SERVICE_STOPPED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    goto/16 :goto_0

    .line 58
    :cond_67
    const-string p0, "Service stopped"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u30b5\u30fc\u30d3\u30b9\u3092\u505c\u6b62\u3057\u307e\u3057\u305f"

    const-string v1, "\u52a9\u624b\u670d\u52a1\u5df2\u505c\u6b62"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_68
    const-string v1, "SERVICE_STARTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    goto/16 :goto_0

    .line 57
    :cond_68
    const-string p0, "Service started"

    const-string v0, "\u30a2\u30b7\u30b9\u30c8\u30b5\u30fc\u30d3\u30b9\u3092\u8d77\u52d5\u3057\u307e\u3057\u305f"

    const-string v1, "\u52a9\u624b\u670d\u52a1\u5df2\u542f\u52a8"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_69
    const-string v1, "EXPORT_SHARED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    goto/16 :goto_0

    .line 50
    :cond_69
    const-string p0, "Export shared"

    const-string v0, "\u8a3a\u65ad\u30d1\u30c3\u30b1\u30fc\u30b8\u306e\u5171\u6709\u753b\u9762\u3092\u8868\u793a"

    const-string v1, "\u5df2\u6253\u5f00\u8bca\u65ad\u5305\u5206\u4eab\u9762\u677f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6a
    const-string v1, "MODEL_DELETED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    goto/16 :goto_0

    .line 83
    :cond_6a
    const-string p0, "Model deleted"

    const-string v0, "\u30ab\u30b9\u30bf\u30e0\u30e2\u30c7\u30eb\u3092\u524a\u9664\u3057\u307e\u3057\u305f"

    const-string v1, "\u81ea\u5b9a\u4e49\u6a21\u578b\u5df2\u5220\u9664"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6b
    const-string v1, "TRAMPOLINE_START"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    goto/16 :goto_0

    .line 61
    :cond_6b
    const-string p0, "Trampoline start"

    const-string v0, "\u4e2d\u7d99\u753b\u9762\u304b\u3089\u30a2\u30b7\u30b9\u30c8\u306e\u8d77\u52d5\u3092\u8981\u6c42"

    const-string v1, "\u5df2\u8bf7\u6c42\u4e2d\u8f6c\u542f\u52a8\u52a9\u624b"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6c
    const-string v1, "TIMED_EXIT_READY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    goto/16 :goto_0

    .line 132
    :cond_6c
    const-string p0, "Timed exit ready"

    const-string v0, "\u7d42\u4e86\u30bf\u30a4\u30de\u30fc\u306e\u6e96\u5099\u5b8c\u4e86"

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u5df2\u5c31\u7eea"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6d
    const-string v1, "TIMED_LOCK_SETTLEMENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6d

    goto/16 :goto_0

    .line 129
    :cond_6d
    const-string p0, "Timed lock settlement"

    const-string v0, "\u7d42\u4e86\u30bf\u30a4\u30de\u30fc\u306b\u3088\u308b\u7cbe\u7b97\u3092\u51e6\u7406\u4e2d"

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u6b63\u5728\u5904\u7406\u7ed3\u7b97"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6e
    const-string v1, "GAME_REJECTED_REPEAT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    goto/16 :goto_0

    .line 109
    :cond_6e
    const-string p0, "Game rejected repeat"

    const-string v0, "\u30b2\u30fc\u30e0\u306b\u3088\u308b\u64cd\u4f5c\u62d2\u5426\u304c\u518d\u767a"

    const-string v1, "\u6e38\u620f\u91cd\u590d\u62d2\u7edd\u64cd\u4f5c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_6f
    const-string v1, "RESULT_CONFIRMATION_INVOKED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    goto/16 :goto_0

    .line 121
    :cond_6f
    const-string p0, "Result confirmation invoked"

    const-string v0, "\u7cbe\u7b97\u78ba\u8a8d\u30dc\u30bf\u30f3\u3092\u5b9f\u884c\u3057\u307e\u3057\u305f"

    const-string v1, "\u5df2\u89e6\u53d1\u7ed3\u7b97\u786e\u8ba4\u6309\u94ae"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_70
    const-string v1, "REPLAY_BUTTONS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    goto/16 :goto_0

    .line 76
    :cond_70
    const-string p0, "Replay buttons"

    const-string v0, "\u64cd\u4f5c\u30dc\u30bf\u30f3\u306e\u72b6\u614b\u3092\u5fa9\u5143"

    const-string v1, "\u6062\u590d\u64cd\u4f5c\u6309\u94ae\u72b6\u6001"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_71
    const-string v1, "QUEUED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    goto/16 :goto_0

    .line 100
    :cond_71
    const-string p0, "Queued"

    const-string v0, "\u81ea\u52d5\u64cd\u4f5c\u3092\u30ad\u30e5\u30fc\u306b\u8ffd\u52a0"

    const-string v1, "\u81ea\u52a8\u64cd\u4f5c\u5df2\u6392\u961f"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_72
    const-string v1, "BUTTON_COORDS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_72

    goto/16 :goto_0

    .line 136
    :cond_72
    const-string p0, "Button coords"

    const-string v0, "\u64cd\u4f5c\u30dc\u30bf\u30f3\u306e\u5ea7\u6a19"

    const-string v1, "\u64cd\u4f5c\u6309\u94ae\u5750\u6807"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_73
    const-string v1, "PAUSED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    goto/16 :goto_0

    .line 102
    :cond_73
    const-string p0, "Paused"

    const-string v0, "\u81ea\u52d5\u64cd\u4f5c\u3092\u4e00\u6642\u505c\u6b62"

    const-string v1, "\u81ea\u52a8\u64cd\u4f5c\u5df2\u6682\u505c"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_74
    const-string v1, "CAPTURE_ENDPOINT_LOST"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    goto/16 :goto_0

    .line 43
    :cond_74
    const-string p0, "Capture endpoint lost"

    const-string v0, "\u53d6\u5f97\u5148\u3068\u306e\u63a5\u7d9a\u304c\u5207\u65ad"

    const-string v1, "\u91c7\u96c6\u8fde\u63a5\u5df2\u65ad\u5f00"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_1

    .line 22
    :sswitch_75
    const-string v1, "OPT_IN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    goto :goto_0

    .line 118
    :cond_75
    const-string p0, "Opt in"

    const-string v0, "\u81ea\u52d5\u30de\u30c3\u30c1\u30f3\u30b0\u306e\u8a2d\u5b9a\u3092\u66f4\u65b0"

    const-string v1, "\u81ea\u52a8\u5339\u914d\u8bbe\u7f6e\u5df2\u66f4\u65b0"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 22
    :sswitch_76
    const-string v1, "HOOK_COORDS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    goto :goto_0

    .line 135
    :cond_76
    const-string p0, "Hook coords"

    const-string v0, "Hook \u306e\u724c\u5ea7\u6a19"

    const-string v1, "Hook \u724c\u9762\u5750\u6807"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 22
    :sswitch_77
    const-string v1, "EXPORT_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    goto :goto_0

    .line 47
    :cond_77
    const-string p0, "Export failed"

    const-string v0, "\u8a3a\u65ad\u30ed\u30b0\u306e\u66f8\u304d\u51fa\u3057\u306b\u5931\u6557"

    const-string v1, "\u8bca\u65ad\u65e5\u5fd7\u5bfc\u51fa\u5931\u8d25"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 22
    :sswitch_78
    const-string v1, "TIMED_EXIT_ACCEPTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    goto :goto_0

    .line 130
    :cond_78
    const-string p0, "Timed exit accepted"

    const-string v0, "\u7d42\u4e86\u30bf\u30a4\u30de\u30fc\u306e\u8981\u6c42\u3092\u53d7\u7406"

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u5df2\u63a5\u53d7"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 22
    :sswitch_79
    const-string v1, "MODEL_IMPORT_VALIDATED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_79

    goto :goto_0

    .line 88
    :cond_79
    const-string p0, "Model import validated"

    const-string v0, "\u30e2\u30c7\u30eb\u306e\u691c\u8a3c\u306b\u6210\u529f"

    const-string v1, "\u6a21\u578b\u6821\u9a8c\u5df2\u901a\u8fc7"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 145
    :goto_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getCode()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7fd75bb6 -> :sswitch_79
        -0x77b46180 -> :sswitch_78
        -0x7714d4d8 -> :sswitch_77
        -0x74aa5546 -> :sswitch_76
        -0x74a231af -> :sswitch_75
        -0x73deb5cb -> :sswitch_74
        -0x73c072d2 -> :sswitch_73
        -0x711ba235 -> :sswitch_72
        -0x70f9028d -> :sswitch_71
        -0x6a0da8f7 -> :sswitch_70
        -0x6a04105c -> :sswitch_6f
        -0x69b9d9d1 -> :sswitch_6e
        -0x66bdf46b -> :sswitch_6d
        -0x66aa16b6 -> :sswitch_6c
        -0x663b1c60 -> :sswitch_6b
        -0x6623b33d -> :sswitch_6a
        -0x6086bcb0 -> :sswitch_69
        -0x60479f49 -> :sswitch_68
        -0x5f834dfd -> :sswitch_67
        -0x5edc4783 -> :sswitch_66
        -0x5df6b5e4 -> :sswitch_65
        -0x5b512d5f -> :sswitch_64
        -0x5b11788a -> :sswitch_63
        -0x5a6a5d46 -> :sswitch_62
        -0x5a277b06 -> :sswitch_61
        -0x4f7e5528 -> :sswitch_60
        -0x4ebb54df -> :sswitch_5f
        -0x4e6a0dbb -> :sswitch_5e
        -0x4d81da48 -> :sswitch_5d
        -0x4b64dc4f -> :sswitch_5c
        -0x49b0d4d8 -> :sswitch_5b
        -0x442b1553 -> :sswitch_5a
        -0x3b192ced -> :sswitch_59
        -0x38984514 -> :sswitch_58
        -0x36ac8c2e -> :sswitch_57
        -0x356b0a49 -> :sswitch_56
        -0x3532bdd5 -> :sswitch_55
        -0x3524e8df -> :sswitch_54
        -0x3158758d -> :sswitch_53
        -0x2ee36215 -> :sswitch_52
        -0x2d2b0de7 -> :sswitch_51
        -0x2ba9779c -> :sswitch_50
        -0x23dcf8c1 -> :sswitch_4f
        -0x21ff7e1e -> :sswitch_4e
        -0x2052a27b -> :sswitch_4d
        -0x20403ec2 -> :sswitch_4c
        -0x1f761561 -> :sswitch_4b
        -0x1ee932db -> :sswitch_4a
        -0x1dc7c991 -> :sswitch_49
        -0x1ac84921 -> :sswitch_48
        -0x1ab35e33 -> :sswitch_47
        -0x15be415e -> :sswitch_46
        -0x1557efd5 -> :sswitch_45
        -0x13827e1a -> :sswitch_44
        -0xe08cac8 -> :sswitch_43
        -0x7e62e72 -> :sswitch_42
        -0x7a8476e -> :sswitch_41
        -0x7843201 -> :sswitch_40
        -0x5b2d387 -> :sswitch_3f
        -0x5ade8b1 -> :sswitch_3e
        -0x4f0dc77 -> :sswitch_3d
        -0x328f649 -> :sswitch_3c
        -0x284c257 -> :sswitch_3b
        0x9edc22 -> :sswitch_3a
        0x7fbf0ce -> :sswitch_39
        0xa5a8a6e -> :sswitch_38
        0xfff8dc6 -> :sswitch_37
        0x122f5e9f -> :sswitch_36
        0x13843dbd -> :sswitch_35
        0x13d49923 -> :sswitch_34
        0x141423e5 -> :sswitch_33
        0x172fa708 -> :sswitch_32
        0x1742e3f5 -> :sswitch_31
        0x187a892b -> :sswitch_30
        0x1a49652d -> :sswitch_2f
        0x1ba4877d -> :sswitch_2e
        0x1c657bbf -> :sswitch_2d
        0x1eec2726 -> :sswitch_2c
        0x1fc0a495 -> :sswitch_2b
        0x2121efd0 -> :sswitch_2a
        0x23456390 -> :sswitch_29
        0x24cbf7b0 -> :sswitch_28
        0x2679499d -> :sswitch_27
        0x285c3071 -> :sswitch_26
        0x2970bfda -> :sswitch_25
        0x2ec71dc3 -> :sswitch_24
        0x2f55e9ea -> :sswitch_23
        0x3305ea77 -> :sswitch_22
        0x391867e5 -> :sswitch_21
        0x3d8a6ca5 -> :sswitch_20
        0x41269247 -> :sswitch_1f
        0x41c4d312 -> :sswitch_1e
        0x4a3681b9 -> :sswitch_1d
        0x4b3648cd -> :sswitch_1c
        0x4be7cf94 -> :sswitch_1b
        0x4e88e63e -> :sswitch_1a
        0x4f09021e -> :sswitch_19
        0x52285dad -> :sswitch_18
        0x528a2cde -> :sswitch_17
        0x53d171fc -> :sswitch_16
        0x57a4a37a -> :sswitch_15
        0x5ac3fae0 -> :sswitch_14
        0x5d1a361f -> :sswitch_13
        0x610af6f7 -> :sswitch_12
        0x610af776 -> :sswitch_11
        0x61b57e3e -> :sswitch_10
        0x642986d6 -> :sswitch_f
        0x647cfa43 -> :sswitch_e
        0x6603239d -> :sswitch_d
        0x6710ad32 -> :sswitch_c
        0x69ddce25 -> :sswitch_b
        0x6d55222d -> :sswitch_a
        0x71b9aa68 -> :sswitch_9
        0x73b1e245 -> :sswitch_8
        0x73c1f655 -> :sswitch_7
        0x7527c4a9 -> :sswitch_6
        0x76288578 -> :sswitch_5
        0x793dd15d -> :sswitch_4
        0x7a189b75 -> :sswitch_3
        0x7a996262 -> :sswitch_2
        0x7b8b98ca -> :sswitch_1
        0x7cb87956 -> :sswitch_0
    .end sparse-switch
.end method
