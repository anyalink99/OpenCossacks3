"""Resolve PE import-by-name storage to existing external declarations in Pascal."""
from collections import defaultdict
import re
from pathlib import Path
import subprocess

# On Windows Delphi also contains conditional declarations targeting libwine.
# Resolve constants to all of their textual definitions, then match the native DLL.
CONSTANT=re.compile(rb"(?im)^\s*(\w+)\s*(?::\s*(?:AnsiString|string))?\s*=\s*'([^'\r\n]+\.dll)'\s*;")
EXTERNAL=re.compile(rb"(?i)\bexternal\s+('([^'\r\n]+)'|[a-z_]\w*)\s+name\s+'([a-zA-Z0-9_@$?]+)'")
COMMENT=re.compile(rb"(?s)\(\*.*?\*\)|\{.*?\}|//[^\r\n]*")
def declarations(root):
    units=[];globals_=defaultdict(set)
    names=subprocess.check_output(['git','ls-files','-z','--','*.pas','*.dpr','*.inc'],cwd=root).decode().split('\0')
    for name in sorted(set(names)-{''}):
        if not name.startswith(('decomp/recovered/','decomp/reference/')):continue
        code=COMMENT.sub(b' ',(root/name).read_bytes())
        const=defaultdict(set)
        for key,val in CONSTANT.findall(code):
            const[key.lower()].add(val)
            if Path(name).name.casefold()=='windows.pas':globals_[key.lower()].add(val)
        if b'external' in code.lower():units.append((name,const,code))
    result=defaultdict(list)
    for path,local,code in units:
        for m in EXTERNAL.finditer(code):
            token,literal,symbol=m.groups()
            libs={literal} if literal else local.get(token.lower(),globals_.get(token.lower(),set()))
            for dll in sorted(libs):
                result[dll.lower(),symbol].append((path,dll.decode('ascii'),symbol.decode('ascii')))
    return result

def targets(root,pe,mask):
    decl=declarations(root);out={};unresolved=[]
    def add(offset,raw,dll,name,source,kind):
        if offset<0 or mask.count(1,offset,offset+len(raw))!=len(raw):return
        if bytes(pe.__data__[offset:offset+len(raw)])!=raw:raise ValueError('PE import name offset mismatch')
        row=dict(offset=offset,size=len(raw),dll=dll.decode(),symbol=name.decode(),source=source,kind=kind,text=raw[:-1].decode('ascii'))
        if offset in out and out[offset]['text']!=row['text']:raise ValueError('Import name storage collision')
        out.setdefault(offset,row)
    for desc in pe.DIRECTORY_ENTRY_IMPORT:
        for imp in desc.imports:
            if not imp.name:continue
            choices=decl.get((desc.dll.lower(),imp.name))
            if not choices:
                unresolved.append([desc.dll.decode(),imp.name.decode()]);continue
            path,spelling,symbol=min(choices,key=lambda c:(not c[0].startswith('decomp/reference/delphi7/Source/Rtl/Win/'),c[0]))
            offset=imp.name_offset
            add(offset,imp.name+b'\0',desc.dll,imp.name,path,'import_export_name')
            if spelling.encode()==desc.dll:
                add(pe.get_offset_from_rva(desc.struct.Name),desc.dll+b'\0',desc.dll,imp.name,path,'import_dll_name')
    return sorted(out.values(),key=lambda r:r['offset']),unresolved
