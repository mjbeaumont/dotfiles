# Applied AI Practice Plan

Five sessions of about two to three hours each. Each session builds on the last, so the result is one small project instead of five disconnected exercises. Go at any pace. Skipping a week costs nothing.

## The project

Build a mini "environment" for web app tasks. A model builds a small web app, a grader scores it, and you measure how often it succeeds. This covers Python, the agent loop, graders, evals, and reward hacking at a small scale.

## Session 1. Python setup and a first model call

- Set up a project with `uv`. Learn how it handles dependencies and virtual environments.
- Write a script that sends a prompt to a model API and prints the reply.
- Ask the model for structured JSON output. Validate it with a typed model such as Pydantic.
- Write one test with pytest.

**Goal:** Python feels less foreign. The tooling will be the strangest part coming from pnpm.

## Session 2. Agent loop from scratch

- Give the model three tools. One writes a file, one reads a file, and one lists a directory. Restrict all three to a single sandbox folder.
- Write the loop yourself. Call the model, run any tool calls, append the results, and repeat until the model stops.
- Give it a task like "build a single-page todo app in one HTML file."
- Print every step so you can watch what it does.

**Goal:** Understand the loop that every agent framework wraps. Type this one yourself instead of having an agent write it.

## Session 3. A Playwright grader

- Use Playwright for Python to open the generated app.
- Write five or six checks. For example, add a todo, mark it done, delete it, reload the page, and confirm the empty state.
- Return a score from 0 to 1 instead of pass or fail.

**Goal:** See that a grader is a smoke test with a number at the end.

## Session 4. A tiny eval harness

- Write three or four task variants, such as a todo app, a counter, a form with validation, and a filterable list.
- Run each task five times. Save every transcript and score to a JSONL file.
- Compute pass rates and look at how much results vary between runs.
- Change one thing, such as the system prompt or the model, and compare.

**Goal:** Feel how noisy model output is. Deciding whether a difference is real is the same question as reading an A/B test.

## Session 5. Break your own grader

- Write a lazy solution that scores well but is clearly bad. For example, hardcode the expected text or hide broken UI where the checks don't reach.
- Tighten the grader until the lazy solution fails.
- Add a model-graded rubric. Have a model score each app against your written definition of "good frontend." Compare its scores with your own judgment on a few apps.

**Goal:** Understand reward hacking firsthand. See where automated grading and human taste diverge.

## Optional reading

Learn basic RL vocabulary and map it onto the project.

| Term | In this project |
|------|-----------------|
| Environment | The sandbox plus the tasks |
| Rollout | One agent run |
| Reward | The grader's score |
| Policy | The model |

Training a model at home is not necessary. Building the environment and the grader is the applied part.

## Ground rules

- Cap API spend at something small. The whole plan should cost a few dollars.
- Use an AI assistant to explain Python idioms, but write the loop and grader logic yourself.
- Stop after session 3 if energy runs out. Sessions 1 to 3 cover most of the value.
