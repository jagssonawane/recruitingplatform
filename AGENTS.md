# Maritime recruitment

The project is at specification and SQL schema stage. No application dependencies, environment files or development server exist yet. Use Git, Bash, Python 3.11+ with sqlite3, authenticated GitHub CLI and Codex with subagents enabled. Use synthetic candidate records only.

Run `bash factory/checks.sh` from the checkout root. This validates factory scripts and configuration and smoke-tests the draft SQLite schema when present. Add application lint, tests and build commands as the stack lands.

## Software factory

### OpenAI model assignments

Launch from the project root with `factory/bin/start-codex` to select the configured orchestrator. In an existing Codex session the active model coordinates. Invoke `$factory status` or `$factory run <issue>`. The latter processes a labeled GitHub issue and may push branches and merge approved PRs. Publish the factory on the default branch first.

| Stage | Model |
| --- | --- |
| Orchestration, intake, medium-risk code and UX | gpt-6.2-sol |
| Specification, build, approval, high-risk code and security | gpt-6.3-astra |
| Low-risk code and UI | gpt-6-luna |

Keep `factory/config.json` and `.codex/agents/*.toml` in sync. The project skill at `.agents/skills/factory/SKILL.md` dispatches roles using `factory/roles/`. The builder runs checks explicitly before the independent gate. Per-job costs are unavailable without attributable usage. Check Codex usage separately. These settings apply only to development.

Only `factory/bin/job` writes job metadata in `factory/jobs/`. Exclude both that directory and the independent checkouts under `.worktrees/` from indexing and scans. For the dashboard run `python3 -m http.server 8000 --bind 127.0.0.1 --directory factory` and visit http://127.0.0.1:8000/dashboard.html.

Factory source is zazencodes/zazencodes-season-3, src/software-factory-claude-code-v2 at 92685baeafd2d50234f3849126d22f4dcdb6afdf. Local adaptations cover checks, reviewer guidance and approval policy. See factory/LICENSE.
