#!/usr/bin/env bash
set -euo pipefail
git diff --check
python3 - <<'PY'
from pathlib import Path
import json, re, sqlite3
config = json.loads(Path('factory/config.json').read_text())
if not config['base_branch'] or config['merge_method'] not in ('merge','squash','rebase'):
    raise ValueError('Invalid branch or merge method')
for name in ('job','gate','route'):
    path = Path('factory/bin') / name
    compile(path.read_text(), str(path), 'exec')
for name in ('approver','builder','intake','spec-writer','reviewer-code','reviewer-security','reviewer-ui','reviewer-ux'):
    _, header, _ = Path('.claude/agents', name+'.md').read_text().split('---',2)
    keys = set(re.findall(r'^([\w-]+):',header,re.M))
    if keys != {'name','description','tools','model'} | ({'hooks'} if name=='builder' else set()):
        raise ValueError(f'{name} frontmatter: {keys}')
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
