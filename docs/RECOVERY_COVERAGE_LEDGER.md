# MajsoulMax Hook 0.9.8：第 3–5 工作日来源／覆盖／缺口台账

> 生成日期：2026-12-03。此文档记录本阶段的只读核验结果，不把反编译阅读稿当作生产源码，也不声明运行等价。

## 1. 来源纪律与仓库边界

| 项目 | 结论 |
|---|---|
| 唯一恢复本源 | `E:\\浏览器下载\\MajsoulMax-Hook-0.9.8-arm64-v8a.apk`，102,878,403 bytes，SHA-256 `749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`；本阶段重新计算一致，原文件只读。 |
| 测试包 | `input/MajsoulMax-Hook-0.9.8-test-installable.apk`，SHA-256 `5802af5d15bd2650ed0844c0b010fe3bb330aa2055bfc52346c70cae320e0c1c`；只作历史阅读资料来源，不能替代原始 APK。 |
| 唯一维护线 | `recovery-v0.9.8`；最初审计基线为 `c7ad57fa6d5fe223643faf9b3a365a0a5eb751e6`，五文件审计已本地提交 `c88a5a9ac1d6305c0e438b8c0bb0350e55fded9a`；上一批资源补核已按用户选择本地提交 `b07d8273217cff7e85c295c9ab141ac88c6a6ebf`。 |
| 本轮提交记录 | 本提交收录已验证的 values/Manifest 比较器、报告、台账和回归测试；提交前 HEAD 为 `b07d827`，origin 跟踪引用为 `c7ad57f`，本地领先 2。本次仅在本地提交，未推送。 |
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

### 3.4 资源与 Manifest：显式静态值、身份与组合表示核验已闭合

Apktool 解码目录中 `res/` 有 147 个文件，而原 APK 有 47 个 `res/*` ZIP 成员；它们是 ZIP 成员和解码资源树，不可按文件数直接计算覆盖率。本阶段用原始 `resources.arsc` 的 ID/type/name/config/path 将 **47/47 个原始成员唯一映射**到解码树：283 个唯一资源 ID 与 `public.xml` 的 type/name **283/283 相符**；资源表有 7,533 个配置 entry、97 种不同配置和 47 个文件路径记录，没有缺失或歧义映射。原 `resources.arsc` SHA-256 为 `458c9596a35c36825091fbb1e56e417eb0588c5f6d827ae0bfd5f6a2d47bf35e`，与 APK 清单一致。

19 个 PNG/WebP 成员中，7 个普通图像与解码文件 SHA-256 相同；其余 12 个 NinePatch 原文件与解码 PNG 的整体哈希不同，但已对内容结构作进一步核验：

- mdpi 4 张由 8×8 解码为 10×10，hdpi 4 张由 12×12 解码为 14×14，xhdpi 4 张由 16×16 解码为 18×18。
- 去掉解码图四周 1 像素标记边框后，12/12 的内部 RGBA 像素与 APK 原图逐字节相同；没有缩放。
- 12/12 的 `npTc` x/y 伸缩分割与解码图边框标记一致；padding 也一致（本组均为 0）；边框只含透明或黑色合法标记。
- 原图与解码图共 24 个 PNG 的 CRC 均有效。

所以不能再把 12 个 NinePatch 列为“映射不明”或“像素内容缺失”；但**没有**证明 Apktool 重编译后的 `npTc`/`npOl` chunk 字节一致，也没有重建后运行 Android 资源渲染测试。解码会增加标记边框并转换 chunk/IDAT 表示，不能说只是文件末端多出边框。

本轮对全部 **28/28 个编译态 `res/*.xml`** 重新比较了节点和顺序、namespace URI、属性 resource-map 的独立名称/ID、typed 值、精确字符串和 float32 数值，共 **253 个属性**通过限定静态范围的归一化。其中 **244 个具有 compiled resource ID 的属性**完成独立身份检查；另 **9 个无 compiled ID 的非 Android 属性**按 namespace/local name 字面值比较，未冒充 ID 检查。`id/class/style` 的特殊索引另有 **219 项检查**全部匹配。每个 XML 的原始/解码 SHA-256、每个属性的原始 type/data、名称 resource ID、解码文本和比较状态均保存在 [`resource-verification.json`](../evidence/resource-verification.json) 的 `xml_normalization.checks`。此处的 28/28 只指这些检查，不包括 Manifest、解码 values、资源表继承或 Android 运行语义。

归一化修正包括：gravity 的 `start/end` 相对方向位与各 flag 按位 OR（`start|center=0x00800013`、`end|top=0x00800035`）；编译态 visibility 枚举为 `0/1/2`，不能混入 View 运行时常量 `0/4/8`；tileMode 的 repeat 为 `1`；fraction 从比例转换为 `%/%p` 文本；唯一 `@null` 对应原始 `TYPE_REFERENCE/data=0`，与 `TYPE_NULL` 的 undefined/empty 标记区分。字符串内部空白保持不变，未知 enum/flag 或框架引用不能判等。

有限框架身份表现在共 **114 个 ID/type/name**，其中 **102 个 attr**；本轮新增的 57 个身份逐项独立匹配固定 `android-15.0.0_r1` 的 [AOSP public-final.xml](https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/core/res/res/values/public-final.xml)，未加入隐藏符号。Manifest 的 screenOrientation 枚举和三组已观测 flag 来自同版本 [attrs_manifest.xml](https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android-15.0.0_r1/core/res/res/values/attrs_manifest.xml)；attr format ABI 来自 ResourceTypes.h（`float=0x20`、`dimension=0x40`）。来源 URL、revision、原始响应字节数与 SHA-256 保存在报告的 `xml_normalization.framework_symbol_source`。这些证据核准符号身份和有限字值，没有加载设备 framework-res 实际值。

资源表完整保留 **7,533 variants = 7,498 simple + 35 complex**；35 complex 含 18 attr、17 style，共 46 个 map，合计 **7,544 typed payload**。原始 type/data、字符串/数值、bag parent、有序 map、entry 字摘要/偏移和共享配置索引仍保存在 `resource_table.value_evidence`。global string pool 有 6,048 strings、0 个 styled entries，无未处理 package chunk。

新增比较器读取并哈希 **100 个 values XML、91 个 values 目录**，将全部 **7,486 个非文件 variant（7,451 simple + 35 bag，共 7,497 typed payload）**按 ID/type/name 和配置 profile 逐项对照，结果 **7,486 equal、0 different、0 unresolved、0 source issues**。另外 **47 个文件 variant 明确标为 `excluded_file`**，与现有文件映射的 ID/config 集合严格相等，由图像／编译 XML 检查分别覆盖，未将它们误计为 values 缺失。所有 values 声明也反向核对，额外、重复、未知配置／语法／引用均不能通过。attr 格式位、enum/flag 的 map 名称、数值、style parent 与有序 item 均有检查；不对继承或 framework 实际值求值。

Manifest 原件 **53 节点、102 属性**；解码 XML 本身 **52 节点、98 属性**。缺失的 versionCode、versionName、minSdkVersion、targetSdkVersion 四项来自已存在的 [apktool.yml](../rebuild/apktool/apktool.yml) scalar，仅在内存重建并记录字段来源；已有 XML 字段不覆盖。**解码 XML＋这四个侧车 scalar 的组合表示**与原始 Manifest 的有序树、namespace、typed 值、**99 个 compiled 属性身份**及特殊索引核验通过；另 **3 个无 compiled ID 的属性**按名称和文本比较。不能把这一结论改写为“解码 XML 单独包含全部字段”或“二进制字节相等”。

报告 schema v3 的 `values_comparison`、`manifest_comparison` 保存逐项结果及输入哈希；`all_non_file_table_variants_verified_against_values_xml=true` 明确表示全部非文件值覆盖。较宽的 `all_resource_table_values_and_bags_verified_against_decoded_values=true` 包含上述文件资源的单独映射检查，**不表示 7,533 项全都来自 values XML，也不表示 style 继承、framework 值、资源重编译或 Android 运行等价**。这些边界继续显式保留为 false／未求值。

可复现的逐成员映射及 NinePatch 检查结果见 [`resource-verification.json`](../evidence/resource-verification.json) 和对应验证工具。历史 36 项 APK 重建哈希比较不包括这 47 项 `res/*` 和整个 `resources.arsc`，仍不证明资源重编译字节相等或 Android 运行时语义。

## 4. 阅读稿来源隔离

[`java-recovery.json`](../evidence/java-recovery.json) 记录 JADX 1.5.7 对 `classes2.dex` 生成 205 个 Java 阅读文件，其中 8 个文件有 19 个 `Method not decompiled`，并标记 `reference_only: true`。虽然该 JSON 未记录 APK SHA 或输入 DEX SHA，现已找到指向原始 APK 的历史命令链：转录记录当时直接打开指定原始 APK、从 ZIP 读取 `classes2.dex` 到临时缓存，再把该缓存文件交给 JADX；同一时期 [`jadx.log`](../evidence/jadx.log) 记录的 JADX 输入路径亦是该缓存路径。可查看[历史执行记录](../../../.dsh/handoffs/handoff-2026-12-02T08-03-55-913Z-18296c1b.transcript.md#L1680-L1685)。

输出完整性也已复核：当前 205 份 `reference/java/` 文件 SHA-256 全部匹配 `java-recovery.json`，报告与 `snapshot` 及 [`repository.zip`](../../../majsoulmax-reverse/repository.zip) 中报告的 JSON 语义一致；归档内 205 份源码也均与该报告记录的文件哈希相符。因此，现存 205 份阅读稿有历史记录指向**原始 APK**，但仍不能标为“输入哈希机器验证完成”：当时的临时 DEX/JADX 缓存已清理，`java-recovery.json` 没有保存原 APK 和 `classes2.dex` 哈希，当前无法对当时实际交给 JADX 的字节重算哈希。

必须与另一条独立链区分：[`input/dex-extraction.json`](../../input/dex-extraction.json) 记录测试 APK SHA `5802af5d…` 和其 `classes2.dex` SHA `58c688e9…`；[`jadx-structured.json`](../../delivery/evidence/jadx-structured.json) 用该 DEX 哈希生成 **975 个**第二轮输出。它不是当前 205 文件 `reference/java/` 阅读稿的来源证据。生产迁移时两者都只作参考，逐个功能仍需回到原始 APK Smali，记录类/方法路径、行为测试和审查状态。

## 5. 缺口与后续顺序

前两批已分别本地提交 `c88a5a9`、`b07d827`。本轮新增 [values 比较器](../tools/compare_values.py)和 [Manifest 比较器](../tools/verify_manifest.py)，接入[主验证器](../tools/verify_resources.py)，更新[机器台账](../evidence/recovery-coverage-ledger.json)、[静态报告](../evidence/resource-verification.json)及对应回归／报告合约测试；上述成果经用户授权，随本提交记录在本地。

按原四阶段口径，本轮完成第二阶段“全量恢复”中剩余的**静态来源、覆盖和缺口落账核验**；这项验收允许明确保留无法还原的源码／历史哈希与运行行为缺口，不能据此声称整个工程或后续生产迁移完成。本轮仅作本地提交，没有 push，也未开始或 build `:app`；第三、第四阶段仍需按用户后续指令推进。

1. **静态资源验收边界**：28 个编译 res XML、全部非文件 values/bags 和 Manifest 组合表示已核验。框架实际值、style 继承、NinePatch 重编译 chunk、Android/Xposed/游戏内运行行为继续列为后续边界，不无限扩展本轮核验范围。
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

本机系统 `python` 入口不可用，本轮实际使用 DSH 内置 Python 3.12.14 与 Pillow 12.3.0；复现时将下列 `python` 替换为有效解释器。机器台账中的报告互链 SHA-256 按 UTF-8/LF 归一化文本计算，避免 Git 的 CRLF checkout 影响互链；APK、成员与原始二进制字段仍按原始 bytes 哈希。

本轮运行 `python -B -m unittest discover -s tests -p 'test_*.py' -v`，**175 项通过**，包括新增 values 比较器 **33 项**、Manifest 比较器 **22 项**、框架来源／身份 **8 项**和新版报告合约 **9 项**；`git diff --check` 通过。负向用例检查已知差异优先失败、47 文件资源排除、未知框架引用／map identity、format bits、配置映射、Manifest／侧车冲突和输入运行中变化；旧图像与 compiled XML parser 测试继续通过。

指定 primary APK 的 SHA-256 在读取前后仍为 `749d9ee404629bc2556ab7ab932a23b57dbf9a9970226e5304a2e60d8e48a34f`；本轮读取的 **102 个 values／Manifest／侧车输入**及 47 个映射文件均有运行前后哈希复核，values 文件集合也未改变。原 Manifest 成员另与 APK 清单的大小／哈希一致。没有提取原 APK 成员落盘，没有运行新的反编译、构建、安装或设备测试。schema v3 保留旧成员、public ID、图像／NinePatch 检查，并新增 values／Manifest 组合检查及其静态边界；报告互链 SHA-256 已按 UTF-8/LF 重算。
