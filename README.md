# Issue-Driven Development Template

一套基于 GitHub Issue 的开发工作流模板，让 AI 助手（Claude Code / Cursor 等）在明确的任务边界内工作。

## 核心理念

```
PRD (需求文档) → Issue (任务单) → Branch (分支) → PR (合并) → Done
```

**Issue 状态机**：
```
Open:todo → Open:doing → Open:review → Closed
   未开始      正在做        待验收       完成
```

## 快速开始

### 1. 基于此模板创建新项目

点击 GitHub 上的 **"Use this template"** 按钮创建新仓库。

### 2. 初始化 Labels（必须，只需一次）

```bash
./scripts/init-labels.sh
```

### 3. 开始使用

```bash
# 查看待办
gh issue list --label "status:todo"

# 领取任务
./scripts/issue-flow.sh <issue号> start

# 创建分支
git checkout -b feat/issue-<号>-<描述>

# ... 开发 ...

# 提交验收
./scripts/issue-flow.sh <issue号> review

# 创建 PR
gh pr create --title "feat: xxx (closes #<号>)"

# 合并后关闭
./scripts/issue-flow.sh <issue号> done
```

## 文件结构

```
.
├── .github/
│   └── ISSUE_TEMPLATE/
│       ├── feature.md      # 新功能模板
│       └── bug.md          # Bug 修复模板
├── scripts/
│   ├── init-labels.sh      # Labels 初始化脚本
│   └── issue-flow.sh       # Issue 状态切换脚本
├── docs/
│   └── issue-workflow.md   # 详细工作流文档
└── README.md
```

## 命令速查

| 操作 | 命令 |
|-----|------|
| 查看待办 | `gh issue list --label "status:todo"` |
| 查看进行中 | `gh issue list --label "status:doing"` |
| 查看待验收 | `gh issue list --label "status:review"` |
| 开始任务 | `./scripts/issue-flow.sh <号> start` |
| 提交验收 | `./scripts/issue-flow.sh <号> review` |
| 完成关闭 | `./scripts/issue-flow.sh <号> done` |
| 打回重做 | `./scripts/issue-flow.sh <号> reject` |

## AI 助手使用指南

如果你是 AI 助手（Claude Code、Cursor 等），请遵循以下规则：

### 初始化新项目时

```bash
# 1. 克隆或基于模板创建仓库后
# 2. 运行初始化脚本
./scripts/init-labels.sh

# 3. 确认 Labels 创建成功
gh label list
```

### 开发任务时

1. **先读取 Issue**：`gh issue view <号>`
2. **只修改 Related Modules 中列出的文件**
3. **每次提交关联 Issue**：`git commit -m "feat: xxx (#<号>)"`
4. **不要引入与 Issue 无关的改动**

### 状态切换规则

- `todo → doing`：开始开发时
- `doing → review`：代码完成，等待验收时
- `review → closed`：验收通过时
- `review → doing`：验收不通过，打回重做时

## License

MIT
