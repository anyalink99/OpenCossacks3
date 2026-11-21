"""Check private VCL data identities and their compiler-selected operands."""
import re

from address_link import ansi_literal, relocation_types
from runtime_slots import call, slot

DRAG=0x48A094
WRITE=0x47F870


def cache_bindings(v, h, c, n, mapped, rows, sources):
    require=h.require
    pairs={}
    for row in rows:
        ca,va=row['compiled_va'],row['va']
        if va==DRAG:
            previous=v.load('_vcl_paired_drag_stores',v.D/'experiments/delphi-multi-unit-body-batch-20261121/drag_state.py')
            known,_=previous.facts(v,h,c,n,mapped,[{'va':0x4890E8},{'va':0x4890F8}],sources)
            pairs.update(known)
            rtl=(v.D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas').read_text(encoding='latin1')
            nil,=mapped[2,'sysinit.ptrtonil']
            require('PtrToNil: Pointer = nil;' in rtl,'Different typed Delphi nil field')
            for image,entry,addr in ((c,ca,nil),(n,va,0x8F20B8)):
                require(slot(image,entry+665)==addr and v.image_bytes(image,addr,4)==bytes(4)
                        and not any(addr<=p<addr+4 for p in relocation_types(image)),
                        'Different smart-linked nil class-reference operand')
            pairs[nil,0x8F20B8]=dict(kind='matched_smart_linked_SysInit_null_reference',width=4,
                                    body_field=665,symbol='SysInit.PtrToNil')
        elif va==WRITE:
            source=sources['imglist'].read_text(encoding='latin1')
            require('CachedComCtrlVer: Cardinal;' in source and
                    re.search(r'ImageListWriteExProc:\s*function\(\s*ImageList:\s*HIMAGELIST;\s*Flags:\s*DWORD;'
                              r'\s*Stream:\s*IStream\):\s*HRESULT;\s*stdcall;',source) and
                    'CachedComCtrlVer := GetFileVersion(comctl32);' in source and
                    "ImageListWriteExProc := GetProcAddress(ComCtrlHandle, 'ImageList_WriteEx');" in source
                    and 'ImageListWriteExProc(Handle, ILP_DOWNLEVEL, SA)' in source,
                    'Different typed ImageList write DLL-capability cache')
            tables=[]
            for im,entry in ((c,ca),(n,va)):
                cv,writer=slot(im,entry+31),slot(im,entry+75)
                require(v.image_bytes(im,entry+30,1)==b'\xa3'
                        and v.image_bytes(im,entry+74,1)==b'\xa3'
                        and all(slot(im,entry+k)==cv for k in (13,37))
                        and all(slot(im,entry+k)==writer for k in (114,144))
                        and v.image_bytes(im,entry+142,2)==bytes.fromhex('ff15'),
                        'Different typed ImageList API initializer, guard, and call')
                for address in (cv,writer):
                    sect=im.get_section_by_rva(address-im.OPTIONAL_HEADER.ImageBase)
                    off=address-im.OPTIONAL_HEADER.ImageBase-sect.VirtualAddress
                    require(sect.Characteristics&0x80000000 and not sect.Characteristics&0x20000000
                            and 0<=off<=sect.Misc_VirtualSize-4
                            and (off>=sect.SizeOfRawData or v.image_bytes(im,address,4)==bytes(4)),
                            'Different zero-initialized ImageList cache storage')
                get_import=h.import_thunks(im)
                file_version=call(im,entry+25)
                expected=mapped[1,'sysutils.getfileversion'] if im is c else {0x411674}
                require(file_version in expected and
                        get_import(call(im,entry+52))==(b'kernel32.dll',b'GetModuleHandleA') and
                        get_import(call(im,entry+69))==(b'kernel32.dll',b'GetProcAddress'),
                        'Different ImageList module-provider calls')
                module,file=slot(im,entry+48),slot(im,entry+21)
                export=slot(im,entry+64)
                require(ansi_literal(im,file)==bytes.fromhex('ffffffff0c000000')+b'comctl32.dll\0',
                        'Different GetFileVersion ANSI string')
                for at,value in ((module,b'comctl32.dll\0'),(export,b'ImageList_WriteEx\0')):
                    require(v.image_bytes(im,at,len(value))==value
                            and not any(at<=x<at+len(value) for x in relocation_types(im)),
                            'Different NUL-terminated dynamic API literal')
                tables.append((cv,writer,module,export))
            left,right=tables
            require(mapped[2,'imglist.cachedcomctrlver']=={left[0]}
                    and mapped[2,'imglist.imagelistwriteexproc']=={left[1]},
                    'Different named writable ImageList cache storage')
            facts=(
                dict(kind='typed_Cardinal_comctl_version_cache',width=4,store_operand=31,read_operands=[13,37]),
                dict(kind='typed_stdcall_ImageList_WriteEx_cell',width=4,store_operand=75,call_operand=144,
                     signature='(HIMAGELIST, DWORD, IStream): HRESULT; stdcall'),
                dict(kind='paired_ModuleHandle_PChar_argument',value='comctl32.dll',operand=48),
                dict(kind='paired_GetProcAddress_PChar_argument',value='ImageList_WriteEx',operand=64),
            )
            pairs.update(zip(zip(left,right),facts))
    return pairs,{}
