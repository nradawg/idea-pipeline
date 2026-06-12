# idea-pipeline

Install it, type your idea, and it runs the full validation gauntlet before you write a line of code.

## The problem

The most expensive thing a builder does is build the wrong thing enthusiastically. Ideas feel best at the exact moment they've been validated least.

## The twist

This pipeline runs **immediately on install** — the installer ends by launching your first run. Your idea goes through five stages in one sitting: clarify → kill-test → simplest-version → build plan → go/no-go. The kill-test stage exists to murder the idea cheaply; only ideas that survive get a build plan. And every build plan it produces separates the **engine** (reusable logic) from a **user_config** (your personal settings), so anything you build is one step from sellable.

## Install

```bash
git clone https://github.com/nradawg/idea-pipeline.git
cd idea-pipeline && bash install.sh
# installer offers to start your first run on the spot
```

## Use

```
/idea-pipeline your idea here
```

Twenty minutes later you have either a build plan you trust or a dead idea that cost you nothing.

## The five stages

1. **Clarify** — what is this actually, who is it for, in plain words
2. **Kill-test** — the strongest case *against* building it, argued for real
3. **Simplest version** — the 20% that proves the whole thing
4. **Build plan** — files, steps, engine/config split, verification per step
5. **Go/no-go** — a verdict with reasons, not a cheerleader

MIT licensed.
