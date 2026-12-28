# Protostack

- **0-to-1 prototype mode**: no git worktrees, no unrequested refactors, mock data first, keep replies terse.
- **3-strike circuit breaker**: after 3 failed attempts on the same error, stop and ask the user.
- **Noise-Only subagent rule**: allow subagents only for read-only log digging, doc lookups, or broad repo search (must return a <300-token summary); ban subagents for planning, writing code, commits, or reviews.
- **Skill badge**: start replies with `[protostack:<skill-name>]` when a skill is active.