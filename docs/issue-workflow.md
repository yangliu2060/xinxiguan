# Issue-Driven Development 工作流详细文档

## 1. 概述

本工作流将 GitHub Issue 作为开发任务的唯一来源，通过 Labels 实现状态管理，确保：
- 每个任务有明确的边界和验收标准
- AI 助手只在允许的范围内修改代码
- 开发进度可追踪、可回溯

## 2. 状态机定义

### 2.1 Issue 状态

| 状态组合 | 含义 | 允许的操作 |
|---------|------|-----------|
| `Open` + `status:todo` | 未开始 | 领取任务 |
| `Open` + `status:doing` | 正在实现 | 编写代码、提交 commit |
| `Open` + `status:review` | 待验收 | 创建 PR、代码审查 |
| `Closed` | 已完成 | 无 |

### 2.2 状态转换规则

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│   todo ────→ doing ────→ review ────→ Closed                │
│              ↑              │                               │
│              └──── reject ──┘                               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**转换条件**：
- `todo → doing`：开发者领取任务
- `doing → review`：代码完成，所有本地测试通过
- `review → Closed`：Acceptance Criteria 全部满足
- `review → doing`：验收不通过，打回修改

### 2.3 禁止的操作

- ❌ 不允许从 `todo` 直接到 `review`（跳过开发）
- ❌ 不允许从 `doing` 直接 `Close`（跳过验收）
- ❌ 不允许在 `Closed` 后重新 `Open`（除非有新问题）

## 3. Issue 模板说明

### 3.1 Feature 模板字段

| 字段 | 必填 | 说明 |
|-----|------|------|
| Goal | ✅ | 一句话描述用户价值 |
| Acceptance Criteria | ✅ | 验收标准，必须可勾选验证 |
| Implementation Constraints | ⚠️ | 技术约束，如安全要求 |
| Related Modules | ✅ | 允许修改的文件范围 |
| Test Requirements | ⚠️ | 测试要求 |

### 3.2 Bug 模板字段

| 字段 | 必填 | 说明 |
|-----|------|------|
| Problem Description | ✅ | 问题现象 |
| Expected Behavior | ✅ | 期望行为 |
| Steps to Reproduce | ✅ | 复现步骤 |
| Acceptance Criteria | ✅ | 修复标准 |
| Related Modules | ✅ | 允许修改的文件范围 |
| Root Cause | ⚠️ | 修复后填写根因 |

## 4. 开发流程

### 4.1 完整流程

```bash
# 1. 查看待办任务
gh issue list --label "status:todo"

# 2. 查看任务详情
gh issue view <issue号>

# 3. 领取任务（状态切换）
./scripts/issue-flow.sh <issue号> start

# 4. 创建开发分支
git checkout -b feat/issue-<号>-<简短描述>

# 5. 开发（只修改 Related Modules 中的文件）
# ...

# 6. 提交代码（关联 Issue）
git add .
git commit -m "feat: 实现xxx功能 (#<issue号>)"

# 7. 推送分支
git push -u origin feat/issue-<号>-<简短描述>

# 8. 进入验收状态
./scripts/issue-flow.sh <issue号> review

# 9. 创建 PR
gh pr create --title "feat: xxx (closes #<issue号>)" --body "关联 Issue #<issue号>"

# 10. PR 合并后关闭 Issue
./scripts/issue-flow.sh <issue号> done
```

### 4.2 打回重做流程

```bash
# 验收不通过时
./scripts/issue-flow.sh <issue号> reject

# 继续在原分支修改
git checkout feat/issue-<号>-<描述>
# ... 修改 ...
git commit -m "fix: 修复验收问题 (#<issue号>)"
git push

# 重新提交验收
./scripts/issue-flow.sh <issue号> review
```

## 5. AI 助手规则

### 5.1 开始任务前

1. 读取 Issue 内容：`gh issue view <号>`
2. 确认 Related Modules 范围
3. 理解 Acceptance Criteria

### 5.2 开发过程中

- ✅ 只修改 Related Modules 中列出的文件
- ✅ 每次 commit 关联 Issue 号
- ✅ 遵守 Implementation Constraints
- ❌ 不修改 Related Modules 之外的文件
- ❌ 不引入与 Issue 无关的改动
- ❌ 不跳过测试要求

### 5.3 提交验收前

1. 确认所有 Acceptance Criteria 可以勾选
2. 运行所有相关测试
3. 检查是否有无关改动

## 6. Labels 说明

### 6.1 状态标签 (status:)

| Label | 颜色 | 说明 |
|-------|------|------|
| `status:todo` | 🟡 黄色 | 未开始 |
| `status:doing` | 🔵 蓝色 | 正在实现 |
| `status:review` | 🟢 绿色 | 待验收 |

### 6.2 类型标签 (type:)

| Label | 颜色 | 说明 |
|-------|------|------|
| `type:feature` | 🩵 青色 | 新功能 |
| `type:bug` | 🔴 红色 | Bug 修复 |
| `type:improvement` | 🟣 紫色 | 优化改进 |

### 6.3 优先级标签 (priority:)

| Label | 颜色 | 说明 |
|-------|------|------|
| `priority:high` | 🔴 红色 | 高优先级 |
| `priority:medium` | 🟡 黄色 | 中优先级 |
| `priority:low` | 🟢 绿色 | 低优先级 |

## 7. 常见问题

### Q: Issue 做到一半要换人怎么办？
A: 保持 `status:doing`，在 Issue 评论中说明交接情况。

### Q: 一个 Issue 太大怎么办？
A: 拆分成多个小 Issue，用 `关联 #父Issue号` 建立关系。

### Q: 发现需要改 Related Modules 之外的文件怎么办？
A: 先更新 Issue 的 Related Modules，说明原因，再继续开发。

### Q: 验收标准不清晰怎么办？
A: 在开始开发前，先在 Issue 评论中确认验收标准。
