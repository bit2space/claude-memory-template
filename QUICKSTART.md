# Claude Memory System - Quick Start Guide

Get up and running in 5 minutes!

## ⚡ Installation (2 minutes)

### Option 1: Using Install Script (Recommended)
```bash
cd /path/to/claude-memory-template
./install.sh /path/to/your/project
```

### Option 2: Manual Installation
```bash
# Copy the system
cp -r claude-memory-template/.claude /path/to/your/project/
cp claude-memory-template/CLAUDE.md /path/to/your/project/

# Make scripts executable
chmod +x /path/to/your/project/.claude/scripts/memory-checkpoint

# Create NOW.md
cd /path/to/your/project
cp .claude/templates/session.template.md .claude/NOW.md
```

## 📝 First Session (3 minutes)

### 1. Edit NOW.md (1 minute)
```bash
nano .claude/NOW.md
```

Update these sections:
- **Date**: Today's date
- **Session Goal**: What you want to accomplish
- **COMPLETED**: Add one completed item

Example:
```markdown
**Date**: 2025-10-27
**Session Goal**: Set up authentication system
```

### 2. Start Claude Code
Open your project in Claude Code.

### 3. First Message
Use the slash command:
```
/memory-start
```

Claude will read your NOW.md and understand the context!

**Pro tip:** Type `/` in Claude Code to see all available slash commands!

## 🎯 Your First Hour

### Every 30 minutes, checkpoint:
```
/memory-checkpoint
```
Claude will prompt you to add:
- ✅ COMPLETED: What you just finished
- 🔍 DISCOVERED: Something you learned
- ⏭️ NEXT: What's next

### When you make an important decision:
```
/doc-decision
```
Claude will help you create an ADR (Architectural Decision Record)

### At session end:
```
/memory-end
```
Claude will summarize progress and archive NOW.md

## 🔄 Next Session

Just start with:
```
/memory-start
```

Claude will remember everything from your last session!

## 💡 Key Concepts (60 seconds)

### Three Files to Know:

**NOW.md** = Today's work (changes every session)
- What you're doing RIGHT NOW
- Gets archived after each session
- Updated automatically by hooks

**PROGRESS.md** = Multi-day features (updated manually)
- Features spanning multiple sessions
- Phase-based tracking
- Update at end of session

**DECISIONS.md** = Why you made choices (permanent record)
- Important technical decisions
- Alternatives considered
- Trade-offs documented

### Automation Magic ✨

As you work, hooks automatically log to NOW.md:
- Created filename.ts
- Modified database.js
- Ran npm test

No manual logging needed for file changes!

## 📚 Full Documentation

- **Detailed guide**: README.md
- **Prompt templates**: .claude/prompts.md
- **Example ADRs**: .claude/DECISIONS.md

## 🆘 Troubleshooting

### "Hooks not working"
```bash
chmod +x .claude/scripts/memory-checkpoint
```

### "NOW.md not updating"
1. Check NOW.md exists
2. Verify you're in project directory
3. Check .claude/memory-errors.log

### "Script can't find .claude"
Make sure you're inside your project root (where .claude/ directory is)

## 🎓 Learning Path

**Day 1**: Just use NOW.md
- Start session: `/memory-start`
- End session: `/memory-end`

**Day 2**: Add checkpoints
- Every 30 min: `/memory-checkpoint`

**Week 1**: Enable automation
- Hooks will auto-log file changes

**Week 2**: Use all slash commands
- `/feature-start` - Plan features
- `/doc-decision` - Document decisions
- `/debug-blocker` - Track blockers
- Type `/` to see all commands!

**Week 2**: Multi-day features
- Use PROGRESS.md for larger features

**Week 3**: Document decisions
- Use DECISIONS.md for important choices

## ✅ Success Checklist

After installation, verify:
- [ ] .claude/ directory exists in your project
- [ ] NOW.md exists and has today's date
- [ ] Scripts are executable (ls -la .claude/scripts/)
- [ ] Claude Code can read NOW.md
- [ ] You understand the workflow

## 🚀 You're Ready!

**Next message to Claude:**
```
Read .claude/NOW.md and let's start working on [your task]
```

That's it! The system will track everything automatically while you work.

---

**Need help?** Read the full README.md for detailed explanations.

**Want templates?** Check .claude/prompts.md for copy-paste prompts.

**Making it your own?** Customize CLAUDE.md with your project details.
