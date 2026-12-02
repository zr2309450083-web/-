# 反编译阅读稿

`java/` 仅保留应用业务包。205 个文件由 JADX 1.5.7 从 classes2.dex 自动生成，包含 977 个 DEX 业务类的合并阅读视图；内部类和合成类不会与文件数一一对应。

这些文件不参与构建。Kotlin/Compose 代码中包含重复方法、编译器状态机与失败方法。未恢复的方法和文件哈希见 `../evidence/java-recovery.json`。需要准确指令时查看 `../rebuild/apktool/smali_classes2/`。新的可维护实现放在 `../core/`，并记录来源与行为测试。

JADX 注释中本机绝对输入路径已替换成 classes2.dex；其他代码未人为“修好”以掩盖恢复局限。
