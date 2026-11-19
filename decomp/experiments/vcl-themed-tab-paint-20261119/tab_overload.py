"""Verify the retained TThemedTab overload, including both dispatch tables."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from call_bindings import requests
from graph_link import RECOVERY_INTEGER_OPS
from trial import require, v


HERE = Path(__file__).resolve().parent
SOURCE_CHECK = HERE.parent / 'network-sockets-20261115/verify.py'
EXTENT = HERE.parent / 'vcl-extended-dispatch-20261119/extended_extent.py'
source_check = v.load('_tab_typed_source', SOURCE_CHECK)
extent = v.load('_tab_paint_extent', EXTENT)
INPUTS = (Path(__file__).resolve(), SOURCE_CHECK, EXTENT, extent.BASE, extent.prior.DMT_PATH, extent.prior.METADATA_PATH)
OVERLOAD = 'Themes.TThemeServices.GetElementDetails'
PAINT = 'ComCtrls.TTabSheet.WMNCPaint'
NATIVE_OVERLOAD = 0x460FA0
DECLARATION = 'function TThemeServices.GetElementDetails(Detail: TThemedTab): TThemedElementDetails;'


class TabPaintExtent(extent.ExtendedDispatchProof):
    def dispatch(self, row, ca):
        require(row['symbol'] == PAINT and self.idr['comctrls.ttabsheet.wmprintclient'] == {row['native_upper']},
                'Native TTabSheet paint or following owner differs')
        info, vmts = self.tables('TTabSheet', 'ComCtrls')
        return dict(kind='Named tab paint entry and compatible receiver ABI', name=info['name'], width=info['size'],
                    compiled_vmt=vmts[0], native_vmt=vmts[1], compiled_address=ca)


def overload_table(image, at, ordinal_count, element):
    code = v.image_bytes(image, at, 277)
    require(code[:13] == bytes((0xC6, 1, element, 0x33, 0xC0, 0x8A, 0xC2, 0x83, 0xF8,
                                ordinal_count - 1, 0x0F, 0x87, 0xF4)) and
            code[13:17] == bytes.fromhex('0000008a') and code[17] == 0x80 and
            code[22:25] == bytes.fromhex('ff2485'), 'Tab result, ordinal guard or dispatch encoding differs')
    # The MOV's displacement starts after 8A 80 at offset 18. It is followed by
    # JMP [eax*4+table], and EAX's upper bytes are zero from the initial XOR.
    offsets = {18, 25, *range(73, 117, 4)}
    relocs = relocation_types(image)
    require({address - at for address in relocs if at <= address < at + len(code)} == offsets and
            all(relocs[at + offset] == 3 for offset in offsets), 'Tab dispatch relocation inventory differs')
    require(struct.unpack_from('<I', code, 18)[0] == at + 29 and
            struct.unpack_from('<I', code, 25)[0] == at + 73, 'Tab tables are not contiguous within the overload')
    selectors = code[29:73]
    require(len(selectors) == ordinal_count == 44 and set(selectors) == set(range(11)),
            'Tab ordinal lookup is outside the target table')
    targets = [word - at for word in struct.unpack_from('<11I', code, 73)]
    tail = {ins.address - at: ins for ins in v.decode(code[117:], at + 117)}
    require(set(targets) <= tail.keys() and all(ins.mnemonic in RECOVERY_INTEGER_OPS for ins in tail.values()),
            'Tab dispatch targets must be instructions in the owned tail')
    pending, reached = [260, *targets], set()
    while pending:
        offset = pending.pop()
        if offset in reached:
            continue
        require(offset in tail, 'Tab case leaves its owned instruction boundaries')
        reached.add(offset)
        ins = tail[offset]
        if ins.mnemonic == 'ret':
            require(offset == 276, 'Unexpected tab return')
        elif ins.mnemonic == 'jmp':
            pending.append(ins.operands[0].imm - at)
        else:
            require(not ins.mnemonic.startswith(('j', 'call')), 'Unexpected tab case control flow')
            pending.append(offset + ins.size)
    require(reached == tail.keys(), 'Part of the tab case body is unreachable')
    return dict(selectors=list(selectors), targets=targets, code=code[117:].hex(), sha256=v.sha(code))


def bindings(compiled, native, mapped, idr, text, bodies):
    va = NATIVE_OVERLOAD
    c_at, = [a for a, b in requests(bodies, compiled, native) if b == va]
    require(c_at in mapped[1, OVERLOAD.casefold()] and va in idr[OVERLOAD.casefold()],
            'Tab theme call must target a named overload on both images')
    units = v.D / 'recovered/pascal-vcl-142'
    owner = source_check.source_owner(units, OVERLOAD, text, compiled, c_at, 277)
    require(owner['declaration'].splitlines()[0] == DECLARATION, 'MAP points to another theme overload')
    themes = (units / 'Themes.pas').read_text(encoding='latin1')
    clean = re.sub(r'\{.*?\}|//[^\n]*', '', themes, flags=re.S)
    tabs, = re.findall(r'\bTThemedTab\s*=\s*\(([^)]+)\);', clean)
    elements, = re.findall(r'\bTThemedElement\s*=\s*\(([^)]+)\);', clean)
    ordinal_count = len(tabs.split(','))
    element = [name.strip() for name in elements.split(',')].index('teTab')
    left = overload_table(compiled, c_at, ordinal_count, element)
    right = overload_table(native, va, ordinal_count, element)
    require({k: x for k, x in left.items() if k != 'sha256'} == {k: x for k, x in right.items() if k != 'sha256'},
            'Tab theme overload differs after removing independently verified table relocations')
    yield c_at, va, dict(kind='Typed TThemedTab overload, complete retained code and tables', source=owner,
                         selectors=right['selectors'], targets=right['targets'], compiled_sha256=left['sha256'],
                         native_sha256=right['sha256'], size=277, credit=0)
