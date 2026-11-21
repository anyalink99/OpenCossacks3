"""Validate complete bodies that call a known Delphi procedure variable."""
import json
import re

import capstone as cs
from capstone.x86_const import X86_OP_IMM
from address_link import address_fields, closed_cfg, relocation_types
from runtime_slots import call, slot

COMBO=0x45F6F4
SCROLL=0x43C03C
FETCH=0x5B0C18
EXPECTED={
    COMBO:(261,0,((83,'virtual_Items_setter'),(216,'CoInitializeExProc'))),
    SCROLL:(52,16,((28,'_FlatSB_SetScrollProp'),)),
    FETCH:(163,8,((51,'IndyPos'),)),
}


def bounded(v, require, image, start, upper, va):
    size,pop,expected=EXPECTED[va]
    require(start+size<=upper,'Different complete indirect-call MAP extent')
    code=v.image_bytes(image,start,size)
    instr=v.decode(code,start)
    fields=address_fields(instr,start,image)
    closed_cfg(instr,start,fields)
    edges=[]
    callbacks=[]
    relocs=relocation_types(image)
    for i in instr:
        k=i.address-start
        if i.group(cs.CS_GRP_RET):
            opcode=b'\xc3' if not pop else bytes((0xc2,pop,0))
            require(k+i.size==size and bytes(i.bytes)==opcode,'Different Delphi calling convention at return')
            edges.append([k,pop,'return'])
            continue
        jump,invoke=i.group(cs.CS_GRP_JUMP),i.group(cs.CS_GRP_CALL)
        if jump or invoke:
            op,=i.operands
            if op.type==X86_OP_IMM:
                target=op.imm&0xffffffff
                if start<=target<start+size:
                    edges.append([k,target-start,'direct'])
                else:
                    require(invoke,'Unowned direct branch target')
                    edges.append([k,-1,'external_direct_call'])
            else:
                role=dict(expected).get(k)
                require(invoke and role is not None,'Unknown indirect branch role')
                if role=='virtual_Items_setter':
                    require(bytes(i.bytes)==bytes.fromhex('ff910c010000'),'Different accessor dispatch slot')
                else:
                    require(bytes(i.bytes[:2])==bytes.fromhex('ff15') and relocs.get(i.address+2)==3,
                            'Different relocated procedure variable call')
                callbacks.append((k,role))
                edges.append([k,-1,role])
        if i.mnemonic!='jmp':
            edges.append([k,k+i.size,'fallthrough'])
    require(tuple(callbacks)==expected,'Different complete expected procedure-variable call list')
    return code,dict(edges=edges,instructions=[[i.address-start,i.size] for i in instr],callbacks=callbacks),instr,fields


def facts(v,h,c,n,mapped,rows,sources):
    require=h.require
    pairs={}
    for r in rows:
        va,ca=r['va'],r['compiled_va']
        if va==SCROLL:
            src=sources['flatsb'].read_text(encoding='latin1')
            require(re.search(r'_FlatSB_SetScrollProp:\s*function\([^)]*\)\s*:\s*Bool;\s*stdcall;',src,re.S)
                    and "@_FlatSB_SetScrollProp := GetProcAddress(ComCtl32DLL, 'FlatSB_SetScrollProp');" in src
                    and 'Result := Assigned(_FlatSB_SetScrollProp) and' in src,
                    'Different guarded FlatSB native scroll call')
            require(mapped[2,'flatsb._flatsb_setscrollprop']=={slot(c,ca+30)} and slot(n,va+30)==0x8FFE34,
                    'Different paired scrollbar procedure variable')
        elif va==FETCH:
            src=sources['idglobal'].read_text(encoding='latin1')
            require('TPosProc = function(const Substr, S: string): Integer;' in src and
                    'IndyPos: TPosProc = nil;' in src and 'LPos := IndyPos(ADelim, AInput);' in src and
                    all('IndyPos := '+role+';' in src for role in ('SBPos','AnsiPos')),
                    'Different scoped Indy ANSI string operation')
            require(mapped[2,'idglobal.indypos']=={slot(c,ca+53)} and slot(n,va+53)==0x8F78A8,
                    'Different paired Indy TPosProc operand')
        else:
            require(va==COMBO,'Different supported Delphi procedure-variable case')
            src=sources['comctrls'].read_text(encoding='latin1')
            require(re.search(r'CoInitializeExProc:\s*function\s*\(\s*pvReserved:\s*Pointer;[^)]*\)\s*'
                              r':\s*HResult;\s*stdcall;',src,re.I|re.S)
                    and 'CoInitExProcLoaded: Boolean;' in src and 'CoInitExProcLoaded := True;' in src
                    and "CoInitializeExProc := Windows.GetProcAddress(Ole32Handle, 'CoInitializeEx');" in src
                    and 'Items := TComboBoxExStrings.Create(Self);' in src,
                    'Different COM cache and Items setter source')
            cv,nv=v.s.class_identity(c,n,'TCustomComboBoxEx')
            inventory=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())['classes']
            klass,=[q for q in inventory if q['vmt']==nv and q['name']=='TCustomComboBoxEx']
            require(v.s.ptr(c,cv-40)==klass['size'],'Different combo-box VMT layout')
            setter,=[q['address'] for q in klass['virtual_methods'] if q['offset']==0x10C]
            csetter=slot(c,cv+0x10C)
            require(slot(n,nv+0x10C)==setter and mapped[1,'stdctrls.tcustomcombo.setitems']=={csetter},
                    'Different virtual TCustomCombo Items accessor')
            facts=[]
            for im,root in ((c,ca),(n,va)):
                flag,proc=slot(im,root+157),slot(im,root+199)
                require(slot(im,root+166)==flag and v.image_bytes(im,root+164,2)==bytes.fromhex('c605')
                        and v.image_bytes(im,root+170,1)==b'\x01'
                        and slot(im,root+205)==slot(im,root+218)==proc and proc+4==flag
                        and v.image_bytes(im,root+198,1)==b'\xa3',
                        'Different typed COM DLL cache store or guard')
                imported=h.import_thunks(im)
                require(imported(call(im,root+176))==(b'kernel32.dll',b'GetModuleHandleA')
                        and imported(call(im,root+193))==(b'kernel32.dll',b'GetProcAddress')
                        and imported(call(im,root+226))==(b'ole32.dll',b'CoInitialize'),
                        'Different COM loader API and fallback')
                literals=[slot(im,root+k) for k in (172,188)]
                for at,value in zip(literals,(b'ole32.dll\0',b'CoInitializeEx\0')):
                    require(v.image_bytes(im,at,len(value))==value and
                            not any(at<=x<at+len(value) for x in relocation_types(im)),
                            'Different exact COM loader PChar name')
                facts.append((flag,proc,*literals))
            left,right=facts
            require(mapped[2,'comctrls.coinitexprocloaded']=={left[0]} and
                    mapped[2,'comctrls.coinitializeexproc']=={left[1]},
                    'Different named private COM cache')
            witnesses=(
                dict(kind='paired_COM_initialization_Boolean_guard',operands=[157,166],width=1),
                dict(kind='paired_stdcall_CoInitializeEx_procedure_variable',operands=[199,205,218],width=4,
                     virtual_accessor=dict(slot=0x10C,compiled=csetter,native=setter)),
                dict(kind='same_GetModuleHandleA_COM_dll_name',operand=172,value='ole32.dll'),
                dict(kind='same_GetProcAddress_COM_export_name',operand=188,value='CoInitializeEx'),
            )
            pairs.update(zip(zip(left,right),witnesses))
    return pairs
