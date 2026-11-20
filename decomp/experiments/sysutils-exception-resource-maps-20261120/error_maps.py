"""Close the typed native I/O and exception maps through their resource initializer."""
from pathlib import Path
import re

from address_link import resource_string_identity, closed_cfg, address_fields
from call_bindings import import_thunks
from trial import digest, read, require, v
from runtime_slots import INPUTS as RTL_INPUTS, SOURCE, UPSTREAM, SYSTEM, call, slot, storage

PRIOR = v.D/'experiments/sysutils-exception-and-runtime-slots-20261120/proof.json'
INPUTS = Path(__file__).resolve(), PRIOR, *RTL_INPUTS


def load_resource_body(compiled, native, mapped, idr):
    images = compiled, native
    roots = 0x405988,0x407AE0
    require(mapped[1,'system.loadresstring']=={roots[0]} and
            idr['system.loadstr']=={roots[1]}, 'Different resource loader entry')
    source = SYSTEM.read_text(encoding='latin1')
    require('function LoadResString(ResStringRec: PResStringRec): string;' in source and
            re.search(r'TResStringRec\s*=\s*packed record\s+Module:\s*\^Cardinal;\s+Identifier:\s*Integer;',source,re.I),
            'Different Delphi resource descriptor ABI')
    common = []
    for index,(pe,at,header,limit,epilogue) in enumerate(zip(
        images,roots,('535681c400fcffff','535681c404f0ffff50'),(1024,4096),('81c4000400005e5bc3','81c4001000005e5bc3'),
    )):
        start = len(bytes.fromhex(header))
        size = start+69+9
        raw = v.image_bytes(pe,at,size)
        require(raw[:start] == bytes.fromhex(header) and raw[-9:]==bytes.fromhex(epilogue)
                and raw[start+17:start+22]==b'\x68'+limit.to_bytes(4,'little'),
                'Different bounded resource loader frame or LoadString capacity')
        instructions=v.decode(raw,at)
        closed_cfg(instructions,at,address_fields(instructions,at,pe))
        for offset,name in ((0x23,'findresourcehinstance'),(0x34,'@lstrfrompcharlen'),(0x40,'@lstrfrompchar')):
            known = mapped[1,'system.'+name] if index==0 else idr['system.'+name]
            require(known=={call(pe,at+start+offset)}, 'Different typed resource dispatch helper')
        require(import_thunks(pe)(call(pe,at+start+0x29))==(b'user32.dll',b'LoadStringA'),
                'Resource loader does not use User32.LoadStringA')
        compare=bytearray(raw[start:-9])
        for off in (17,0x23,0x29,0x34,0x40):
            compare[off+1:off+5]=bytes(4)
        common.append(bytes(compare))
    require(common[0]==common[1], 'Different resource loader descriptor and result flow')
    return roots


def error_bindings(compiled,native,mapped,idr,rows):
    images = compiled,native
    source=SOURCE.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'], 'Different pinned Delphi source')
    native_entries = {at for x in idr.values() for at in x}
    for row in rows:
        start,end=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={start} and not any(start<i<end for i in native_entries),
                'Ambiguous SysUtils native owner')
    loader=load_resource_body(compiled,native,mapped,idr)
    yield *loader,dict(kind='Complete paired typed resource import/AnsiString ABI',buffer_capacities=[1024,4096])

    io_map=0x42322C,0x8F294C
    except_map=0x423264,0x8F2984
    require(mapped[2,'sysutils.errormap']=={io_map[0]} and mapped[2,'sysutils.exceptmap']=={except_map[0]},
            'Wrong Delphi exception or I/O MAP table')
    require('TErrorRec = record\n    Code: Integer;\n    Ident: string;' in source and
            'TExceptRec = record\n    EClass: ExceptClass;\n    EIdent: string;' in source,
            'Different error table record width')
    source_codes=[int(code) for code in re.findall(r'\(Code:\s*(\d+);\s*Ident:',source)]
    require(source_codes==[2,3,4,5,100,101,106], 'Unexpected Delphi I/O error codes')
    for i,code in enumerate(source_codes):
        require(all(v.image_bytes(pe,at+8*i,4)==code.to_bytes(4,'little')
                    for pe,at in zip(images,io_map)), 'Different I/O error code table')

    modules=mapped[2,'sysinit.hinstance'],{0x8FD668}
    callbacks=mapped[1,'system.@initresstringimports'],idr['system.@initresstringimports']
    roots=mapped[1,'sysutils.sysutils'],idr['sysutils.initialization']
    tables=0x40D8E8,0x412CBC
    rings=[]
    for pe,owners,known,mod,table,readres,first,second in zip(images,roots,callbacks,modules,tables,loader,io_map,except_map):
        owner,=owners
        routine,=known
        require(v.image_bytes(pe,owner+0x1A,1)==b'\xb8' and
                slot(pe,owner+0x1B)==table and call(pe,owner+0x1F)==routine,
                'SysUtils unit startup uses a different resource import table')
        raw=v.image_bytes(pe,routine,37)
        require(raw[:22]==bytes.fromhex('5331db57568b3c188d7418048b46048b168b041801da') and
                call(pe,routine+0x16)==readres and raw[27:]==bytes.fromhex('83c6084f75eb5e5f5bc3'),
                'Different resource importer count, pair stride, output pointer or lifetime')
        expected=[first+8*i+4 for i in range(7)]+[second+8*i+4 for i in range(22)]
        require(v.s.ptr(pe,table)==len(expected), 'Wrong owned resource field count')
        imported={}
        for i,out in enumerate(reversed(expected)):
            record=table+4+8*i
            require(slot(pe,record)==out, 'Wrong destination in SysUtils resource table')
            storage(pe,out)
            resource=resource_string_identity(pe,slot(pe,slot(pe,record+4)))
            require(resource and mod=={resource[0]}, 'Wrong module or invalid resource descriptor')
            imported[out]=resource[1]
        rings.append([imported[out] for out in expected])
    require(rings[0]==rings[1], 'I/O and exception record strings differ')
    yield *io_map,dict(kind='Paired initialized I/O table',type='TErrorRec',codes=source_codes,texts=rings[0][:7])
    yield *(at+4 for at in io_map),dict(kind='Managed AnsiString member of the I/O error record',offset=4,stride=8)

    prior=read(PRIOR)
    row,=[r for r in prior['functions'] if r['symbol']=='SysUtils.GetExceptionClass']
    a,b=(at-24 for at in except_map)
    require(row['va']==0x411218 and mapped[1,'sysutils.getexceptionclass']=={row['compiled_va']} and
            v.sha(v.image_bytes(native,row['va'],row['size']))==row['native_sha256'] and
            v.sha(v.image_bytes(compiled,row['compiled_va'],row['size']))==row['compiled_sha256'],
            'Frozen source proof for the same typed exception table changed')
    witness=prior['bindings'][str(a)]
    owned, = [p for p in row['patches'] if p['compiled_target']==a]
    require(owned['native_target']==b and owned['evidence']=='pinned_symbol_binding'
            and witness['first']==3 and witness['stride']==8,
            'Wrong or stale class table binding')
    yield a,b,dict(kind='Type-checked class table plus all matched initialized managed fields',
                   first=3,stride=8,class_names=witness['class_names'],texts=rings[0][7:])

    for name,ca,va in (('EInOutError',0x406620,0x40B0AC),('EExternalException',0x4066D0,0x40B15C),
                      ('EExternal',0x406678,0x40B104)):
        require(tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))==tuple(v.s.class_identity(compiled,native,name)),
                'Different typed Delphi exception class owner')
        yield ca,va,dict(kind='Named Delphi exception VMT and class ABI',class_name=name)

    for ca,va,text in ((0x423510,0x8FBE38,'I/O error %d'),(0x4234D4,0x8FBAF4,'External exception %x')):
        identities=[resource_string_identity(pe,slot(pe,at)) for pe,at in zip(images,(ca,va))]
        require(all(r and {r[0]}==m and r[1]=={0:text} for r,m in zip(identities,modules)),
                'Different SysUtils exception fallback format')
        yield ca,va,dict(kind='Paired exception format resource and HInstance',text=text)
