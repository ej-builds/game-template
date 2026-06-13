# (game name goes here)

(one line about what this game is)

**Live at**: https://ej-builds.github.io/THIS-REPO-NAME/

## What this is

A browser game. Open the link above to play it — works on phones too.

Built with [Claude Code](https://claude.com/product/claude-code) as the build partner: describe what you want, it writes the code, you test it, iterate.

## How it works

- The whole game is one file: `index.html`. No installs, no build step.
- Every push to `main` deploys automatically to the live URL via GitHub Actions (takes about 30 seconds).
- `CLAUDE.md` holds the working agreement for the AI build partner.

## Starting a new game from this template

**Easiest — one command** (from any folder with a copy of `new-game.sh`):

```bash
./new-game.sh racing-game
```

That creates the repo, enables Pages, kicks the first deploy, and clones it locally.

**Or via the website:** template repo → green **Use this template** → name it → then one extra step: new repo → Settings → Pages → Source: **GitHub Actions** (then re-run the deploy in the Actions tab).

Either way, then: open the folder, run `claude`, and tell it what you're building.
