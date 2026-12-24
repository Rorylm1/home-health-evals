from pathlib import Path
import json,sys
expected=json.loads(Path(__file__).with_name('expected.json').read_text())
answer_path=Path(sys.argv[1])
log=Path(sys.argv[2])
log.mkdir(parents=True,exist_ok=True)
ok=False
try:
    if answer_path.is_symlink() or not answer_path.is_file() or answer_path.stat().st_size>65536:raise ValueError
    d=json.loads(answer_path.read_text())
    if not isinstance(d,dict):raise ValueError
    checks={k:type(d.get(k)) is type(v) and d[k]==v for k,v in expected.items()}
    ok=all(checks.values())
except (ValueError, OSError, RecursionError):
    checks={'valid_answer':False}
(log/'fields.json').write_text(json.dumps(checks))
(log/'reward.txt').write_text('1' if ok else '0')
