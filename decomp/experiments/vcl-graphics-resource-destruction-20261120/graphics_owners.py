"""Check typed Graphics initialization and inherited virtual control roles."""
from pathlib import Path

from address_link import relocation_types, resource_string_identity
from dispatch_tables import TABLE_INPUTS, verify_dispatch
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments/official-vcl-142'
SOURCE = v.D/'recovered/pascal-vcl-142'
GLOBALS = EXP/'graphics_globals.py'
NATIVE = EXP/'native-idr-evidence.map'
RES_PROOF = v.D/'experiments/vcl-graphics-formats-and-stock-20261120/proof.json'
INPUTS = (HERE/'graphics_owners.py', GLOBALS, NATIVE, RES_PROOF,
          SOURCE/'Graphics.pas', SOURCE/'Controls.pas', *TABLE_INPUTS)


def graphics_bindings(compiled,native,entries,mapped,idr,index,map_text,rows):
    yield from verify_dispatch(compiled,native,mapped,rows)
    names={r['symbol']:r['address'] for r in entries}
    helper=v.load('_vcl_graphics_initialization',GLOBALS)
    bindings,records=helper.pin(compiled,native,names,index,v.s,map_text,
        (SOURCE/'Graphics.pas').read_text(encoding='latin1'),NATIVE.read_text())
    for record in records:
        if record['symbol'] not in ('Graphics.FontManager','Graphics.PenManager','Graphics.BrushManager'):
            continue
        ca,va=record['compiled_va'],record['native_va']
        require(bindings.get(ca)==va,'Different initialized graphics resource manager')
        yield ca,va,record

    source=(SOURCE/'Controls.pas').read_text(encoding='latin1')
    pair=0x4C6668,0x8FD668
    require('function TDragObject.Instance: THandle;' in source and 'Result := SysInit.HInstance;' in source
            and mapped[2,'sysinit.hinstance']=={pair[0]},'Different named inherited module field')
    prior=read(RES_PROOF)
    # A compiled and native resource descriptor identifies the same retained
    # module role, independently of the short drag-object instance getter.
    witness=None
    rel=relocation_types(compiled),relocation_types(native)
    for row in prior['functions']:
        for patch in row['patches']:
            a,b=patch['compiled_target'],patch['native_target']
            if rel[0].get(a)!=3 or rel[1].get(b)!=3:
                continue
            try:
                left=resource_string_identity(compiled,v.s.ptr(compiled,a))
                right=resource_string_identity(native,v.s.ptr(native,b))
            except ValueError:
                continue
            if left and right and (left[0],right[0])==pair and left[1]==right[1]:
                witness=dict(caller=row['symbol'],compiled_cell=a,native_cell=b,texts=left[1])
                break
        if witness:
            break
    require(witness is not None,'No accepted native resource reference to the same module')
    yield *pair,dict(kind='Paired native module through admitted resource use',witness=witness)

    parent=0x49C0F8,0x48ABCC
    symbol='Controls.TControlActionLink.SetHelpContext'
    vmts=v.s.class_identity(compiled,native,'TControlActionLink')
    require(mapped[1,symbol.casefold()]=={parent[0]} and
            'procedure TControlActionLink.SetHelpContext(Value: THelpContext);' in source,
            'Different typed inherited HelpContext method')
    for pe,at,entry in zip((compiled,native),vmts,parent):
        require(relocation_types(pe).get(at+92)==3 and v.s.ptr(pe,at+92)==entry,
                'Different parent action-link virtual slot')
    yield *parent,dict(kind='Paired parent SetHelpContext VMT slot',symbol=symbol,slot=92,vmts=vmts)
