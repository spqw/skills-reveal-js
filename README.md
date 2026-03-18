# skills-reveal-js

Focused agent skills for building and debugging Reveal.js presentations.

## Skills included

- `reveal-js-debugging`

## Install with `npx skills`

Once this repo is pushed to GitHub as `spqw/skills-reveal-js`, install the skill with:

```bash
npx skills add spqw/skills-reveal-js@reveal-js-debugging -g -y
```

## Local structure

- `.agents/skills/reveal-js-debugging/SKILL.md` — Reveal.js debugging skill
- `scripts/link-skills.sh` — locally link skills into Codex and Pi
- `scripts/skill-link-status.sh` — verify local links and repo status

## Local installation for Codex and Pi

Install or refresh symlinks:

```bash
./scripts/link-skills.sh
```

Check link health:

```bash
./scripts/skill-link-status.sh
```
