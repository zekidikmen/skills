# skills

Turkish-first decision and scoping skills for coding and non-coding agent workflows.

| Skill | Purpose | Stop point | Output |
|---|---|---|---|
| [`darla`](darla/SKILL.md) | Relentless frontier interview that turns fuzzy tasks into an actionable brief | 100% settled tree | Single-paragraph execution brief |
| [`netle`](netle/SKILL.md) | Decision graph interview for high-stakes choices (Turkish adaptation of `decision-architect`) | ~80% clarity | Leading recommendation, tradeoffs, remaining 20% options, next-step plan |
| [`toparla`](toparla/SKILL.md) | Reply-shaping rules that make every reply a turn the reader can act on (dialog adaptation of `i-have-adhd`) | None, applies to every reply | Replies that lead with the action, restate state and show the result |

## Install

```bash
npx skills add zekidikmen/skills
```

Or install one skill:

```bash
npx skills add zekidikmen/skills --skill darla
npx skills add zekidikmen/skills --skill netle
npx skills add zekidikmen/skills --skill toparla
```

## Sync local workspaces & agents

```bash
./sync.sh
```

## Credits

`toparla` is adapted from [`i-have-adhd`](https://github.com/ayghri/i-have-adhd) by Ayoub Ghriss (MIT License, Copyright (c) 2026 Ayoub Ghriss). It also borrows ideas and some wording from [`caveman`](https://github.com/juliusbrussee/caveman) (Apache-2.0), OpenChamber [`communication-style`](https://github.com/openchamber/openchamber) (MIT), [`poteto-mode`](https://github.com/cursor/plugins) and [`humanizer`](https://github.com/blader/humanizer) (MIT).
