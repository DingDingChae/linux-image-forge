#!/usr/bin/env bash
set -euo pipefail
cfg=${1:?usage: build-image.sh CONFIG.json [--dry-run]}; dry=0; [[ ${2:-} == --dry-run ]] && dry=1
root=$(cd "$(dirname "$0")/.." && pwd); "$root/scripts/validate-config.sh" "$cfg" >/dev/null
readarray -t vals < <(python3 - "$cfg" <<'PY'
import json,sys; d=json.load(open(sys.argv[1])); print(d['distribution']); print(d['version']); print(d['architecture']); print(d['bootMode']); print(d['output'])
PY
); dist=${vals[0]}; ver=${vals[1]}; arch=${vals[2]}; modes=${vals[3]}; out=${vals[4]}; ts=$(date -u +%Y%m%dT%H%M%SZ); mkdir -p "$out"
for mode in $([[ $modes == both ]] && echo bios uefi || echo "$modes"); do
  stem="${dist}-${ver}-${arch}-${mode}-${ts}"; work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
  python3 - "$cfg" "$work" <<'PY'
import json,sys; d=json.load(open(sys.argv[1])); w=sys.argv[2]
open(w+'/meta-data','w').write('instance-id: forge-'+d['identity']['hostname']+'\nlocal-hostname: '+d['identity']['hostname']+'\n')
pk=' '.join(d['packages']); keys='\n'.join('    - '+x for x in d['identity'].get('sshAuthorizedKeys',[]))
u=f'''#cloud-config\nlocale: {d['localization']['locale']}\ntimezone: {d['localization']['timezone']}\npackage_update: true\npackages: [{', '.join(repr(x) for x in d['packages'])}]\nusers:\n  - name: {d['identity']['username']}\n    sudo: ALL=(ALL) NOPASSWD:ALL\n    groups: [sudo]\n    shell: /bin/bash\n    ssh_authorized_keys:\n{keys or '      []'}\nssh_pwauth: false\nwrite_files:\n  - path: /etc/hostname\n    content: {d['identity']['hostname']}\nruncmd:\n  - [ systemctl, enable, --now, ssh ]\n'''
open(w+'/user-data','w').write(u)
PY
  if ((dry)); then echo "DRY-RUN $out/$stem.iso (seed files in $work)"; continue; fi
  command -v xorriso >/dev/null || command -v genisoimage >/dev/null || { echo 'missing xorriso/genisoimage' >&2; exit 2; }
  tool=$(command -v xorriso || command -v genisoimage); "$tool" -as mkisofs -volid CIDATA -joliet -rock -output "$out/$stem.iso" "$work/user-data" "$work/meta-data"
  echo "$out/$stem.iso"
done
