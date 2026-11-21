"""Bind emitted short strings to actual class and property declarations and D7 RTTI."""
from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import struct
import subprocess

COMMENT=re.compile(rb"(?s)'(?:[^']|'')*'|\(\*.*?\*\)|\{.*?\}|//[^\r\n]*")
UNIT=re.compile(rb'(?im)^\s*unit\s+([a-z_]\w*)\s*;')
CLASS=re.compile(rb'(?im)^\s*([a-z_]\w*)\s*=\s*class\b(?:[ \t]*\([^;]*?\))?(?![ \t]*;)[ \t]*(?:\r?\n|$)')
END=re.compile(rb'(?im)^\s*end\s*;')
PROPERTY=re.compile(rb'(?im)^\s*property\s+([a-z_]\w*)\b')
def source_classes(root):
    paths=subprocess.check_output(['git','ls-files','-z','--','*.pas'],cwd=root).decode().split('\0')
    result=defaultdict(list)
    for path in sorted(set(paths)-{''}):
        if not path.startswith(('decomp/reference/','decomp/recovered/')):continue
        raw=(root/path).read_bytes();code=COMMENT.sub(b' ',raw)
        unit=UNIT.search(code)
        if not unit:continue
        uname=unit[1].decode()
        for match in CLASS.finditer(code):
            end=END.search(code,match.end())
            if not end:continue
            body=code[match.end():end.start()]
            if CLASS.search(body):continue
            properties={p.decode() for p in PROPERTY.findall(body)}
            cname=match[1].decode()
            result[uname.casefold(),cname].append((path,uname,properties))
    return result

def targets(root,pe,mask):
    classes=source_classes(root);out={};meta=json.loads((root/'decomp/reference/delphi_metadata.json').read_bytes())
    raw=bytes(pe.__data__);base=pe.OPTIONAL_HEADER.ImageBase
    if sha256(raw).hexdigest()!=meta['input_sha256']:raise ValueError('Different metadata image')
    def off(va):return pe.get_offset_from_rva(va-base)
    def word(va):return struct.unpack_from('<I',raw,off(va))[0]
    def short(va):
        n=raw[off(va)]
        return raw[off(va)+1:off(va)+1+n]
    def add(va,text,path,role):
        value=text.encode('ascii')
        if short(va)!=value:raise ValueError('RTTI/source name mismatch')
        a=off(va);size=len(value)+1
        if mask.count(1,a,a+size)!=size:return
        row=dict(va=va,offset=a,size=size,text=text,source=path,kind='rtti_shortstring',role=role,
                 unit=cl['unit'],class_name=cl['name'],vmt=vmt,rtti=rtti)
        if va in out and out[va]['text']!=text:raise ValueError('Conflicting RTTI name')
        out.setdefault(va,row)
    for cl in meta['classes']:
        cname=cl['name'];unit=cl['unit'] or '';vmt=cl['vmt'];rtti=cl['rtti']
        candidates=classes.get((unit.casefold(),cname),[])
        if not candidates or not rtti or not cname.isascii():continue
        candidates=sorted(candidates,key=lambda c:(not c[0].startswith('decomp/reference/delphi7/'),c[0]))
        path=candidates[0][0]
        if raw[off(rtti)]!=7 or short(rtti+1)!=cname.encode() or word(rtti+2+len(cname))!=vmt:continue
        if word(vmt-60)!=rtti:continue
        classptr=word(vmt-44)
        if short(classptr)!=cname.encode():continue
        up=rtti+2+len(cname)+10;un=short(up)
        if un!=unit.encode():continue
        add(classptr,cname,path,'VMT class name');add(rtti+1,cname,path,'class type-info name')
        same=[p for p,u,_ in candidates if u==unit]
        if same:add(up,unit,same[0],'declaring unit name')
        ptr=up+1+len(un);count=struct.unpack_from('<H',raw,off(ptr))[0];ptr+=2
        props=cl['properties']
        if count!=len(props):continue
        for prop in props:
            # Only local TPropInfo records in the same RTTI stream qualify.
            if ptr!=prop['address'] or short(ptr+26)!=prop['name'].encode('ascii','replace'):break
            pname=prop['name'];owners=[p for p,u,ps in candidates if pname in ps]
            if owners and pname.isascii():add(ptr+26,pname,owners[0],'published property')
            ptr+=27+len(pname)
    return sorted(out.values(),key=lambda r:r['offset'])
