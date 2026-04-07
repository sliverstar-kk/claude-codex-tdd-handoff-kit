# Claude Code / Codex TDD 协作骨架

一个可复用的 GitHub 模板仓库，用来给任意项目快速接入下面这套双 Agent 工作流：

- `Claude Code` 负责需求澄清、方案设计、设计文档和实现计划
- `Codex` 负责严格基于 TDD 的代码实现、测试、重构和验证

这套骨架的目标不是让两个 Agent 同时“抢着写代码”，而是建立一条稳定的交接链路：

1. 先设计
2. 再计划
3. 然后按 TDD 落地实现
4. 最后做验证和集成

## 适用场景

适合下面这些团队或个人工作流：

- 想让 Claude 专注产出 spec 和 plan
- 想让 Codex 专注做实现和测试
- 想把“先设计后编码”固定成默认习惯
- 想在不同仓库中复用同一套协作规范
- 想结合 `obra/superpowers` 做更强的设计和 TDD 约束

## 这套骨架会安装什么

安装到目标仓库后，会生成以下内容：

- `AGENTS.md`
  - 给 Codex 的实现规则
  - 明确规定没有 spec/plan 不得开始写生产代码
  - 明确规定必须遵守 RED-GREEN-REFACTOR
- `CLAUDE.md`
  - 给 Claude Code 的设计规则
  - 明确规定 Claude 默认只做设计和计划，不自动进入实现
- `docs/ai-collaboration-playbook.md`
  - 双 Agent 的统一协作说明
  - 包含分支约定、交接方式、变更边界、TDD 执行规则
- `docs/superpowers/specs/`
  - 存放 Claude 产出的设计文档
- `docs/superpowers/plans/`
  - 存放 Claude 产出的实现计划
- `docs/prompts/`
  - 存放 Claude 和 Codex 的交接 prompt
- `scripts/start_claude_design.sh`
  - 用于从项目根目录直接启动 Claude 设计会话
- `scripts/start_codex_impl.sh`
  - 用于从项目根目录直接启动 Codex 实现会话
- `.gitignore`
  - 自动补充 `.worktrees/`，方便后续用 worktree 隔离开发

## 标准工作流

推荐按下面的顺序协作：

1. 创建设计分支，例如 `claude/spec-search-feature`
2. 使用 Claude 澄清需求并产出 spec
3. 使用 Claude 基于 spec 写 implementation plan
4. Claude 在 plan 完成后停止，不直接写实现
5. 创建实现分支，例如 `codex/impl-search-feature`
6. Codex 读取 spec 和 plan
7. Codex 一次只实现一个计划切片，并严格执行 TDD
8. 如果需要跨分支验证，再建 `integration/*` 分支做集成验证

## TDD 约束

这套骨架默认采用严格 TDD，而不是“写完再补测试”。

对于每一个实现切片，Codex 应该遵守：

1. 先写一个失败的测试
2. 运行测试，确认失败原因符合预期
3. 只写最少量的生产代码让测试通过
4. 再次运行测试确认变绿
5. 只在测试保持绿色时进行重构

如果某个任务无法自然写出“先失败的测试”，通常说明这个切片太大，应该继续拆分。

## 与 Superpowers 的关系

这个仓库本身是独立可用的，不强依赖 `superpowers`。

但如果你同时使用 [obra/superpowers](https://github.com/obra/superpowers)，体验会更完整：

- Claude 可以借助 `brainstorming` 和 `writing-plans` 来产出更规范的设计和计划
- Codex 可以借助 `test-driven-development`、`using-git-worktrees`、`executing-plans` 来更稳定地按计划实现

建议的组合方式是：

- `Claude + Superpowers` 负责 spec 和 plan
- `Codex + 本仓库规则 + Superpowers TDD skill` 负责实现

## 如何安装到你的项目

先克隆本仓库：

```bash
git clone https://github.com/sliverstar-kk/claude-codex-tdd-handoff-kit.git
```

然后执行安装脚本，把骨架铺到目标项目里：

```bash
./claude-codex-tdd-handoff-kit/scripts/install.sh /path/to/your/repo
```

如果你只是把本仓库也克隆到了本地，可以在仓库目录中执行：

```bash
./scripts/install.sh /path/to/your/repo
```

安装完成后，目标仓库就会拥有：

- Claude 的设计规则
- Codex 的实现规则
- spec/plan 目录
- handoff prompts
- 启动脚本

## 可选：配合 Superpowers 一起使用

安装脚本支持一个提示模式：

```bash
./scripts/install.sh /path/to/your/repo --with-superpowers
```

这个参数不会自动联网安装外部依赖，但会提示你如何继续接入：

- Claude 插件安装
- Codex 本地 skill 目录接线

## 安装后如何使用

进入目标项目后，先让 Claude 写设计：

```bash
./scripts/start_claude_design.sh
```

当 Claude 完成 spec 和 plan 后，再让 Codex 开始实现：

```bash
./scripts/start_codex_impl.sh
```

这两个脚本会自动读取仓库里已经准备好的 prompt 模板。

## 推荐分支命名

- `claude/spec-*`
- `codex/impl-*`
- `integration/*`

这样做的好处是：

- 设计和实现职责边界清晰
- 更容易做 cherry-pick / merge / review
- 出问题时更容易定位责任和回滚

## 仓库结构

```text
templates/
  AGENTS.md
  CLAUDE.md
  docs/
    ai-collaboration-playbook.md
    prompts/
      claude-design-handoff-prompt.md
      codex-implementation-handoff-prompt.md
    superpowers/
      README.md
      specs/
      plans/
  scripts/
    start_claude_design.sh
    start_codex_impl.sh
scripts/
  install.sh
```

## 最推荐的实践方式

如果你想把这套流程真正长期用起来，建议固定以下约束：

- Claude 默认不直接写生产代码
- Codex 默认不在没有 spec/plan 的情况下开工
- 所有 feature 都先出 spec
- 所有实现任务都拆成可做 TDD 的小切片
- 公共高冲突文件只指定一个 Agent 修改

## License

本仓库使用 [MIT License](./LICENSE)。
