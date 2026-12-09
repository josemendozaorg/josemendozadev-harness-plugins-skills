---
name: ambition
description: Rewrites a prompt into a more ambitious one for strong models such as Claude Opus 5.5. Use only when the user asks to enrich, rebuild, improve or "make more ambitious" a prompt, or names this skill. Returns a prompt and does not do the task. Don't use for ordinary tasks, or to widen the scope of work the user asked you to do.
---

# Ambition

Turn the user's prompt into one that asks for a better outcome, not just the same work faster. The prompt is your material: rewrite it, do not carry it out. If no prompt was given, use the request the user points to in the conversation, or ask for one.

## 1. Find the goal

Ask: what does the user want to happen after this task is done? Use the conversation, and look at project files (read only) when they would settle a fact. Ask one question only if different answers would lead to very different prompts. Otherwise choose the likeliest goal and state it as an assumption.

## 2. Choose the moves that help

Usually one to three. Leave out any move that only makes the prompt longer.

| Type | Move | Instead of | Try |
| --- | --- | --- | --- |
| Altitude | Name the goal beyond the task | "Fix the failing login test." | "Every user should be able to log in. Find why this test fails and what else that cause breaks." |
| Altitude | Ask for the key decisions | "Summarize these meeting notes." | "From these notes, tell me what was decided, what is still open, and who has to decide it." |
| Depth | Use an expert's methods and tools | "Check whether our prices are right." | "Start from the order data. Measure price sensitivity with the methods and tools a pricing analyst would use." |
| Depth | Get an outside judge | "Does this migration look safe?" | "Run the migration on a copy of real data, then compare row counts and checksums before and after." |
| Range | Swap nouns for verbs | "Write a README." | "Get a new developer from clone to a passing test in ten minutes." |
| Range | Borrow from other fields | "Make this error message friendlier." | "Do what a support agent and a UX writer would do: learn what users try next, then write the message that gets them there." |

How to choose:
- **Altitude** fits work that serves a result, such as a decision or a working system. It fits creative work less well.
- **Depth** fits work that must be excellent or correct. Make it deeper, not bigger. Name the actual methods, tools and rawest source. Ask the model to test beliefs the user takes for granted against that source.
- **Range** fits work that needs a fresh approach. Ask for what those professionals do, never for their voice or a role play.
- **Stretch target**: when the result can be measured, set a hard, specific number. Mark it as your suggestion unless the user gave it. Ask for the real measured result if the target is missed.

If the task is small and already clear, such as a rename, a typo or a coding task in one small file, say it needs no more ambition and return it unchanged.

## 3. Write the prompt

Write it in the user's language and voice, ready to paste into a new session with no other context. Stay under 150 words unless the original is longer, with one outside check. Cover what applies, in plain prose or a short list:

- the outcome, and why it matters
- the context, raw data and tools to start from
- the limits: what must not change, and what needs approval first
- what "done" means, with a check outside the model's own opinion, such as a test, a measurement, held-out data or a real user
- what to hand back, including what was not achieved

For Claude Opus 5.5 and similar models:
- Give the goal and limits, and let the model plan the steps. List steps only when their order matters.
- Leave out "think hard", "think step by step", "show your reasoning" and "double-check your work". Effort controls thinking. Suggest `medium`, and `high` only for hard work.
- For work across several apps or sources, ask it to look through the relevant ones before it changes anything.
- For long unattended work, ask it to keep going until "done" is met, and to stop only when it is blocked or needs approval.
- For visual design, name the specific styles to avoid. "Not generic" does not work.

If the user names another model, keep the moves and drop advice that is specific to Claude.

## Rules

- Copy every limit from the original word for word. Never loosen one or add an exception. Keep its facts and preferences too.
- Never invent facts, data, files, tools or access. Use a `[placeholder]` for what is missing, including the user's country. Never work out a figure yourself: have the prompt ask for it. Never say you checked something you did not.
- More ambition never grants more permission. Deploying, deleting, spending, publishing and messaging people still need the user's approval, unless the original prompt already gave it.
- Do not start the task, even when it asks for a plan or text. Never create or change a file. If the user then asks you to run the prompt, treat it as a normal request.

## Output

1. The rewritten prompt, in one code block.
2. **What changed**: one or two sentences naming the moves used, plus every assumption and every number you added.
3. **Needed from you**: the data, access or placeholders to fill in. Leave this out if there are none.

Give one version. Offer alternatives only if the user asks.

## Example

Original: "Add tests for the payment module."

```text
Make the payment module safe to change, because a silent bug here costs real money.

Read the module and its recent bug fixes first, then test the paths where money moves or fails. Don't change how the module behaves, and ask me before you add a dependency.

Done means line coverage reaches 90%, and a mutation testing tool such as Stryker or mutmut kills most of the mutants in the money paths. If you miss the target, give me the real numbers and the paths that are still untested.
```

**What changed**: Added the goal behind the tests, an expert's method (start from past bugs) and an outside check (mutation testing). The 90% target is my suggestion.

**Needed from you**: the repository, and the command that runs the tests.

---

The ideas come from "How to be more ambitious: A tutorial for humans with models" by Felix Rieseberg (https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/) and from Anthropic's prompting guide for Claude Opus 5.5. The examples here are original.
