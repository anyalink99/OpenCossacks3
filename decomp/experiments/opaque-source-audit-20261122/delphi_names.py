"""Test the source identifiers with Delphi's actual short-string and import emitters."""
from pathlib import Path
import subprocess
import tempfile
import pefile

def check(root, manifest, names, imports):
    rec=root/'decomp/recovered'
    cfg=manifest['pascal']
    compiler=rec/cfg['compiler'];lib=rec/cfg['library_directory']
    from hashlib import sha256
    if sha256(compiler.read_bytes()).hexdigest()!=cfg['compiler_sha256']:raise ValueError('DCC pin changed')
    with tempfile.TemporaryDirectory(prefix='oa-d7-',dir=root/'.local') as tmp:
        work=Path(tmp)
        def compile_unit(file,lines):
            (work/file).write_text('\n'.join(lines),encoding='ascii')
            result=subprocess.run([str(compiler),'-B','-Q','-U'+str(lib),file],cwd=work,capture_output=True)
            if result.returncode:raise ValueError('DCC name carrier failed: '+result.stdout.decode(errors='replace')[-1000:])
        identifiers=sorted({r['text'] for r in names})
        compile_unit('Names.dpr',[
            'program Names;', '{$APPTYPE CONSOLE}', 'var f: file;',
            'procedure Emit(const s: ShortString); begin BlockWrite(f,s,Length(s)+1); end;',
            "begin Assign(f,'names.bin'); Rewrite(f,1);", *["Emit('"+s+"');" for s in identifiers], 'Close(f); end.'])
        subprocess.run([str(work/'Names.exe')],cwd=work,check=True,timeout=30)
        expected=b''.join(bytes([len(s)])+s.encode('ascii') for s in identifiers)
        if (work/'names.bin').read_bytes()!=expected:raise ValueError('Delphi short-string emission mismatch')
        symbols=sorted({(r['dll'],r['symbol']) for r in imports})
        compile_unit('ImportNames.dpr',['library ImportNames;',
            *[f"procedure P{i}; external '{dll}' name '{symbol}';" for i,(dll,symbol) in enumerate(symbols)],
            'function Lookup(i:Integer):Pointer; begin case i of',
            *[f'{i}: Result:=@P{i};' for i in range(len(symbols))],
            'else Result:=nil; end; end; exports Lookup; begin end.'])
        with pefile.PE(str(work/'ImportNames.dll')) as pe:
            produced={(d.dll.lower().decode(),i.name.decode()) for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports if i.name}
        if any((dll.lower(),name) not in produced for dll,name in symbols):raise ValueError('Delphi import emission mismatch')
        return dict(distinct_shortstrings=len(identifiers),distinct_named_imports=len(symbols))
