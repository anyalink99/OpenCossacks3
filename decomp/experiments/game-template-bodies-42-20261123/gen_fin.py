"""Unit finalization routines with nothing to finalize or only AnsiString globals (round 10's shape,
over any pool). A unit with an `initialization` section gets a compiler-generated
`<Unit>.Finalization`: an implicit try/finally that counts the unit's initializations
(`inc [InitCount]`) and, on the last one, clears its AnsiString globals in reverse address order.
`probe.py` and the round's build bind the compiled counter to the native one (counter_binding).

    python tools/d7_lifter/gen_fin.py VARIANT POOL.json
"""
import json, os, re, sys
from pathlib import Path
R = sys.argv[1] if len(sys.argv) > 1 else '0'
POOL = json.loads(Path(sys.argv[2]).read_bytes())
SHAPE = (r'push ebp ; mov ebp, esp ; xor eax, eax ; push ebp ; push 0x[0-9a-f]+ ; push dword ptr fs:\[eax\] ; mov dword ptr fs:\[eax\], esp ; '
         r'inc dword ptr \[0x[0-9a-f]+\] ;(?: jne 0x[0-9a-f]+ ;((?: mov eax, 0x[0-9a-f]+ ;(?: call 0x405400| mov ecx, (?:0x[0-9a-f]+|\d+) ; mov edx, dword ptr \[0x401118\] ; call 0x406270) ;)+))? xor eax, eax ; pop edx ; pop ecx ; '
         r'pop ecx ; mov dword ptr fs:\[eax\], edx ; push 0x[0-9a-f]+ ; ret ; jmp 0x404d1c ; jmp 0x[0-9a-f]+ ; pop ebp ; ret')
out, why = [], {}
for x in POOL:
    s = ' ; '.join(a.strip() for a in x['asm']); k = '%08X' % x['va']
    m = x['name'].endswith('.Finalization') and re.fullmatch(SHAPE, s)
    if not m:
        why['shape'] = why.get('shape', 0) + 1
        continue
    # AnsiString globals (@LStrClr) and arrays of them (@FinalizeArray with TypeInfo(AnsiString)),
    # finalized in reverse declaration (address) order
    items = [(int(a, 16), int(n, 0) if n else 0) for a, n in re.findall(r'mov eax, (0x[0-9a-f]+) ;(?: mov ecx, (0x[0-9a-f]+|\d+) ;)?', m[1] or '')]
    gs = [a for a, _ in items]
    if gs != sorted(gs, reverse=True):
        why['order'] = why.get('order', 0) + 1
        continue
    decl = chr(10).join(f'var dep_{a:08X}: ' + (f'array[0..{n - 1}] of AnsiString;' if n else 'AnsiString;') for a, n in sorted(items))
    text = f'unit GB{k};\ninterface\n{decl}\nprocedure sub_{k};\nimplementation\nprocedure sub_{k};\nbegin end;\ninitialization\nfinalization\nend.\n'
    item = dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.Finalization', keep=f'@sub_{k}')
    if any(n for _, n in items):
        item['binds'] = {'System.@FinalizeArray': 0x406270}  # as ds-debug-bridges-20261117 binds it
    out.append(item)
(Path(os.environ.get('LIFT_OUT', '.')) / f'fin{R}.json').write_text(json.dumps(out, indent=0))
print(len(out), sum(o['size'] for o in out), sorted(why.items()))
