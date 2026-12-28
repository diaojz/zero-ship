# 维护与发版

> 写给 Zero Ship 维护者和贡献者。学员不用看：学员只需要说「更新 Zero Ship」。

Zero Ship 跟着学员的使用持续迭代：学员卡住或提建议 → 维护者分类 → 改流程 → 记进 `CHANGELOG.md` → 攒够一批发一个版本 → 学员说「更新 Zero Ship」拿到新版。

## 维护规则

改这个仓库之前先读（人和 AI 都一样）：

- 改流程先改 `docs/workflow.md`，再同步对应的 Skill 和 README；里程碑进度记在 `docs/roadmap.md`。
- `AGENTS.md` 是用户的 AI 打开仓库时最先读到的文件，只放「怎么接待和带人」；维护类的规则写在这里，不写回去。README 只放让人想用、马上能用的内容，细节放 `docs/guide.md`。
- Skill 放在 `.agents/skills/<名称>/SKILL.md`（开放标准路径），`.claude/skills` 用符号链接指向它，Codex、Gemini CLI、OpenCode、Qwen Code 直接读 `.agents/skills`；能直接调用上游现成 Skill（gstack、Figma、Anthropic 官方）的，就不要自己重写。
- 提交前跑自检 `bash tests/run.sh`，全过才提交，跑法见第三节。
- `my/` 是学员的私有经验库，更新本仓库时不得覆盖或删除其中的内容。
- 本仓库是公开的：提交前扫描暂存区，不得出现真实姓名、邮箱、手机号、本机绝对路径（`/Users/…`）、服务器 IP、内网地址、私有工具名称；需要时用 `<占位>` 代替。不要引用或链接维护者的其他课程和站点。
- 提交作者「刁爷」，邮箱用 GitHub 隐私邮箱（`…@users.noreply.github.com`，写在本机仓库的 `git config` 里，换电脑要重设，文件里不写邮箱）；README 作者署名「Diaoye」。commit 和 PR 不加 AI 署名。
- 本仓库自己按 `docs/standards/git.md` 管理，给学员当示范：每个里程碑开 `feat/<名>` 分支，分步提交，提交说明中文、动词开头、30 字以内；开 PR，维护者确认后在本地 squash 合并、推送、删除分支，不用网页合并。
- 学员能感受到的改动，同一个分支里写进 `CHANGELOG.md`「未发布」。`main` 和已推送的标签不改写。

## 一、反馈从哪来

| 来源 | 怎么进来 | 标签 |
|---|---|---|
| 学员卡住 | 反馈页「卡住求助」 | `求助` |
| 学员觉得流程不合理 | 反馈页「改进建议」，或第 8 关 `ship-learn` 整理后提交 | `建议` |
| 维护者自己实跑发现 | 直接开 Issue | 按性质选 |

每周至少过一遍新 Issue，补一个分类标签：

| 标签 | 含义 | 进哪个版本 |
|---|---|---|
| `bug` | 照着做却走不通：命令报错、链接失效、步骤缺失 | 尽快，修订版 |
| `enhancement` | 流程可以更顺：说明看不懂、多余步骤、新场景 | 下一个次版本 |
| `documentation` | 只改措辞、配图，不改做法 | 随下一次发版 |
| `wontfix` / `duplicate` | 不做或重复，回复原因后关闭 | — |

同一个问题被 2 个以上学员碰到，优先级提一档。

## 二、版本号

用 `v主.次.修订`（语义化版本），站在**学员**的角度判断：

| 升哪一位 | 什么时候 | 例子 |
|---|---|---|
| 修订 `v0.9.1` | 修错、改措辞、换配图，学员的做法不变 | 修一条过时的安装命令 |
| 次版本 `v0.10.0` | 新增或改进某一关的做法，老项目照常能「继续」 | 第 4 关加一步自动截图 |
| 主版本 `v2.0.0` | 关卡结构、`.ship/progress.md` 格式、项目目录约定变了，老项目要迁移 | 关卡重新编号 |

- `v1.0.0` 已于 2026-12-23 发布，之前是公开测试期。
- 升主版本时，CHANGELOG 必须写「需要你做」，并在 `zero-ship` Skill 的更新流程里写好迁移步骤。

## 三、日常改动

按 `docs/standards/git.md`：

1. `git switch main && git pull`，开 `feat/<名>` 分支。
2. 改流程先改 `docs/workflow.md`，再同步 Skill 和 README。
3. **同一个分支里在 `CHANGELOG.md` 的「未发布」下加一行**，写学员能感受到的变化，不写文件名清单。纯内部改动（维护文档、CI）可以不写。
4. 跑自检：`bash tests/run.sh`，macOS 上再用 `/bin/bash tests/run.sh` 跑一遍（学员电脑自带的是 bash 3.2）。推送后 GitHub 会在 macOS 和 Linux 上各跑一次。
5. 开 PR，PR 模板里的检查逐项打勾；维护者确认后在本地 squash 合并、推送，删除分支。

## 四、发版

「未发布」攒了一批，或者有要尽快修的 `bug`，就发一版：

```bash
git switch main && git pull
# 1. 把 CHANGELOG.md 的「## 未发布」改成「## vX.Y.Z · <日期>」，上面留一个空的「## 未发布」
# 2. README 里的亮点、动图和支持的 AI 按需要更新
git commit -am "发布 vX.Y.Z" && git push
git tag -a vX.Y.Z -m "vX.Y.Z：<一句话>" && git push origin vX.Y.Z
```

推送标签后，`.github/workflows/release.yml` 会自动从 `CHANGELOG.md` 摘出这一版的内容，生成 GitHub Release。发完到 Releases 页面回查一遍。

发版前检查：

- [ ] 改动过的关卡至少用一个 AI 实际跑过一次。
- [ ] `CHANGELOG.md` 这一版写的都是学员能懂的话；要学员手动处理的写进「需要你做」。
- [ ] 暂存区没有个人信息、本机路径、内网地址（见上面的「维护规则」）。

## 五、规矩

- `main` 只增不改：撤销用 `git revert`，不改写历史；已推送的版本标签不挪、不删，发错了就再发一个修订版。
- 学员的 `my/` 和 `.ship/` 不入库，任何版本都不能动它们。
- 关掉 Issue 时写明在哪个版本修的，例如「已在 v0.9.1 修复」。
