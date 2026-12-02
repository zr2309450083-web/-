# 上游源码查找记录

检查日期：2026-12-02。范围仅限公开网页、GitHub raw/codeload 与公开元数据缓存；未登录、未使用凭据、未下载或执行源码，也没有绕过私有仓库访问限制。

## 结论

截至检查时，没有取得可维护的原始源码，也没有找到可确认对应 APK `0.9.8` 的公开源码归档。故当前**没有可提供的确切可取源码地址**。这不证明对应源码从未公开；GitHub 的 404 不能区分仓库已删除、改为私有或其他不可见情形。GitHub API 请求返回 403 rate limit exceeded，也不能用于判断仓库状态。

APK 中的 DEX 仓库 URL，以及 `Mortal-NOTICE` 所述上游 `linyuanjianying/lsp-majsoul-unlock v0.9.3` 和后续适配关系，来自任务方提供的信息，本次没有独立读取 APK 来验证。

**不得用旧 tag、其他项目或反编译产物冒充 `0.9.8` 原始源码。** 缓存中能看到的较旧 YeFeng233 标签最高为 `v0.7.1`；fork 标签列表含 `v0.9.0`、`v0.10.0` 至 `v0.14.2` 等，但没有在返回列表中看到 `v0.9.3`。这些缓存标签不是完整 Git refs，也不含源码，不能证明某版本从未存在，更不能替代 `0.9.8`。

## 证据

- [YeFeng233 仓库页面](https://github.com/YeFeng233/lsp-majsoul-unlock)、[v0.9.8 release](https://github.com/YeFeng233/lsp-majsoul-unlock/releases/tag/v0.9.8)、[main 分支树](https://github.com/YeFeng233/lsp-majsoul-unlock/tree/main)及 [tags 页面](https://github.com/YeFeng233/lsp-majsoul-unlock/tags)本次都返回 HTTP 404。
- [YeFeng233 仓库元数据缓存](https://repos.ecosyste.ms/api/v1/hosts/GitHub/repositories/YeFeng233%2Flsp-majsoul-unlock)返回 HTTP 200，记录其描述为 “MajsoulMax Android LSPosed / Xposed hook module”、默认分支 `main`、Kotlin、仓库大小 6366、6 个 tags，最后同步时间为 2026-09-22。缓存的 [标签列表](https://repos.ecosyste.ms/api/v1/hosts/GitHub/repositories/YeFeng233%2Flsp-majsoul-unlock/tags)列出 `v0.4.4` 至 `v0.7.1` 六个 tag；[release 缓存](https://repos.ecosyste.ms/api/v1/hosts/GitHub/repositories/YeFeng233%2Flsp-majsoul-unlock/releases)列出 `v0.4.4` 至 `v0.7.1` 的更新元数据和 APK 资产，而非源码包。
- [linyuanjianying fork 元数据缓存](https://repos.ecosyste.ms/api/v1/hosts/GitHub/repositories/linyuanjianying%2Flsp-majsoul-unlock)返回 HTTP 200，显示 `fork: true`、来源 `YeFeng233/lsp-majsoul-unlock`、`GPL-3.0`、默认分支 `main`。其 [缓存标签列表](https://repos.ecosyste.ms/api/v1/hosts/GitHub/repositories/linyuanjianying%2Flsp-majsoul-unlock/tags)返回 16 个 tag 元数据，最高列到 `v0.14.2`。但该 fork 的 GitHub 页面、raw README 与 codeload 在本轮均返回 HTTP 404。
- 直接检查的 raw README（YeFeng233 `main`、`master`、`v0.9.8`；linyuanjianying `main`、`v0.14.2`）、codeload（两仓库 main、YeFeng233 `master`、`v0.9.3`、`v0.7.1`、linyuanjianying `v0.14.2`）和 GitHub archive 均未取得源码；逐 URL 状态见 [`upstream-search.json`](../evidence/upstream-search.json)。
- 按 GitCode 镜像命名模式测试的候选地址返回 HTTP 404；Gitee 候选返回 HTTP 405，无法据此确认项目或源码可取。精确地址见 JSON。搜索引擎未找到可核验的本项目源码镜像；Wayback CDX 针对原 GitHub URL 返回空数组 `[]`。Sourcegraph 请求仅确认搜索页面可打开，没有确认到源码结果；grep.app 返回 HTTP 429 安全检查页面。

## 使用与来源限制

ecosyste.ms 只是缓存的仓库及 release 元数据，不是源码镜像。所列下载链接都指向本次返回 404 的 GitHub codeload；不要将这些链接标为成功获取。公开搜索未找到可取源码，不等于已证明不存在其他存档。后续若获得有权提供的源码导出包，应另行记录提供者、版本标识、来源 URL 与文件散列，再评估能否对应 APK；在此之前，源码状态应保持“未取得”。
