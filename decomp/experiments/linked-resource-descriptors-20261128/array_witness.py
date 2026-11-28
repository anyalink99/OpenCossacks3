"""Select DATA pointer cells whose named Pascal literal placement is independently resolved."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
from hashlib import sha256
import csv
import json
from pathlib import Path
import re
import struct

import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'editor-typed-ansistrings-20261128'))
from discover import BIN, DelphiImage, EDITOR, EDITOR_SHA, NATIVE_SHA, co, native_array_rows


def candidate_literals(game, values):
    start = game.lo-game.delta
    end = game.hi-game.delta
    code = game.data[start:end]
    found = defaultdict(list)
    for match in re.finditer(rb'(?=\xff\xff\xff\xff)',code):
        off = start+match.start()+8
        va = game.delta+off
        if va%4 or off>=end:
            continue
        size, = struct.unpack_from('<I',game.data,off-4)
        if not 0 < size < 65536 or off+size>=end or game.data[off+size]!=0:
            continue
        text = game.data[off:off+size]
        if text in values:
            found[text].append(va)
    return found


def foreign_text(editor, pointer):
    if not pointer:
        return b''
    off = pointer-editor.delta
    return editor.data[off:off+editor.u32(pointer-4)]


def selected_cells(game, editor, inventory):
    groups, bindings = native_array_rows(game,editor)
    watched = {value for table in groups.values() for value in table if value}
    literals = candidate_literals(game,watched)
    rows = []
    occupied = set()
    free=[(0,len(game.data))]
    starts = [a for a,b in free]
    for name, placement in bindings.items():
        originals = placement['pointers']
        foreign = placement['editor_pointers']
        values = [foreign_text(editor, addr) for addr in foreign]
        co.require(values == groups[name], 'Separate DATA declarations differ')
        unique = {e:literals[text][0] for e,text in zip(foreign,values)
                  if text and len(literals[text])==1}
        deltas = Counter(addr-e for e,addr in unique.items())
        uniform = next(iter(deltas)) if len(deltas)==1 and sum(deltas.values())>=2 else None
        for index,(raw,remote,text) in enumerate(zip(originals,foreign,values)):
            off = placement['file_offset']+4*index
            i = bisect_right(starts,off)-1
            if not text or i<0 or off+4>free[i][1]:
                continue
            selected = unique.get(remote)
            basis = 'unique_compiler_literal'
            if selected is None and uniform is not None and remote+uniform in literals[text]:
                selected = remote+uniform
                basis = 'editor_literal_relative_to_two_unique_anchors'
            if selected is None:
                continue
            co.require(raw==selected, 'Independent AnsiString target differs from native cell')
            co.require(off not in occupied, 'More than one native declaration owns a DATA cell')
            occupied.add(off)
            rows.append(dict(
                file_offset=off, va=placement['game']+4*index,
                target_va=selected, symbol=f'{name}[{index}]',
                source_role=basis, editor_cell=placement['editor']+4*index, editor_literal=remote,
                editor_call=placement['editor_site'], game_call=placement['site'],
                accepted_consumer=placement['consumer'], literal_text=text.decode('latin1'),
                literal_sha256=sha256(text).hexdigest(),
                placement_anchors=[{'editor_literal':e,'game_literal':a} for e,a in sorted(unique.items())]
                    if basis.endswith('anchors') else []))
    return sorted(rows,key=lambda row:row['file_offset'])


def main(args):
    game = DelphiImage(BIN.read_bytes())
    editor = DelphiImage(args.editor.read_bytes())
    co.require(game.digest==NATIVE_SHA and editor.digest==EDITOR_SHA, 'Different pinned EXE')
    rows = selected_cells(game,editor,args.inventory)
    known={row['va']: row for row in rows}
    selected=json.loads(Path(__file__).with_name('array-cells.json').read_bytes())
    for incoming in selected:
        row=dict(incoming)
        linker_offset=row.pop('linker_file_offset')
        co.require(known.get(row['va'])==row and game.reloc[row['va']]==linker_offset,'Changed symbolic DATA binding or PE relocation')
    print('Verified AnsiString cells and PE fixups:',len(selected),flush=True)

if __name__=='__main__':
    main(argparse.Namespace(editor=EDITOR,inventory=None))
