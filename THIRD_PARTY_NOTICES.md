# 组件来源与许可记录

## 本体与恢复结果

包名为 `com.yefeng.majmax.hookprobe`，原 APK 的 `assets/licenses/Mortal-NOTICE.txt` 声明应用仓库为 GPL-3.0。DEX 字符串指向 YeFeng233/lsp-majsoul-unlock；当前公开链接无法取得对应源码。此证据不是原始仓库 LICENSE 文件，未据此假定 only/or-later 选项。

原始资源、Lua、Smali 和 Java 阅读稿保留其原有权利归属；本工程不冒认作者、不重写原版权声明。新的 Python 维护脚本使用 GPL-3.0-only。core 的来源逐项记在 `docs/CORE.md`。

## 随 APK 提供的声明

所有原件均在 `rebuild/apktool/assets/licenses/`：

- Akagi：Apache-2.0，附 mahjong-helper、RiichiEnv、mahgen 等声明；原件 `Akagi-LICENSE.txt`、`Akagi-NOTICE.txt`。
- Mortal 派生观察/网络代码：原声明 AGPL-3.0-only。三麻 native SP/shanten/scoring 子集声明 AGPL-3.0-or-later，并给出上游 commit。原件 `Mortal-LICENSE.txt`、`Mortal-NOTICE.txt`。
- JingMatrix LSPatch v1.2 / commit `0dc50f42503711b14f5e2bb217c2bdd6321ce5be`：GPL-3.0 与其第三方组件许可；原件 `LSPatch-LICENSE.txt`、`LSPatch-NOTICE.txt`、`LSPatch-THIRD-PARTY-LICENSES.txt`。
- LSPatch 组件来源与文件哈希另见 `assets/lspatch-bundle/bundle.json`。`lspatch-signing.p12` 在该 NOTICE 中明确描述为上游公开测试密钥，不是 Majsoul Max Hook 的签名私钥。

这些是原 APK 自带的声明，本工程未独立审计其完整性。与原 NOTICE 提到的 `external/mortal-sp` 对应的源码目录不在 APK 中，未伪造或补写。

## 其他二进制依赖

原 APK 还包含 AndroidX/Compose、Kotlin、ONNX Runtime、Gson、Bouncy Castle、Guava 等代码；可识别版本见 `docs/DEPENDENCIES.md` 和原始 META-INF 版本条目。二进制保留原哈希，未将所有依赖的反编译输出冒充为本项目自有源码。

Gradle Wrapper 从 Gradle 官方 `v8.11.1` 源树取得，许可为 Apache-2.0；来源和 SHA-256 见 `evidence/gradle-wrapper-provenance.json`。Apktool/JADX/Java/Git 为本地分析或构建工具，不被并入应用。

## 发布前仍需补齐的材料

当前仓库能重建既有二进制，但缺少本体原始源码及部分原生依赖的对应源码、完整锁文件与构建配置。上传公共仓库或分发二进制之前，需要维护者补齐来源和相关许可要求；本地恢复结果没有被标成“完整开源版”。
