"""Recompile two editable form layouts while preserving separate image-list storage."""
import argparse
import json
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path
import pefile
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];REC=ROOT/'decomp/recovered'
SRC=REC/'source-editor-layouts'
prior=HERE.parent/'editor-resource-sources-20261121'
sys.path.insert(0,str(prior));sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'));sys.path.insert(0,str(ROOT/'tools'))
from dfm import Form,TAGS
from fixed_image import assemble,digest
from project_manifest import canonical

class Layout(Form):
    marker='; retained native image list'
    def value(self):
        if self.peek()!=10:
            return super().value()
        assert not hasattr(self,'split') and self.lines[-1].endswith('; property') and 'Bitmap' in self.lines[-1]
        self.split=self.stream.tell()
        assert self.take(5)==b'\x0a\0\0\0\0'
        self.lines.append(self.marker)

def run(write):
    m=json.loads((REC/'project.json').read_bytes());forms=json.loads((SRC/'forms.json').read_bytes())
    blob=(ROOT/'decomp/game/cossacks.exe').read_bytes();assert digest(blob)==m['original_sha256'];pe=pefile.PE(data=blob)
    entries={str(e.name):[(x.id,x.data.struct.OffsetToData+pe.OPTIONAL_HEADER.ImageBase,x.data.struct.Size) for x in e.directory.entries]
             for t in pe.DIRECTORY_ENTRY_RESOURCE.entries if t.id==10 for e in t.directory.entries}
    pending=[];intervals=[];retained=[];seen=[]
    selected={f"asm/form_part_{f['name'].lower()}_{number}.asm" for f in forms for number in (1,2)}
    occupied=[(r['file_offset'],r['file_offset']+r['size']) for r in m['chunks'] if r['source'] not in selected]
    occupied += [(f['file_offset'],f['file_offset']+f['size']) for l in [m['pascal'],*m['pascal_layers']] for f in l['functions']]
    with tempfile.TemporaryDirectory(prefix='fl',dir=ROOT/'.local') as temp:
        w=Path(temp);shutil.copyfile(prior/'FormResource.dpr',w/'FormResource.dpr')
        subprocess.run([str(REC/'tools/Delphi7/bin/DCC32.EXE'),'-Q','-B','-U'+str(REC/'tools/Delphi7/lib'),'FormResource.dpr'],cwd=w,check=True,capture_output=True)
        for form in forms:
            name=form['name'];file=SRC/(name+'.dfm');va=form['va'];off=form['file_offset'];size=form['size']
            assert entries[name]==[(form['language'],va,size)] and pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)==off
            b=blob[off:off+size];pos=form['offset'];keep=form['retained']
            assert b[pos-7:pos]==b'\x06Bitmap' and b[pos:pos+5]==b'\x0a'+struct.pack('<I',keep-5)
            assert file.read_bytes().count(b'Bitmap = {}')==1
            subprocess.run([str(w/'FormResource.exe'),'encode',str(file),str(w/'f.bin')],check=True,capture_output=True)
            obj=(w/'f.bin').read_bytes();layout=Layout(obj)
            asm=layout.render().decode();assert layout.split==pos and obj[:pos]==b[:pos] and obj[pos+5:]==b[pos+keep:]
            assert asm.count(layout.marker)==1
            prefix,tail=asm.split(layout.marker+'\n');header='bits 32\n'+''.join(f'%define va{k} {i}\n' for i,k in enumerate(TAGS))
            retained.append(dict(name=name,file_offset=off+pos,size=keep))
            test=bytearray(b);test[:pos]=b'\xa5'*pos;test[pos+keep:]=b'\xa5'*(size-pos-keep)
            for number,start,code,end in [(1,0,prefix,pos),(2,pos+keep,header+tail,size)]:
                dest=f'asm/form_part_{name.lower()}_{number}.asm';f=w/Path(dest).name
                data=code.encode('utf-8');f.write_bytes(data);out=w/'part.bin'
                rc,err=assemble(REC/'tools/nasm.exe',f,out);assert rc==0,err
                raw=out.read_bytes();assert raw==b[start:end];test[start:end]=raw
                assert not any(l<off+end and off+start<h for l,h in occupied)
                occupied.append((off+start,off+end))
                row=dict(source=dest,source_sha256=digest(data),baseline_sha256=digest(raw),va=va+start,file_offset=off+start,
                         size=end-start,instructions=0,reassembled_instructions=0,reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
                if not write:assert (REC/dest).read_bytes()==data and [r for r in m['chunks'] if r['source']==dest]==[row]
                pending.append((row,data))
                intervals.append(dict(name=name,va=va+start,file_offset=off+start,size=len(raw),sha256=digest(raw),chunk=dest,
                                      chunk_sha256=digest(data),file=file.name,source_sha256=digest(file.read_bytes())))
            assert bytes(test)==b
    result=dict(schema=1,reference_sha256=digest(blob),physical_bytes=sum(r['size'] for r in intervals),intervals=intervals,
                retained_bitmap_intervals=retained,code_credit=0,full_exe_tested=False,runtime_tested=False)
    if write:
        assert not (HERE/'proof.json').exists() and not any(r['source'] in selected for r in m['chunks'])
        for r,data in pending:(REC/r['source']).write_bytes(data);m['chunks'].append(r)
        (REC/'project.json').write_bytes(canonical(m));(HERE/'proof.json').write_bytes((json.dumps(result,indent=2)+'\n').encode())
    else:assert json.loads((HERE/'proof.json').read_bytes())==result
    print(result['physical_bytes'],'bytes of editor form layouts')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Verification requires assertions')
    p=argparse.ArgumentParser();p.add_argument('--install',action='store_true');run(p.parse_args().install)
