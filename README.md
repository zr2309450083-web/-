# MajsoulMax Hook 0.9.8 — 可重建恢复仓库

这是一份根据用户提供的 **MajsoulMax-Hook-0.9.8-arm64-v8a.apk** 建立的本地维护基线：包含可重建的 Smali/资源工程、业务代码的 Java 反编译阅读稿、原样 Lua 源文件、原生库接口分析，以及一个可以独立编译和测试的 Java 核心迁移库。

**不是原作者完整源码，也没有恢复出原来的 Kotlin/Rust/C++ 工程。** 本体的公开源码地址目前返回 404，0.9.8 对应源码未取得。保留了检索记录，未拿旧版本代码冒充本版本。

## 已验证的范围

- 包名 `com.yefeng.majmax.hookprobe`，版本 `0.9.8` / `versionCode 79`，最低 Android API 29，目标 API 35。
- 977 个业务 DEX 类，归入 205 个 Java 阅读文件。19 个方法未被 JADX 完整反编译，具体位置见 `evidence/java-recovery.json`；其原始指令仍保存在 Smali 中。
- 三个主 DEX 共 33,274 个类，均已解码并成功重新汇编；所有业务类描述符在重建前后相同。
- 原 APK 中的 36 项 assets、原生库与 Xposed 入口文件在基线重建后逐字节匹配。
- 已生成未签名 APK。签名、zipalign、Android 设备运行及游戏内集成尚未验证；构建成功不等于运行等价。

## 从哪里开始

- **要读业务逻辑：** `reference/java/com/yefeng/majmax/hookprobe/`。这是分析参考，不参与源码编译。
- **要改现有 APK：** `rebuild/apktool/`。修改 Lua、配置、资源或 Smali 后重建；原生功能仍使用原始 ARM64 `.so`。
- **要逐步转向正常源码维护：** `core/`。Java 17 无 Android 依赖，手工还原了可确证的小型组件并有行为测试。它尚未接入原 APK，不能把 core 构建当作整个应用源码构建。
- **要理解模块关系与未恢复内容：** `docs/ARCHITECTURE.md`、`docs/RECOVERY.md`、`docs/NATIVE_RECOVERY.md`。

## 快速验证

准备 Python 3.11+ 和 JDK 17+。工具不需要安装 Android Studio，也不需要原 APK 才能重建现有基线。

```sh
python -m unittest discover -s tests -v
python tools/maintain.py verify --baseline
python tools/maintain.py test-core
```

Java 核心库也提供标准 Gradle Wrapper：

```sh
./gradlew :core:check :core:jar
```

Windows 使用 `gradlew.bat :core:check :core:jar`。在 Windows 上建议把仓库放到较短路径，并启用此仓库的 `git config core.longpaths true`；自动生成的 Smali 文件名可能很长。维护脚本自身使用扩展路径处理这些文件。

## 重建 APK

```sh
python tools/maintain.py bootstrap
python tools/maintain.py build-apk
python tools/maintain.py compare-apk build/MajsoulMax-Hook-0.9.8-recovered-unsigned.apk
```

`bootstrap` 只从 Apktool 官方发行地址下载固定版本并检查锁定 SHA-256。命令支持 `--java`、`--apktool` 指定便携工具。`build-apk` 输出未签名文件；后续安装需使用你自己的签名流程，不能以新签名覆盖原签名应用。详见 `docs/BUILD.md`。

## 维护与来源

`CONTRIBUTING.md` 说明修改入口和回归要求；`docs/ROADMAP.md` 按可检验的里程碑列出向全源码工程迁移的工作。CI 验证静态语料与核心库，并提供手动的未签名 APK 重建任务，不自动发布。

原 APK SHA-256：`749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`。证据与构建报告位于 `evidence/`。完整的组件来源、许可文本与缺失源码边界见 `LICENSE` 和 `THIRD_PARTY_NOTICES.md`。
