# AI 助手快速指南

> 本文档专为 AI 助手（Claude Code、Cursor 等）编写，用于快速理解和使用本模板。

## 初始化新项目

当用户说"用 issue-workflow-template 初始化项目"时，执行以下步骤：

```bash
# 1. 确保在项目根目录
cd <项目目录>

# 2. 如果是从模板创建的新仓库，运行初始化脚本
./scripts/init-labels.sh

# 3. 验证 Labels 创建成功
gh label list
```

## 开发任务时

```bash
# 1. 查看任务
gh issue view <号>

# 2. 领取任务
./scripts/issue-flow.sh <号> start

# 3. 创建分支
git checkout -b feat/issue-<号>-<描述>

# 4. 开发（只改 Related Modules 里的文件）

# 5. 提交
git commit -m "feat: xxx (#<号>)"

# 6. 提交验收
./scripts/issue-flow.sh <号> review

# 7. 创建 PR
gh pr create --title "feat: xxx (closes #<号>)"

# 8. 合并后关闭
./scripts/issue-flow.sh <号> done
```

## 关键约束

1. **只改 Related Modules 里的文件**
2. **每次 commit 带上 Issue 号**
3. **不引入无关改动**
4. **验收标准全部满足才能关闭**

## 状态切换命令

| 场景 | 命令 |
|-----|------|
| 开始开发 | `./scripts/issue-flow.sh <号> start` |
| 提交验收 | `./scripts/issue-flow.sh <号> review` |
| 验收通过 | `./scripts/issue-flow.sh <号> done` |
| 打回重做 | `./scripts/issue-flow.sh <号> reject` |
