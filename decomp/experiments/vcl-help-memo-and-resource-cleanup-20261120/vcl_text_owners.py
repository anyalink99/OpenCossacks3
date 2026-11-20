"""Validate VCL text and cleanup ABI from source, VMT, and admitted callers."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, relocation_types, resource_string_identity
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
SOURCE = v.D/'recovered/pascal-vcl-142'
SYS = v.D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
SCOUT = read(HERE/'forecast.json')['bodies']
CALLERS = tuple(sorted({w['path'] for r in SCOUT for w in r.get('accepted_callers',[])}))
LOADER = EXP/'vcl-graphics-formats-and-stock-20261120/proof.json'
META = EXP/'official-vcl-142/native-idr-evidence.map'
INPUTS = (HERE/'vcl_text_owners.py', LOADER, META, SYS, *TABLE_INPUTS,
          *(v.ROOT/p for p in CALLERS), *(SOURCE/f'{n}.pas' for n in ('Buttons','StdCtrls','WinHelpViewer')))


def direct(pe,at):
    raw=v.image_bytes(pe,at,5)
    require(raw[0]==0xE8,'Expected paired direct Delphi call')
    return at+5+int.from_bytes(raw[1:],'little',signed=True)


def slot(pe,at):
    require(relocation_types(pe).get(at)==3,'Expected relocated Delphi operand')
    return v.s.ptr(pe,at)


def normalized(pe,at,size,handler):
    raw=bytearray(v.image_bytes(pe,at,size))
    ins=v.decode(raw,at);fields=address_fields(ins,at,pe)
    closed_cfg(ins,at,fields,(handler,))
    for f in fields:
        raw[f.offset:f.offset+f.width]=bytes(f.width)
    return bytes(raw),[(f.offset,f.width,f.kind,f.target-at if at<=f.target<at+size else None) for f in fields]


def text_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    yield from verify_dispatch(compiled,native,mapped,[r for r in rows if r.get("style")])
    h,=mapped[1,'system.@handlefinally']
    handlers=h,0x404D1C
    sys=SYS.read_text(encoding='latin1')
    for row in rows:
        pair=row['compiled_va'],row['va']
        symbol=row['symbol']
        require(mapped[1,symbol.casefold()]=={pair[0]},'Different named Delphi source MAP')
        if 'accepted_callers' in row:
            caller,=row['accepted_callers']
            source=v.ROOT/caller['path']
            proof,=[f for f in read(source)['functions'] if f['va']==caller['caller_va']
                   and f['symbol']==caller['caller_symbol']]
            roots=caller['caller_compiled'],caller['caller_va']
            size=proof['size']
            off=caller['offset']-1
            require(mapped[1,caller['caller_symbol'].casefold()]=={roots[0]} and
                    v.sha(v.image_bytes(native,roots[1],size))==proof['native_sha256'] and
                    normalized(compiled,roots[0],size,h)==normalized(native,roots[1],size,0x404D1C) and
                    tuple(direct(pe,va+off) for pe,va in zip(images,roots))==pair,
                    'Different actual call in admitted typed VCL source')
            yield *pair,dict(kind='Paired source MAP and admitted VCL caller',witness=caller)
        else:
            require(idr[row['original_symbol']]=={pair[1]},'Different native VCL source identity')
            yield *pair,dict(kind='Unique pinned VCL MAP and native evidence',symbol=symbol)

    fmt=0x409428,0x40DDAC
    help_root=0x488AB8,0x46E9E8
    require('function StrLFmt(Buffer: PChar; MaxBufLen: Cardinal; Format: PChar;' in sys
            and mapped[1,'sysutils.strlfmt']=={fmt[0]}, 'Different Delphi StrLFmt ABI')
    for pe,at,size,hnd,root,start,shift,is_compiled in (
        (compiled,fmt[0],64,h,help_root[0],6,0,True),
        (native,fmt[1],73,0x404D1C,help_root[1],7,1,False),
    ):
        normalized(pe,at,size,hnd)
        require(v.image_bytes(pe,at+start,8)==bytes.fromhex('8bf18bfa8bd885db') and
                v.image_bytes(pe,at+0x1B+shift,15)==bytes.fromhex('508b450c508b4508508bce8bc38bd7')
                and v.image_bytes(pe,at+0x2F+shift,4)==bytes.fromhex('c6040300')
                and v.image_bytes(pe,at+size-3,3)==bytes.fromhex('c20800')
                and v.image_bytes(pe,root+0x43,11)==bytes.fromhex('8d85fcfeffffbaff000000')
                and direct(pe,root+0x4E)==at,
                'Different FormatBuf wrapper registers, capacity or terminating zero')
        for off,key in ((0x16,'sysutils.strlen'),(0x2A,'sysutils.formatbuf')):
            candidates=mapped[1,key] if is_compiled else idr[key]
            require(candidates=={direct(pe,at+off+shift)},'Different StrLFmt library target')
    yield *fmt,dict(kind='Complete paired StrLFmt ABI and branch graph with native result spill',
                    compiled_size=64,native_size=73)

    pattern=0x488BBC,0x46EAEC
    require('JumpID("","%s")' in (SOURCE/'WinHelpViewer.pas').read_text(encoding='latin1') and
            all(v.image_bytes(pe,at,16)==b'JumpID("","%s")\0' for pe,at in zip(images,pattern)),
            'Different checked WinHelp PChar template')
    yield *pattern,dict(kind='Paired immutable null-terminated WinHelp topic format')

    adjust=0x40839C,0x40C4A0
    memo=0x482C50,0x46931C
    require('function AdjustLineBreaks(const S: string;' in sys and
            'AdjustLineBreaks(Value)' in (SOURCE/'StdCtrls.pas').read_text(encoding='latin1'),
            'Different named line normalization source')
    require(mapped[1,'sysutils.adjustlinebreaks']=={adjust[0]},'Different Delphi line normalizer')
    for pe,at,caller,hnd,size,abi,writes,assignment,load in (
        (compiled,adjust[0],memo[0],h,359,'894df88855ff8bf8',
          (0xEB,0xEF,0xFC,0x100),0xB3,0x40408C),
        (native,adjust[1],memo[1],0x404D1C,422,'894dfc8bda8bf8',
          (0x104,0x10D,0x11F,0x128),0xC2,0x405454),
    ):
        normalized(pe,at,size,hnd)
        raw=v.image_bytes(pe,at,size)
        require(raw[0xE:0xE+len(bytes.fromhex(abi))]==bytes.fromhex(abi)
                and all(raw[o]==0xC6 and raw[o+2]==n for o,n in zip(writes,(13,10,13,10)))
                and direct(pe,at+assignment)==load and raw[-1]==0xC3
                and v.image_bytes(pe,caller+0x1D,7)==bytes.fromhex('8d4dfcb2018bc6')
                and direct(pe,caller+0x24)==at,
                'Different retained AnsiString result, newline writer or typed style assignment')
    yield *adjust,dict(kind='Paired complete line-break normalization and native style/AnsiString ABI',
                       compiled_size=359,native_size=422)

    resource=0x4C58B0,0x8FC890
    module,=mapped[2,'sysinit.hinstance']
    for pe,at,owner in zip(images,resource,(module,0x8FD668)):
        require(resource_string_identity(pe,slot(pe,at))==(owner,{0:'Text exceeds memo capacity'}),
                'Different paired memo capacity resource')
    yield *resource,dict(kind='Memo capacity resource and typed module descriptor')

    error=0x4165B0,0x4222F4
    require(tuple(slot(pe,at) for pe,at in zip(images,error))==
            tuple(v.s.class_identity(compiled,native,'EInvalidOperation')),'Different memo exception class')
    yield *error,dict(kind='Paired EInvalidOperation exception VMT')

    loader=0x405E20,0x407AE0
    row,=[r for r in read(LOADER)['functions'] if r['symbol']=='Graphics.TFileFormatsList.BuildFilterStrings']
    require(any((p['compiled_target'],p['native_target'])==loader for p in row['patches']) and
            all(v.sha(v.image_bytes(pe,at,row['size']))==row[side+'_sha256']
                for pe,at,side in zip(images,(row['compiled_va'],row['va']),('compiled','native'))),
            'Different previously verified VCL resource loader')
    yield *loader,dict(kind='Same resource loader used by installed typed VCL source',source=row['va'])

    glyphs=0x4C6AA8,0x8FFF84
    button=(SOURCE/'Buttons.pas').read_text(encoding='latin1')
    values,=re.findall(r'TBitBtnKind\s*=\s*\((.*?)\);',button,re.S)
    width=len(values.split(','))*4
    require(width==44 and 'BitBtnGlyphs: array[TBitBtnKind] of TBitmap;' in button and
            'FillChar(BitBtnGlyphs, SizeOf(BitBtnGlyphs), 0);' in button and
            mapped[2,'buttons.bitbtnglyphs']=={glyphs[0]}, 'Different initialized glyph array')
    for pe,at,operand in zip(images,glyphs,(0x447194,0x449038)):
        sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        require(sec and sec.SizeOfRawData==0 and sec.Characteristics&0x80000000 and
                sec.VirtualAddress<=at-pe.OPTIONAL_HEADER.ImageBase<=sec.VirtualAddress+sec.Misc_VirtualSize-width
                and v.image_bytes(pe,operand-1,1)==b'\xb8' and slot(pe,operand)==at
                and v.image_bytes(pe,operand+4,7)==bytes.fromhex('33c9ba2c000000'),
                'Different paired zero-fill for the complete 44-byte bitmap array')
    yield *glyphs,dict(kind='Paired initialized TBitmap pointer array for all TBitBtnKind values',width=width)
