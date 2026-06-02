#!/bin/bash
# Gemini Self-Improvement Review Script
# Run this after completing tasks with Gemini
# Usage: gemini-review

set -e

KNOWLEDGE_DIR="${GEMINI_KNOWLEDGE_DIR:-.gemini/knowledge}"
REVIEW_LOG="/tmp/gemini-review-$(date +%Y%m%d-%H%M%S).log"

mkdir -p "$KNOWLEDGE_DIR"

echo "🧠 Gemini Self-Improvement Review"
echo "=================================="
echo ""
echo "What did you work on? (brief description)"
read -r task_description

echo ""
echo "Did you encounter any of the following?"
echo "  1) Pitfall/Error (something that went wrong)"
echo "  2) Workflow (a good process you discovered)"
echo "  3) Decision (an important choice you made)"
echo "  4) Skip (nothing notable)"
echo ""
read -p "Select (1-4): " choice

case $choice in
    1)
        category="pitfalls"
        echo ""
        echo "⚠️  Documenting Pitfall"
        echo "======================"
        echo ""
        echo "What was the error/problem?"
        read -r problem
        echo ""
        echo "What was the solution?"
        read -r solution
        echo ""
        echo "How much time did this cost? (e.g., 30 min, 2 hours)"
        read -r time_cost
        
        cat >> "$KNOWLEDGE_DIR/pitfalls.md" << EOF

## [$(date +%Y-%m-%d)] $task_description

**Problem:** $problem
**Solution:** $solution
**Time Cost:** $time_cost
**Context:** $task_description

EOF
        echo "✅ Saved to $KNOWLEDGE_DIR/pitfalls.md"
        ;;
        
    2)
        category="workflows"
        echo ""
        echo "🔄 Documenting Workflow"
        echo "======================"
        echo ""
        echo "What process worked well? (step by step)"
        read -r workflow
        echo ""
        echo "When should this be used?"
        read -r when_to_use
        
        cat >> "$KNOWLEDGE_DIR/workflows.md" << EOF

## [$(date +%Y-%m-%d)] $task_description

**Workflow:**
$workflow

**When to Use:** $when_to_use

EOF
        echo "✅ Saved to $KNOWLEDGE_DIR/workflows.md"
        ;;
        
    3)
        category="decisions"
        echo ""
        echo "🏗️  Documenting Decision"
        echo "======================="
        echo ""
        echo "What decision did you make?"
        read -r decision
        echo ""
        echo "What was the rationale?"
        read -r rationale
        echo ""
        echo "What were the trade-offs?"
        read -r tradeoffs
        
        cat >> "$KNOWLEDGE_DIR/decisions.md" << EOF

## [$(date +%Y-%m-%d)] $task_description

**Decision:** $decision
**Rationale:** $rationale
**Trade-offs:** $tradeoffs

EOF
        echo "✅ Saved to $KNOWLEDGE_DIR/decisions.md"
        ;;
        
    4)
        echo "⏭️  Skipping review"
        ;;
        
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

# Update stats
echo ""
echo "📊 Knowledge Base Stats:"
echo "  Pitfalls: $(wc -l < "$KNOWLEDGE_DIR/pitfalls.md" 2>/dev/null || echo 0) lines"
echo "  Workflows: $(wc -l < "$KNOWLEDGE_DIR/workflows.md" 2>/dev/null || echo 0) lines"
echo "  Decisions: $(wc -l < "$KNOWLEDGE_DIR/decisions.md" 2>/dev/null || echo 0) lines"
echo ""
echo "💡 Tip: Run 'gemini-check' before starting tasks to review past learnings!"
