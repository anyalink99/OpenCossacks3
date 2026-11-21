"""Bind Delphi class cells and Graphics initialization for VCL method replay."""
from runtime_slots import call, slot


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require = helper.require
    mapped, _ = helper.symbols(entries)
    names = {r['symbol']: r['address'] for r in entries
             if mapped[r['segment'],r['symbol'].casefold()] == {r['address']}}
    source_root = v.D/'recovered/pascal-vcl-142'
    source = (source_root/'Graphics.pas').read_text(encoding='latin1')
    original = exp/'official-vcl-142'
    graphics = v.load('_paired_vcl_graphics_initialization',original/'graphics_globals.py')
    bindings, records = graphics.pin(compiled,native,names,index,v.s,text,source,
                                     (original/'native-idr-evidence.map').read_text(encoding='latin1'))
    for row in records:
        a,b = row['compiled_va'],row['native_va']
        require(bindings[a]==b,'Graphics storage witness differs')
        known[a][b].append(row)

    for cls, symbol, unit, snippet in (
        ('TFont', 'Graphics.TFont.Assign', 'Graphics', 'if Source is TFont then'),
        ('TPen', 'Graphics.TPen.Assign', 'Graphics', 'if Source is TPen then'),
        ('TBrush', 'Graphics.TBrush.Assign', 'Graphics', 'if Source is TBrush then'),
        ('TStrings', 'Grids.TStringGridStrings.Assign', 'Grids', 'if Source is TStrings then'),
        ('TToolButton', 'ComCtrls.TToolBar.WrapButtons', 'ComCtrls', 'is TToolButton'),
        ('TBits', 'ComCtrls.TToolBar.WrapButtons', 'ComCtrls', 'TBits.Create'),
    ):
        require(snippet.casefold() in (source_root/(unit+'.pas')).read_text(encoding='latin1').casefold(),
                'Different typed assignment or toolbar allocation')
        cv,nv = v.s.class_identity(compiled,native,cls)
        a,b = cv-76,nv-76
        require(slot(compiled,a)==cv and slot(native,b)==nv,'Different paired Delphi class cells')
        known[a][b].append(dict(kind='paired_vcl_class_header',symbol=cls,consumer=symbol,width=4,
                                receiver_vmt=(cv,nv),instance_size=v.s.ptr(native,nv-40)))

    child='Forms.Default'
    parent='Forms.TCustomForm.ClientWndProc'
    pca,=mapped[1,parent.casefold()]
    pva,=idr[parent.casefold()]
    ca=call(compiled,pca+50)
    va=call(native,pva+50)
    require(ca in mapped[1,child.casefold()] and va in idr[child.casefold()] and va==0x4761B4,
            'Different scoped Default overload')
    matches=[r for layer in manifest['pascal_layers'] for r in layer['functions'] if r['va']==va]
    record,=matches
    accepted,=(r for r in ledger['functions'] if r['va']==va)
    size=record['size']
    prior=v.load('_paired_installed_windows',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    require(pva==0x476240 and accepted['ranges']==[[va,va+size]]
            and record['baseline_sha256']==v.sha(v.image_bytes(native,va,size))
            and all(call(image,at+50)==target for image,at,target in ((compiled,pca,ca),(native,pva,va))),
            'Different installed Default lexical owner')
    prior.paired_fields(v,compiled,native,ca,va,size)
    known[ca][va].append(dict(kind='installed_paired_forms_default',symbol=child,parent=parent,width=4))

    owners={}
    for case in selection['candidates']:
        label = case['symbol']
        va = case['va']
        require(idr[label.casefold()]=={va},'Different unique native owner '+label)
        ca, = mapped[1,label.casefold()]
        ev = dict(kind='paired_map_and_native_symbols',symbol=label,width=4)
        owners[va] = ca,ev
        known[ca][va].append(ev)
    return owners
