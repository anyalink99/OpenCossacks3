"""Recheck the scoped editor insertion calls and their Pascal set constants."""
from bisect import bisect_right

from address_link import relocation_types

ALIASES = {
    0x8A30F8: 'SynEditMiscProcs.GetExpandedLength',
    0x8A3370: 'SynEditMiscProcs.GetEOL',
    0x8A58E8: 'SynEditTextBuffer.ListIndexOutOfBounds',
    0x8AB420: 'SynEdit.TrimTrailingSpaces',
    0x8AC1CC: 'SynEdit.TCustomSynEdit.GetLineText',
    0x8B06D4: 'SynEdit.TCustomSynEdit.GetCaretXY',
    0x8B12E0: 'SynEdit.CountLines',
    0x8B16C0: 'SynEdit.InsertColumn',
    0x8B9210: 'SynEdit.TCustomSynEdit.GetOptions',
    0x8B9BA8: 'SynEdit.TCustomSynEdit.StatusChanged',
    0x8BC388: 'SynEdit.TCustomSynEdit.ProperSetLine',
    0x8BD0F4: 'SynEdit.TSynEditMarkList.Get',
}
CALLS = (
    (0x8B1C4C, 'SynEdit.InsertText', 0x8B1D14, 142, 'InsertText;'),
    (0x8B1304, 'SynEdit.InsertNormal', 0x8B1C4C, 79, 'InsertedLines := InsertNormal;'),
    (0x8B1A0C, 'SynEdit.InsertLine', 0x8B1C4C, 97, 'InsertedLines := InsertLine;'),
    (0x8BC290, 'SynEdit.TCustomSynEdit.DoLinesInserted', 0x8B1C4C, 135, 'DoLinesInserted(StartLine, InsertedLines);'),
    (0x8A61C4, 'SynEditTextBuffer.TSynEditStringList.InsertLines', 0x8B1304, 402,
     'TSynEditStringList(Lines).InsertLines(CaretY, CountLines(P));'),
)
LITERALS = (
    (0x8B1304, 900, b'\x02\0', 'StatusChanged([scCaretX]);', 'TSynStatusChanges'),
    (0x8B1A0C, 519, b'\x02\0', 'StatusChanged([scCaretX]);', 'TSynStatusChanges'),
)


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require = helper.require
    prior = v.load('_exact_installed_editor_parent',
                   exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    mapped, _ = helper.symbols(entries)
    handler, = mapped[1, 'system.@handlefinally']
    accepted = {q['va']: q for q in ledger['functions']}
    installed = {q['va']: q for layer in [manifest['pascal'], *manifest['pascal_layers']] for q in layer['functions']}
    starts = sorted({at for opts in idr.values() for at in opts} | {int(va) for va in index['ranges']})
    relocs = tuple(relocation_types(image) for image in (compiled, native))
    directory = v.D/'recovered/pascal-synedit79/upstream'
    bounds, inputs, line_numbers = {}, {}, {}
    src = {}
    for unit in ('SynEdit', 'SynEditTextBuffer'):
        path = directory/(unit+'.pas')
        src[unit] = path.read_text(encoding='latin1').splitlines()
        inputs[unit] = batch.source_index(path)
        line_numbers[unit] = helper.source_check.vcl.scene.line_table(text, compiled, unit)
        bounds.update(v.code_symbols(text, compiled, unit, allow_methods=True))

    def at(symbol):
        ca, = mapped[1, symbol.casefold()]
        return ca

    def bind(ca, va, evidence):
        known[ca][va].append(evidence)

    def check_installed(va, symbol):
        q = installed[va]
        size, ca = q['size'], at(symbol)
        require(q.get('map_symbol') == symbol and accepted[va]['ranges'] == [[va, va+size]]
                and q['baseline_sha256'] == v.sha(v.image_bytes(native, va, size)), 'Different accepted SynEdit boundary')
        fields = prior.paired_fields(v, compiled, native, ca, va, size)
        return ca, fields, q['baseline_sha256']

    for va, symbol in ALIASES.items():
        ca, _, digest = check_installed(va, symbol)
        bind(ca, va, dict(kind='exact_installed_synedit_dependency', symbol=symbol, width=4, native_sha256=digest))

    root = 0x8B1D14
    root_name = 'SynEdit.TCustomSynEdit.SetSelTextPrimitiveEx'
    root_c, root_fields, digest = check_installed(root, root_name)
    root_clause = batch.source_owner(inputs['SynEdit'], line_numbers['SynEdit'], root_name.casefold(),
                                     root_c, installed[root]['size'])
    owners, sources = {}, {root: root_clause}
    graphs = {root: (root_c, root_fields, installed[root]['size'])}
    selection_keys = {q['va']: q['names'] for q in selection['candidates']}
    require(selection_keys == {va: [label.casefold()] for va, label, *_ in CALLS if va!=0x8A61C4}, 'Different insertion group')

    def clause_text(source):
        return '\n'.join(src[source['file'].split('.')[0]][source['first_line']-1:source['end_line']-1])

    for va, label, parent, offset, call_source in CALLS:
        ca = at(label)
        pca, fields, _ = graphs[parent]
        a, b = fields[offset]
        require(call_source in clause_text(sources[parent])
                and a.kind == b.kind == 'relative_branch' and (a.target,b.target) == (ca,va)
                and all(v.image_bytes(img,address+offset-1,1)==b'\xe8'
                        for img,address in ((compiled,pca),(native,parent))),
                'Different paired lexical or typed receiver call '+label)
        if va == 0x8A61C4:
            bind(ca,va,dict(kind='retained_typed_synedit_method',symbol=label,width=4,parent=parent,operand=offset))
            continue
        ctop = bounds[ca]['upper_bound']
        ntop = starts[bisect_right(starts,va)]
        code, _ = batch.graph(helper, compiled, ca, ctop, handler, (), False, nested)
        raw, _ = batch.graph(helper, native, va, ntop, batch.FINALLY, (), False, nested)
        require(len(code) == len(raw), 'Different scoped CFG bound')
        unit = label.split('.')[0]
        source = batch.source_owner(inputs[unit], line_numbers[unit], label.casefold(), ca, len(code))
        fields = prior.paired_fields(v,compiled,native,ca,va,len(code))
        evidence = dict(kind='paired_synedit_insertion_call', symbol=label, width=4, parent=parent,
                        operand=offset, declaration=source['declaration'], lexical_parent=source['parent'])
        bind(ca, va, evidence)
        owners[va] = ca, evidence
        sources[va] = source
        graphs[va] = ca, fields, len(code)

    require('TSynStatusChange = (scAll, scCaretX,' in '\n'.join(src['SynEdit'])
            and 'TSynStatusChanges = set of TSynStatusChange;' in '\n'.join(src['SynEdit']),
            'Different Pascal set declaration')
    for va,offset,value,assignment,label in LITERALS:
        ca, fields, size = graphs[va]
        a,b = fields[offset]
        require(assignment in clause_text(sources[va])
                and a.kind == b.kind == 'image_memory' and a.read_width == b.read_width == len(value),
                'Different local set literal operand')
        for image,rel,start,f in zip((compiled,native),relocs,(ca,va),(a,b)):
            require(start+size <= f.target <= start+size+3 and rel.get(start+offset)==3
                    and v.image_bytes(image,f.target,len(value))==value
                    and not any(address in rel for address in range(f.target,f.target+len(value))),
                    'Different owned read-only Pascal set')
        bind(a.target,b.target,dict(kind='pascal_set_constant_after_body', symbol=label, width=len(value), value=value.hex()))
    return owners
