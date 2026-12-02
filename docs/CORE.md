# 可维护核心库迁移起点

本模块是在 APK 反编译结果上手工进行的**行为重建**，不是找回的完整原始源码。当前只迁移三个没有 Android 依赖、可由具体指令推导行为的小组件，统一放入 `dev.majmax.recovered.core` 包。生产代码只依赖 Java 标准库，不依赖 Android、Kotlin、Compose 或第三方运行库。

**尚未接回原 APK。** 原 APK 内的 `com.yefeng.majmax.hookprobe.manager` 类仍是原有 DEX/smali 实现；本模块目前不会替换其调用路径，也不构成 Android 应用的原生源码构建。核心库编译或测试成功，只证明该 Java 库能构建并通过下面列出的行为检查，不证明应用已从原生源码编译、安装或通过端到端验证。

## 来源与许可记录

本次交叉核对了 JADX 阅读输出和 apktool 解码的 smali。JADX 文件仅供阅读，其中存在重复 getter、Kotlin metadata、合成桥接方法和不合法的反编译构造器等内容，不能直接视作可维护源码。重建没有复制这些编译产物，也没有推测不存在证据的完整原始类。

应用 GPL 声明的具体证据是 APK 内的 [`assets/licenses/Mortal-NOTICE.txt` 第 6–7 行](../rebuild/apktool/assets/licenses/Mortal-NOTICE.txt#L6)：

> The application repository retains its GPL-3.0 license and includes these
> additional third-party notices and the full Mortal license text.

因此本模块代码头记录 **GPL-3.0** 及原组件全限定名称。该声明未明确 `only` 或 `or-later`，本次不替其作出选择。NOTICE 中的第三方署名和改编说明也不足以确认这些具体 Java/Kotlin 类的完整版权归属；本次不伪造版权人，不把恢复操作者署成原作者。该 NOTICE 还区分 Mortal、Akagi 等第三方许可；它们不应被本核心库的记录覆盖。

### 核对入口

以下路径均可从当前工作区中找到；阅读源码位于仓库外的工具目录，smali 保留在仓库的重建树中。

- `HostLeaseGuard`：JADX [`HostLeaseGuard.java`](../../.recovery-tools/jadx-output/sources/com/yefeng/majmax/hookprobe/manager/HostLeaseGuard.java)，smali [`HostLeaseGuard.smali`](../rebuild/apktool/smali_classes2/com/yefeng/majmax/hookprobe/manager/HostLeaseGuard.smali)。smali 的 `.source` 是 `HostLeaseGuard.java`。
- `HandCoordinateMapper`：JADX [`HandCoordinateMapper.java`](../../.recovery-tools/jadx-output/sources/com/yefeng/majmax/hookprobe/manager/HandCoordinateMapper.java)，smali [`HandCoordinateMapper.smali`](../rebuild/apktool/smali_classes2/com/yefeng/majmax/hookprobe/manager/HandCoordinateMapper.smali) 和 [`HandCoordinateMapper$Mapping.smali`](../rebuild/apktool/smali_classes2/com/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping.smali)。smali 的 `.source` 是 `HandCoordinateMapper.kt`。
- 浮窗状态机：JADX [`FloatingShapeMachine.java`](../../.recovery-tools/jadx-output/sources/com/yefeng/majmax/hookprobe/manager/FloatingShapeMachine.java)、[`FloatingShape.java`](../../.recovery-tools/jadx-output/sources/com/yefeng/majmax/hookprobe/manager/FloatingShape.java)、[`FloatingAction.java`](../../.recovery-tools/jadx-output/sources/com/yefeng/majmax/hookprobe/manager/FloatingAction.java)，smali [`FloatingShapeMachine.smali`](../rebuild/apktool/smali_classes2/com/yefeng/majmax/hookprobe/manager/FloatingShapeMachine.smali)。这些类的 `.source` 是 `AiFloatingStyle.kt`。
- Kotlin 数值边界：APK 自带 [`MathKt__MathJVMKt.smali` 中的 `roundToInt(D)I`](../rebuild/apktool/smali_classes3/kotlin/math/MathKt__MathJVMKt.smali#L1436)。这次依据的是 APK 内的具体实现，而不是自行假定另一版本的 Kotlin 行为。

## 已恢复 API 与确定语义

### HostLeaseGuard

实现：[`HostLeaseGuard.java`](../core/src/main/java/dev/majmax/recovered/core/HostLeaseGuard.java)。

原方法与新 API 均为 `replace(Object): long`、`matches(Object, long): boolean`、`clear(): void`；除包名和参数命名外，不引入新的租约包装类型。

- 初始 owner 为 `null`，generation 为 `0`。
- `replace` 先设置 owner，再让 generation 加一并返回新值。替换成同一个对象、替换成 `null`，都必须递增。
- `matches` 要求当前 owner 非空、以 `==` 比较引用身份，并要求 generation 相同。它不会调用 owner 的 `equals` 或 `hashCode`；两个内容相等但不同的对象不能互换。`null` 与 `null` 也不算匹配。
- `clear` 清空 owner 并加一，即使本来就是空状态也加一。
- 保留 Java `long` 溢出回绕，既不抛溢出异常，也不饱和。generation 不是全局唯一标识；完整回绕周期后的碰撞不在原实现之外额外防护。
- 保留强引用及未同步行为，不承诺线程安全。跨线程使用需由调用方统一同步，不自行加入锁、`volatile` 或原子类改变语义。

### HandCoordinateMapper

实现：[`HandCoordinateMapper.java`](../core/src/main/java/dev/majmax/recovered/core/HandCoordinateMapper.java)。

原方法是 Kotlin 单例 `INSTANCE.isUsable(Mapping)`、`INSTANCE.toLocal(double, double, Mapping)`、`INSTANCE.toLocalPx(double, double, Mapping)`；新 API 保留方法名，改成 Java 静态方法。

原 `Mapping` 构造参数顺序保留。字段/访问器对应关系为：`sourceW/getSourceW` → `sourceWidth/sourceWidth()`，`sourceH/getSourceH` → `sourceHeight/sourceHeight()`，`viewportW/getViewportW` → `viewportWidth/viewportWidth()`，`viewportH/getViewportH` → `viewportHeight/viewportHeight()`；`viewportLeft`、`viewportTop`、`frameOriginX`、`frameOriginY` 名称保留，但访问器使用 record 风格。构造器不提前拒绝无效尺寸。

原返回类型为可空 `Pair<Double, Double>` / `Pair<Integer, Integer>`；新类型为可空的 `LocalPoint(double x, double y)` / `LocalPixel(int x, int y)` record，避免 Kotlin 依赖和 first/second 歧义。`Mapping` 也改为 record，保留不可变值对象的用途，不保留 Kotlin `copy`、`componentN`、`copy$default` 或它们的 ABI。record 的字符串形式与 Kotlin data class/Pair 不同，不承诺反射、序列化、字符串快照或散列值的跨实现兼容。

确定语义如下：

1. `isUsable` 只要求 source/viewport 的四个宽高全部严格大于零；负偏移、极大偏移不影响可用性。参数为 `null` 时仍抛 `NullPointerException`，由标准库 `Objects.requireNonNull` 实现，异常文案/栈不同于 Kotlin Intrinsics，不作兼容承诺。
2. 无效 mapping 使两种映射返回 `null`，包括输入坐标为 NaN/无穷的情况；不会先对无效 mapping 做舍入。
3. 不把 normalized 坐标限制到 `[0,1]`，不裁到 viewport 或 frame。按每轴的指令顺序执行：`((normalized * sourceSize) * (viewportSize / (double) sourceSize) + viewportOffset) - frameOrigin`。不可把 sourceSize 代数约掉；该顺序会影响浮点舍入、次正规数及中间乘法溢出。
4. viewportOffset 与 frameOrigin 分别先转成 `double` 再参与运算，不能先做可能溢出的 `int` 减法。
5. `toLocal` 允许返回 NaN 和无穷；一个轴的 NaN 不污染另一个轴。
6. `toLocalPx` 先舍入 x，再舍入 y。Kotlin `roundToInt(D)` 对 NaN 抛 `IllegalArgumentException("Cannot round NaN value.")`；大于 `Integer.MAX_VALUE`/小于 `Integer.MIN_VALUE` 时饱和，正负无穷也分别饱和。其余值先用 `Math.round(double)` 再转 `int`，恰好一半时向正无穷，例如 `-1.5 → -1`、`-0.5 → 0`、`0.5 → 1`。不能替换成 `Math.rint`、强转截断或未饱和的 `(int) Math.round(...)`。

### FloatingShapeMachine

实现：[`FloatingShapeMachine.java`](../core/src/main/java/dev/majmax/recovered/core/FloatingShapeMachine.java)，辅助枚举为 [`FloatingShape.java`](../core/src/main/java/dev/majmax/recovered/core/FloatingShape.java) 与 [`FloatingAction.java`](../core/src/main/java/dev/majmax/recovered/core/FloatingAction.java)。这两个枚举只是该组件的状态/输入类型，不代表额外迁移的 Android 组件。

原构造器和业务方法保留为可读 Java：无参构造、`FloatingShapeMachine(FloatingShape)`、`apply`、`getShape`、`getTapArmed`、`getIdleDelay`、`getWantsIdleTimer`、`getTucksIntoEdge` 和 `IDLE_STEP_MS`。不保留 Kotlin Companion、默认参数掩码构造器、合成 switch 映射、`$stable`、metadata、EnumEntries 等实现细节。枚举名称和声明顺序保留，但不建议新代码把 ordinal 作为持久化格式。

默认状态是 `CAPSULE`，tapArmed 为 false。公开可达状态的转换规则为：

- `TAP`：`CAPSULE`、`BUBBLE`、`PANEL` 均到 `PANEL`；`PARKED` 到 `CAPSULE`。
- `DRAG`：只有 `PARKED` 到 `BUBBLE`，其余保持。
- `COLLAPSE`：任意状态到 `CAPSULE`。
- `LONG_PRESS`：形状保持，但仍重算 tapArmed。
- `IDLE`：`CAPSULE → BUBBLE → PARKED`，`PANEL` 与 `PARKED` 保持。

每个成功 action 后，tapArmed **只在本次是 `PARKED → CAPSULE` 的 TAP 时为 true**，其他情况清零，不能解释成跨多次事件保留的双击锁存。原 `onTap(PARKED)` 中“已有 tapArmed 则到 PANEL”的分支也保留在实现中；但通过原公开 API 得到的 armed 状态总为 CAPSULE，未凭空增加“直接设置形状/armed”的新 API 使其变成可达。`null` initial/action 抛 `NullPointerException`；被拒绝的 action 不改变状态。

`CAPSULE`/`BUBBLE` 的 idleDelay 为 `3000L` 毫秒，`PANEL`/`PARKED` 为 `null`，wantsIdleTimer 等同于 delay 非空。tucksIntoEdge 始终 false，不能因为名为 PARKED 就擅自改成 true。本库不创建线程、触控识别、动画、Android View 或计时器，只报告计时需求。实例仍未同步。

## 构建与行为测试

构建配置：[`core/build.gradle.kts`](../core/build.gradle.kts)。使用 Gradle `java-library` 插件，source/targetCompatibility 为 Java 17，`JavaCompile.options.release` 为 17，不固定或自动下载某个 JDK toolchain。安装好的 JDK 17 或更新版本均可执行直接编译；运行 Gradle 所需的 JDK 版本还须满足仓库所固定的 Gradle 版本。使用 JDK 21 构建时，核心输出仍以 `--release 17` 编译，而不是把字节码目标升为 21。

从仓库根目录运行（根 settings/wrapper 由仓库维护，不在本次组件迁移范围）：

```powershell
.\gradlew.bat :core:check :core:jar :core:sourcesJar :core:javadoc
```

Linux/macOS 对应：

```sh
./gradlew :core:check :core:jar :core:sourcesJar :core:javadoc
```

[`CoreBehaviorTest.java`](../core/src/test/java/dev/majmax/recovered/core/CoreBehaviorTest.java) 是 `src/test/java` 中可直接运行的 main 类，不用 JUnit，不用可能被 JVM 禁用的 `assert`。检查失败直接抛 `AssertionError`；成功输出 `CoreBehaviorTest: <检查数> checks passed`。Gradle 的 `behaviorTest` 是 `JavaExec`，`check` 依赖该任务；单独运行 `:core:test` 不是执行此 main 测试的替代命令。

无需 Gradle 也可以用已准备的 JDK 直接验证（PowerShell，仓库根目录；`JAVA_HOME` 必须指向一个现有 JDK，无需安装额外库）：

```powershell
$javac = Join-Path $env:JAVA_HOME 'bin/javac.exe'
$java = Join-Path $env:JAVA_HOME 'bin/java.exe'
$classes = 'core/build/manual-check'
New-Item -ItemType Directory -Force -Path $classes | Out-Null
$sources = Get-ChildItem 'core/src/main/java','core/src/test/java' -Recurse -Filter '*.java' |
    ForEach-Object FullName
& $javac --release 17 -encoding UTF-8 -d $classes $sources
if ($LASTEXITCODE -ne 0) { throw 'core compilation failed' }
& $java -cp $classes dev.majmax.recovered.core.CoreBehaviorTest
if ($LASTEXITCODE -ne 0) { throw 'core behavior checks failed' }
```

测试覆盖：租约引用身份、内容相等但引用不同、null、重复替换、重复清除、generation 溢出与固定种子序列；四个尺寸各自的负/零/正边界；不裁剪坐标、双精度偏移运算、中间乘法溢出、次正规数、NaN/无穷、负半数和整数上下限舍入；映射单调性、平移性质与最大半像素舍入误差；全部初始形状/动作组合、空参数状态不变，以及长度不超过五的所有公开状态动作序列。

这些测试是依据反编译证据新写的回归测试，不是原项目找回的测试，也不是运行原 DEX 与新库的差分测试。本模块仍需要未来适配层、调用点迁移、Android 集成测试与端到端验证后，才能进入原应用的实际运行路径。
