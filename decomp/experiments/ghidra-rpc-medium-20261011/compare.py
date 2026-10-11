"""Human-readable diagnostics only; this never changes acceptance criteria."""
import difflib
import json
from pathlib import Path
import re
import sys

here = Path(__file__).resolve().parent
local = here.parents[1]/'.local/ghidra-rpc-medium-20261011'
frozen = json.loads((here/'selection.json').read_text())
report = json.loads((local/sys.argv[1]/'report.json').read_text())
for va in sys.argv[2:]:
    name = 'sub_'+va
    row = next(r for r in frozen['functions'] if r['name'] == name)
    result = next(r for r in report['rows'] if r['name'] == name)
    original = [i['text'].strip() for i in row['asm']]
    compiled = result.get('compiled_diagnostic', {}).get('asm', [])
    def normalize(x):
        return re.sub(r'^(j\w+|call) 0x[0-9a-f]+$', r'\1 TARGET', x)
    a, b = [normalize(x) for x in original], [normalize(x) for x in compiled]
    print('\n'+name+' '+str(row['declared_bytes'])+' '+result['status']+' '+result.get('detail',''))
    for tag,i,j,k,l in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes():
        if tag == 'equal':
            if j-i <= 3: print('  '+ '\n  '.join(original[i:j]))
            else: print('  '+original[i]+' ... '+original[j-1])
        else:
            print('N '+ '\nN '.join(original[i:j]))
            print('C '+ '\nC '.join(compiled[k:l]))
