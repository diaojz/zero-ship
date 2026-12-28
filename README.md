# Zero Ship · 从零上线

**用 AI 做产品，先有一条主线。**

从想法到上线分成 0 到 8 关，网页和带后台的项目都走这一条线：走到哪了、下一步做什么、哪里由你拍板，都看得见。方向和取舍你来定，写代码、测试、发布交给 AI。

![真实试做：回答三个问题，AI 做出面包店网页，说一句话又改好了](docs/images/demo.gif)

<sub>一次真实试做：开源的 OpenCode + 免费模型。店是虚构的，对话有删减，等待时间已剪掉。</sub>

[快速开始](#快速开始) · [看做出来的网站](https://ship.diaoye.org) · [使用指南](docs/guide.md) · [全程示例](playbook/walkthrough.md) · [更新记录](CHANGELOG.md)

## 快速开始

准备一台 Mac，和一个能操作电脑的 AI：**Claude、Codex、Gemini** 都行，也可以用开源的 **[OpenCode](https://opencode.ai/download)**（自带免费模型）或 **[Qwen Code](https://github.com/QwenLM/qwen-code)**。

**1. 把这句话发给你的 AI：**

```
帮我把 https://github.com/diaojz/zero-ship 克隆到 ~/Documents/zero-ship
```

**2. 用 `zero-ship` 文件夹开一个新会话，说：**

```
先试一下
```

AI 会问你三个问题，然后在你电脑上打开一个网页。不用装别的，也不用注册别的账号。（全新的 Mac 第一次下载时会弹窗装苹果的命令行工具，点「安装」就行。）

喜欢的话，接着说「**开始第 0 关**」，它会带你把正式的项目做到上线。每一步该说什么，它都会告诉你。

> 不知道怎么用文件夹开新会话？看[这张表](docs/guide.md#怎么用一个文件夹开新会话)。

## 有它和没有它，差别很大

![同一份需求：直接让 AI 写，和用 Zero Ship 先挑样子再打磨的对比](docs/images/compare.gif)

<sub>同一份需求、同一个 AI 的两次真实产出，页面里的人和数字是示例。</sub>

| | 直接让 AI 做 | 带上 Zero Ship |
|---|---|---|
| 开头 | 一句话就开写，做完才发现不对 | 先一题一题问清楚，写成一页需求给你确认 |
| 样子 | 看运气，越改越乱 | 先出两三版给你挑，再按 100 分制打磨，80 分才交给你 |
| 过程 | 一口气写一大堆，坏了不知道坏在哪 | 做一块，你验一块，每块都能单独退回去 |
| 隔天再来 | 重新讲一遍 | 说「继续」，从上次的地方接着做 |
| 「做好了」 | AI 说了算 | 要拿出截图、测试结果，你再亲手点一遍 |
| 上线 | 卡在部署 | 带你发布，再配好监控和备份 |
| 下个项目 | 从头教 AI | 你的喜好和踩过的坑都存着，直接用 |

## 亮点

- **知道走到哪了**：0 到 8 关，从装环境到上线维护。进度写在文件里，说「继续」就从上次的地方接着走。
- **知道背后在做什么**：需求、设计、技术方案、测试报告，每一关都留下一份看得懂的文档。
- **关键处由你定**：需求、设计、方案、验收、发布这 5 处，AI 会停下来等你确认。花钱、删除、对外发布，也一定先问。
- **好看是标准，不靠运气**：内置 6 个开源设计库，专治「一看就是 AI 做的」。
- **不挑 AI**：Claude、Codex、Gemini、OpenCode、Qwen Code 读同一套规则，中途换一个也能接着做。
- **东西全是你的**：代码在你的 GitHub，网站在你的 Vercel。Zero Ship 没有服务器，不收集数据。
- **越用越懂你**：每做完一个项目，经验存进你自己的 `my/`，更新也不会覆盖。

需要你拿主意时，你会看到这样一张卡，回个字母就行：

![确认卡示例：AI 给出推荐选项 A 和选项 B，你回复 A，它存档后继续](docs/images/confirm-card.svg)

## 从想法到上线，一共 0 到 8 关

![0 到 8 关的路线，插旗的是需要你确认的关](docs/images/levels-map.webp)

装备 → 想清楚 → 看得见 → 拆得开 → 造出来 → 验得住 → 上线 → 守得住 → 沉淀

三类项目走同一条主线，越往下，方案、安全和测试要做的事越多：

| 章节 | 你想做的 | 会用到什么 | 现在的情况 |
|---|---|---|---|
| 第一章 | 主页、活动页、产品介绍 | 只有页面，不存数据 | 已完整走到上线 |
| 第二章 | 报名表、问卷、留言板 | 加上后端和数据库 | 流程已写好，还没有真实项目完整跑过 |
| 第三章 | 要登录、收款的产品，内部工具 | 再加账号和权限 | 同上 |

第一次建议从第一章开始。想先看看全程会发生什么，读[一个瑜伽馆网页从一句话到上线](playbook/walkthrough.md)（示例）。

**真实案例**：[ship.diaoye.org](https://ship.diaoye.org) 就是用 Zero Ship 从零做到上线的，前后两天，4 个模块。[看它是怎么做出来的](playbook/cases/zero-ship-site.md)。

## 常用的几句话

| 你说 | AI 做 |
|---|---|
| 「先试一下」 | 当场做一个网页给你看 |
| 「我想做一个 ××」 | 建好项目，从第 1 关开始 |
| 「继续」 | 接着上次的进度做 |
| 「这里不好看」「改几个字」 | 问清楚，改好给你看 |
| 「回到昨天那版」 | 说清影响，你确认后退回去 |
| 「上线了然后呢」 | 帮你想先找谁试用、怎么听反馈 |

## 开始前知道这几件事

- 目前支持 Mac。
- 网站默认发布在 Vercel：个人、非商业用途免费，商用每月 20 美元起。
- 访客主要在国内的话，建议绑自己的域名，或者走[国内上线](docs/standards/china-deploy.md)。

费用、安全、怎么撤掉、名词解释，都在[使用指南](docs/guide.md)。卡住了，把截图发给你的 AI，或者到[这里求助](https://github.com/diaojz/zero-ship/issues/new/choose)。

## 想了解更多

[完整流程](docs/workflow.md) · [设计依据](docs/research.md) · [学习资源](docs/resources.md) · [建设路线](docs/roadmap.md) · [参与维护](docs/maintaining.md)

参考了 [gstack](https://github.com/garrytan/gstack)、[Superpowers](https://github.com/obra/superpowers)、[Spec Kit](https://github.com/github/spec-kit)、[Easy-Vibe](https://github.com/datawhalechina/easy-vibe) 等开源项目，设计库出处见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

觉得有用，点个 Star，让更多想用 AI 做产品的人看到。

作者：Diaoye · [MIT License](LICENSE)
