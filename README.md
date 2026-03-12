# dotfiles

Madhu's machine config. Managed by [Bee 🐝](https://github.com/Bee-HQ/agent-swarm).

## Install

```bash
git clone https://github.com/Bee-HQ/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Contents

### `git/hooks/`

Global git hooks — apply to every repo on the machine via `core.hooksPath`.

| Hook | What it does |
|------|-------------|
| `pre-push` | Sends a Discord notification on every `git push` — repo, branch, trigger, and a clean description of what was pushed |

#### Trigger override

Write to `~/.git-hooks/.push-trigger` before pushing to label what caused it:

```bash
echo "Request from chat" > ~/.git-hooks/.push-trigger
echo "GH Issue #42"      > ~/.git-hooks/.push-trigger
echo "agent-swarm"       > ~/.git-hooks/.push-trigger
```

Or use the env var:
```bash
GIT_PUSH_TRIGGER="manual deploy" git push
```

Auto-detected if a commit message references a GH issue (`#123`). Defaults to `Manual`.

#### Discord channel

Notifications go to channel `1480054390579662880` via the `openclaw` CLI.
To change it, update `CHANNEL_ID` at the top of `git/hooks/pre-push`.
