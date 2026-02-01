#!/bin/bash
# Issue 状态切换脚本
# 使用方法: ./scripts/issue-flow.sh <issue号> <start|review|done|reject>

ISSUE_NUM=$1
ACTION=$2

if [ -z "$ISSUE_NUM" ] || [ -z "$ACTION" ]; then
    echo "用法: ./scripts/issue-flow.sh <issue号> <start|review|done|reject>"
    echo ""
    echo "操作说明:"
    echo "  start   - 开始开发 (todo → doing)"
    echo "  review  - 提交验收 (doing → review)"
    echo "  done    - 验收通过 (review → closed)"
    echo "  reject  - 打回重做 (review → doing)"
    exit 1
fi

case $ACTION in
    start)
        echo "🔄 Issue #$ISSUE_NUM: todo → doing"
        gh issue edit $ISSUE_NUM --remove-label "status:todo" --add-label "status:doing"
        echo "✅ Issue #$ISSUE_NUM 已进入开发状态"
        echo ""
        echo "下一步："
        echo "  git checkout -b feat/issue-$ISSUE_NUM-<描述>"
        ;;
    review)
        echo "🔄 Issue #$ISSUE_NUM: doing → review"
        gh issue edit $ISSUE_NUM --remove-label "status:doing" --add-label "status:review"
        echo "✅ Issue #$ISSUE_NUM 已进入验收状态"
        echo ""
        echo "下一步："
        echo "  gh pr create --title \"feat: xxx (closes #$ISSUE_NUM)\""
        ;;
    done)
        # 检查当前状态
        CURRENT=$(gh issue view $ISSUE_NUM --json labels -q '.labels[].name' | grep "status:" || true)
        if [ "$CURRENT" != "status:review" ]; then
            echo "❌ 错误: 只能从 status:review 状态关闭 Issue"
            echo "   当前状态: $CURRENT"
            exit 1
        fi
        echo "🔄 Issue #$ISSUE_NUM: review → closed"
        gh issue close $ISSUE_NUM
        gh issue edit $ISSUE_NUM --remove-label "status:review"
        echo "✅ Issue #$ISSUE_NUM 已关闭"
        ;;
    reject)
        echo "🔄 Issue #$ISSUE_NUM: review → doing (打回)"
        gh issue edit $ISSUE_NUM --remove-label "status:review" --add-label "status:doing"
        echo "⚠️  Issue #$ISSUE_NUM 已打回，请继续修改"
        ;;
    *)
        echo "❌ 未知操作: $ACTION"
        echo "   可用操作: start, review, done, reject"
        exit 1
        ;;
esac
