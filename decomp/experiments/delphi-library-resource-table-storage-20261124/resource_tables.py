"""Link Delphi resource imports using the stock sources and independent native resource identities."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import json
import re
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT / 'decomp/recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(ROOT / 'decomp/toolchain/c3')]

from address_link import decode, image_bytes, prove_body, replay_link, relocation_types, resource_string_identity, sha
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, select_table
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_pe_index import load_indexed_pe
from recovery_scan_engine import load_image, map_entries


# Directory/layer producing the MAP, Pascal variable, initializer and finalizer,
# offset of the finalizer's array operand, record size, offset of its string
# member, and whether the loader uses an extra level of import indirection.
UNITS = {
    'Menus': ('fast-vcl-129', 'MenuKeyCaps', 0x4860E8, 0x486078, 56, 4, 0, True),
    'IdComponent': ('network-indy-20261115', 'IdStati', 0x5B1404, 0x5B13BC, 26, 4, 0, True),
    'ExtCtrls': ('delphi-dialog-and-canvas-20261121-01', 'ColorToPretyName',
                 0x445FAC, 0x445F64, 26, 8, 4, False),
}


def read(path):
    return json.loads(Path(path).read_bytes())


def pointer(pe, va):
    assert relocation_types(pe).get(va) == 3
    return int.from_bytes(image_bytes(pe, va, 4), 'little')


class NativeResources:
    def __init__(self, native, cases):
        base = native.OPTIONAL_HEADER.ImageBase
        spans = [(row['va'], row['va'] + row['size']) for row in cases]
        challenge = bytearray(native.__data__)
        for lo, hi in spans:
            offset = native.get_offset_from_rva(lo-base)
            challenge[offset:offset+hi-lo] = bytes(value ^ 255 for value in challenge[offset:offset+hi-lo])
        self.challenge = bytes(challenge)
        self.image = load_indexed_pe(self.challenge)
        self.descriptors = defaultdict(set)
        self.import_cells = defaultdict(set)
        sections = [(base+s.VirtualAddress, base+s.VirtualAddress+s.SizeOfRawData,
                     s.PointerToRawData, bool(s.Characteristics & 0x80000000)) for s in self.image.sections]
        starts = [row[0] for row in sections]
        for va, kind in relocation_types(self.image).items():
            if kind != 3 or any(lo <= va < hi for lo, hi in spans):
                continue
            i = bisect_right(starts, va) - 1
            start, end, offset, writable = sections[i]
            if not start <= va <= end-4:
                continue
            target, = struct.unpack_from('<I', challenge, offset+va-start)
            if writable and va % 4 == 0:
                self.import_cells[target].add(va)
            if target == 0x8FD668 and not writable:
                identity = resource_string_identity(self.image, va)
                if identity:
                    self.descriptors[tuple(sorted(identity[1].items()))].add(va)


def source_labels(unit, declaration, settings):
    source, = (row for row in settings['sources'] if Path(row['path']).stem.casefold() == unit.casefold())
    path = PROJECT / source['path']
    stock = ROOT/'decomp/reference/delphi7/Source'/('Indy' if unit == 'IdComponent' else 'Vcl')/(unit+'.pas')
    assert path.read_bytes() == stock.read_bytes() and sha(path.read_bytes()) == source['sha256']
    text = path.read_text(encoding='latin1')
    start = text.index(declaration + ': array[')
    if unit == 'ExtCtrls':
        block = text[start:text.index('));',start)+3]
        labels = re.findall(r'Name:\s*(clName\w+)', block)
    else:
        block = text[start:text.index(';', start)]
        labels = [token.strip() for token in block.split('= (',1)[1].split(')',1)[0].split(',')]
    assert all(re.fullmatch(r'[A-Za-z_]\w*', name) for name in labels)
    return source, labels


def replay_lifecycle(compiled, native, ca, va, evidence, finally_handler):
    size = evidence['size']
    code = image_bytes(compiled,ca,size)
    raw = image_bytes(native,va,size)
    assert evidence['va'] == va and evidence['compiled_va'] == ca
    assert sha(code) == evidence['compiled_sha256'] and sha(raw) == evidence['native_sha256']
    bindings = {}
    for field in evidence['patches']:
        source,target=field['compiled_target'],field['native_target']
        assert bindings.setdefault(source,target)==target
    patches=prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(0x404D1C,))
    assert patches == evidence['patches']
    instructions=[i.size for i in decode(code,ca)]
    link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=sha(code),
              native_sha256=sha(raw),patches=patches,compiled_finally_handlers=[finally_handler],
              instruction_sizes=instructions)
    assert replay_link(code,ca,compiled,va,link) == raw
    return dict(va=va,size=size,native_sha256=sha(raw),compiled_sha256=sha(code),
                instructions=len(instructions),patches=len(patches))


def predict(case, manifest, native, resources):
    # pefile caches address translations. Keep the mutable PE readers thread-local.
    native = load_indexed_pe(bytes(native.__data__))
    challenged = load_indexed_pe(resources.challenge)
    unit = case['symbol'].split('.')[0]
    layer, variable, ni, nf, operand, stride, member, indirect = UNITS[unit]
    seed, = (row for row in manifest['pascal_layers'] if row.get('module') == layer)
    settings = {key: value for key, value in seed.items() if key not in EXCLUDED}
    source, labels = source_labels(unit, variable, settings)
    target, size = case['va'], case['size']
    earlier, = (r for r in read(HERE.parent/'delphi-unit-import-tables-20261121/proof.json')['functions']
                if r['va'] == ni)
    with TemporaryDirectory(prefix='libimp-', dir=ROOT/'.local') as folder:
        compiled, mp = compile_workspace(Path(folder)/'dll', settings)
        mapped = defaultdict(set)
        for e in map_entries(mp.read_text(encoding='latin1'), compiled):
            mapped[e['segment'], e['symbol'].casefold()].add(e['address'])
        ci, = mapped[1, (unit+'.'+unit).lower()]
        cbase, = mapped[2, (unit+'.'+variable).lower()]
        _, pairs = select_table(compiled, [ci])
        (_, cf), = [pair for pair in pairs if pair[0] == ci]
        _, native_pairs = select_table(challenged, [ni], NATIVE_STARTUP_TABLE)
        assert (ni,nf) in native_pairs and pointer(compiled, cf+operand) == cbase
        final_experiment = {'Menus':'delphi-unit-managed-storage-20261121',
                            'IdComponent':'indy-status-array-finalization-20261124',
                            'ExtCtrls':'delphi-extctrls-record-finalization-20261122'}[unit]
        final, = (r for r in read(HERE.parent/final_experiment/'proof.json')['functions'] if r['va']==nf)
        finally_handler, = mapped[1,'system.@handlefinally']
        lifecycle = [replay_lifecycle(compiled,challenged,ci,ni,earlier,finally_handler),
                     replay_lifecycle(compiled,challenged,cf,nf,final,finally_handler)]
        native_base = pointer(challenged, nf+operand)
        compiled_table = pointer(compiled, ci+10)
        assert pointer(challenged, ni+10) == target
        count = int.from_bytes(image_bytes(compiled, compiled_table, 4),'little')
        assert 4+8*count == size and count == len(labels)
        members = []
        for i in range(count):
            at = compiled_table + 4 + 8*i
            dest, descriptor = pointer(compiled,at), pointer(compiled,at+4)
            if indirect:
                descriptor = pointer(compiled,descriptor)
            identity = resource_string_identity(compiled,descriptor)
            assert identity and identity[0] in mapped[2,'sysinit.hinstance']
            key = tuple(sorted(identity[1].items()))
            index = count-1-i
            offset = member + stride*index
            assert dest-cbase == offset
            members.append((index,offset,descriptor,key))

        # A single relative layout must fit every resource in the declaration.
        # This disambiguates a repeated caption in Menus without consulting the
        # original import table or freezing an unexplained address from it.
        deltas = [{va-descriptor for va in resources.descriptors[key]}
                  for _,_,descriptor,key in members]
        delta, = set.intersection(*deltas)
        encoded = bytearray(struct.pack('<I',count))
        entries = []
        for index,offset,descriptor,key in members:
            bound = descriptor + delta
            assert bound in resources.descriptors[key]
            address = bound
            if indirect:
                address, = resources.import_cells[bound]
            entries.append(dict(index=index,offset=offset,symbol=labels[index],values=dict(key),
                                compiled_descriptor=descriptor,native_descriptor=bound,native_source=address))
            encoded.extend(struct.pack('<II',native_base+offset,address))
        assert bytes(encoded) == image_bytes(native,target,size)
        assert all(a != b for a,b in zip(encoded,image_bytes(challenged,target,size),strict=True))
        return dict(unit=unit,source=source['path'],source_sha256=source['sha256'],symbol=variable,
                    va=target,size=size,count=count,base=native_base,stride=stride,member=member,
                    indirect=indirect,entries=entries,descriptor_delta=delta,digest=sha(encoded),
                    compiled_initializer=ci,native_initializer=ni,compiled_finalizer=cf,native_finalizer=nf,
                    compiled_init_sha256=sha(image_bytes(compiled,ci,earlier['size'])),
                    compiled_table=compiled_table,compiled_array=cbase,finalizer_operand=operand,
                    compiler_sources=settings['sources'],lifecycle=lifecycle)
