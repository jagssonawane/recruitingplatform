# Maritime recruitment

The project is at specification and SQL schema stage. No application dependencies, environment files or development server exist yet. Use Git, Bash, Python 3.10+ with sqlite3, authenticated GitHub CLI and Claude Code 2.1.257 or newer. Use synthetic candidate records only.

Run `bash factory/checks.sh` from the checkout root. This validates factory scripts and configuration and smoke-tests the draft SQLite schema when present. Add application lint, tests and build commands as the stack lands.

## Software factory

In Claude Code, `/factory run` processes open GitHub issues labeled `factory` through intake, specification, build, gate, review and approval. Each job has one PR and may merge automatically. Push the installation to the default branch before use.

Only `factory/bin/job` writes job metadata in `factory/jobs/`. Exclude both that directory and the independent checkouts under `.worktrees/` from indexing and scans. For the dashboard run `python3 -m http.server 8000 --bind 127.0.0.1 --directory factory` and visit http://127.0.0.1:8000/dashboard.html.

Factory source is zazencodes/zazencodes-season-3, src/software-factory-claude-code-v2 at 92685baeafd2d50234f3849126d22f4dcdb6afdf. Local adaptations cover checks, reviewer guidance and approval policy. See factory/LICENSE.
