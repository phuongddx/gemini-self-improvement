# Gemini Self-Improvement System 🧠

> Auto-learn from tasks • Save knowledge • Avoid repeating mistakes

![Workflow Visualization](workflow-visualization.png)

## Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/phuongddx/gemini-self-improvement/main/install.sh | bash
```

## What Is This?

A self-improvement system for Gemini that automatically:
- 📝 Saves learnings from your work
- ⚠️ Documents pitfalls you encounter
- 🔄 Records workflows that work well
- 🏗️ Tracks architecture decisions
- 🔍 Checks past knowledge before new tasks

## Real Use Case: Android Development with Gemini

Here's how it works in practice:

### Day 1: Login Screen
```
Developer: "Create a login screen with Jetpack Compose"

gemini-improve loads knowledge:
📚 Found pitfall: "Gemini sometimes uses deprecated APIs"

Gemini generates code with that knowledge:
✅ Uses latest Android APIs
```

**Pitfall saved:**
```markdown
## [2026-06-02] Deprecated API Usage

**Context:** Using Gemini for Android code generation
**Learning:** Gemini-generated Kotlin code sometimes uses deprecated APIs
**Application:** Always verify against latest Android documentation
```

### Day 2: Compose Patterns
```
Developer: "Generate a dashboard with Jetpack Compose"

gemini-improve includes context:
📚 Found workflow: "Include targetSdkVersion in prompts"

✅ Better Gemini responses with proper context
```

### Day 3: Architecture Decision
```
Developer: "Should I use XML layouts or Compose?"

gemini-check finds saved decision:
📚 Found decision: "Compose-first approach works better with Gemini"

✅ Consistent architecture across project
```

## Available Commands

### `gemini-improve "your prompt"`
Run Gemini with knowledge context from past learnings.

```bash
$ gemini-improve "Create a login screen with Jetpack Compose"

🧠 Gemini Self-Improvement System
📚 Loaded knowledge from .gemini/knowledge/

🔮 Calling Gemini API...
📝 Response: [Generated code with best practices]

💾 Save this as a learning? (pitfall/workflow/decision/skip)
```

### `gemini-review`
Review and save learnings after completing tasks.

```bash
$ gemini-review

🧠 Gemini Self-Improvement Review
What did you work on? Login screen with Compose

Did you encounter any of the following?
  1) Pitfall/Error
  2) Workflow
  3) Decision
  4) Skip

Select (1-4): 2

🔄 Documenting Workflow
What process worked well?
> Always include targetSdkVersion in prompts

✅ Saved to .gemini/knowledge/workflows.md
```

### `gemini-check [search]`
Check knowledge base before starting tasks.

```bash
$ gemini-check

📊 Stats:
  • pitfalls: 5 entries
  • workflows: 3 entries
  • decisions: 2 entries

📄 Recent entries (last 5):
=== pitfalls ===
## [2026-06-02] Deprecated API Usage
## [2026-06-01] Compose Preview Issues

$ gemini-check android

🔍 Searching for: android
Found: "Gemini-generated Kotlin code sometimes uses deprecated APIs"
```

## Knowledge Files

```
.gemini/
├── knowledge/
│   ├── pitfalls.md      # Debugging discoveries, common mistakes
│   ├── workflows.md     # Proven procedures
│   └── decisions.md     # Architecture choices
└── ...
```

### Example Entries

**pitfalls.md:**
```markdown
## [2026-06-02] Deprecated API Usage

**Context:** Using Gemini for Android code generation
**Learning:** Gemini-generated Kotlin code sometimes uses deprecated APIs
**Application:** Always verify against latest Android documentation
**Example:** Gemini suggested `startActivityForResult()` which is deprecated
```

**workflows.md:**
```markdown
## [2026-06-02] Better Gemini Prompts for Android

**Context:** Generating Android code with Gemini
**Workflow:**
1. Include targetSdkVersion (e.g., "targetSdk 34")
2. Specify Kotlin version
3. Mention existing dependencies
4. Provide code context
**When to Use:** Any time generating Android code
```

**decisions.md:**
```markdown
## [2026-06-02] Compose-First Approach

**Context:** Choosing between XML layouts and Jetpack Compose
**Decision:** Use Compose-first approach
**Rationale:**
- Gemini generates better Compose code
- More modern Android patterns
- Better type safety
**Trade-offs:** Learning curve for team
```

## Comparison: Gemini vs Claude Code

| Feature | Claude Code | Gemini |
|---------|-------------|--------|
| Auto-triggers | Native hooks | Wrapper scripts |
| Knowledge loading | Automatic | Manual or via wrapper |
| Integration | Built into Claude Code | CLI wrapper + API |
| Setup | Copy .claude/ directory | Install scripts |
| Knowledge format | .claude/knowledge/*.md | .gemini/knowledge/*.md |

## Setup for Gemini API

### 1. Get API Key
```bash
export GEMINI_API_KEY="your-api-key-here"
```

### 2. Install System
```bash
curl -fsSL https://raw.githubusercontent.com/phuongddx/gemini-self-improvement/main/install.sh | bash
```

### 3. Use Commands
```bash
# Before tasks
gemini-check

# During tasks
gemini-improve "your prompt"

# After tasks
gemini-review
```

## Tips

1. **Be specific** — "Android 14 Compose" is better than "Android code"
2. **Include context** — SDK versions, existing code, dependencies
3. **Review regularly** — Don't let knowledge get stale
4. **Share with team** — Commit .gemini/knowledge/ to repo
5. **Search before adding** — Avoid duplicate entries

## Pitfalls to Avoid

1. **Don't over-document** — Skip trivial learnings
2. **Don't duplicate** — Search before adding
3. **Don't add secrets** — No API keys, passwords, tokens
4. **Don't add general knowledge** — Only project-specific learnings
5. **Review quality** — Bad knowledge is worse than no knowledge

## Advanced: Custom Knowledge Directory

```bash
# Use custom directory
export GEMINI_KNOWLEDGE_DIR="/path/to/shared/knowledge"

# Or per-project
cd ~/Projects/my-android-app
export GEMINI_KNOWLEDGE_DIR=".gemini/knowledge"
```

## Integration with Android Studio

Add to your shell profile (~/.bashrc or ~/.zshrc):

```bash
# Gemini Self-Improvement
alias gi="gemini-improve"
alias gr="gemini-review"
alias gc="gemini-check"
```

Then use:
```bash
gi "Create a RecyclerView adapter"
gr
gc adapter
```

## License

MIT

---

Made with 🧠 by [phuongddx](https://github.com/phuongddx)
