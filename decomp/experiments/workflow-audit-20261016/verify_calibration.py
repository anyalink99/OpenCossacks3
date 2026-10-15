"""Independent parent recheck of archived candidate binaries and provenance."""
import json
import sys
from pathlib import Path

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
sys.path.insert(0, str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from address_link import load_pe, sha

read = lambda p: json.loads(p.read_text(encoding='utf-8'))
cal = OUT/'calibration'
full = read(cal/'selection.json')
reported = read(cal/'report.json')
native, _, _, pins = pilot.inputs()
assert pins == full['pins'] == reported['pins']
assert sha((cal/'selection.json').read_bytes()) == reported['selection_sha256']
rows = {r['name']:r for r in full['functions']}
accepted = {r['name']:r for r in reported['functions'] if r['proof_status'].endswith('_exact')}
verified = {}
artifacts = {}
for path in sorted((cal/'compile').glob('*/report.json')):
    directory = path.parent
    binary, map_path = directory/'build/Pilot.dll', directory/'build/Pilot.map'
    pe = load_pe(binary.read_bytes())
    artifacts[str(binary.relative_to(OUT))] = sha(binary.read_bytes())
    artifacts[str(map_path.relative_to(OUT))] = sha(map_path.read_bytes())
    proposals = read(directory/'submissions.json')
    proof_rows = {r['name']:r for r in read(path)['rows']}
    for n, p in enumerate(proposals, 1):
        name = p['name']
        if name not in accepted or not proof_rows[name]['status'].endswith('_exact'): continue
        unit = 'PilotUnit%02d' % n
        saved = (directory/(unit+'.pas')).read_text(encoding='utf-8')
        assert saved == p['source'].replace('PilotUnit',unit)
        proof = pilot.check_compiled(pe,directory,rows[name],native,p.get('dependencies',[]),unit)
        assert proof['status'] == proof_rows[name]['status']
        assert proof['compiled_sha256'] == proof_rows[name]['compiled_sha256']
        verified[name] = {'status':proof['status'],'native_bytes':rows[name]['declared_bytes'],'round':directory.name}
assert set(verified) == set(accepted)
assert sum(r['native_bytes'] for r in verified.values()) == reported['accepted_bytes']
result = {'pins_unchanged':True,'archived_source_matches_submissions':True,
          'verification':'Independent re-run of unchanged MAP/CFG/body proof over archived DLLs; not a fresh compiler or runtime test',
          'accepted':len(verified),'accepted_bytes':sum(r['native_bytes'] for r in verified.values()),
          'rows':verified,'artifact_sha256':artifacts}
(OUT/'independent-validation.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k not in ['rows','artifact_sha256']},indent=2))
