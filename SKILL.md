---
name: idea-pipeline
description: Run a new idea through a five-stage validation pipeline — clarify, kill-test, simplest version, build plan, go/no-go verdict. Use the moment an idea shows up, before any code gets written.
---

# Idea Pipeline

An idea just arrived. Run it through all five stages in one sitting. Do not skip the kill-test, and do not start building until stage 5 says go.

## Stage 1 — Clarify

If the idea came inline, restate it. Otherwise ask: "What's the idea?"

Then pin it down with at most 4 batched questions:
- Who specifically uses this? (a person, not a demographic)
- What do they do today instead?
- One-off tool, ongoing system, or something to sell later?
- What does "done" look like — CLI, app, automation, document?

Restate the idea in two sentences max. Get a "yes, that's it" before proceeding.

## Stage 2 — Kill-test

Argue **against** the idea, for real — not strawmen:

- **Exists already?** Search memory and, if available, the web. Name the closest existing thing and why someone would or wouldn't switch.
- **Effort-to-payoff** — honest build estimate vs. honest value. Count maintenance, not just the build.
- **The user's actual constraint** — does this compete with something more valuable they should do instead?
- **The graveyard test** — why do things like this usually end up abandoned?

End with a kill-score: **KILL / WOUNDED / SURVIVES** and one paragraph why. If KILL, stop here and say so plainly — the pipeline succeeded, it just succeeded early. The user can override, but make them say it.

## Stage 3 — Simplest version

For survivors: define the 20% that proves the whole thing.

- Cut every feature that isn't load-bearing for the core promise
- Prefer boring tech the user already runs over new infrastructure
- State what's deliberately NOT in v1, so scope creep has to announce itself

One paragraph + a bullet list of what v1 does. No abstractions for single-use code, no configurability nobody asked for.

## Stage 4 — Build plan

Produce the plan:
- **Goal** — one sentence, in the user's words
- **Engine / config split** — which logic is reusable engine, what lives in `user_config.json` (personal keys, names, paths). Build for resale from day one even if it's personal today.
- **Files** — exact paths to create or change
- **Steps** — numbered, each with its verification ("step works when X happens")
- **Risks** — the one or two things most likely to bite

## Stage 5 — Go/no-go

A verdict, not a pep talk:
- **GO** — plan is sound, payoff beats effort, start with step 1
- **GO, BUT LATER** — sound, but name what it's blocked behind
- **NO-GO** — write the one-line epitaph and what was learned

If GO: offer to begin executing the plan immediately.

## Rules

- The whole pipeline runs in one sitting. Never leave an idea half-validated overnight.
- Stage 2 must contain at least one argument the user will not enjoy reading. If the kill-test reads polite, redo it.
- A killed idea is a win. Say so.
