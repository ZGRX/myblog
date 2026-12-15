# 苦杏仁味的情书

我的个人博客，用 [Hugo](https://gohugo.io/) + [PaperMod](https://github.com/adityatelange/hugo-PaperMod) 主题搭建，部署在 Cloudflare Workers 上。

🔗 **https://myblog.zgrx.workers.dev/**

## 目录结构

```
myblog/
├── hugo.toml           # 站点配置：网址、标题、首页简介、菜单
├── content/            # 所有内容
│   ├── archives.md     # 归档页
│   ├── search.md       # 搜索页
│   └── posts/          # 文章
│       ├── hello.md                # 单文件文章（无图）
│       └── kaoyan-6-days/          # 带图片的文章（page bundle）
│           ├── index.md
│           └── img1.webp
├── archetypes/         # hugo new 新建文章用的模板
├── static/             # 原样复制到网站根目录的文件（favicon 等）
├── layouts/  assets/   # 覆盖主题模板 / 样式时用，按主题里的同名路径放
├── themes/PaperMod/    # 主题（git submodule，不要直接改）
├── build.sh            # Cloudflare 构建脚本
└── wrangler.jsonc      # Cloudflare Workers 配置
```

## 本地运行

需要先装 Hugo（版本 0.172.2，macOS 用 `brew install hugo`）。

第一次克隆仓库时要带上主题子模块：

```bash
git clone --recurse-submodules https://github.com/ZGRX/myblog.git
```

如果已经克隆了但 `themes/PaperMod` 是空的：

```bash
git submodule update --init --recursive
```

启动本地预览（包含草稿），浏览器打开 http://localhost:1313 ，保存文件后页面会自动刷新：

```bash
hugo server --buildDrafts
```

## 写文章

**没有图片的文章：**

```bash
hugo new posts/文章英文名.md
```

**带图片的文章**：建一个文件夹，正文叫 `index.md`，图片放在同一个文件夹里：

```bash
hugo new posts/文章英文名/index.md
```

正文里直接用文件名引用图片：`![图片说明](photo.jpg)`。

文章开头的 front matter 示例：

```toml
+++
title = '文章标题'
date = '2026-12-15T10:00:00+08:00'
draft = false
tags = ['标签1', '标签2']
+++
```

文件名（或文件夹名）就是网址的最后一段，建议用英文或拼音，比如 `posts/kaoyan-6-days/` → `/posts/kaoyan-6-days/`。

## 发布

确认文章的 `draft = false`，然后推送：

```bash
git add -A
git commit -m "新文章：xxx"
git push
```

Cloudflare 会自动构建，一两分钟后网站就更新了。

## 部署说明

- 平台：Cloudflare Workers（Workers & Pages → 从 GitHub 仓库导入）
- 构建命令：`bash build.sh`
  - 拉取主题子模块；如果构建环境里没有 Hugo 0.172.2，会自动下载这个版本
  - 输出到 `public/`（不进 git，在 `.gitignore` 里）
- 部署命令：`npx wrangler deploy`（读取 `wrangler.jsonc`，把 `public/` 发布为静态网站）
- Workers 项目名必须和 `wrangler.jsonc` 里的 `name`（`myblog`）一致

**换网址时**（改 Cloudflare 子域名或绑定自己的域名），要同步修改 `hugo.toml` 里的 `baseURL`，否则 RSS 和部分链接会指向旧地址。

## 常见问题

| 现象 | 原因 / 解决 |
|---|---|
| 文章本地能看到，线上没有 | `draft = true`，改成 `false` |
| 文章本地和线上都不显示 | `date` 晚于当前时间，Hugo 不发布"未来"的文章；把时间改早 |
| 页面没有样式 / 报找不到主题 | 主题子模块没拉下来：`git submodule update --init --recursive` |
| 想改主题样式 | 不要改 `themes/PaperMod`，把要改的文件按相同路径复制到根目录的 `layouts/` 或 `assets/` 再改 |
| 更新主题 | `git submodule update --remote themes/PaperMod`，本地预览没问题后再提交 |

## 其他

- `/index.xml`：RSS 订阅地址
- `/index.json`：搜索页用的索引数据
- 从 Telegraph 导入的文章，图片已下载到本地，正文开头注明了原文链接
