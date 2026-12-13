# python-skills

Agent skills for writing Python, packaged as a Nix flake. Each skill is a directory under `skills/` with a `SKILL.md` and its own sub-flake, built by agent-skills-nix; `source.nix` states the owner its package keys carry.

## Build and test

Enter the dev shell with `nix develop`; project AI skills are declared in `.agents/skills.yaml` (reconcile with `nix run github:nhooey/agent-skills-nix#reconcile`), and `menu` lists the dev shell commands:

- `check`: builds every skill package and the aggregate, runs `checks/preferences-section-test.sh` on each skill's "Your preferences" line, and fails on any file `fmt` would change.
- `fmt`: formats every file, nixfmt over `.nix` and prettier over Markdown and YAML.
- `update-flake`: updates the flake inputs and rewrites `flake.lock`.
