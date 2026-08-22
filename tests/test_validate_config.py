import json, pathlib, subprocess, sys
ROOT=pathlib.Path(__file__).parents[1]
def run(p): return subprocess.run([sys.executable, '-c', 'import json,sys; json.load(open(sys.argv[1]))', str(p)], capture_output=True)
def test_examples_are_json_and_required_fields():
    for p in (ROOT/'configs/examples').glob('*.json'):
        d=json.loads(p.read_text()); assert all(k in d for k in ('distribution','version','architecture','bootMode','storage','identity','localization','packages'))
def test_schema_is_valid_json(): json.loads((ROOT/'configs/schema.json').read_text())
def test_invalid_json_is_rejected(tmp_path):
    p=tmp_path/'bad.json'; p.write_text('{bad')
    assert run(p).returncode != 0
