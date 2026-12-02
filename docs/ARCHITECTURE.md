# 架构与维护入口

## 原应用的可观察结构

`ProbeModule` 是 Xposed Java 入口；原生入口为 `libmajsoulprobe.so` / `native_init`。作用域由 `META-INF/xposed/scope.list` 声明，包含国服、英文服、日服的三个包名。

Android 管理部分以 `manager.MainActivity` 为入口，包含 Compose 设置界面、模型与目录管理、更新检查、悬浮层、宿主绑定服务和模块嵌入逻辑。`manager.AiNative` 定义 AI JNI 接口，`ProbeModule` 定义 probe JNI 接口；完整声明见 Java 阅读稿与 Smali。

`assets/liqi_config/ui/` 中的三个 Lua 文件是 APK 直接打包的文本源文件。命名、设置与自动操作逻辑通过原生桥接进入 Unity 主线程；这些脚本可以原样维护，但尚未对真实游戏场景做动态测试。

`libmajsoulai.so`、`libmajsoulmodder.so` 是已编译原生实现，`libmajsoulprobe.so`、`libmajsoulai_jni.so` 承担桥接。`libonnxruntime.so` 及其 JNI 层是预编译依赖。具体导出与来源边界以原生报告为准。

## 本仓库的三个层次

1. `rebuild/apktool`：可执行构建基线，包含完整 Smali、资源、资产及预编译依赖。当前 APK 由此重建。
2. `reference/java`：仅业务包的阅读视图。Kotlin 反编译会产生重复 getter、协程状态机、Compose 编译参数和失败方法，不应直接接入 javac/Gradle。
3. `core`：经过逐项核对与测试的 Java 组件迁移起点；无 Android 依赖。当前没有替换 Smali 实现，也没有接入 APK。

## 数据与配置

`settings.mod.json` 是默认设置；`max_data.yaml` 是资源 ID 列表；`unlock-catalog/manifest.json` 描述目录版本、长度与哈希。这里都是该 APK 的快照，不表示当前服务器内容。

`evidence/apk-inventory.json` 记录原 APK 每项条目的长度和哈希，以及业务类到编译来源文件名的映射。`native-report.json` 记录原生结构；`java-recovery.json` 记录 Java 阅读稿和缺口；`rebuild-verification.json` 是基线重建对照结果。
