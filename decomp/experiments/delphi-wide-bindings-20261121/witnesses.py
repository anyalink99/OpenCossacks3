"""Recheck compiled and native ISynEditBufferPlugin dispatch slots."""
from pathlib import Path

from address_link import image_bytes
from runtime_slots import slot

FIELD_WITNESS = Path(__file__).resolve().parent.parent/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py'


def recover(v, c, n, mapped, known, cfg, require):
    chosen = {q['va']: q['names'][0] for q in cfg['candidates']}
    owners = {}

    def entry(name):
        ca, = mapped[1, name.casefold()]
        return ca

    def own(name, va, receipt):
        ca = entry(name)
        known[ca][va].append(receipt)
        if va in chosen:
            require(chosen[va] == name.casefold(), 'Conflicting interface owner')
            owners[va] = ca, receipt

    cls = 'TSynWordWrapPlugin'
    cv,nv = v.s.class_identity(c,n,cls)
    chain = v.load('_editor_iface_class_abi', FIELD_WITNESS).class_chain
    require(chain(v,c,cv) == chain(v,n,nv) == [(cls,76),('TInterfacedObject',12),('TObject',4)],
            'Different word-wrap class layout')
    methods = ('BufferToDisplayPos','DisplayToBufferPos','RowCount','GetRowLength','LinesInserted',
               'LinesDeleted','LinesPutted','DisplayChanged','Reset')
    entries = []
    for pe,vmt in ((c,cv),(n,nv)):
        table = slot(pe,vmt-72)
        require(image_bytes(pe,table,20) == b'\x01' + bytes(19)
                and image_bytes(pe,table+24,8) == b'\x48' + bytes(7),
                'Different ISynEditBufferPlugin table or Self offset')
        table_methods = slot(pe,table+20)
        targets = []
        for i in range(3,12):
            thunk = slot(pe,table_methods+i*4)
            code = image_bytes(pe,thunk,8)
            require(code[:4] == bytes.fromhex('83c0b8e9'),'Different register Self adjustment')
            targets.append(thunk+8+int.from_bytes(code[4:],'little',signed=True))
        entries.append(targets)
    for i, name in enumerate(methods):
        label = 'SynEditWordWrap.TSynWordWrapPlugin.'+name
        require(entries[0][i]==entry(label), 'Different compiler interface method')
        own(label,entries[1][i],dict(kind='paired_wordwrap_interface_slot',symbol=label,
                                   vmt=[cv,nv],interface_slot=i+3,self_offset=72))
    return owners
