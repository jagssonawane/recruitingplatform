#!/usr/bin/env bash
set -euo pipefail
git diff --check
python3 - <<'PY'
from pathlib import Path
import json, sqlite3, tomllib
config = json.loads(Path('factory/config.json').read_text())
if not config['base_branch'] or config['merge_method'] not in ('merge','squash','rebase'):
    raise ValueError('Invalid branch or merge method')
for name in ('job','gate','route'):
    path = Path('factory/bin') / name
    compile(path.read_text(), str(path), 'exec')
models = dict(config['models'])
for risk in ('low', 'medium', 'high'):
    models['reviewer-code-' + risk] = config['routing'][risk]['code']
for reviewers in config['surface_reviewers'].values():
    models.update({'reviewer-' + key: value for key, value in reviewers.items()})
for name, model in models.items():
    agent = 'factory-' + name
    spec = tomllib.loads(Path('.codex/agents', agent+'.toml').read_text())
    role = 'reviewer-code' if name.startswith('reviewer-code-') else name
    prompt = Path('factory/roles', role+'.md')
    if (spec['name'] != agent or spec['model'] != model or not model.startswith('gpt-')
            or str(prompt) not in spec['developer_instructions'] or not prompt.is_file()):
        raise ValueError(f'Invalid Codex profile: {agent}')
if not Path('.agents/skills/factory/SKILL.md').read_text().startswith('---\nname: factory\n'):
    raise ValueError('Missing Codex factory skill')
print(f'Validated {len(models)} Codex model profiles')
schema = Path('schema.sql')
if schema.exists():
    db = sqlite3.connect(':memory:')
    db.execute('PRAGMA foreign_keys=ON')
    db.executescript(schema.read_text())
    for table in ('profiles','questions','sessions','answers','scores','integrity_flags'):
        db.execute(f'SELECT * FROM {table} LIMIT 0')
    if db.execute('PRAGMA foreign_key_check').fetchall():
        raise ValueError('Broken schema references')
    print('SQLite schema smoke test passed')
print('Factory checks passed')
PY
