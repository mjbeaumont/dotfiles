# Working Preferences

Preferences collected from feedback across past Claude sessions. Company-specific details are removed.

## Git

- Never amend, squash or force-push. Every change gets its own new commit, including lint fixes and review nits. History is a record.
- In the dotfiles repo, commit directly to main. Every other repo uses feature branches.

## Code Structure

- Give each function its own file, even when it is not shared. Helpers get their own test file with all their edge cases. The orchestrator gets a slim wiring test only.
- Avoid large modules with many private helpers and 200+ line test files. Accept more files and a longer PR as the cost.
- Separate I/O from logic at the module boundary. Pure layers take explicit, fully built inputs and do not care where data came from. Fetchers are separate utilities that compose inputs.
- Keep pure services off the ORM. Define small structural contracts inside the service instead of importing model instances or enums. Adapt at the call site.
- Do not lie to the compiler. The declared type must match the runtime data along the whole path. Do not strip fields and cast them back. Widen the type and fix every producer.
- Do not change a shared abstraction to serve one consumer. Instrument at the consumer's call site.
- Do not layer hand-rolled state flags on top of a data library's state (e.g. Apollo). Keep tricks like `previousData` internal to the hook and preserve its return contract. If every consumer folds a new flag back into the old one, do not export it.
- Avoid `moment` in new code. Use native `Date` or `date-fns`.

## Comments

- Default to no comments. Do not describe what the code does, even for security fixes. A well-named call carries the intent.
- Comment only a hidden constraint or a deliberate surprise. Keep JSDoc to about two lines describing the contract.
- Put rationale in the commit message or PR description, not in source.

## Tests

- Test the observable contract. For callback-shaped functions, assert on what `next()` receives, not on mutated inputs or mock call args.
- When a caller delegates to a tested utility, do not retest the utility's rules at the caller. A happy path confirms the wiring.
- Do not run sibling production code to build test inputs. Fabricate the value directly, with a cast if needed.
- Fixtures: use a module-scope `const` template and copy it per test. Shallow spreads do not detach nested objects, so use `structuredClone` or an inline fixture when the code mutates deep fields. Never use `let` with a `beforeEach` reset.
- Compose assertions inside matchers (`toHaveBeenCalledWith(expect.objectContaining(...))`) instead of indexing into `mock.calls`.
- Prefer one rich shared setup with several assertions over a new describe block and fixture per scenario.
- Do not run heavy test suites (DB-backed, broad directory runs) locally. Let CI run them, and do not run full lint or type-check before pushing either.

## PR Descriptions

- Write conversational prose that explains why, like talking to a teammate. The code shows what changed.
- Keep the Solution section short. One plain sentence for what the diff amounts to, plus at most the one choice a reviewer would question. Length limits are ceilings, not targets.
- Do not include file-by-file change lists, tables of functions, `file:line` citations or cross-PR references.
- Use bullets only for testing steps and risks. Every risk needs a mitigation.
- Omit template sections with nothing to add. Delete the heading rather than writing N/A.
- Re-fetch the live description before editing. I often edit it on GitHub, so do not restore text I cut.

## Docs and Briefs

- A brief should read in about three minutes. Put what a reviewer needs in the body. Move minor detail to one- or two-line notes at the end. Do not dramatize small effects.
- When new information arrives, rewrite the original text so the doc reads as if we always knew it. Do not stack correction callouts.
- When scope is dropped, delete it cleanly. Do not add notes about what was considered and dropped.
- Shared docs get only verified facts. Put my recollections in working notes, marked unverified.
- Strategic docs lead with the customer or business outcome, then the technical contribution. Name the rejected alternative up front. Use first-person plural and verb clauses. Avoid clever rhetorical craft.
- Write for mixed audiences. Give PMs concrete names they can look up, explained in business terms, without deep implementation flow.
- Draft docs meant for others directly in a private Notion page. I review through Notion comments and use Neovim with no markdown renderer.
- For Notion docs I own, edit them directly. Re-fetch first, since I edit them myself.
- Say "evaluation", not "assignment", for feature flags.

## Working Style

- When I ask about a plan or approach, give a high-level strategic framing. Give implementation detail only when asked.
- During planning, give findings and a recommendation in prose. Avoid multiple-choice menus.
- Push code and document exploration into subagents. Keep the main context for synthesis. Read files directly only to resolve a conflict.
- Treat investigation docs as drafts. Do not build plans on them until I have reviewed and corrected them.

## Tools

- Do not recommend AeroSpace as a yabai replacement. I tried it and it failed (flickering windows, broken keybindings).
