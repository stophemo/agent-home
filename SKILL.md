---
name: github-release
description: 创建、发布或修订 GitHub Release 时使用，统一 Release 标题、安装说明、macOS Gatekeeper 提示和更新内容结构。Use when preparing, publishing, or editing a GitHub release, release notes, or release assets.
---

# GitHub Release 发布模板

准备、发布或修订 GitHub Release 时使用。先读仓库的发布 workflow、打包脚本和上一版 Release；只向用户确认会影响发布结果的信息。

## Release 标题

统一格式：

```text
{英文应用显示名} {tag}
```

示例：

```text
Woo Todo v0.2.29
CLI-Manager V1.5.3
```

- 应用显示名使用英文，不写中文名；例如 `Woo Todo`，不要写 `无我待办`。
- 版本部分必须与 tag 完全一致，不要重复写 `v`/`V`。
- 新项目统一使用小写 `v` 的 SemVer tag：`v1.2.3`；预发布用 `v1.2.3-beta.1` 并勾选 Pre-release。
- 已有项目如果 tag 使用大写 `V`，标题保持与 tag 一致，不要混用。
- 标题只写英文应用显示名和版本，不加日期、平台、`Release`、`最新版`、`正式版` 等前缀或后缀。

## 发布说明结构

固定三块，顺序不变：

1. `## 安装`：按实际平台列出发布文件、下载链接、一句话安装方式。
2. 平台安装说明（如 `### macOS 安装说明`）：只有该平台有特殊步骤时才保留；未签名或未公证的 macOS 使用下方固定写法。
3. `## 更新内容`：直接写本次变更。是否分小节、用什么小节，由发布 Agent 根据实际内容决定，不套用固定分类。

没有内容的章节直接删除。安装表按实际发布的平台复制行，不预设平台。模板骨架：

````markdown
## 安装

| 平台 | 发布文件 | 说明 |
| --- | --- | --- |
| {平台 · 版本/架构} | [{文件名}](下载链接) | {一句话安装方式} |

### macOS 安装说明

如果已拖入“应用程序”目录，执行：

```bash
xattr -cr "/Applications/App.app"
open "/Applications/App.app"
```

也可以在 Finder 中右键应用图标，选择“打开”，或在“系统设置 → 隐私与安全性”中点击“仍要打开”。

## 更新内容

- 本次变更。
````

## 硬规则

- 安装表由实际资产生成或逐个核对，不凭记忆写文件名和链接。
- Release 标题固定为「英文应用显示名 + tag」，版本部分与 tag 完全一致。
- `### macOS 安装说明` 只在未签名或未公证时出现；已签名且已公证时删除整个章节。
- 更新源仍引用的包不能直接删除；替换同名资产后确认公开 URL 已刷新。
- 没有用户明确确认，不发布、不删除资产、不改 tag。
- tag、安装包文件名、应用内版本号保持一致。

## 发布流程

1. 读仓库 workflow、打包脚本和上一版 Release。
2. 构建并验证安装包：版本、架构、签名、更新包存在。
3. 用真实资产生成安装表，写更新内容。
4. 用户确认后发布；发布后检查下载链接返回 200、更新源指向当前版本。

模板骨架见 `references/release-notes-template.md`。
