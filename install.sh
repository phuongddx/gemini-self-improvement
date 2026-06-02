#!/bin/bash
# Gemini Self-Improvement System - One-line Installer
# Usage: curl -fsSL https://raw.githubusercontent.com/phuongddx/gemini-self-improvement/main/install.sh | bash

set -e

echo "🧠 Installing Gemini Self-Improvement System..."

# Create directories
mkdir -p .gemini/knowledge scripts

# Download files
BASE_URL="https://raw.githubusercontent.com/phuongddx/gemini-self-improvement/main"

curl -fsSL "$BASE_URL/scripts/gemini-wrapper.sh" -o scripts/gemini-wrapper.sh
curl -fsSL "$BASE_URL/scripts/gemini-review.sh" -o scripts/gemini-review.sh
curl -fsSL "$BASE_URL/scripts/gemini-check.sh" -o scripts/gemini-check.sh
curl -fsSL "$BASE_URL/knowledge/pitfalls.md" -o .gemini/knowledge/pitfalls.md
curl -fsSL "$BASE_URL/knowledge/workflows.md" -o .gemini/knowledge/workflows.md
curl -fsSL "$BASE_URL/knowledge/decisions.md" -o .gemini/knowledge/decisions.md

# Make scripts executable
chmod +x scripts/gemini-*.sh

# Create symlinks for easy access
if [ -d "/usr/local/bin" ]; then
    ln -sf "$(pwd)/scripts/gemini-wrapper.sh" /usr/local/bin/gemini-improve 2>/dev/null || true
    ln -sf "$(pwd)/scripts/gemini-review.sh" /usr/local/bin/gemini-review 2>/dev/null || true
    ln -sf "$(pwd)/scripts/gemini-check.sh" /usr/local/bin/gemini-check 2>/dev/null || true
fi

# Add to PATH if possible
SHELL_RC="$HOME/.bashrc"
[ -f "$HOME/.zshrc" ] && SHELL_RC="$HOME/.zshrc"

if ! grep -q "gemini-self-improvement" "$SHELL_RC" 2>/dev/null; then
    echo "" >> "$SHELL_RC"
    echo "# Gemini Self-Improvement System" >> "$SHELL_RC"
    echo "export PATH=\"$(pwd)/scripts:\$PATH\"" >> "$SHELL_RC"
    echo "export GEMINI_KNOWLEDGE_DIR=\"$(pwd)/.gemini/knowledge\"" >> "$SHELL_RC"
fi

echo ""
echo "🎉 Gemini Self-Improvement System installed!"
echo ""
echo "Commands available:"
echo "  • gemini-improve \"prompt\"  — Run Gemini with knowledge context"
echo "  • gemini-review            — Review and save learnings after tasks"
echo "  • gemini-check             — Check knowledge base before tasks"
echo ""
echo "Quick start:"
echo "  1. Set GEMINI_API_KEY environment variable"
echo "  2. Run: gemini-improve \"your task here\""
echo "  3. After task: gemini-review"
echo ""
echo "Or add to your shell:"
echo "  source scripts/gemini-wrapper.sh"
echo "  gemini_improve \"your task\""
