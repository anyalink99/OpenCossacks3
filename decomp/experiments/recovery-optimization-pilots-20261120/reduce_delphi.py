"""Remove independent edits from an original, semantics-checked Delphi fixture."""
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(HERE.parent/'archive-retry-pe-20261120'))
from delphi_pair import FILES, PROGRAM, map_entries, load_pe, image_bytes, Cs, CS_ARCH_X86, CS_MODE_32

EDITS = ('comment','named-result','parentheses','unused-local','elaborate-sum','argument-compensation')


def source(edits):
    locals_ = []
    setup = ''
    value = 'NextValue'
    if 'named-result' in edits:
        locals_.append('Value')
        setup = '  Value := NextValue;\n'
        value = 'Value'
    if 'unused-local' in edits:
        locals_.append('Unused')
    if 'parentheses' in edits:
        value = '('+value+')'
    parameter = 'Limit + 1' if 'argument-compensation' in edits else 'Limit'
    result = f'Combine({value}, {parameter})'
    if 'argument-compensation' in edits:
        result += ' - 1'
    if 'elaborate-sum' in edits:
        result = f'({result}) + 0'
    body = setup+'  Result := '+result+';'
    if 'comment' in edits:
        body += ' {redundant comment}'
    decl = 'var '+', '.join(locals_)+': Integer;' if locals_ else ''
    return PROGRAM.replace('@DECL@',decl).replace('@BODY@',body)


def reduce_changes(edits, keep):
    edits = list(edits)
    n = 2
    while len(edits)>=2:
        groups = [edits[i*len(edits)//n:(i+1)*len(edits)//n] for i in range(n)]
        for group in groups:
            complement = [item for item in edits if item not in group]
            if keep(complement):
                edits = complement
                n = max(2,n-1)
                break
        else:
            if n==len(edits):
                break
            n = min(len(edits),n*2)
    if edits and keep([]):
        return []
    return edits


def run(out):
    flags = ['-B','-Q','-GD','-U../lib','EvalPair.dpr']
    env = {'SystemRoot':os.environ['SystemRoot'],'PATH':str(Path(os.environ['SystemRoot'])/'System32')}
    attempts = {}
    started = perf_counter()
    with TemporaryDirectory(dir=out) as temp:
        root = Path(temp)
        pins = {}
        for name in FILES:
            path = root/name
            raw = subprocess.check_output(['git','show','HEAD:decomp/recovered/tools/Delphi7/'+name],cwd=ROOT)
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(raw)
            pins[name] = sha256(raw).hexdigest()

        def evaluate(edits):
            key = tuple(sorted(edits))
            if key in attempts:
                return attempts[key]
            work = root/f'run{len(attempts)}'
            work.mkdir()
            (work/'EvalPair.dpr').write_text(source(edits),encoding='ascii')
            compiler = subprocess.run([str(root/'bin/DCC32.EXE'),*flags],cwd=work,env=env,capture_output=True)
            if compiler.returncode:
                raise ValueError(compiler.stdout.decode('latin1')+compiler.stderr.decode('latin1'))
            exe = work/'EvalPair.exe'
            subprocess.run([str(exe)],cwd=work,env=env,check=True,timeout=15)
            image = load_pe(exe.read_bytes())
            entries = map_entries((work/'EvalPair.map').read_text(encoding='latin1'),image)
            address, = {r['address'] for r in entries if r['symbol'].casefold()=='evalpair.probe'}
            end = min(r['address'] for r in entries if r['segment']==1 and r['address']>address)
            tokens = []
            for i in Cs(CS_ARCH_X86,CS_MODE_32).disasm(image_bytes(image,address,end-address),address):
                tokens.append(i.mnemonic if i.mnemonic=='call' else f'{i.mnemonic} {i.op_str}'.strip())
                if i.mnemonic.startswith('ret'):
                    break
            if not tokens or tokens[-1]!='ret':
                raise ValueError('Missing bounded return')
            attempts[key] = tokens
            return tokens

        baseline = evaluate([])
        variant = evaluate(EDITS)
        def window(tokens):
            first,second = [i for i,t in enumerate(tokens) if t=='call']
            return tokens[first+1:second]
        signature = window(variant)
        if signature==window(baseline):
            raise ValueError('No argument materialization change')

        def interesting(edits):
            return window(evaluate(edits))==signature

        minimal = reduce_changes(EDITS,interesting)
        assert minimal and interesting(minimal)
        assert not any(interesting([e for e in minimal if e!=removed]) for removed in minimal)
    result = dict(flags=flags,pins=pins,original_edits=list(EDITS),minimal_edits=minimal,
                  compiler_invocations=len(attempts),seconds=perf_counter()-started,
                  baseline_window=window(baseline),preserved_window=signature,source=source(minimal),
                  attempts=[dict(edits=list(k),instructions=v) for k,v in attempts.items()])
    (out/'delphi.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print('Delphi reduced',len(EDITS),'to',minimal,'in',len(attempts),'compiles',flush=True)


if __name__ == '__main__':
    run(Path(sys.argv[1]).resolve())
