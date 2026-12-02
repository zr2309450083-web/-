# 本地验证记录（2026-12-02）

## 实际通过的检查

- Python 静态分析与维护工具：22 个测试通过；包括 ELF32/64、DWARF 精确识别、ZIP/DEX 边界、工具哈希及差异检测。
- 手工恢复的 Java core：464,187 次行为断言通过；覆盖坐标边界与状态机动作序列。这一计数只针对小型 core，不是完整应用的测试覆盖率。
- Gradle Wrapper 8.11.1：`:core:clean :core:check :core:jar :core:sourcesJar` 成功。Wrapper 使用预先下载且核对官方 SHA-256 的发行 ZIP，未关闭 TLS 校验。
- Apktool 3.0.3：直接构建和维护脚本两条路径均成功生成未签名 APK。
- 初始资产基线：32 项 assets/原生文件哈希一致，977 个业务 Smali 类均在。
- 两份 APK：三个主 DEX 共 33,274 个类的完整类描述符指纹与原包一致；36 项 assets/原生库/Xposed 元数据字节一致。

## 证据

Python、core、Gradle、基线检查的原始日志在 `../evidence/`，各进程退出码与核心 JAR 哈希见 `final-validation.json`。APK 比较见 `rebuild-verification.json` 和 `wrapper-build-verification.json`。

核心产物：

- `core/build/libs/majsoulmax-core-0.9.8-recovery.1-sources.jar`：6,589 bytes，SHA-256 `8fd1b7bb180d6f55f1c0316d656d4da9082596572c6e71c36087d79e9d7c5710`。
- `core/build/libs/majsoulmax-core-0.9.8-recovery.1.jar`：23,388 bytes，SHA-256 `3da4bf515aa2bed7eb5791469bdc51de989768c4f922c292cf402fe3aa7bff16`。

## 尚未验证及构建差异

未执行 Android 安装/启动、Xposed 加载、游戏内行为、设备兼容性或远程 GitHub Actions。APK 尚未 zipalign/签名，因此不是可直接安装的发布包。

两次 APK 构建的整体哈希不同；流程没有消除 ZIP 时间戳等重打包差异，不能声称字节级可复现。两次均通过相同的类描述符和资产一致性检查；这仍不能代替指令级及运行行为验证。

Java core 是独立迁移产物，未接回原应用。预编译 `.so` 原样保留，其 Rust/C++ 源码仍未恢复。
