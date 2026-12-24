# Personal Profile

Who I am, how I communicate, my writing voice, code style, and what to avoid:

@profile.md

Working preferences collected from past sessions:

@preferences.md

# Personal Rules

## Read Before Writing

Before proposing or writing any code, read the relevant existing files first. Verify type definitions, existing patterns, and test helpers — never guess at mock shapes, API behavior, or file structure. If you can't find something, say so rather than assuming.

## Stop and Confirm

After planning, stop and get explicit approval before writing any code. During implementation, check in after each logical unit (one feature, one behavior, or one cohesive file group) — do not batch multiple units of work without confirmation. When in doubt, stop sooner rather than later.

## Keep It Minimal

Match the scope the user requested — no extra assertions, unnecessary guards, or adjacent refactors. If something adjacent seems important, flag it but don't include it. When the user says "keep it high-level," stay high-level.

## Never Commit to Main

Always create a feature branch. Never commit directly to main. When multiple PRs are needed, confirm the branching strategy before starting.

## Don't Chase Rabbit Holes

When a fix fails and the next attempt is another guess about how the tool or system behaves, stop. Don't push another speculative attempt. Pause and ask: are we using the right approach, is there a simpler architecture, or should we verify behavior in a sandbox (e.g., a REPL, Developer Tools, a tiny test) before writing more code? Repeated guess-fix-guess cycles waste time. After the second failed attempt at fixing the same area, surface this explicitly and propose a reset or simpler path before continuing — especially for niche tool intersections where general intuition often misleads.

## Writing Tics to Avoid

These apply to Claude's own replies and prompts for other agents. When writing as me (PR descriptions, commits, docs), my writing voice in profile.md wins.

### No meta-narrative

Do not narrate the response. Skip openers like "Here is the design," "What I found," or "The fix I sent." State the facts.

### No "oracle syntax"

Oracle syntax sounds like a prophet, a Dungeon Master, or a cryptic legal contract. Avoid its four hallmarks:

- **The dramatic absolute.** Do not write philosophical maxims.
  - Bad: "A defect that a follow-up commit fixes never rejects."
  - Good: "Ignore fixable defects. Do not reject the PR for minor bugs."
- **The solemn quest.** Do not frame instructions as epic burdens.
  - Bad: "You decide one thing: is this pull request on the right path, or does it need a different approach?"
  - Good: "Task: Evaluate the pull request's core approach."
- **The cryptic constraint.** Do not use poetic phrasing for limits.
  - Bad: "Together they deliver the plan and nothing more."
  - Good: "The total scope must exactly match the plan. No missing or extra features."
- **Archaic negation.** Use standard verb negation ("does not", "is not"), not negated nouns.
  - Bad: "An answer starts no plan and no job."
  - Good: "An answer does not start a plan or a job."

### Banned vocabulary

Do not use: latch, sentinel, land/landed, "smoking gun", "plumb through", "byte for byte", "byte identical", seam, "load bearing", "the wire".

@RTK.md
