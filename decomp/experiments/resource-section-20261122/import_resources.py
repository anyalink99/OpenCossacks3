"""One-time reconstruction of editable artwork and typed resource descriptions."""
import argparse
import hashlib
import json
import struct
import tempfile
from pathlib import Path
import pefile
import dib
import metadata
from section import read
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
def save(path,obj):path.write_bytes((json.dumps(obj,indent=2,ensure_ascii=False)+'\n').encode('utf-8'))

def write_resources(dest):
    dest.mkdir(parents=True,exist_ok=False)
    rec=ROOT/'decomp/recovered';ref=ROOT/'decomp/game/cossacks.exe'
    raw_image=ref.read_bytes()
    if hashlib.sha256(raw_image).hexdigest()!='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040':
        raise ValueError('Unexpected source executable')
    pe=pefile.PE(data=raw_image);sec,=[s for s in pe.sections if s.Name.rstrip(b'\0')==b'.rsrc']
    forms={r['name']:r for r in read(rec/'source-editor-layouts/forms.json')}
    entries=[]
    for typ in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        for name in typ.directory.entries:
            for lang in name.directory.entries:
                t=typ.id;n=str(name.name) if name.name is not None else name.id;l=lang.id
                leaf=lang.data.struct;raw=pe.get_data(leaf.OffsetToData,leaf.Size)
                r=dict(type=t,name=n,language=l,size=len(raw),codepage=leaf.CodePage)
                if t in (1,2,3):
                    prefix={1:'cursor',2:'bitmap',3:'icon'}[t]
                    p=0
                    if t==1:r['hotspot']=list(struct.unpack_from('<HH',raw));p=4
                    r['dib']=dib.decode(raw[p:],dest/f'{prefix}-{n}.png',t!=2)
                elif t==10 and n in forms:
                    f=forms[n];p=f['offset'];data=raw[p:p+f['retained']]
                    if data[:1]!=b'\x0a' or struct.unpack_from('<I',data,1)[0]!=len(data)-5 or data[5:7]!=b'IL':
                        raise ValueError('Unexpected Delphi image list')
                    fields=struct.unpack_from('<6HIH4h',data,7)
                    spec=dict(zip(('version','count','capacity','growth','width','height','background','flags'),fields[:8]))
                    spec['overlays']=list(fields[8:]);p=33
                    for role in ('colors','mask'):
                        if data[p:p+2]!=b'BM':raise ValueError('Expected BMP file header')
                        header,width,height,_,bits=struct.unpack_from('<IiiHH',data,p+14)
                        pixels=struct.unpack_from('<I',data,p+10)[0];finish=p+pixels+height*dib.stride(width,bits)
                        spec[role]=dib.decode(data[p+14:finish],dest/f'{n}-{role}.png',False);p=finish
                    if data[p:]!=bytes(22):raise ValueError('Unexpected image list reserved tail')
                    r['image_list']=spec
                elif t in (12,14):r['image']=struct.unpack_from('<H',raw,len(raw)-2)[0]
                elif t==5 or t==16 or n=='PACKAGEINFO':
                    if t==5:spec=metadata.read_dialog(raw)
                    elif t==16:
                        spec,end=metadata.read_version(raw)
                        if end!=len(raw):raise ValueError('Version extent mismatch')
                    else:spec=metadata.read_package(raw)
                    r['description']=f'{n if t!=16 else "version"}.json'
                    save(dest/r['description'],spec)
                entries.append(r)
    save(dest/'resources.json',dict(timestamp=pe.DIRECTORY_ENTRY_RESOURCE.struct.TimeDateStamp,
         rva=sec.VirtualAddress,file_alignment=pe.OPTIONAL_HEADER.FileAlignment,extent=sec.SizeOfRawData,leaves=entries))

def extract(dest):
    if dest.exists():raise FileExistsError(dest)
    dest.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
        staged=Path(tmp)/'artwork'
        write_resources(staged)
        staged.rename(dest)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('destination',type=Path);extract(p.parse_args().destination)
