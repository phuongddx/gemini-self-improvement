#!/bin/bash
# Gemini Self-Improvement Knowledge Check
# Run this before starting tasks with Gemini
# Usage: gemini-check [optional search term]

set -e

KNOWLEDGE_DIR="${GEMINI_KNOWLEDGE_DIR:-.gemini/knowledge}"
SEARCH_TERM="$1"

echo "📚 Gemini Knowledge Base"
echo "========================"
echo ""

if [ ! -d "$KNOWLEDGE_DIR" ]; then
    echo "⚠️  No knowledge base found at $KNOWLEDGE_DIR"
    echo "Run 'gemini-review' after tasks to build knowledge."
    exit 0
fi

# Show stats
echo "📊 Stats:"
for file in "$KNOWLEDGE_DIR"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file" .md)
        count=$(grep -c "^## \[" "$file" 2>/dev/null || echo 0)
        echo "  • $filename: $count entries"
    fi
done
echo ""

# Search if term provided
if [ -n "$SEARCH_TERM" ]; then
    echo "🔍 Searching for: $SEARCH_TERM"
    echo ""
    
    for file in "$KNOWLEDGE_DIR"/*.md; do
        if [ -f "$file" ]; then
            filename=$(basename "$file" .md)
            matches=$(grep -l -i "$SEARCH_TERM" "$file" 2>/dev/null || true)
            if [ -n "$matches" ]; then
                echo "📄 $filename:"
                grep -i -A 3 "$SEARCH_TERM" "$file" 2>/dev/null || true
                echo ""
            fi
        fi
    done
else
    echo "📄 Recent entries (last 5):"
    echo ""
    
    for file in "$KNOWLEDGE_DIR"/*.md; do
        if [ -f "$file" ]; then
            filename=$(basename "$file" .md)
            echo "=== $filename ==="
            grep "^## \[" "$file" 2>/dev/null | tail -5 || echo "  (no entries)"
            echo ""
        fi
    done
fi

echo "💡 Usage:"
echo "  • gemini-check              — Show recent entries"
echo "  • gemini-check healthkit    — Search for HealthKit-related learnings"
echo "  • gemini-check workflow     — Show workflow entries"
