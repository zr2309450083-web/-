# 贡献与日常维护

## 改动放在哪里

现有应用资源、Lua、配置和 Smali 放在 `rebuild/apktool/`，新恢复并整理的纯 Java 代码放在 `core/`。`reference/java/` 是固定的分析证据，发现错误应在文档中记录，并将经核对的实现放到 core，不要把阅读稿伪装成可编译源码。

修改 Smali 应对照相应类的 Java 阅读稿和调用点；修改 Lua 需保留游戏主线程及错误回退约束。修改目录数据后同步更新 `assets/unlock-catalog/manifest.json` 中的 size 与 SHA-256。`verify --baseline` 检查与原 APK 完全一致的初始资产；有意修改后，可运行常规 `verify` 并记录差异，保留初始 evidence。

## 提交前检查

```sh
python -m unittest discover -s tests -v
python tools/maintain.py verify
python tools/maintain.py test-core
./gradlew :core:check :core:jar
```

改动应用部分还应执行 APK 重建，再在有权限使用的 Android 测试设备上完成实际回归。`compare-apk` 是初始基线比较器；故意更改 assets 或类清单后出现差异是预期现象，必须审查报告，不能直接刷新证据掩盖差异。

## 原生库替换

当前 `.so` 作为固定预编译依赖，哈希被验证。要替换必须同时提交来源、版本、构建方法、接口兼容说明与行为对照测试；不要仅替换二进制后修改哈希。JNI 声明和入口分析见 `docs/NATIVE_RECOVERY.md`。

## Git 与版本

初始基线以本地 Git 提交保存；建议以小提交分别记录资源修改、组件迁移与功能改动。此工程没有配置发布 remote。需要上传 GitHub 时由维护者创建目标仓库、核对组件许可与对应源码状态后再添加 remote。

禁止提交个人签名密钥、口令、账户数据、抓包内容、模型权重与设备诊断日志。原资产中的 `lspatch-signing.p12` 已有上游 NOTICE 明确标记为公开测试密钥，属于原始工具载荷，不能用于应用正式发布签名。
