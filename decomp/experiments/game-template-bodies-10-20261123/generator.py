"""Round 10 generator: unit Finalization routines with nothing to finalize or only AnsiString globals."""
import json, re
from pathlib import Path
POOL = json.loads(Path('C:/cossacks-deep/.local/run-8h/reloc-pool.json').read_bytes())
SHAPE = (r'push ebp ; mov ebp, esp ; xor eax, eax ; push ebp ; push 0x[0-9a-f]+ ; push dword ptr fs:\[eax\] ; mov dword ptr fs:\[eax\], esp ; '
         r'inc dword ptr \[0x[0-9a-f]+\] ;(?: jne 0x[0-9a-f]+ ;((?: mov eax, 0x[0-9a-f]+ ; call 0x405400 ;)+))? xor eax, eax ; pop edx ; pop ecx ; '
         r'pop ecx ; mov dword ptr fs:\[eax\], edx ; push 0x[0-9a-f]+ ; ret ; jmp 0x404d1c ; jmp 0x[0-9a-f]+ ; pop ebp ; ret')
out = []
for x in POOL:
    s = ' ; '.join(a.strip() for a in x['asm']); k = '%08X' % x['va']
    m = x['name'].endswith('.Finalization') and re.fullmatch(SHAPE, s)
    if not m:
        continue
    gs = [int(g, 16) for g in re.findall(r'mov eax, (0x[0-9a-f]+)', m[1] or '')]
    if gs != sorted(gs, reverse=True):
        continue
    decl = ('var ' + ', '.join('dep_%08X' % g for g in sorted(gs)) + ': AnsiString;') if gs else ''
    text = f'unit GB{k};\ninterface\n{decl}\nprocedure sub_{k};\nimplementation\nprocedure sub_{k};\nbegin end;\ninitialization\nfinalization\nend.\n'
    out.append(dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.Finalization', keep=f'@sub_{k}'))
print(len(out))
