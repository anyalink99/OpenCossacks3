"""Check Delphi callback signatures and container descriptions against the separately linked editor."""
import argparse
from bisect import bisect_right
from collections import Counter
import csv
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

from physical import HERE, ROOT, producer, require, ordinals, encode

COMMON = HERE.parent/'detached-class-property-schema-20261127'
sys.path.insert(0,str(COMMON))
from declarations import DelphiImage, EDITOR, EDITOR_SHA, NATIVE_SHA
sys.path.pop(0)
NATIVE = ROOT/'decomp/game/cossacks.exe'


def descriptor(image, key, cell, enum):
    kind,name = key
    cursor = cell+6+len(name)
    fields = {}

    def raw(width):
        require(image.lo<=cursor<=image.hi-width,'Out-of-section TypeInfo field')
        off = cursor-image.delta
        return image.data[off:off+width]

    def add(role, encoding, value, width):
        nonlocal cursor
        raw(width)
        fields[role] = (cursor,[encoding,value])
        cursor += width

    def num(role, encoding, width):
        value = int.from_bytes(raw(width),'little',signed=encoding.startswith('int'))
        add(role,encoding,value,width)
        return value

    def ordinal(role, enum_name):
        number = raw(1)[0]
        require(number<len(enum[enum_name]),'Delphi type ordinal outside definition')
        add(role,enum_name,enum[enum_name][number],1)
        return number

    def text(role):
        width = 1+raw(1)[0]
        value = raw(width)[1:].decode('ascii')
        require(all(32<=ord(ch)<127 for ch in value),'Invalid Delphi TypeInfo name')
        add(role,'identifier',value,width)

    def reference(role):
        target = int.from_bytes(raw(4),'little')
        value = None
        if target:
            key = image.types.get(target)
            require(cursor in image.reloc and key and image.cells[key]==[target],
                    'Unresolved named TypeInfo cell')
            value = f'{key[0]}:{key[1]}'
        else:
            require(cursor not in image.reloc,'Relocated nil TypeInfo cell')
        add(role,'type_reference',value,4)

    if kind in (1,2,6,9):
        ordinal('ordinal_storage','TOrdType')
        if kind==6:
            reference('element_type')
        else:
            num('minimum','int32',4)
            num('maximum','int32',4)
    elif kind==4:
        ordinal('float_format','TFloatType')
    elif kind==5:
        num('maximum_length','uint8',1)
    elif kind==8:
        method = ordinal('calling_kind','TMethodKind')
        size = num('parameter_count','uint8',1)
        require(size<=64,'Unbounded parameter descriptor')
        for index in range(size):
            flags = raw(1)[0]
            require(flags<1<<len(enum['TParamFlag']),'Unexpected method parameter flags')
            add(f'parameter_{index}_flags','parameter_flags',
                [name for n,name in enumerate(enum['TParamFlag']) if flags & 1<<n],1)
            text(f'parameter_{index}_name')
            text(f'parameter_{index}_type')
        if method in (1,5,7):
            text('result_type')
    elif kind==16:
        num('minimum','int64',8)
        num('maximum','int64',8)
    elif kind==17:
        size = num('element_size','uint32',4)
        require(0<size<65536,'Invalid array element size')
        reference('managed_element_type')
        num('variant_type','int32',4)
        reference('element_type')
        text('declaring_unit')
    return fields


def compiler_fixture(enum):
    d7 = ROOT/'decomp/recovered/tools/Delphi7'
    with tempfile.TemporaryDirectory(prefix='typeinfo28-') as folder:
        root = Path(folder)
        source = 'TypeInfoWitness.dpr'
        shutil.copyfile(HERE/source,root/source)
        run = subprocess.run([str(d7/'bin/DCC32.EXE'),'-B','-Q','-GD','-U'+str(d7/'lib'),source],
                             cwd=root,capture_output=True)
        require(run.returncode==0,run.stdout.decode('latin1'))
        require((root/'TypeInfoWitness.map').is_file(),'No fresh Delphi compiler MAP')
        linked = DelphiImage((root/'TypeInfoWitness.dll').read_bytes())
    def shape(kind,name):
        key = kind,name
        at, = linked.cells[key]
        return {role:entry for role,(_,entry) in descriptor(linked,key,at,enum).items()}
    method = shape(8,'TProbeCallback')
    require(method['calling_kind'] == ['TMethodKind','mkFunction']
            and method['parameter_count'] == ['uint8',2]
            and 'pfVar' in method['parameter_0_flags'][1]
            and 'pfConst' in method['parameter_1_flags'][1]
            and method['result_type'] == ['identifier','Integer'],'D7 callback witness differs')
    array = shape(17,'TProbeStrings')
    require(array['element_size'] == ['uint32',4]
            and array['managed_element_type'][1]=='10:String'
            and array['element_type'][1]=='10:String','D7 array witness differs')
    require(shape(6,'TProbeSet')['element_type'] == ['type_reference','3:TProbeEnumeration'],
            'D7 set witness differs')


def free_bytes(inventory,size):
    free = bytearray(size)
    with (inventory/'physical-ranges.csv').open(encoding='utf-8-sig') as f:
        for row in csv.DictReader(f):
            if row['source_availability']=='no_accepted_pascal':
                a,b = int(row['file_start'],16),int(row['file_end'],16)
                free[a:b] = b'\1'*(b-a)
    base = ROOT/'decomp/recovered/project-manifest/base.json'
    manifest = json.loads(base.read_bytes())
    opaque = []
    for row in manifest['chunks']:
        source = (base.parents[1]/row['source']).read_bytes()
        for start,size in re.findall(rb'^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$',source,re.M):
            a = int(start,16)
            opaque.append((a,a+int(size,16)))
    opaque.sort()
    starts = [a for a,b in opaque]

    def available(offset,width):
        i = bisect_right(starts,offset)-1
        return i>=0 and offset+width<=opaque[i][1] and all(free[offset:offset+width])
    return available


def declarations(game,editor,enum,inventory):
    symbols = {f'{kind}:{name}':cells[0] for (kind,name),cells in game.cells.items() if len(cells)==1}
    candidates = []
    layouts = {}
    for key,cells in game.cells.items():
        if len(cells)!=1 or len(editor.cells[key])!=1 or cells==editor.cells[key]:
            continue
        try:
            native = descriptor(game,key,cells[0],enum)
            foreign = descriptor(editor,key,editor.cells[key][0],enum)
        except (ValueError,IndexError):
            continue
        values = {role:value for role,(_,value) in foreign.items()}
        if values!={role:value for role,(_,value) in native.items()}:
            continue
        kind,name = key
        symbol = f'{enum["TTypeKind"][kind]}.{name}'
        for role,(address,value) in native.items():
            data,_ = encode(value,enum,symbols)
            off = address-game.delta
            require(game.data[off:off+len(data)]==data,'TypeInfo field differs from its semantic declaration')
            candidates.append((off,symbol,role,len(data)))
        layouts[symbol] = values
    found = {(o,t,r):w for o,t,r,w in candidates}
    if inventory:
        allowed = free_bytes(inventory,len(game.data))
        selection = [[o,t,r] for o,t,r,w in sorted(candidates) if allowed(o,w)]
    else:
        selection = json.loads((HERE/'selection.json').read_bytes())
    ranges = []
    groups = Counter()
    declarations = {}
    bindings = {}
    for o,t,r in selection:
        width = found[o,t,r]
        expressions = declarations.setdefault(t,layouts[t])
        for encoding,value in expressions.values():
            if encoding=='type_reference' and value:
                bindings[value] = symbols[value]
        va = o+game.delta
        require(not ranges or ranges[-1][1]<=va,'Overlapping type description intervals')
        if ranges and ranges[-1][1]==va:
            ranges[-1][1] += width
        else:
            ranges.append([va,va+width])
        groups[t.split('.',1)[0]] += width
    require(ranges,'No supported type descriptor fields')
    return {'types.json':declarations,'bindings.json':bindings,'selection.json':selection,
            'recovery-targets.json':{'targets':[{'va':ranges[0][0],'ranges':ranges}]}}, groups


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--editor',type=Path,default=EDITOR)
    parser.add_argument('--discover',type=Path)
    args = parser.parse_args()
    enum = ordinals(producer.read)
    compiler_fixture(enum)
    game = DelphiImage(NATIVE.read_bytes())
    editor = DelphiImage(args.editor.read_bytes())
    require(game.digest==NATIVE_SHA and editor.digest==EDITOR_SHA,'Different paired Delphi images')
    outputs,groups = declarations(game,editor,enum,args.discover)
    for name,data in outputs.items():
        path = HERE/name
        if args.discover:
            path.write_bytes((json.dumps(data,sort_keys=True,indent=1)+'\n').encode())
        else:
            require(json.loads(path.read_bytes())==data,f'Different descriptor source {name}')
    print(json.dumps({'bytes':groups.total(),'groups':dict(groups),'types':len(outputs['types.json'])}))


if __name__=='__main__':
    main()
