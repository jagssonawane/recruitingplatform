# Check the factory queue

Either method shows existing jobs without starting a build.

## In Codex

1. In a terminal at the repository root, run `factory/bin/start-codex`.
2. At the Codex prompt, enter `$factory status` to see the status of existing jobs.

## In a terminal

From the root of the main checkout, run `factory/bin/job summary`. It lists
locally recorded jobs with their issue, stage, round and pull request.
You can run it without opening Codex.

## Start or resume one issue

When you're ready to start or resume work on a GitHub issue labeled `factory`,
enter `$factory run <issue>` in Codex. Replace `<issue>` with the issue number.
