# 构建与本地验证

## 环境

Python 3.11+、JDK 17+。Gradle Wrapper 固定 8.11.1，仅用于 `core`。Apktool 固定 3.0.3，用于原应用恢复工程。无需 Android SDK 可重建未签名 APK。

```sh
python tools/maintain.py bootstrap
python tools/maintain.py doctor
python -m unittest discover -s tests -v
python tools/maintain.py verify --baseline
python tools/maintain.py test-core
```

`JAVA_HOME` 应指向 JDK 根目录。也可以给 `test-core` 或 `build-apk` 加 `--java /path/to/bin/java`。`APKTOOL_JAR` 可指向已下载的固定版本；脚本仍校验哈希。首次工具下载保留 TLS 证书校验；Windows Python 若缺失系统代理根证书，则使用系统 PowerShell 的正常证书信任下载，不关闭验证。

## 核心库

```sh
./gradlew :core:check :core:jar
```

Windows 执行 `gradlew.bat`。`python tools/maintain.py test-core` 是无需下载 Gradle 的离线编译和相同行为测试路径。JAR 输出在 `core/build/libs/`，仅包含已迁移 Java 组件。

## APK

```sh
python tools/maintain.py build-apk
python tools/maintain.py compare-apk build/MajsoulMax-Hook-0.9.8-recovered-unsigned.apk --output build/comparison.json
```

重建日志位于 `build/apktool-build.log`。首次基线构建的证据保存在 `evidence/apktool-build.log` 与 `evidence/rebuild-verification.json`；不应被日常构建覆盖。

输出 APK 未签名，也未运行 Android SDK 的 zipalign。若需安装，应先使用 Android SDK Build Tools 的 `zipalign`（包含未压缩原生库的页面对齐要求）、再用 `apksigner` 和你自己的密钥签名，并运行 `apksigner verify`。本次未执行这些步骤，未提供可直接安装的签名 APK。

## 本次机器的便携工具

仓库旁边 `.recovery-tools/` 中有本次使用的 JDK、JRE、Apktool、JADX、Git 和 Gradle；不并入源仓库。此机器的忽略文件 `.local-tools.json` 指向这些工具，所以在该目录可以直接执行维护命令。迁移到其他机器后，请设置自己的 `JAVA_HOME` 并运行 bootstrap，不要提交本机路径。

## CI

`.github/workflows/verify.yml` 验证 Python 工具、恢复语料、Java 核心与 JAR；`rebuild-apk.yml` 可手动触发未签名 APK 构建。上传产物保留 7 天，不签名、不创建公开 release。GitHub 的工作流尚未在远程运行；本地已执行的结果见 `docs/VALIDATION.md`。
