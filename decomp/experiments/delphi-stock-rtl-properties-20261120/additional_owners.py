"""Check reused sources and typed class references from the pinned Delphi carrier."""
from pathlib import Path
from struct import pack

from address_link import address_fields, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
ORIGIN = read(HERE/'origin.json')['sources']
INPUTS = (HERE/'additional_owners.py', Path(v.scene.__file__),
          *(v.D/row['reference'] for row in ORIGIN.values()))


def verify_origin(carrier):
    require(read(carrier/'upstream.json')['sources']==ORIGIN,
            'Different source provenance for the Delphi fixture')
    for name,row in ORIGIN.items():
        require(Path(name).name==name and row['reference'].startswith('reference/delphi7/Source/'),
                'Different vetted reference source path')
        raw=(carrier/name).read_bytes()
        require(raw==(v.D/row['reference']).read_bytes() and v.sha(raw)==row['sha256'],
                'Different direct-source original unit bytes')


def stock_bindings(compiled,native,mapped,idr,rows,map_text,pairs):
    yield from rtl_constants(compiled,native)
    yield from thread_error(compiled,native,mapped,idr)
    images=compiled,native
    relocs=tuple(relocation_types(pe) for pe in images)
    seen=set()
    for row in rows:
        fields=[]
        for pe,at in zip(images,(row['compiled_va'],row['va'])):
            raw=v.image_bytes(pe,at,row['size'])
            fields.append(address_fields(v.decode(raw,at),at,pe))
        for left,right in zip(*fields):
            pair=left.target,right.target
            if left.relative or right.relative or pair in seen or any(
                    reloc.get(target)!=3 for reloc,target in zip(relocs,pair)):
                continue
            seen.add(pair)
            witness=v.scene.class_cell(compiled,pair[0],native,pair[1])
            if witness and witness['compiled_class']['name']==witness['native_class']['name'] and (
                    witness['compiled_class']['instance_size']==witness['native_class']['instance_size']):
                yield *pair,dict(kind='Paired Delphi relocated class cell and matching RTTI',proof=witness)


CLASSES = v.D/'recovered/pascal-fast-rtl-123/Classes.pas'
INPUTS = (*INPUTS, CLASSES)


def rtl_constants(compiled,native):
    source = CLASSES.read_text(encoding='latin1')
    require('GetOwner.GetInterface(IInterface, FOwnerInterface);' in source
            and 'Priorities: array [TThreadPriority] of Integer =' in source
            and "FilerSignature: array[1..4] of Char = 'TPF0';" in source,
            'Different typed Classes constant declarations')
    records = (
        ('IInterface IID', (0x410A30,0x42587C), bytes.fromhex('0000000000000000c000000000000046')),
        ('TThreadPriority table', (0x4143B0,0x8F31C8), pack('<7i',-15,-2,-1,0,1,2,15)),
        ('FilerSignature', (0x4143A8,0x8F31B8), b'TPF0'),
    )
    for label,pair,value in records:
        for pe,at in zip((compiled,native),pair):
            rel = relocation_types(pe)
            require(v.image_bytes(pe,at,len(value))==value and
                    not any(at+off in rel for off in range(len(value))),
                    'Different paired Delphi constant bytes')
        yield *pair,dict(kind='Complete paired typed Classes constant',symbol=label,bytes=value.hex())


THREAD = v.D/'experiments/rtl-core-20261116/proof.json'
INPUTS = (*INPUTS, THREAD)


def thread_error(compiled,native,mapped,idr):
    pair = 0x412F24,0x42E058
    integer = 0x412EA8,0x42DFDC
    source = CLASSES.read_text(encoding='latin1')
    require('procedure TThread.CheckThreadError(Success: Boolean);' in source
            and 'procedure TThread.CheckThreadError(ErrCode: Integer);' in source
            and {pair[0],integer[0]}==mapped[1,'classes.tthread.checkthreaderror']
            and {pair[1],integer[1]}<=idr['classes.tthread.checkthreaderror'],
            'Different typed thread error overloads')
    windows=0x405790,0x40828C
    require(all(import_thunks(pe)(at)==(b'kernel32.dll',b'GetLastError')
                for pe,at in zip((compiled,native),windows)), 'Different thread last-error API')
    left=v.image_bytes(compiled,pair[0],23)
    right=v.image_bytes(native,pair[1],23)
    report=read(THREAD)
    require(any(r['va']==pair[1] and r['size']==len(right) for r in report['functions']),
            'Missing admitted native Boolean error overload')
    v.prove_body(left,pair[0],compiled,right,pair[1],native,dict((windows,integer)))
    yield *pair,dict(kind='Complete Boolean overload dispatches the same Integer/Win32 error ABI',
                     native_sha256=v.sha(right),size=len(right))
