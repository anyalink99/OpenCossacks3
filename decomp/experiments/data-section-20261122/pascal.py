"""Use Delphi 7 to obtain typed storage and SizeOf directly, without loading the DLL."""
import re
import shutil
import struct
import subprocess
import tempfile
import pefile
from objects import ROOT,REC,SRC,Object,blob,require

VCL='decomp/reference/delphi7/Source/Vcl/'
SYN='decomp/recovered/pascal-synedit78/upstream/SynEditKeyCmds.pas'
FMOD='decomp/recovered/pascal-audio-loader/fmod.pas'
KEY='decomp/recovered/source-initialized-data/KeyAliases.pas'
ID_TABLES=[('Colors',VCL+'Graphics.pas',0x8f3240,0x430f30),
           ('FontCharsets',VCL+'Graphics.pas',0x8f33e0,0x4313f8),
           ('Cursors',VCL+'Controls.pas',0x8f3e64,0x488a24),
           ('EditorCommandStrs',SYN,0x8fb4bc,0x8a7008)]

def declaration(text,name):
    m=re.search(r'(?ims)^\s*'+name+r'\s*:\s*array\b(.*?)=\s*\((.*?)\)\s*;',text)
    require(m is not None,'Missing Pascal declaration '+name)
    return m[0].strip()

def compile_storage(edit=False):
    graphics=(ROOT/(VCL+'Graphics.pas')).read_text(encoding='latin1')
    syn=(ROOT/SYN).read_text(encoding='latin1')
    # Only independent integer constants transitively used in the typed SynEdit table.
    defs=dict(re.findall(r'(?im)^\s*(ec\w+)\s*=\s*([\w\s+$()-]+?)\s*;',syn))
    ordered={}
    def use(name):
        if name in ordered:return
        expr=defs[name]
        for dep in re.findall(r'\bec\w+',expr):use(dep)
        ordered[name]=expr
    for name in re.findall(r'Value:\s*(ec\w+)',declaration(syn,'EditorCommandStrs')):use(name)
    types=['type TFixedEntry=record Value: Longint; Name: AnsiString; end;']
    definitions=[f'{k} = {v};' for k,v in ordered.items()]
    for name,path,_,_ in ID_TABLES:
        decl=declaration((ROOT/path).read_text(encoding='latin1'),name)
        definitions.append(decl.replace('TIdentMapEntry','TFixedEntry'))
    for name in ['PenStyles','PenModes']:definitions.append(declaration(graphics,name))
    font=re.search(r'(?is)\bDefFontData\s*:\s*TFontData\s*=\s*\(.*?\)\s*;',graphics)
    require(font is not None,'Missing VCL default font initializer')
    definitions.append(font[0].replace('DefFontData','ProbeDefaultFont',1))
    fmod=(ROOT/FMOD).read_text(encoding='latin1')
    presets=re.findall(r'(?im)^\s*(FSOUND_PRESET_\w+):\s*TFSoundReverbProperties\s*=\s*\(Environment:\s*(\d+);',fmod)
    presets=[name for name,env in presets if name not in ('FSOUND_PRESET_OFF',) and int(env)<26]
    require(len(presets)==26,'Expected all FMOD environment presets')
    names=['KeyAliases.Aliases',*['fmod.'+p for p in presets],*[n for n,_,_,_ in ID_TABLES],
           'Graphics.DefFontData','PenStyles','PenModes']
    compiled_names=['ProbeDefaultFont' if n=='Graphics.DefFontData' else n for n in names]
    entries=[f'(Addr:@{n}; Extent:SizeOf({n}))' for n in compiled_names]
    program='\n'.join(['library NativeData;', '{$H+}{$J+}', 'uses Windows, Classes, Graphics, Controls, fmod, KeyAliases;',
        *types,'const',*definitions,'type TSlot=packed record Addr:Pointer; Extent:Cardinal; end;',
        f'const Slots: array[0..{len(names)-1}] of TSlot = (',',\n'.join(entries),');',
        'function GetSlots:Pointer; begin Result:=@Slots; end;', 'exports GetSlots; begin end.'])
    with tempfile.TemporaryDirectory(dir=ROOT/'.local',prefix='typed-data-') as tmp:
        from pathlib import Path
        stage=Path(tmp)
        shutil.copyfile(ROOT/FMOD,stage/'fmod.pas')
        key=(ROOT/KEY).read_bytes()
        if edit:
            require(key.count(b"Name:'BKSP'")==1,'Missing keyboard edit target')
            key=key.replace(b"Name:'BKSP'",b"Name:'BKSp'")
        (stage/'KeyAliases.pas').write_bytes(key)
        (stage/'NativeData.dpr').write_bytes(program.encode('latin1'))
        compiler=REC/'tools/Delphi7/bin/DCC32.EXE'
        expected=__import__('json').loads((REC/'project-manifest/layers/base-pascal.json').read_bytes())['compiler_sha256']
        from objects import sha
        require(sha(compiler.read_bytes())==expected,'Delphi compiler changed')
        for r in ('BUTTONS.RES','EXTDLGS.RES','CONTROLS.RES'):shutil.copyfile(REC/'pascal-fast-rtl-123'/r,stage/r)
        result=subprocess.run([str(compiler),'-B','-Q','-GD','-U'+str(REC/'tools/Delphi7/lib'),'NativeData.dpr'],cwd=stage,capture_output=True)
        require(result.returncode==0,result.stdout.decode(errors='replace')[-2000:])
        image=pefile.PE(data=(stage/'NativeData.dll').read_bytes())
        exp,=[e for e in image.DIRECTORY_ENTRY_EXPORT.symbols if e.name==b'GetSlots']
        code=image.get_data(exp.address,6)
        require(code[0]==0xb8 and code[5]==0xc3,'Unexpected GetSlots implementation')
        at=struct.unpack_from('<I',code,1)[0]
        slots={}
        for i,name in enumerate(names):
            ptr,size=struct.unpack('<II',blob(image,at+8*i,8))
            require(0<size<65536,'Unexpected compiler extent')
            slots[name]=blob(image,ptr,size)
    return image,slots,presets

def objects(native,relocs,edit=False,authoring=False):
    image,slots,presets=compile_storage(edit)
    k=Object(0x8f796c,'KeyAliases','keyboard',KEY)
    records=slots['KeyAliases.Aliases']
    require(len(records)==41*257,'Wrong packed keyboard layout')
    # The binary search uses one-based bounds and forms index*257 + (base-257).
    ins=blob(native,0x5f9df0,176)
    for token in [bytes.fromhex('c1 e7 08 03 fa'),bytes.fromhex('8d 97 6b 78 8f 00'),bytes.fromhex('0f b6 b7 6b 79 8f 00')]:
        require(token in ins,'Keyboard consumer no longer proves the record stride')
    k.witnesses=[0x5f9e47,0x5f9e5e]
    for i in range(41):
        row=records[257*i:257*(i+1)];n=row[0]
        require(n and not any(row[1+n:256]),'Unexpected inline name layout')
        k.nums('B',[n],'ShortString length');k.string(row[1:1+n]);k.zero(255-n,'unused ShortString capacity')
        k.nums('B',[row[-1]],'Windows virtual-key code')
    result=[k]
    f=Object(0x8f6330,'FMODReverbPresets','audio',FMOD)
    formats='IffiiifffiffffiffffffffffffffI'
    require(struct.calcsize('<'+formats)==120,'Reverb type width mismatch')
    for i,name in enumerate(presets):
        raw=slots['fmod.'+name];require(len(raw)==120 and int.from_bytes(raw[:4],'little')==i,'Preset order or size changed')
        values=struct.unpack('<'+formats,raw)
        for fmt,value in zip(formats,values):f.nums(fmt,[value],name)
    # Natural array order, unique complete objects in the pinned native file.
    if not authoring:require(native.__data__.count(bytes(f.data))==1,'Nonunique or mismatched FMOD preset cohort')
    result.append(f)
    for name,path,va,pool in ID_TABLES:
        r=Object(va,name,'named identifiers',path)
        for value,ptr in struct.iter_unpack('<iI',slots[name]):
            ref,n=struct.unpack('<iI',blob(image,ptr-8,8));text=blob(image,ptr,n)
            require(ref==-1 and n and blob(native,pool-8,n+9)==struct.pack('<iI',-1,n)+text+b'\0','Identifier literal pool differs: '+name)
            require(va+len(r.data)+4 in relocs,'Missing loader relocation')
            r.nums('i',[value],text.decode('ascii'))
            r.nums('I',[pool],'native AnsiString payload '+text.decode('ascii'))
            pool=((pool+n+4)&~3)+8
        result.append(r)
    for name,va in [('Graphics.DefFontData',0x8f3210),('PenStyles',0x8f3480),('PenModes',0x8f34a4)]:
        raw=slots[name];data=native.__data__
        if not authoring:require(data.count(raw)==1 and blob(native,va,len(raw))==raw,'Unbound VCL initializer '+name)
        r=Object(va,name,'VCL typed constants',VCL+'Graphics.pas')
        if name.startswith('Graphics'):
            require(len(raw)==44,'Unexpected font data size')
            r.nums('i',struct.unpack('<ii',raw[:8]),'Handle and height')
            r.nums('B',raw[8:12],'pitch, style, charset and short name length')
            r.string(raw[12:12+raw[11]]);r.zero(len(raw)-12-raw[11],'name capacity and record alignment')
        else:r.nums('H',[v[0] for v in struct.iter_unpack('<H',raw)],name)
        require(r.data==raw,'Pascal-to-assembly representation mismatch')
        result.append(r)
    return result
