# Claude Code Prompt Templates

Quick copy-paste prompts for effective session management.

**Usage**: `cat .claude/prompts.md` (optional convenience file)

---

## 🚀 SESSION START

```
Read .claude/NOW.md to understand current context.

If NOW.md doesn't exist, create it with:
- Current goal for this session
- What needs to be accomplished
- Any relevant context from recent work
- Use the template from .claude/templates/session.template.md

After reading/creating NOW.md, tell me what you understand and what we're working on.
```

---

## 💾 CHECKPOINT (use every 30-60 minutes)

```
Update .claude/NOW.md with current progress:

Add to appropriate sections:
- ✅ COMPLETED: [what you just finished]
- 🔍 DISCOVERED: [important findings, gotchas, constraints]
- 🚧 BLOCKERS: [anything preventing progress]
- ⏭️ NEXT: [immediate next steps]

Keep it concise - bullet points preferred.
Don't remove previous content, just append updates with timestamps if significant.
```

---

## 🏁 SESSION END

```
Before we finish, let's wrap up properly:

1. Summarize today's progress in .claude/NOW.md
2. If we made important architectural decisions, add them to .claude/DECISIONS.md
3. If working on multi-day feature, update .claude/PROGRESS.md with timeline
4. Ensure NOW.md clearly states what to do next session
5. Confirm all changes are saved

Tell me what you've updated so I can verify.
```

---

## 🐛 WHEN STUCK

```
Document the current blocker in .claude/NOW.md under BLOCKERS section:

- What we're trying to accomplish
- What approaches we've tried
- Why each attempt failed
- Current hypotheses to test
- Relevant error messages or logs

This creates a clear record for future debugging or team collaboration.
```

---

## 🎯 FEATURE PLANNING

```
Before starting a new feature, let's create a plan:

1. Create/update .claude/PROGRESS.md with:
   - Feature name and goal
   - Scope and requirements
   - Timeline estimate
   - Technical approach

2. Break down into phases:
   - Phase 1: Core functionality (what's MVP?)
   - Phase 2: Enhancements
   - Phase 3: Polish and optimization

3. Identify files that will be affected:
   - New files to create
   - Existing files to modify
   - Dependencies needed

4. List testing requirements:
   - User flows to test
   - Edge cases to consider
   - Compatibility checks

Document everything in PROGRESS.md before coding.
```

---

## 🔄 REFACTORING

```
For refactoring existing code:

1. Understand current implementation:
   - Read the code we're refactoring
   - Document what it does in NOW.md
   - Identify why we're refactoring (performance, maintainability, bugs)

2. Plan the refactor:
   - What stays the same (public API, interfaces)
   - What changes (internal logic, structure)
   - What tests are needed

3. Refactor in steps:
   - Make small, testable changes
   - Test after each change
   - Keep old code commented until new version tested

4. Document in DECISIONS.md if architecturally significant:
   - What was refactored
   - Why the change was made
   - What the new approach provides

Update PROGRESS.md if this is part of larger effort.
```

---

## 🎓 LEARNING/INVESTIGATION

```
When investigating how something works:

1. Document findings in NOW.md under DISCOVERIES:
   - File locations
   - How it currently works
   - Key functions/classes involved
   - Any gotchas or quirks

2. If discovering patterns for future use:
   - Add to DECISIONS.md as a reference
   - Note why this approach was taken
   - Include code examples if helpful

3. Questions to answer:
   - Where is this functionality located?
   - What libraries/frameworks are used?
   - Are there existing patterns we should follow?
   - What are the constraints or limitations?

This creates knowledge base for future work.
```

---

## 🔍 DEBUGGING

```
When debugging an issue:

1. Document in NOW.md:
   - What's the bug/issue?
   - When does it occur?
   - What's the expected behavior?
   - What's the actual behavior?

2. Investigation steps:
   - Add console.logs/debugger statements
   - Check error messages and stack traces
   - Review related code
   - Test with different inputs

3. Track what you've tried:
   - Approach 1: [what you tried] → [result]
   - Approach 2: [what you tried] → [result]
   - Approach 3: [what you tried] → [result]

4. When solved:
   - Document solution in COMPLETED
   - If bug reveals architectural issue, create ADR
   - Add test case to prevent regression
```

---

## 📝 DECISION DOCUMENTATION

```
When making an important architectural decision:

1. Create new ADR in .claude/DECISIONS.md:
   - ADR-XXX: [Clear title]
   - Context: Why are we making this decision?
   - Decision: What did we decide?
   - Rationale: Why this approach? What alternatives?
   - Consequences: Positive, negative, neutral impacts
   - Implementation: Where is this implemented?

2. Update related files:
   - Link from NOW.md if relevant to current session
   - Link from PROGRESS.md if part of feature
   - Update CLAUDE.md if it changes project conventions

This ensures future developers understand WHY, not just WHAT.
```

---

## 💡 QUICK TIPS

**Viewing context:**
- Current session: `cat .claude/NOW.md`
- All prompts: `cat .claude/prompts.md`
- Decisions log: `cat .claude/DECISIONS.md`
- Feature progress: `cat .claude/PROGRESS.md`

**Memory system commands** (if you create bash aliases):
- `cs` - Cat this prompts.md file
- `now` - Cat NOW.md
- `progress` - Cat PROGRESS.md
- `decisions` - Cat DECISIONS.md

**Common workflows:**
```bash
# Start new session
"Read NOW.md and tell me what we're working on"

# During work
[Work for 30-60 minutes]
"Checkpoint: Update NOW.md with what we just completed"

# Session end
"Session end: Summarize progress and prepare for next session"
```

**Remember:**
- Update NOW.md frequently (automation helps!)
- Use PROGRESS.md for multi-day features
- Document architectural decisions in DECISIONS.md
- NOW.md is volatile (gets archived), DECISIONS.md is permanent
- Be clear about NEXT steps so resuming is easy

---

## Customization

Feel free to:
- Add project-specific prompts
- Modify templates to match your workflow
- Create bash aliases for common commands
- Add keyboard shortcuts in your editor
- Integrate with your team's processes

The goal is to make context tracking effortless and natural!
