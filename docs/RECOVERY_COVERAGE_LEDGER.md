# MajsoulMax Hook 0.9.8：第 3–5 工作日来源／覆盖／缺口台账

> 生成日期：2026-12-03。此文档记录本阶段的只读核验结果，不把反编译阅读稿当作生产源码，也不声明运行等价。

## 1. 来源纪律与仓库边界

| 项目 | 结论 |
|---|---|
| 唯一恢复本源 | `E:\\浏览器下载\\MajsoulMax-Hook-0.9.8-arm64-v8a.apk`，102,878,403 bytes，SHA-256 `749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`；本阶段重新计算一致，原文件只读。 |
| 测试包 | `input/MajsoulMax-Hook-0.9.8-test-installable.apk`，SHA-256 `5802af5d15bd2650ed0844c0b010fe3bb330aa2055bfc52346c70cae320e0c1c`；只作历史阅读资料来源，不能替代原始 APK。 |
| 唯一维护线 | `recovery-v0.9.8`，本阶段审计基线 HEAD `c7ad57fa6d5fe223643faf9b3a365a0a5eb751e6`。 |
| 工作树快照 | 阶段开始时工作树干净；收尾复核时仅本阶段五个未跟踪新增文件，无已跟踪文件改动或已暂存改动。 |
| 分支与远端 | `decompiled-v0.9.8` 本地和远端均不存在；本阶段没有重建它，也没有触碰 Release 或其他远端对象。 |
| 当前 Gradle 形态 | 只有 `:core`；Android `:app` 尚未建立，属于后续第 6–10 工作日维护工程阶段。 |

机器可读同一记录见 [`recovery-coverage-ledger.json`](../evidence/recovery-coverage-ledger.json)。输入和基线证据见 [`apk-inventory.json`](../evidence/apk-inventory.json) 与 [`input/dex-extraction.json`](../../input/dex-extraction.json)。

## 2. 原始 APK 清单

原始 APK 有 147 个 ZIP 成员：3 个主 DEX、25 个 `assets/`、7 个 `lib/` 成员、47 个 `res/` 成员、1 个 `resources.arsc`、54 个 `META-INF/` 成员、9 个其他成员和 1 个 Manifest。三个主 DEX 的原始字节 SHA-256、大小与类描述符集合指纹如下：

| ZIP 成员 | 大小 | 原始 DEX SHA-256 | 类数 | 应用包类数 | 描述符集合 SHA-256 |
|---|---:|---|---:|---:|---|
| `classes.dex` | 32,337,316 | `d99ca9231ceb1b962dd7ac7a0d21d795c1b92be75f5ba0a872808a92a9acaddf` | 17,542 | 0 | `ca1f73e4b31fa7d2e9579a84d779f3b75cad2443db0f69e0de9db3b7b81d3ac2` |
| `classes2.dex` | 9,715,152 | `69a5e1db01db3d2f99ed3d9f2e4e9ccee9dac5dfd01a94125b445226b3b5623f` | 8,103 | 977 | `7136bbde3d70d0cb1d7811d480d0b90dc0996dd06e307eff96049ace8f51f00f` |
| `classes3.dex` | 7,836,520 | `f84d97d7888fdc3dfc3d71448d3517a8420355c60d9bd41bf36549d1d5f41b67` | 7,629 | 0 | `4d88b8ec31c918aa5f5d8e9f894252f4590d3a20ea1e0eb6cd6e755d4adf33a5` |
| **合计** | 49,888,988 | — | **33,274** | **977** | — |

> 原始 DEX 字节哈希和排序后的类描述符集合指纹是两种不同证据，不能混用。

## 3. 覆盖结果

### 3.1 DEX 与 Smali：描述符级覆盖已闭合

本阶段从只读原始 APK 重新解析 33,274 个 DEX 类描述符，并与当前 `rebuild/apktool/smali*` 中的 `.class` 描述符逐项比较：

- `smali` 17,542 个、`smali_classes2` 8,103 个、`smali_classes3` 7,629 个 `.smali` 文件，共 33,274 个。
- 原始 APK 描述符缺失 0、恢复树额外描述符 0、重复描述符 0、无 `.class` 或不可读文件 0。
- `com/yefeng/majmax/hookprobe` 的 977 个业务类全部位于 `smali_classes2`，与 `classes2.dex` 的应用类清单一致。
- 历史两条重建路径也记录了三个 DEX 的类数、全体描述符指纹和业务包描述符集合均匹配：[`rebuild-verification.json`](../evidence/rebuild-verification.json) 与 [`wrapper-build-verification.json`](../evidence/wrapper-build-verification.json)。

**边界：**这证明类描述符覆盖，不证明字段、方法体、DEX 指令逐字节相同，也不证明运行时行为等价；历史 APK 检查也只比较指定成员，不是全 ZIP 字节复现。

### 3.2 Assets、Lua 与 Xposed 元数据：成员哈希已闭合

原始 APK 的 25 个 `assets/` 成员全部在 `rebuild/apktool/assets/` 找到并 SHA-256 相等。三个 Lua 文件均在该 25 项内：

- `assets/liqi_config/ui/MajsoulMaxAutoDiscard.lua`
- `assets/liqi_config/ui/MajsoulMaxNaming.lua`
- `assets/liqi_config/ui/MajsoulMaxSettings.lua`

这 25 项与 `lib/` 下 7 项共同组成 `source-verification.log` 记录的 32 个二进制／资产基线条目；重建比较另外纳入 4 个 Xposed 元数据条目，共 36 项且无 mismatch。Lua 文本已经按原始成员恢复，但尚未完成 Lua 业务语义测试。

### 3.3 原生库：`lib/` 成员哈希闭合，源代码缺口保留

原始 APK `lib/arm64-v8a/` 的 7 个 `.so` 均已恢复且字节哈希相等：四个目标库以及 AndroidX／ONNX Runtime 相关库。`assets/lspatch/so/` 另有 4 个不同 ABI 的 `liblspatch.so`，它们属于 assets 哈希覆盖，但不在 `native-report.json` 的 `lib/` ELF 静态分析范围内。

静态报告对 `lib/` 下 7 个 ELF 全部解析成功（ELF64/AArch64、无解析错误）；四个目标库未发现非空 DWARF 或 build-id。预编译 `.so` 是恢复／构建依赖，不是 Rust/C++ 源码，不能据此补出原始 Cargo/CMake 工程。

### 3.4 资源、Manifest 与 `resources.arsc`：路径映射和 NinePatch 标记已闭合，内容语义仍有边界

Apktool 解码目录中 `res/` 有 147 个文件，而原 APK 有 47 个 `res/*` ZIP 成员；它们是 ZIP 成员和解码资源树，不可按文件数直接计算覆盖率。本阶段用原始 `resources.arsc` 的 ID/type/name/config/path 将 **47/47 个原始成员唯一映射**到解码树：283 个唯一资源 ID 与 `public.xml` 的 type/name **283/283 相符**；资源表有 7,533 个配置 entry、97 种不同配置和 47 个文件路径记录，没有缺失或歧义映射。原 `resources.arsc` SHA-256 为 `458c9596a35c36825091fbb1e56e417eb0588c5f6d827ae0bfd5f6a2d47bf35e`，与 APK 清单一致。

19 个 PNG/WebP 成员中，7 个普通图像与解码文件 SHA-256 相同；其余 12 个 NinePatch 原文件与解码 PNG 的整体哈希不同，但已对内容结构作进一步核验：

- mdpi 4 张由 8×8 解码为 10×10，hdpi 4 张由 12×12 解码为 14×14，xhdpi 4 张由 16×16 解码为 18×18。
- 去掉解码图四周 1 像素标记边框后，12/12 的内部 RGBA 像素与 APK 原图逐字节相同；没有缩放。
- 12/12 的 `npTc` x/y 伸缩分割与解码图边框标记一致；padding 也一致（本组均为 0）；边框只含透明或黑色合法标记。
- 原图与解码图共 24 个 PNG 的 CRC 均有效。

所以不能再把 12 个 NinePatch 列为“映射不明”或“像素内容缺失”；但**没有**证明 Apktool 重编译后的 `npTc`/`npOl` chunk 字节一致，也没有重建后运行 Android 资源渲染测试。解码会增加标记边框并转换 chunk/IDAT 表示，不能说只是文件末端多出边框。

另有 28 个编译态 XML 资源都已准确映射到解码文件，包括 `res/color/vector_tint_color.xml` 与 `res/color/vector_tint_theme_color.xml`；二进制 XML→文本 XML 的节点、typed value、框架引用尚未归一化比较，因此不声明内容语义等价。`resources.arsc` 已用于 ID/name/config/path 映射，但尚未核对所有 simple values、complex/bag values、style 等到解码 `values*/*.xml` 的内容一致性。`AndroidManifest.xml` 已解码存在且保留包名 `com.yefeng.majmax.hookprobe`；二进制与文本 XML 不作原始字节相等声明。

可复现的逐成员映射及 NinePatch 检查结果见 [`resource-verification.json`](../evidence/resource-verification.json) 和对应验证工具。历史 36 项 APK 重建哈希比较不包括这 47 项 `res/*` 和整个 `resources.arsc`，仍不证明资源重编译字节相等或 Android 运行时语义。

## 4. 阅读稿来源隔离

[`java-recovery.json`](../evidence/java-recovery.json) 记录 JADX 1.5.7 对 `classes2.dex` 生成 205 个 Java 阅读文件，其中 8 个文件有 19 个 `Method not decompiled`，并标记 `reference_only: true`。虽然该 JSON 未记录 APK SHA 或输入 DEX SHA，现已找到指向原始 APK 的历史命令链：转录记录当时直接打开指定原始 APK、从 ZIP 读取 `classes2.dex` 到临时缓存，再把该缓存文件交给 JADX；同一时期 [`jadx.log`](../evidence/jadx.log) 记录的 JADX 输入路径亦是该缓存路径。可查看[历史执行记录](../../../.dsh/handoffs/handoff-2026-12-02T08-03-55-913Z-18296c1b.transcript.md#L1680-L1685)。

输出完整性也已复核：当前 205 份 `reference/java/` 文件 SHA-256 全部匹配 `java-recovery.json`，报告与 `snapshot` 及 [`repository.zip`](../../../majsoulmax-reverse/repository.zip) 中报告的 JSON 语义一致；归档内 205 份源码也均与该报告记录的文件哈希相符。因此，现存 205 份阅读稿有历史记录指向**原始 APK**，但仍不能标为“输入哈希机器验证完成”：当时的临时 DEX/JADX 缓存已清理，`java-recovery.json` 没有保存原 APK 和 `classes2.dex` 哈希，当前无法对当时实际交给 JADX 的字节重算哈希。

必须与另一条独立链区分：[`input/dex-extraction.json`](../../input/dex-extraction.json) 记录测试 APK SHA `5802af5d…` 和其 `classes2.dex` SHA `58c688e9…`；[`jadx-structured.json`](../../delivery/evidence/jadx-structured.json) 用该 DEX 哈希生成 **975 个**第二轮输出。它不是当前 205 文件 `reference/java/` 阅读稿的来源证据。生产迁移时两者都只作参考，逐个功能仍需回到原始 APK Smali，记录类/方法路径、行为测试和审查状态。

## 5. 缺口与后续顺序

先完成本阶段五个新增文件的收尾复核，并按用户明确指令决定是否本地提交：[`RECOVERY_COVERAGE_LEDGER.md`](RECOVERY_COVERAGE_LEDGER.md)、[`recovery-coverage-ledger.json`](../evidence/recovery-coverage-ledger.json)、[`resource-verification.json`](../evidence/resource-verification.json)、[`test_verify_resources.py`](../tests/test_verify_resources.py)、[`verify_resources.py`](../tools/verify_resources.py)。它们共同保存人工台账、机器台账、资源证据、验证工具与回归测试，应作为同一审计检查点纳入版本控制。

下列内容是保留缺口与后续工作清单，不表示已获准自动开始资源补核或 `:app` 工程化；推送远端也仍须用户明确指令。

1. **资源内容回归**：补 XML 二进制到文本的结构归一化，核对 `resources.arsc` 全部 simple/complex values；再核对 NinePatch 重编译 chunk 和 Android 渲染。路径、NinePatch 内部像素及 stretch/padding 已有结构证据，不再重复做文件名猜测。
2. **阅读稿输入哈希**：当前历史命令链指向原始 APK，但临时 DEX 已删除，无法补算当时输入哈希。保留“历史来源指向原始 APK、hash link 未闭合”的状态；后续应从原始 APK 重新生成带输入哈希的新阅读稿，不要篡改旧来源记录。
3. **生产工程**：按原计划进入第 6–10 工作日，保持 `recovery-v0.9.8` 单一维护线，新增 Android `:app` 并与 `:core` 形成唯一正式构建入口。
4. **JNI 与运行验证**：在不伪造 Rust/C++ 源码的前提下，逐项记录 JNI 契约、预编译库 ABI、Android/Xposed/游戏内测试与回退办法。
5. **发布闭环**：正式工程构建完成后再处理 zipalign、签名和安装验证；当前历史重建 APK 未签名、未 zipalign，不能视为可安装发布包。

## 6. 证据与限制总表

- 原始输入与 DEX 清单：[`apk-inventory.json`](../evidence/apk-inventory.json)。
- 资产／原生／Xposed 成员校验：[`source-verification.log`](../evidence/source-verification.log)、[`rebuild-verification.json`](../evidence/rebuild-verification.json)。
- 原生 ELF 静态报告：[`native-report.json`](../evidence/native-report.json)、[`NATIVE_RECOVERY.md`](NATIVE_RECOVERY.md)。
- 方法与边界：[`RECOVERY.md`](RECOVERY.md)、[`VALIDATION.md`](VALIDATION.md)。
- 本阶段机器台账：[`recovery-coverage-ledger.json`](../evidence/recovery-coverage-ledger.json)。

本阶段没有运行新的反编译、构建、安装或设备测试；本阶段新产生的是基于 primary APK 的只读复核结果和台账，不把历史验证日志冒充为本轮重跑结果。
