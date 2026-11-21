"""Prove command ownership through versioned Pascal dispatch paths."""
from bisect import bisect_right
import json
import re

from address_link import address_fields
from runtime_slots import slot

DISPATCH = (
    ('ecTab', 612, 0x8BA028, 'SynEdit.TCustomSynEdit.DoTabKey', 'DoTabKey;', 0x18cb),
    ('ecBlockIndent', 610, 0x8BAD44, 'SynEdit.TCustomSynEdit.DoBlockIndent', 'DoBlockIndent;', 0x20c8),
    ('ecRedo', 602, 0x8B37D0, 'SynEdit.TCustomSynEdit.Redo', 'Redo;', 0x1e55),
)
DIRECT = (
    (0x8B36E0, 'SynEdit.TCustomSynEdit.InsertBlock', 0x8BAD44, 441, 'InsertBlock('),
    (0x8B3720, 'SynEdit.RemoveGroupBreak', 0x8B37D0, 483, 'RemoveGroupBreak;'),
)
RETAINED = (
    (0x8B39C0, 'SynEdit.TCustomSynEdit.RedoItem', 0x8B37D0, 140, 'RedoItem;'),
    (0x8A6A38, 'SynEditTextBuffer.TSynEditUndoList.AddChange', 0x8B16C0, 339, 'fUndoList.AddChange('),
    (0x8A1304, 'SynEditTypes.BufferCoord', 0x8B16C0, 618, 'BufferCoord('),
)


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require = helper.require
    prior = v.load('_complete_installed_editor_body', exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    dispatch = v.load('_delphi_editor_case_selection', exp/'delphi-synedit-tab-indent-redo-20261121/dispatch.py')
    mapped, _ = helper.symbols(entries)
    runtime, = mapped[1, 'system.@handlefinally']
    accepted = {q['va']: q for q in ledger['functions']}
    installed = {q['va']: q for layer in [manifest['pascal'], *manifest['pascal_layers']] for q in layer['functions']}
    starts = sorted({at for opts in idr.values() for at in opts} | {int(va) for va in index['ranges']})
    directory = v.D/'recovered/pascal-synedit79/upstream'
    path = directory/'SynEdit.pas'
    source_lines = path.read_text(encoding='latin1').splitlines()
    keys = (directory/'SynEditKeyCmds.pas').read_text(encoding='latin1')
    source_index = batch.source_index(path)
    line_numbers = helper.source_check.vcl.scene.line_table(text, compiled, 'SynEdit')
    bounds = v.code_symbols(text, compiled, 'SynEdit', allow_methods=True)
    labels = {}
    for row in entries:
        if row['segment'] == 1 and mapped[1,row['symbol'].casefold()] == {row['address']}:
            labels.setdefault(row['address'], set()).add(row['symbol'])

    def source(ca, label, size):
        record = batch.source_owner(source_index,line_numbers,label.casefold(),ca,size)
        body = '\n'.join(source_lines[record['first_line']-1:record['end_line']-1])
        return record, body

    owner_map = {}
    body_fields = {}
    def bind(ca, va, evidence):
        known[ca][va].append(evidence)

    def digest_of(q):
        va, size = q['va'], q['size']
        digest = v.sha(v.image_bytes(native,va,size))
        require(accepted[va]['ranges'] == [[va,va+size]] and q['baseline_sha256']==digest,
                'Different historical interval')
        return digest

    def exact_parent(va):
        q = installed[va]
        name = q['map_symbol']
        ca, = mapped[1,name.casefold()]
        digest_of(q)
        return ca, prior.paired_fields(v,compiled,native,ca,va,q['size']), source(ca,name,q['size'])[1]

    def add_owner(ca, va, label, evidence):
        nt = starts[bisect_right(starts,va)]
        ct = bounds[ca]['upper_bound']
        code, _ = batch.graph(helper,compiled,ca,ct,runtime,(),False,nested)
        raw, _ = batch.graph(helper,native,va,nt,batch.FINALLY,(),False,nested)
        require(len(code)==len(raw), 'Different editor method extent')
        clause, body = source(ca,label,len(code))
        fields = prior.paired_fields(v,compiled,native,ca,va,len(code))
        evidence = dict(evidence,symbol=label,width=4,declaration=clause['declaration'],lexical_parent=clause['parent'])
        owner_map[va] = ca, evidence
        body_fields[va] = ca, fields, body
        bind(ca,va,evidence)

    va = 0x8B59C8
    command_label = 'SynEdit.TCustomSynEdit.ExecuteCommand'
    ca, = mapped[1,command_label.casefold()]
    cv,nv = v.s.class_identity(compiled,native,'TCustomSynEdit')
    meta = json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(meta['input_sha256']==v.sha(native.__data__), 'Different Delphi metadata source')
    owner, = (q for q in meta['classes'] if q['vmt']==nv and q['name']=='TCustomSynEdit')
    offset, = (q['offset'] for q in owner['virtual_methods'] if q['address']==va)
    require(slot(compiled,cv+offset)==ca and slot(native,nv+offset)==va,
            'Different paired editor dispatcher VMT entry')
    readonly, = mapped[1,'synedit.tcustomsynedit.getreadonly']
    require(slot(compiled,cv+0xd4)==readonly and
            any(q['offset']==0xd4 and q['address']==slot(native,nv+0xd4) for q in owner['virtual_methods'])
            and 'property ReadOnly: Boolean read GetReadOnly' in '\n'.join(source_lines),
            'Different ReadOnly virtual selector')
    tops = bounds[ca]['upper_bound'], starts[bisect_right(starts,va)]
    require(tops[0]-ca == tops[1]-va == 9416, 'Different independently bounded dispatcher')
    _, body = source(ca,command_label,tops[0]-ca)
    for key, value, target, label, statement, site in DISPATCH:
        require(re.search(r'\b'+key+r'\s*=\s*'+str(value)+r'\s*;',keys) is not None
                and re.search(key+r':\s*(?:begin\s*)?if not ReadOnly then '+re.escape(statement),body) is not None,
                'Different Pascal command or case arm')
        destination, = mapped[1,label.casefold()]
        trace_rows = []
        for image,start,top,target_address in ((compiled,ca,tops[0],destination),(native,va,tops[1],target)):
            arm,trace,_ = dispatch.select(image,start,top,value)
            guard = v.image_bytes(image,arm,22)
            site_at = start+site
            ins = v.decode(v.image_bytes(image,site_at,10),site_at)
            require(arm+22==site_at and guard[:13]==bytes.fromhex('8b45fc8b10ff92d400000084c0')
                    and guard[13:15]==b'\x0f\x85' and guard[-3:]==bytes.fromhex('8b45fc')
                    and [i.mnemonic for i in ins]==['call','jmp']
                    and ins[0].operands[0].imm==target_address
                    and ins[1].operands[0].imm==arm+19+int.from_bytes(guard[15:19],'little',signed=True)
                    and start<ins[1].operands[0].imm<top,
                    'Different complete read-only command arm')
            trace_rows.append((arm-start,trace,ins[1].operands[0].imm-start))
        require(trace_rows[0]==trace_rows[1], 'Different code path in matched Pascal command arm')
        add_owner(destination,target,label,dict(kind='delphi_paired_command_dispatch',selector=key,
                                                case_value=value,trace=trace_rows[0],parent=va,operand=site+1,
                                                receiver_vmt=(cv,nv),virtual_offset=offset))

    for va,label,parent,offset,statement in (*DIRECT,*RETAINED):
        pca, fields, body = body_fields[parent] if parent in body_fields else exact_parent(parent)
        a,b = fields[offset]
        ca = a.target
        require(statement in body and a.kind==b.kind=='relative_branch' and b.target==va
                and ca in mapped[1,label.casefold()]
                and all(v.image_bytes(im,at+offset-1,1)==b'\xe8' for im,at in ((compiled,pca),(native,parent))),
                'Different direct editor command dependency '+label)
        evidence = dict(kind='paired_delphi_command_dependency',parent=parent,operand=offset)
        if (va,label,parent,offset,statement) in DIRECT:
            add_owner(ca,va,label,evidence)
        else:
            bind(ca,va,dict(evidence,symbol=label,width=4))

    for ca, fields, _ in body_fields.values():
        for a,b in fields.values():
            q = installed.get(b.target)
            if (not a.relative or not q or b.target not in accepted or a.target not in labels
                    or q.get('map_symbol') not in labels[a.target]):
                continue
            digest = digest_of(q)
            prior.paired_fields(v,compiled,native,a.target,b.target,q['size'])
            bind(a.target,b.target,dict(kind='recorded_exact_editor_dependency',symbol=q['map_symbol'],
                                        width=4,native_sha256=digest))
    require({q['va'] for q in selection['candidates']}==set(owner_map),'Different editor command package')
    return owner_map
