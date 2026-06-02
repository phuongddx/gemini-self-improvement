#!/bin/bash
# Gemini Self-Improvement System - Wrapper Script
# Usage: ./gemini-wrapper.sh "your prompt here"
# Or: source gemini-wrapper.sh && gemini_improve "your prompt"

set -e

KNOWLEDGE_DIR="${GEMINI_KNOWLEDGE_DIR:-.gemini/knowledge}"
PROMPT="$1"

if [ -z "$PROMPT" ]; then
    echo "Usage: $0 \"your prompt\""
    exit 1
fi

# Ensure knowledge directory exists
mkdir -p "$KNOWLEDGE_DIR"

# Load existing knowledge
load_knowledge() {
    local knowledge=""
    for file in "$KNOWLEDGE_DIR"/*.md; do
        if [ -f "$file" ]; then
            knowledge+="$(cat "$file")\n\n"
        fi
    done
    echo -e "$knowledge"
}

# Save learning
save_learning() {
    local category="$1"
    local title="$2"
    local content="$3"
    local file="$KNOWLEDGE_DIR/${category}.md"
    
    mkdir -p "$KNOWLEDGE_DIR"
    
    cat >> "$file" << EOF

## [$(date +%Y-%m-%d)] $title

$content
EOF
    
    echo "✅ Saved to $file"
}

# Main execution
echo "🧠 Gemini Self-Improvement System"
echo "=================================="
echo ""

# Load knowledge
KNOWLEDGE=$(load_knowledge)
if [ -n "$KNOWLEDGE" ]; then
    echo "📚 Loaded knowledge from $KNOWLEDGE_DIR/"
    echo ""
fi

# Create enhanced prompt with knowledge
ENHANCED_PROMPT="$PROMPT

---
CONTEXT FROM PAST LEARNINGS:
$KNOWLEDGE
---
Please consider the above learnings when responding."

# Call Gemini API (requires GEMINI_API_KEY)
if [ -n "$GEMINI_API_KEY" ]; then
    echo "🔮 Calling Gemini API..."
    
    RESPONSE=$(curl -s "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$GEMINI_API_KEY" \
        -H 'Content-Type: application/json' \
        -d "{
            \"contents\": [{
                \"parts\": [{
                    \"text\": $(echo "$ENHANCED_PROMPT" | jq -Rs .)
                }]
            }]
        }" | jq -r '.candidates[0].content.parts[0].text')
    
    echo ""
    echo "📝 Response:"
    echo "$RESPONSE"
    echo ""
    
    # Ask if user wants to save learning
    echo "💾 Save this as a learning? (pitfall/workflow/decision/skip)"
    read -r category
    
    if [ "$category" != "skip" ]; then
        echo "📝 Enter title:"
        read -r title
        echo "📝 Enter learning content (or press Enter to auto-generate):"
        read -r content
        
        if [ -z "$content" ]; then
            content="Auto-saved from Gemini interaction.\n\nPrompt: $PROMPT\n\nResponse summary: $(echo "$RESPONSE" | head -c 200)..."
        fi
        
        save_learning "$category" "$title" "$content"
    fi
else
    echo "⚠️  GEMINI_API_KEY not set. Using manual mode."
    echo ""
    echo "📝 Your prompt: $PROMPT"
    echo ""
    echo "Please run Gemini manually and use the review command after."
    echo "Command: gemini-review"
fi
