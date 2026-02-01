#!/bin/bash
# Issue 工作流 Labels 初始化脚本
# 使用方法: ./scripts/init-labels.sh

set -e

echo "🚀 初始化 Issue 工作流 Labels..."

# 状态标签
gh label create "status:todo" --color "FBCA04" --description "未开始" 2>/dev/null && echo "✅ 创建 status:todo" || echo "⏭️  status:todo 已存在"
gh label create "status:doing" --color "1D76DB" --description "正在实现" 2>/dev/null && echo "✅ 创建 status:doing" || echo "⏭️  status:doing 已存在"
gh label create "status:review" --color "0E8A16" --description "待验收" 2>/dev/null && echo "✅ 创建 status:review" || echo "⏭️  status:review 已存在"

# 类型标签
gh label create "type:feature" --color "A2EEEF" --description "新功能" 2>/dev/null && echo "✅ 创建 type:feature" || echo "⏭️  type:feature 已存在"
gh label create "type:bug" --color "D73A4A" --description "Bug修复" 2>/dev/null && echo "✅ 创建 type:bug" || echo "⏭️  type:bug 已存在"
gh label create "type:improvement" --color "7057FF" --description "优化改进" 2>/dev/null && echo "✅ 创建 type:improvement" || echo "⏭️  type:improvement 已存在"

# 优先级标签
gh label create "priority:high" --color "B60205" --description "高优先级" 2>/dev/null && echo "✅ 创建 priority:high" || echo "⏭️  priority:high 已存在"
gh label create "priority:medium" --color "FBCA04" --description "中优先级" 2>/dev/null && echo "✅ 创建 priority:medium" || echo "⏭️  priority:medium 已存在"
gh label create "priority:low" --color "0E8A16" --description "低优先级" 2>/dev/null && echo "✅ 创建 priority:low" || echo "⏭️  priority:low 已存在"

echo ""
echo "✅ Labels 初始化完成！"
echo ""
echo "当前 Labels："
gh label list
