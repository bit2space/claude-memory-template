# Claude Memory System - Universal Template

A complete memory system for Claude Code that maintains context across sessions through intelligent file tracking, automated logging, and structured documentation.

## 🎯 What Problem Does This Solve?

Claude Code loses context between sessions. Every time you start a new chat, Claude doesn't remember:
- What you were working on
- What decisions you made
- What problems you encountered
- What files you modified

This system solves that by creating a **persistent memory** across sessions using markdown files and automation.

## 🏗️ How It Works

### Three Memory Files

1. **NOW.md** (Volatile - Current Session)
   - What you're working on RIGHT NOW
   - Gets automatically updated as you work (via hooks)
   - Archived at session end with timestamp

2. **PROGRESS.md** (Semi-Permanent - Multi-Day Features)
   - Tracks features that span multiple sessions
   - Phase-based progress tracking
   - Only updated manually for significant milestones

3. **DECISIONS.md** (Permanent - Architecture)
   - Documents important technical decisions
   - Explains WHY choices were made
   - Reference for future development

### Automation

PostToolUse hooks automatically log when you:
- **Write** a new file
- **Edit** an existing file
- **Run Bash** commands
- **Edit notebooks**

All actions logged to NOW.md with timestamps!

## 📦 Installation

### Quick Start

1. **Copy the template to your project:**
```bash
cp -r claude-memory-template/.claude /path/to/your/project/
cp claude-memory-template/CLAUDE.md /path/to/your/project/
```

2. **Make scripts executable:**
```bash
chmod +x /path/to/your/project/.claude/scripts/memory-checkpoint
```

3. **Create your first NOW.md:**
```bash
cd /path/to/your/project
cp .claude/templates/session.template.md .claude/NOW.md
```

4. **Edit NOW.md** with your session goal

5. **Customize CLAUDE.md** with your project details (tech stack, architecture, etc.)

### Verify Installation

Start Claude Code in your project and say:
```
Read .claude/NOW.md and tell me what we're working on
```

Claude should read your NOW.md and understand the context!

## 📁 File Structure

```
your-project/
├── .claude/
│   ├── NOW.md                        # Current session (create from template)
│   ├── DECISIONS.md                  # Architectural decisions
│   ├── PROGRESS.md                   # Multi-day features
│   ├── prompts.md                    # Optional: Quick reference prompts
│   ├── scripts/
│   │   ├── memory-checkpoint         # Auto-logging script
│   │   └── lib/
│   │       └── memory-utils.sh       # Shared bash functions
│   ├── templates/
│   │   └── session.template.md       # Template for NOW.md
│   ├── archive/                      # Old NOW.md files (auto-generated)
│   └── settings.local.json           # Hook configuration
│
├── CLAUDE.md                         # Instructions for Claude Code
└── [your project files]
```

## 🚀 Usage

### Starting a Session

```
Read .claude/NOW.md for context. If missing, create from template.
```

Claude will:
1. Read NOW.md to understand what you were working on
2. Check COMPLETED section to see progress
3. Look at NEXT section to know what to do
4. Review BLOCKERS if any

### During Work (Automatic!)

As you work, hooks automatically update NOW.md:
```
- [14:23] Created user-service.ts
- [14:25] Modified auth-controller.ts
- [14:28] Ran npm test
```

### Manual Checkpoints (Every 30-60 minutes)

```
Update NOW.md with progress:
- ✅ COMPLETED: Implemented JWT authentication
- 🔍 DISCOVERED: Need Redis for refresh tokens
- 🚧 BLOCKERS: Waiting for OAuth credentials
```

### Session End

```
Session end: Summarize progress and prepare for next session
```

Claude will:
1. Update NOW.md with final summary
2. Document decisions in DECISIONS.md if needed
3. Update PROGRESS.md if working on multi-day feature
4. Archive NOW.md to `archive/NOW-YYYYMMDD-HHMMSS.md`

## 🔧 Configuration

### Hooks (settings.local.json)

The template includes pre-configured hooks for:
- ✅ Write tool → Logs "Created filename"
- ✅ Edit tool → Logs "Modified filename"
- ✅ Bash tool → Logs "Ran command"
- ✅ NotebookEdit → Logs "Edited notebook filename"

**Hook Safety:** All hooks use `|| true` to never break your workflow if logging fails.

### Customization

Edit `.claude/settings.local.json` to:
- Add project-specific hooks
- Configure permissions
- Add custom automation

## 📖 Documentation Files

### CLAUDE.md (Required)
- **Purpose**: Instructions for Claude Code about your project
- **Customize**: Replace template sections with your project details
- **Update**: When architecture changes or conventions evolve

### NOW.md (Required)
- **Purpose**: Current session state
- **Create**: Copy from `.claude/templates/session.template.md`
- **Update**: Automatically by hooks + manual checkpoints
- **Lifetime**: One session (then archived)

### PROGRESS.md (Optional but Recommended)
- **Purpose**: Multi-day feature tracking
- **Use When**: Features take 2+ sessions to complete
- **Update**: Manually at session end when working on tracked features

### DECISIONS.md (Optional but Recommended)
- **Purpose**: Architectural decision records (ADRs)
- **Use When**: Making significant technical decisions
- **Update**: Manually when documenting important choices

### prompts.md (Optional)
- **Purpose**: Copy-paste prompt library for consistency
- **Use When**: You want quick reference for common workflows
- **Skip If**: You prefer minimal setup

## 💡 Best Practices

### 1. Always Start with NOW.md
```
"Read .claude/NOW.md for context"
```
Make this your first message every session!

### 2. Checkpoint Every 30-60 Minutes
Don't rely only on automation. Add discoveries and insights:
```
Update NOW.md:
- 🔍 DISCOVERED: React re-renders when state changes in parent
- 🚧 BLOCKER: Need to install Redis for caching
```

### 3. Document Decisions
When making important choices:
```
Add to DECISIONS.md: Why we chose PostgreSQL over MongoDB
```

### 4. Use PROGRESS.md for Features
If a feature spans multiple days, track it:
```
Update PROGRESS.md: User Auth feature - Phase 1 complete
```

### 5. Keep NEXT Section Clear
Always end with clear next steps:
```
Next Session:
1. Add password reset endpoint
2. Test email sending
3. Deploy to staging
```

## 🎓 Learning Path

### Week 1: Essential Files Only
- Focus on: CLAUDE.md + NOW.md
- Goal: Get comfortable with session tracking

### Week 2: Add Automation
- Enable: PostToolUse hooks
- Goal: See automatic logging in action

### Week 3: Multi-Day Tracking
- Add: PROGRESS.md for features
- Goal: Track larger features across sessions

### Week 4: Decision Documentation
- Use: DECISIONS.md for architecture
- Goal: Build institutional knowledge

## 🐛 Troubleshooting

### Hooks Not Working
```bash
# Verify script is executable
ls -la .claude/scripts/memory-checkpoint

# Should show: -rwxr-xr-x

# If not, make executable:
chmod +x .claude/scripts/memory-checkpoint
```

### NOW.md Not Getting Updated
1. Check that NOW.md exists
2. Verify hooks in settings.local.json
3. Check `.claude/memory-errors.log` for errors

### Script Can't Find .claude Directory
The scripts search upward from current directory to find `.claude/`. Make sure:
- You're inside your project directory
- `.claude/` directory exists in project root

## 🔄 Workflow Examples

### Example 1: Bug Fix Session

**Start:**
```
Read NOW.md. I need to fix login bug where users can't reset password.
```

**During work (automatic):**
- [10:15] Modified auth-controller.ts
- [10:22] Modified reset-password.html
- [10:25] Ran npm test

**Checkpoint:**
```
Update NOW.md:
- ✅ Fixed password reset validation
- 🔍 Found that email service was timing out
- ⏭️ Need to add retry logic for email sending
```

**End:**
```
Session end. Bug fixed and deployed.
```

### Example 2: New Feature (Multi-Day)

**Day 1 Start:**
```
Read NOW.md. Let's plan the new dashboard feature.
```

**Feature planning:**
```
Create PROGRESS.md entry for Dashboard Feature:
- Phase 1: Design and mockups
- Phase 2: API endpoints
- Phase 3: Frontend components
- Phase 4: Integration and testing
```

**Day 1 End:**
```
Session end. Phase 1 complete, API design ready.
```

**Day 2 Start:**
```
Read NOW.md and PROGRESS.md. Continue Dashboard feature.
```

**Day 2 End:**
```
Update PROGRESS.md: Phase 2 complete (API endpoints done)
Session end.
```

## 🤝 Contributing

Improvements welcome! Common additions:
- Project-specific prompt templates
- Custom automation scripts
- Integration with other tools (Git, Jira, etc.)

## 📝 License

MIT - Use freely in your projects!

## 🙏 Credits

Based on the memory system developed for ai-prototype-project.
Designed to work seamlessly with Claude Code's PostToolUse hooks.

---

## Quick Reference Card

```
📋 ESSENTIAL COMMANDS

Session Start:
  "Read .claude/NOW.md for context"

During Work:
  [Automatic logging via hooks]

Checkpoint (every 30-60 min):
  "Update NOW.md: completed X, discovered Y, blocked by Z"

Session End:
  "Session end: summarize and prepare for next session"

View Context:
  cat .claude/NOW.md
  cat .claude/PROGRESS.md
  cat .claude/DECISIONS.md
  cat .claude/prompts.md

📁 FILE PURPOSES

NOW.md       → What you're doing TODAY (volatile)
PROGRESS.md  → Multi-day features (semi-permanent)
DECISIONS.md → Why you made choices (permanent)
prompts.md   → Quick reference (optional)

🔄 WHEN TO UPDATE

NOW.md:       After every significant step (automatic + manual)
PROGRESS.md:  When starting/completing feature phases
DECISIONS.md: When making architectural decisions
```

---

**Ready to get started?** Copy the template to your project and run your first session!
