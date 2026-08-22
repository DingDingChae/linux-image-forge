#!/usr/bin/env bash
set -euo pipefail
cfg=${1:?usage: validate-config.sh CONFIG.json}
python3 - "$cfg" <<'PY'
import json, re, sys
p=sys.argv[1]
try: d=json.load(open(p, encoding='utf-8'))
except Exception as e: raise SystemExit(f"invalid JSON: {e}")
req={'distribution','version','architecture','bootMode','output','storage','identity','localization','packages'}
missing=req-set(d); extra=set(d)-{'distribution','version','architecture','bootMode','output','storage','identity','localization','packages','disk','network'}
if missing or extra: raise SystemExit(f"missing={sorted(missing)} extra={sorted(extra)}")
if d['distribution'] not in ('debian','ubuntu'): raise SystemExit('distribution must be debian or ubuntu')
allowed={'debian':{'12','13'},'ubuntu':{'24.04'}}
if str(d['version']) not in allowed[d['distribution']]: raise SystemExit('unsupported distribution/version')
if d['architecture'] not in ('amd64','arm64') or d['bootMode'] not in ('bios','uefi','both'): raise SystemExit('invalid architecture or bootMode')
if not isinstance(d['storage'],dict) or not isinstance(d['storage'].get('sizeGiB'),int) or d['storage']['sizeGiB']<2: raise SystemExit('storage.sizeGiB must be an integer >= 2')
i=d['identity']; l=d['localization']
if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9.-]{0,62}',i.get('hostname','')): raise SystemExit('invalid identity.hostname')
if not re.fullmatch(r'[a-z_][a-z0-9_-]{0,31}',i.get('username','')): raise SystemExit('invalid identity.username')
if not isinstance(i.get('sshAuthorizedKeys',[]),list) or not all(isinstance(x,str) for x in i.get('sshAuthorizedKeys',[])): raise SystemExit('sshAuthorizedKeys must be strings')
if not isinstance(l.get('timezone'),str) or not isinstance(l.get('locale'),str): raise SystemExit('localization requires timezone and locale')
if not isinstance(d['packages'],list) or not all(isinstance(x,str) and re.fullmatch(r'[A-Za-z0-9.+-]+',x) for x in d['packages']): raise SystemExit('packages contains invalid name')
print(f'valid: {p}')
PY
