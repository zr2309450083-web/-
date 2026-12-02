# 原生库静态分析与恢复边界

## 结论

对 APK 内 `lib/` 下的文件进行了只读 ZIP/ELF 元数据分析，没有安装 APK、解压文件到磁盘、加载或执行其中任何原生二进制。输入 APK 文件名为 `MajsoulMax-Hook-0.9.8-arm64-v8a.apk`，实测 SHA-256 为 `749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`，与给定值一致。

共发现并成功分析 **7 个 ELF**；均为 **ELF64 / AArch64**，没有发现 ELF32，也没有解析错误。目标四库之外的 3 个文件为 AndroidX/ONNX Runtime 相关库。报告逐库列出 section、对外可见的已定义动态符号、`DT_NEEDED`、DWARF 检测结果和可读取到的 GNU build-id。

完整、可复核的机器报告位于 `evidence/native-report.json`。报告仅保存 APK 文件名及包内路径，不保存主机绝对路径或其他用户信息。

## 四个目标库

| 包内路径 | ELF / 架构 | Sections | 导出动态符号数 | `DT_NEEDED` | JNI 导出 | DWARF / build-id |
|---|---|---:|---:|---|---|---|
| `lib/arm64-v8a/libmajsoulai.so` | ELF64 / AArch64 | 25 | 8 | `libdl.so`, `libm.so`, `libc.so` | 未发现 `Java_*` 或 `JNI_OnLoad`/`JNI_OnUnload` | 未发现 DWARF；未发现 build-id |
| `lib/arm64-v8a/libmajsoulai_jni.so` | ELF64 / AArch64 | 24 | 7 | `libmajsoulai.so`, `libm.so`, `libdl.so`, `libc.so` | 7 个 | 未发现 DWARF；未发现 build-id |
| `lib/arm64-v8a/libmajsoulmodder.so` | ELF64 / AArch64 | 25 | 12 | `liblog.so`, `libdl.so`, `libm.so`, `libc.so` | 未发现 `Java_*` 或 `JNI_OnLoad`/`JNI_OnUnload` | 未发现 DWARF；未发现 build-id |
| `lib/arm64-v8a/libmajsoulprobe.so` | ELF64 / AArch64 | 28 | 2006 | `libmajsoulmodder.so`, `liblog.so`, `libdl.so`, `libm.so`, `libc.so` | 8 个 | 未发现 DWARF；未发现 build-id |

“导出动态符号数”是 `.dynsym` 中已定义、绑定为 GLOBAL/WEAK/GNU_UNIQUE、且可外部见到（非 HIDDEN/INTERNAL）的符号数。报告保留每个此类符号的名称、绑定、类型、可见性、值和大小。

### JNI 与 C ABI 名称

`libmajsoulai_jni.so` 的 7 个 JNI 导出为：

- `JNI_OnLoad`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_reset`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_configurePolicy`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_loadMortalPth`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_configureCustomContract`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_frame`
- `Java_com_yefeng_majmax_hookprobe_manager_AiNative_selfTest`

`libmajsoulprobe.so` 检测到 8 个 JNI 导出：

- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeCaptureEndpoint`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeApplyNaming`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeDrawerRecords`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeConfigure`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeAutoResults`
- `JNI_OnLoad`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeAutoCommand`
- `Java_com_yefeng_majmax_hookprobe_ProbeModule_nativeDrawerFlagReader`

`libmajsoulai.so` 导出 8 个未修饰的 C ABI 名称候选：`majmax_ai_frame`、`majmax_ai_load_mortal_pth`、`majmax_ai_register_policy_callbacks`、`majmax_ai_reset`、`majmax_ai_self_test`、`majmax_ai_set_custom_contract`、`majmax_ai_free`、`majmax_ai_set_policy_mask`。

`libmajsoulmodder.so` 导出 12 个未修饰的 C ABI 名称候选：`majmax_modder_process`、`majmax_modder_update_settings`、`majmax_naming_state`、`majmax_capture_configure`、`majmax_capture_set_endpoint`、`majmax_modder_free`、`majmax_modder_get_settings`、`majmax_modder_init`、`majmax_naming_prefix`、`majmax_capture_is_current`、`majmax_modder_forget_connection`、`majmax_naming_original`。

报告也逐一列出 `libmajsoulprobe.so` 的 2006 个动态导出，其中包括大量带 C++ 修饰名的符号。其 32 个未修饰名称候选中有 C++ ABI/runtime 风格名称（例如 `__cxa_*`）；这些名称不能仅凭拼写认定为项目自有接口。分析器将无修饰名称标为“候选”，不会把名称启发式冒充作 ABI 证明。`libmajsoulai_jni.so` 的所有已识别导出均为上述 JNI 命名形式。

### Section 与符号表观察

四个目标库均包含 `.dynsym`、`.dynstr`、`.dynamic`、`.text`、`.rodata`、`.eh_frame` 等常见 section；报告中的 `sections` 字段保留了每个 ELF 的完整 section 清单。`libmajsoulai_jni.so` 和 `libmajsoulprobe.so` 还保留 `.symtab` / `.strtab`；`libmajsoulai.so` 与 `libmajsoulmodder.so` 未观察到这两个 section。保留静态符号表可能提供比动态导出更丰富的符号名称，但不等于保留源代码或行号信息。

## 其他原生库概要

| 包内路径 | ELF / 架构 | Sections | 导出动态符号数 | build-id | DWARF info/types |
|---|---|---:|---:|---|---|
| `lib/arm64-v8a/libandroidx.graphics.path.so` | ELF64 / AArch64 | 24 | 1 | `a7846ae06d6bf6cf63fa7c5e056b5de493c71567` | 无 |
| `lib/arm64-v8a/libonnxruntime.so` | ELF64 / AArch64 | 31 | 15 | `cde4ee2ccabaee8514cda78e3674e97ada02438e` | 无 |
| `lib/arm64-v8a/libonnxruntime4j_jni.so` | ELF64 / AArch64 | 24 | 212 | `95bb8e55301ee1ec4ca05706003c9a34d08bfc13` | 无 |

其依赖列表亦完整记录在 JSON 报告中。四个目标库没有可读取的 GNU build-id note；这表示当前解析到的 section-note 中没有 build-id，不代表能据此确认其构建来源。

## DWARF 检测口径

此分析以 ELF section 表为依据，仅当非空 section 名称**精确匹配已知 DWARF 名称**时才报告 DWARF，例如 `.debug_info`、`.zdebug_info`、`.debug_line`、`.debug_abbrev` 等。只有 `.debug_info` / `.zdebug_info` / `.debug_types` 等实际 info/type section 存在时，`debug_info.debug_info_or_types_present` 才为真。仅仅在任意名称或内容中包含字符串 `.debug` 不会算作 DWARF。`.eh_frame` 是运行时栈展开数据，不单独作为保留 DWARF 调试信息的证据。

这 7 个 ELF 均未发现非空 DWARF section；四个目标库的 `debug_info_or_types_present` 均为 `false`。因此没有源文件/行号级 DWARF 调试信息可供映射。

## 原生恢复边界

编译后的 `.so` 是机器码和链接产物，**不能据此还原原始 Rust/C++ 源码**。符号名、JNI 导出、C ABI 名称、依赖关系、section、build-id 和反汇编结果都不是原始源文件；优化、内联、模板/泛型实例化、宏展开、链接及剥离会改变或丢弃源码结构。即使保留 `.symtab`，没有 DWARF 也无法恢复源码行、原始注释、宏/泛型写法、类型上下文或完整构建工程。

因此本次只交付静态元数据证据和分析工具，没有伪造或生成任何声称是原始 Rust/C++ 的源文件。若未来进行反汇编或伪代码分析，其结果只能作为近似的行为重建材料，应与原作者源码明确区分。

## 复现

在仓库工作目录使用 Python 标准库即可运行，无需安装依赖：

```text
python -m unittest discover -s tests -v
python tools/analyze_native.py <APK路径> --expected-sha256 749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f --output build/native-report.json
```

分析器直接读取 ZIP member 与 ELF bytes；不会将 APK member 解压到磁盘，也不使用 `dlopen`、子进程或 APK 内二进制执行路径。测试通过小型合成 ELF/ZIP fixture 覆盖 ELF32/ELF64、符号/依赖/build-id、DWARF 精确匹配与越界拒绝。
