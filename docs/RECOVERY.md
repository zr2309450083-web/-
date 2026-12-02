# 恢复方法、证据与边界

## 输入

原文件名 `MajsoulMax-Hook-0.9.8-arm64-v8a.apk`，102,878,403 bytes，SHA-256 `749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`。原文件只读，未覆盖，也未安装执行。

`META-INF/version-control-info.textproto` 内容为 `generate_error_reason: NO_SUPPORTED_VCS_FOUND`，因此 APK 不能提供原始提交标识。Kotlin tooling 元数据报告 Kotlin 2.0.21 / Gradle 8.11.1；app metadata 报告 AGP 8.7.3。这些只能用于溯源，不能恢复遗失的 Gradle 配置或源码。

## 工具与步骤

1. Python 标准库读取 ZIP、哈希、DEX 类定义和构建元数据，生成 `apk-inventory.json`。
2. Apktool 3.0.3 解码所有主 DEX 和资源，生成 `rebuild/apktool`。完整指令和资源是重建基础。
3. JADX 1.5.7 对 `classes2.dex` 反编译，启用 `--show-bad-code`，复制 `com.yefeng.majmax.hookprobe` 包为阅读稿。只替换了 JADX 注释中的本机绝对路径；没有静默删掉失败方法。
4. JADX 退出码为 3；在业务阅读稿中有 19 处 `Method not decompiled`，涉及 8 个文件。其他警告及编译器生成结构仍存在，因此整个阅读稿没有被声称可编译。
5. 重新汇编 Smali/资源生成未签名 APK，比较三个主 DEX 类清单和 36 项资产、原生库及 Xposed 元数据。见构建日志和验证 JSON。

本地工具下载信息、版本与哈希在 `evidence/tool-versions.json`；JRE/JDK 使用发行方校验值核对，其他工具哈希是本次从官方 HTTPS 发行入口下载后的固定值，未冒称独立签名认证。

## 已恢复与未恢复

- 直接恢复：Lua 文本、JSON/YAML 配置、资源与 Manifest、Xposed 元数据、完整 Smali 指令、原生预编译库。
- 分析性恢复：业务 Java 阅读稿、类/文件映射、JNI/C ABI 导出及少量已测试组件的可读 Java 实现。
- 未恢复：原始 Kotlin 源、注释和设计历史、原始项目结构、Rust/C++ 源与 Cargo/CMake 配置、完整对应源码、原应用签名私钥、真实运行行为测试。

原生文件是否包含调试信息由 ELF 实际 section 分析确定，不能仅凭字节串出现 `.debug_info` 就认定有可恢复源文件。即使有 DWARF，它也不等于原始源代码。

## 完整性检查不等于行为证明

DEX 类数量和业务类名一致、资产哈希一致，说明恢复过程没有遗漏这些已检查内容；它们不证明所有指令逐字节相同，也不能替代设备测试。Smali 重组、资源重打包和缺少原签名会改变 APK 哈希。源码 core 的单元测试只覆盖已迁移组件。
