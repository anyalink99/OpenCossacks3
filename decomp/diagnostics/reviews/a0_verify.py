"""Coordinator review of A0, including explicitly checked Git EOL conversion.

Original evidence and its exact verifier remain unchanged. This supplementary
check permits only the five observed reference-pseudocode checkout differences.
Native bytes, disassembly, catalog and all other evidence must match exactly.
"""
import copy
import hashlib
import json
import runpy
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
EOL_REFERENCES = (
    'decompiled/_anonymous/0070.c', 'decompiled/_anonymous/0051.c',
    'decompiled/_anonymous/004c.c', 'decompiled/_anonymous/0089.c', 'decompiled/mod.c',
)


def check(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    package = ROOT / 'decomp/experiments/diagnostics-source'
    collector = runpy.run_path(str(package / 'inspect.py'))
    expected = json.loads((package / 'evidence.json').read_bytes())
    actual, _ = collector['collect'](collector['ENTRIES'])
    compared = copy.deepcopy(actual)
    conversions = []
    for name in EOL_REFERENCES:
        old_hash, new_hash = expected['reference_inputs'][name], actual['reference_inputs'][name]
        if old_hash == new_hash:
            continue
        raw = (ROOT / name).read_bytes()
        git = subprocess.run(['git', 'show', 'ce1e1fdd347c92e702a42b798b0873bba4d601e8:' + name],
                             cwd=ROOT, check=True, stdout=subprocess.PIPE).stdout
        check(raw == git and b'\r' not in raw, 'Not the reviewed LF Git blob: ' + name)
        check(hashlib.sha256(raw.replace(b'\n', b'\r\n')).hexdigest() == old_hash,
              'Difference exceeds LF/CRLF checkout conversion: ' + name)
        conversions.append(dict(path=name, captured_crlf_sha256=old_hash, local_git_lf_sha256=new_hash))
        compared['reference_inputs'][name] = old_hash
    check(compared == expected, 'Evidence differs beyond the documented EOL conversions')

    instructions = {i['va']: i for f in actual['functions'] for i in f['disassembly']}
    witnesses = {'005174AB': ('895004', 'mov', 'dword ptr [eax + 4], edx'),
                 '0051749F': ('895015', 'mov', 'dword ptr [eax + 0x15], edx'),
                 '005174A5': ('895019', 'mov', 'dword ptr [eax + 0x19], edx'),
                 '00708AA6': ('ba07000000', 'mov', 'edx, 7'),
                 '00708AAB': ('e8d0cccfff', 'call', '0x405780'),
                 '00708A98': ('e8c71c1900', 'call', '0x89a764')}
    for va, triple in witnesses.items():
        check(tuple(instructions[va][k] for k in ('bytes', 'op', 'args')) == triple,
              'Key source-coordinate/append witness changed: ' + va)
    print(json.dumps(dict(result='review_verified', functions=len(actual['functions']),
                          instruction_witnesses=len(witnesses), native_execution=False,
                          reference_checkout_conversions=conversions), indent=2))


if __name__ == '__main__':
    main()
