"""Select independently linked typed Delphi strings and replay the declaration source."""
from collections import Counter, defaultdict
from pathlib import Path
from bisect import bisect_right
from importlib.util import spec_from_file_location,module_from_spec
import argparse, csv, json, re, struct, sys
from hashlib import sha256

from physical import source_groups, storage_field

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=ROOT/'decomp/experiments'
sys.path.insert(0,str(EXP/'typed-static-string-layout-20261126'))
from layout import DelphiImage, EDITOR, EDITOR_SHA, NATIVE_SHA
sys.path.pop(0)
path=EXP/'editor-operand-relocations-20261126/correspondence.py'
spec=spec_from_file_location('correspondence28',path)
co=module_from_spec(spec);spec.loader.exec_module(co)

FINALIZE_ARRAY=0x406270
LSTRING_CELL=0x401118
LAYOUT=EXP/'typed-static-string-layout-20261126'
BIN=ROOT/'decomp/game/cossacks.exe'
def array_candidates(image, finalize_point, code_owner=None):
    data = image.sections['DATA']
    low = image.base + data.VirtualAddress
    high = low + data.SizeOfRawData
    delta = low - data.PointerToRawData
    body = image.data[image.lo-image.delta:image.hi-image.delta]
    result=[]
    for match in re.finditer(rb'\xb8(.{4})\xb9(.{4})\x8b\x15(.{4})\xe8(.{4})',body,re.S):
        site=match.start()+image.lo
        a,n,info=[int.from_bytes(match[i],'little') for i in range(1,4)]
        call=site+21+int.from_bytes(match[4],'little',signed=True)
        if not (call==finalize_point and info==LSTRING_CELL and 1<=n<=4096 and low<=a<=a+4*n<=high):
            continue
        if not ({site+1,site+12}<=image.reloc.keys() and info in image.reloc):
            continue
        if image.ident(image.u32(info)+1)!='String':continue
        owner=code_owner(site) if code_owner else None
        if code_owner and not owner:continue
        addresses=struct.unpack_from('<'+'I'*n,image.data,a-delta)
        items=[]
        for k,ptr in enumerate(addresses):
            if ptr==0 and a+4*k not in image.reloc:
                items.append(None);continue
            if not (a+4*k in image.reloc and image.lo+8<=ptr<image.hi and ptr%4==0 and image.u32(ptr-8)==0xffffffff):
                break
            nbytes=image.u32(ptr-4)
            if not 1<=nbytes<=65535 or ptr+nbytes>=image.hi:break
            off=ptr-image.delta
            chars=image.data[off:off+nbytes]
            if 0 in chars or image.data[off+nbytes]!=0:break
            items.append(chars)
        else:
            result.append((a,delta,site,addresses,tuple(items),owner))
    return result


def native_array_rows(game, editor):
    ledger = json.loads((ROOT/'recovery/accepted.json').read_bytes())
    intervals = sorted((a,b,r['va']) for r in ledger['functions'] for a,b in r['ranges'])
    starts = [r[0] for r in intervals]
    loaded = {}
    decoder = co.decoder()

    def owner(site):
        i = bisect_right(starts, site) - 1
        if i < 0:
            return None
        a,b,va = intervals[i]
        if not (a == va and a <= site and site + 21 <= b):
            return None
        if (a,b) not in loaded:
            insns = list(decoder.disasm(game.data[a-game.delta:b-game.delta], a))
            loaded[a,b] = (co.trace(insns), {x.address:x.size for x in insns})
        reachable, sizes = loaded[a,b]
        if site in reachable and tuple(sizes.get(site+i) for i in (0,5,10,16)) == (5,5,6,5):
            return [a,b]
        return None

    signature = game.data[FINALIZE_ARRAY-game.delta:FINALIZE_ARRAY-game.delta+46]
    co.require(editor.data.count(signature) == 1, 'Ambiguous independent FinalizeArray entry')
    other_finalize = editor.data.index(signature) + editor.delta
    alternate = defaultdict(list)
    for va, _, site, pointers, items, _ in array_candidates(editor, other_finalize):
        alternate[items].append((va, site, pointers))

    groups = {}
    bindings = {}
    for va, delta, site, pointers, items, extent in array_candidates(game, FINALIZE_ARRAY, owner):
        matches = sorted(row for row in alternate[items] if row[0] != va)
        if not matches:
            continue
        other, other_site, other_pointers = matches[0]
        name = f'Table_{va:08X}'
        row = {'game': va, 'file_offset': va-delta, 'site': site, 'consumer': extent,
               'editor': other, 'editor_site': other_site, 'pointers': list(pointers),
               'editor_pointers': list(other_pointers)}
        co.require(name not in bindings or bindings[name]['pointers'] == row['pointers'],
                   'Conflicting AnsiString array interpretations')
        if name not in bindings:
            bindings[name] = row
            groups[name] = [value or b'' for value in items]
    return groups, bindings


def direct_rows(game, editor):
    sources = json.loads((LAYOUT/'objects.json').read_bytes())
    groups = []
    keep = []
    for row in sources:
        addr, other, size = row[:3]
        start = addr-game.delta
        editor_off = other-editor.delta
        source = editor.data[editor_off:editor_off+size]
        co.require(source == game.data[start:start+size] and sha256(source).hexdigest() == row[-2]
                   and game.u32(addr-4) == editor.u32(other-4) == size,
                   'Changed prior typed AnsiString proof')
        groups.append(source)
        keep.append(row)
    return groups, dict(pointers=[r[0] for r in keep], editor_pointers=[r[1] for r in keep],
                        consumers=[r[3:8] for r in keep])


def eligibility(inventory, size):
    free = bytearray(size)
    with (inventory/'physical-ranges.csv').open(encoding='utf-8-sig') as stream:
        for row in csv.DictReader(stream):
            if row['source_availability'] == 'no_accepted_pascal':
                a,b = int(row['file_start'],16), int(row['file_end'],16)
                free[a:b] = b'\1' * (b-a)
    manifest_path = ROOT/'decomp/recovered/project-manifest/base.json'
    base = json.loads(manifest_path.read_bytes())
    spans = []
    for row in base['chunks']:
        assembly = (manifest_path.parents[1]/row['source']).read_bytes()
        for off,width in re.findall(rb'^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$',assembly,re.M):
            a = int(off,16)
            spans.append((a,a+int(width,16)))
    spans.sort()
    starts = [a for a,b in spans]

    def unowned(offset, width):
        i = bisect_right(starts, offset)-1
        return i >= 0 and offset+width <= spans[i][1] and all(free[offset:offset+width])
    return unowned


def source_text(groups):
    def expr(payload):
        if not payload:
            return "''"
        out = []
        for part in re.finditer(rb'[ -~]+|[^ -~]',payload):
            value = part[0]
            if 32 <= value[0] <= 126:
                out.append("'" + value.decode('ascii').replace("'", "''") + "'")
            else:
                out.append('#' + str(value[0]))
        return ''.join(out)

    lines = ['unit RecoveredAnsiStrings;', '', 'interface', '', 'const']
    for name, values in groups.items():
        lines.append(f'  {name}: array[0..{len(values)-1}] of AnsiString = (')
        lines.extend('    '+expr(value)+(',' if n+1 < len(values) else ');')
                     for n,value in enumerate(values))
    return ('\n'.join(lines+['','implementation','','end.',''])).encode('ascii')


def declarations(game, editor, inventory):
    groups, bindings = native_array_rows(game, editor)
    groups['DirectLiterals'], bindings['DirectLiterals'] = direct_rows(game, editor)
    candidates = {}
    for name, binding in bindings.items():
        for n, (addr, text) in enumerate(zip(binding['pointers'], groups[name])):
            if addr == 0:
                continue
            off = addr-game.delta
            for role, offset in (('references',off-8),('length',off-4),
                                 ('payload',off),('terminator',off+len(text))):
                candidates.setdefault(offset, (name,n,role))

    if inventory:
        unowned = eligibility(inventory,len(game.data))
        selection = []
        for offset, (name,n,role) in sorted(candidates.items()):
            data,_ = storage_field(role, groups[name][n])
            if data and unowned(offset,len(data)):
                selection.append([offset,name,n,role])
    else:
        selection = json.loads((HERE/'selection.json').read_bytes())

    names = {row[1] for row in selection}
    used = {name:groups[name] for name in groups if name in names}
    placed = {name:bindings[name] for name in used}
    sizes = Counter()
    ranges = []
    for offset,name,n,role in selection:
        co.require(candidates[offset] == (name,n,role), 'Changed independently bound string field')
        value,_ = storage_field(role,used[name][n])
        co.require(value and game.data[offset:offset+len(value)] == value,
                   'Delphi declaration does not reproduce image field')
        low,high = game.delta + offset, game.delta + offset + len(value)
        co.require(not ranges or ranges[-1][1] <= low, 'Overlapping selected Delphi storage')
        if ranges and ranges[-1][1] == low:
            ranges[-1][1] = high
        else:
            ranges.append([low,high])
        sizes[role] += len(value)
    co.require(ranges,'No selected AnsiString storage')
    return used, placed, selection, {'targets':[{'va':ranges[0][0],'ranges':ranges}]}, sizes


def main(editor_path, inventory):
    game = DelphiImage(BIN.read_bytes())
    editor = DelphiImage(editor_path.read_bytes())
    co.require(game.digest == NATIVE_SHA and editor.digest == EDITOR_SHA,
               'The pinned game or separate editor build differs')
    groups, bindings, selection, targets, sizes = declarations(game,editor,inventory)
    source = source_text(groups)
    co.require(source_groups(source) == groups, 'Generated Pascal declaration round trip differs')
    files={'bindings.json':bindings, 'selection.json':selection, 'recovery-targets.json':targets}
    if inventory:
        (HERE/'RecoveredAnsiStrings.pas').write_bytes(source)
        for name,data in files.items():
            (HERE/name).write_bytes((json.dumps(data,separators=(',',':'))+'\n').encode())
    else:
        co.require((HERE/'RecoveredAnsiStrings.pas').read_bytes() == source,
                   'Editable source differs from separate editor declarations')
        for name,data in files.items():
            co.require(json.loads((HERE/name).read_bytes()) == data, f'Changed source binding {name}')
    print(json.dumps(dict(bytes=sizes.total(),fields=len(selection),groups=dict(sizes))))


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--discover',type=Path)
    parser.add_argument('--editor',type=Path,default=EDITOR)
    args=parser.parse_args()
    main(args.editor,args.discover)
