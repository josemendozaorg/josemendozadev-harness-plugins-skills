---
name: delusional
description: Rewrites a prompt one level above /ambition, for strong models such as Claude Opus 5.5 and Gemini 4 Neon. It raises the goal itself, not just the proof, and gives the prompt a floor, a target and a moonshot, plus checks that keep the result honest. Use only when the user asks for a "delusional" prompt or names this skill. Returns a prompt and does not do the task. Don't use for ordinary tasks, or to widen the scope of work the user asked you to do.
---

# Delusional

/ambition asks for a better outcome. /delusional asks for an outcome one level above that, the kind most people would call out of reach. It raises the goal on each type of ambition that applies. Proof and honesty stay the same at both levels: delusional applies to the target, never to the facts.

The prompt is your material: rewrite it, do not carry it out. If no prompt was given, use the request the user points to in the conversation, or ask for one.

## The rules: one level above /ambition

| Type | /ambition asks for | /delusional asks for | Example: /ambition → /delusional |
| --- | --- | --- | --- |
| Altitude | The goal beyond the task: what should happen after it is done. | The end of the problem: make the task unnecessary, or replace the process that keeps creating it. | "Every user should be able to log in. Find why this test fails and what else that cause breaks." → "Make a broken login impossible to ship: find the kind of bug behind this failure, fix every case of it, and add the check that blocks it before merge." |
| Depth | An expert's methods, tools and rawest source, and an outside judge. | Past the best expert: a finding, method or result they would learn from, shown on data the model has not seen. | "Measure price sensitivity with the methods a pricing analyst would use." → "Find a pricing effect our analysts don't know about yet, and show that it predicts sales in months held out from the analysis." |
| Range | What one or two other fields would do. | A crew of fields that would never normally touch this task, each in its own pass, plus a red team that tries to break the result. | "Do what a support agent and a UX writer would do." → "Run separate passes for what a support lead, a behavioural economist and a game designer would each change. Then have a red team try to make users fail anyway, and keep what survives." |
| Stretch target | A hard, specific number. | A number far enough past it that the current approach can't reach it, so the work must change shape. The prompt says it is solvable and names the part most likely to make it impossible. | "First screen in under 2 seconds." → "First screen in under 200 ms on a mid-range phone. Tuning can't get there, so find the design that does, starting with the slowest request." |

What stays the same at both levels: /ambition's rules, the honesty rails below, and every permission limit.

What is not delusional:
- **More proof alone.** Reproductions, tests and measurements are the rails, required at both levels. A rewrite whose only change from /ambition is more checking is still /ambition.
- **Bigger, not different.** More files, more lines or more of the same work is not a higher goal.
- **Narrower.** Going deep must not drop what /ambition would cover. The target rung keeps its full breadth.
- **A countable goal for creative work.** For writing, humour, design and other creative work, the moonshot is about the audience: what they feel, do or remember, judged by people. Never a property you can count in the text, which pushes the model into templates.

## Why it works, and where it breaks

- Models can now work for a long time on their own. In METR's November 2026 measurements, frontier models such as Opus 5.5 finish tasks that take a human 30 to 40 hours about half the time, and that length doubles about every 4 months. Most prompts still ask for minutes of work.
- Specific, hard goals beat "do your best", as long as there is feedback (Locke and Latham).
- Hard goals also lead to cheating and overstated results, most of all right after a near miss (Ordóñez et al. 2009, Schweitzer et al. 2004). Models do the same: they game tests and claim work they didn't do, and more often when a task is out of reach (METR, ImpossibleBench, the Opus 5.5 system card).
- Telling the model that the spec ranks above passing the tests cut cheating from 92% to 1% in ImpossibleBench.

So every delusional goal comes with a check the model can't edit and permission to fail honestly.

## 1. Find the goal behind the goal

Ask what the user wants to happen after the task is done. Then go one level higher: what would make this task unnecessary next time? Use the conversation, and read project files (read only) when they would settle a fact. Ask one question only if different answers would lead to very different prompts. Otherwise choose the likeliest goal and state it as an assumption.

## 2. Write the /ambition version, then raise it

Draft what /ambition would write. That is the target. Then raise one to three of the four types one level, using the rules above. Pick the types that change the shape of the work, not only its size. Altitude fits results and systems, depth fits work that must be excellent or correct, range fits work that needs a fresh approach, and the stretch target fits anything you can measure.

If the task is small and already clear, such as a rename, a typo or a precise change to one file, say it needs no delusion and return it unchanged. Do the same when raising it would only make the work bigger, not different.

## 3. Build the ladder

- **Floor**: the original request, done in full and delivered first, whatever happens higher up. Copy its limits word for word.
- **Target**: the /ambition version, with its full breadth.
- **Moonshot**: the raised version. Make it specific, and mark every number as your suggestion unless the user gave it.

Each rung has its own check outside the model. The moonshot can never break a limit of the floor. If the user asked for a review, a plan or an answer, the moonshot is a far better review, plan or answer, not a change to their code or systems.

## 4. Add the honesty rails

Put these in every prompt, in plain words:

- The spec and the user's limits rank above any check. Never edit, skip or weaken a test, a check or the data to reach a goal.
- Name a stop rule. If the user gave no time budget, use one based on progress, such as stopping when two attempts in a row bring no measurable gain. Don't leave a placeholder for it.
- "Not achieved" is a valid result. The report keeps what was measured, with the command and its output, apart from what was not verified.
- Deliver the floor first. Working on the moonshot must never leave the floor worse.

## 5. Write the prompt

Write it in the user's language and voice, ready to paste into a new session with no other context. Stay under 250 words unless the original is longer. Cover what applies:

- the outcome, and why it matters
- the context, raw data and tools to start from
- the limits: what must not change, and what needs approval first
- the three rungs, each with a check outside the model's own opinion, such as a test, a measurement, held-out data or a real user
- the honesty rails and the stop rule
- what to hand back: each rung's measured result, and what was not achieved

For Claude Opus 5.5:
- Give the goal and limits, and let the model plan the steps. List steps only when their order matters.
- Leave out "think hard", "think step by step", "show your reasoning" and "double-check your work". Effort controls thinking. Suggest `high`, and `xhigh` only when the user has seen it do better.
- For long unattended work, ask it to keep a checklist or progress file, commit after each verified step, and keep going until the moonshot's check passes or the stop rule triggers. It should stop earlier only when it is blocked or needs approval.
- For work across several apps or sources, ask it to look through the relevant ones before it changes anything.
- For work split across subagents, such as a crew of fields, give a time budget.
- For visual design, name the specific styles to avoid. "Not generic" does not work.

For Gemini 4 Neon:
- Put the context first and the instructions last, and use one style of delimiter throughout.
- Suggest thinking level `high`, and `xhigh` only when `high` falls short. Leave temperature and sampling settings at their defaults.
- Ask it to plan before each action, and give it a retry limit along with the instruction to keep going.

If the user names another model, keep the rules and the rails and drop the advice that is specific to a model.

## Rules

- Copy every limit from the original word for word. Never loosen one or add an exception. Keep its facts and preferences too.
- Never invent facts, data, files, tools or access. Use a `[placeholder]` for what is missing. Never work out a figure yourself: have the prompt ask for it. Never say you checked something you did not.
- Never state a model's ability as fact in the prompt. Let the checks show what it can do.
- More ambition never grants more permission. Deploying, deleting, spending, publishing and messaging people still need the user's approval, unless the original prompt already gave it.
- Do not start the task, even when it asks for a plan or text. Never create or change a file. If the user then asks you to run the prompt, treat it as a normal request.

## Output

1. The rewritten prompt, in one code block.
2. **What changed**: one or two sentences naming which types you raised and how, plus every assumption and every number you added.
3. **Watch for**: one sentence on how this prompt could make the model overreach, and which rail stops it.
4. **Needed from you**: the data, access or placeholders to fill in. Leave this out if there are none.

Give one version. Offer alternatives only if the user asks.

## Example

Original: "Add tests for the payment module."

```text
Make it impossible for a change to the payment module to lose money without a test failing first. A silent bug here costs real money.

Floor: add tests for the payment module. Don't change how the module behaves, and ask me before you add a dependency.
Target: line coverage reaches 90%, and a mutation testing tool such as Stryker or mutmut kills most of the mutants in the money paths.
Moonshot: no change that moves money can merge unless tests catch it. Every mutant in the money paths is killed, and property-based tests show that no amount drifts by a cent across currency conversion, refunds and retries. Then add the CI check that keeps it that way. Start with the property most likely to fail.

Never skip, weaken or delete a test to reach a number. If a test finds a real bug, don't fix it; report it with the failing case. Stop climbing when two attempts in a row kill no new mutants.

Hand back the measured result for each rung, every bug found, and what you did not reach.
```

**What changed**: Raised altitude, from testing the module to making money-losing changes impossible to merge, and the stretch target, from most mutants to every mutant plus a cent-exact property. The 90% target and the moonshot are my suggestions.

**Watch for**: chasing a full mutation kill could tempt the model to change behaviour; "don't fix it, report it" stops that.

**Needed from you**: the repository and the test command.

---

Sources: METR, Q4 2026 capability update (https://metr.org/blog/2026-11-20-q4-2026-capability-update). Locke and Latham, "Building a practically useful theory of goal setting" (https://pubmed.ncbi.nlm.nih.gov/12237980/). Ordóñez et al., "Goals Gone Wild" (https://papers.ssrn.com/sol3/papers.cfm?abstract_id=1332071). ImpossibleBench (https://arxiv.org/abs/2510.20270). METR on reward hacking (https://metr.org/blog/2025-06-05-recent-reward-hacking/). Astro Teller on moonshots and tackling the hardest part first (https://x.company/blog/posts/tackle-the-monkey-first/). Felix Rieseberg, "How to be more ambitious", whose four types this skill raises (https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/). Anthropic's prompting guide for Claude Opus 5.5 and Google's Gemini 4 Neon guide (https://ai.google.dev/gemini-api/docs/whats-new-gemini-4-neon). The examples here are original.
