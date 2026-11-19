"""Compile the archived Pascal table, check both Boolean cases and replay the original setter."""
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ARCHIVE = HERE.parent/'vcl-setdown-20261118'
FROZEN = '2fec7e65ad212a53aba8036f8cac6ce32dd5ed5bf78de2da5d72d38f8d1d00a1'
REC = ROOT/'decomp/recovered'


def probe(directory, declaration, compiler, library):
    # The two entries and lookup come only from Pascal and the pinned CommCtrl DCU.
    unit = directory/'ArchiveTable.pas'
    unit.write_text('unit ArchiveTable;\ninterface\nuses CommCtrl;\nconst\n'+declaration+
                    '\nfunction MessageFor(CheckStyle: Boolean): Integer;\nimplementation\n'
                    'function MessageFor(CheckStyle: Boolean): Integer;\nbegin Result := DownMessage[CheckStyle]; end;\nend.\n')
    entry = directory/'TableProbe.dpr'
    entry.write_text('program TableProbe; {$APPTYPE CONSOLE}\nuses ArchiveTable;\n'
                    'begin Writeln(MessageFor(False)); Writeln(MessageFor(True)); end.\n')
    subprocess.run([str(compiler),'-B','-Q','-GD','-U'+str(library),entry.name],cwd=directory,check=True)
    exe = entry.with_suffix('.exe')
    values = list(map(int,subprocess.check_output([str(exe)],cwd=directory,text=True,timeout=10).splitlines()))
    listing = entry.with_suffix('.map').read_text()
    symbol, = {(int(s,16),int(o,16)) for s,o in re.findall(
        r'^\s*([\dA-Fa-f]+):([\dA-Fa-f]+)\s+DownMessage\s*$',listing,re.M)}
    owner, = [(int(s,16),int(o,16),int(n,16)) for s,o,n in re.findall(
        r'^\s*([\dA-Fa-f]+):([\dA-Fa-f]+)\s+([\dA-Fa-f]+) C=DATA\s+[^\n]*\bM=ArchiveTable\b',listing,re.M)]
    assert owner==(*symbol,8)
    with pefile.PE(data=exe.read_bytes(),fast_load=True) as pe:
        segment, offset = symbol
        section = pe.sections[segment-1]
        assert section.Name.rstrip(b'\0') == b'DATA' and offset+8 <= section.Misc_VirtualSize
        raw = pe.get_data(section.VirtualAddress+offset,8)
    return dict(values=values,bytes=raw.hex(),pascal_sha256=sha256(unit.read_bytes()).hexdigest())


def run():
    if not __debug__:
        raise RuntimeError('The archive checker requires assertions')
    frozen = (ARCHIVE/'proof.json').read_bytes()
    assert sha256(frozen).hexdigest()==FROZEN
    proof = json.loads(frozen)
    source = 'pascal-vcl-142/ComCtrls.pas'
    raw = (REC/source).read_bytes()
    assert sha256(raw).hexdigest()==proof['sources'][source]
    decl, = re.findall(r'^\s*(DownMessage: array\[Boolean\] of Integer = \(TB_PRESSBUTTON, TB_CHECKBUTTON\);)',raw.decode('latin1'),re.M)
    # Use the same compiler and libraries as the author's strict VCL carrier.
    manifest = json.loads((REC/'project.json').read_bytes())
    layer, = [x for x in manifest['pascal_layers'] if x.get('module')=='vcl-setdown-20261118']
    compiler = REC/layer['compiler']
    assert sha256(compiler.read_bytes()).hexdigest()==layer['compiler_sha256']
    for item in [*layer['libraries'],*layer['compiler_support']]:
        assert sha256((REC/item['path']).read_bytes()).hexdigest()==item['sha256']
    subprocess.run([sys.executable,str(ARCHIVE/'verify.py')],cwd=ROOT,check=True)
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        library = REC/layer['library_directory']
        correct = probe(Path(directory),decl,compiler,library)
        swapped = probe(Path(directory),decl.replace('TB_PRESSBUTTON, TB_CHECKBUTTON','TB_CHECKBUTTON, TB_PRESSBUTTON'),compiler,library)
    table = proof['down_message']
    original = proof['native_storage_query']['storage']
    assert original['section']=='DATA' and original['va']==0x8f39f0 and original['element_bytes']==4
    assert correct['values']==table['compiled']['values']==[1027,1026]
    assert original['values']==correct['values']
    assert correct['bytes']=='0304000002040000'
    assert swapped['values']==[1026,1027] and swapped['bytes']=='0204000003040000'
    access = table['native_access']
    assert access['instruction_va']==0x45a629 and access['index_values']==[0,1] and access['scale']==access['access_bytes']==4
    return dict(proof_sha256=FROZEN,native_image_sha256=proof['pins']['binary_sha256'],
                native_va=original['va'],declaration=decl,correct=correct,swapped_control=swapped,
                compiled_access=table['compiled_access'],native_access=access,setter_bytes=94,source_credit=0)


if __name__=='__main__':
    (HERE/'table-result.json').write_text(json.dumps(run(),indent=2)+'\n')
