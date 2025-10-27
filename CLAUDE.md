# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 🧠 MEMORY SYSTEM - READ THIS FIRST!

**⚠️ MANDATORY: Before starting any work, ALWAYS:**

1. **Check for context**: Read `.claude/NOW.md` to understand current session state
2. **If NOW.md doesn't exist**: Create it from `.claude/templates/session.template.md`
3. **Use prompt templates**: Run `cat .claude/prompts.md` to see standard prompts (optional)

**💾 During work:**
- Update NOW.md after significant progress (completed feature, important decision, discovery)
- Log architectural decisions in `.claude/DECISIONS.md`
- Track feature progress in `.claude/PROGRESS.md` for multi-day work

**📚 Quick reference:**
- `.claude/prompts.md` - Copy-paste ready prompt templates (optional reference)
- `.claude/NOW.md` - Current session state (volatile, update frequently)
- `.claude/DECISIONS.md` - Architectural Decision Records (permanent)
- `.claude/PROGRESS.md` - Feature tracking (semi-permanent)

**Example workflow:**
```bash
# Session start
"Read .claude/NOW.md for context. If missing, create from template."

# During work (every 30-60 min)
"Update NOW.md: just completed webhook retry logic, discovered rate limit issue"

# Session end
"Summarize today's progress in NOW.md, prepare for next session"
```

---

## Project Overview

[REPLACE THIS SECTION with your project description]

This is a template for any software project that uses the Claude Memory System. Customize this file to describe:
- What this project does
- Key features and use cases
- Technology stack
- Architecture overview

---

## Tech Stack

[REPLACE THIS SECTION with your tech stack]

Example:
- **Frontend**: React 18, TypeScript, Tailwind CSS
- **Backend**: Node.js, Express, PostgreSQL
- **Tools**: Docker, Jest, ESLint

---

## Architecture

[REPLACE THIS SECTION with your architecture details]

Describe:
- Project structure
- Key directories and their purpose
- Design patterns used
- Important conventions

---

## Development Workflow

[REPLACE THIS SECTION with your workflow]

Example:
1. Create feature branch: `git checkout -b feature/feature-name`
2. Develop with memory system tracking
3. Test locally: `npm test`
4. Commit with descriptive message
5. Create pull request

---

## File Structure

```text
project-root/
├── .claude/                          # Claude Code memory system
│   ├── NOW.md                        # Current session state (create from template)
│   ├── DECISIONS.md                  # Architectural Decision Records
│   ├── PROGRESS.md                   # Feature tracking
│   ├── prompts.md                    # Prompt templates (optional)
│   ├── scripts/
│   │   ├── memory-checkpoint         # Auto-logging script
│   │   └── lib/
│   │       └── memory-utils.sh       # Shared utilities
│   ├── templates/
│   │   └── session.template.md       # Template for NOW.md
│   ├── archive/                      # Old NOW.md files (auto-generated)
│   └── settings.local.json           # Hook configuration
│
├── src/                              # [Your source code]
├── tests/                            # [Your tests]
├── docs/                             # [Your documentation]
├── CLAUDE.md                         # This file
└── README.md                         # Project README
```

---

## Contributing Guidelines

[REPLACE/CUSTOMIZE THIS SECTION]

1. **Follow the memory system** - Use `.claude/NOW.md` to track session work
2. **Document decisions** - Add significant decisions to `.claude/DECISIONS.md`
3. **Track features** - Use `.claude/PROGRESS.md` for multi-day features
4. **Write tests** - [Your testing requirements]
5. **Code style** - [Your style guide]

---

## Additional Resources

[CUSTOMIZE THIS SECTION]

- Project documentation: `docs/`
- API documentation: [Link]
- Design system: [Link]
- Team wiki: [Link]
