"""Reconstruct retained VCL142 global/descriptor bindings on one actual carrier."""
from collections import defaultdict
import re

from address_link import address_fields, decode, image_bytes, relocation_types, resource_string_identity
from trial import forms, read, require, symbols, v


def retained(compiled, native, index, entries, text, bodies):
    mapped = defaultdict(set)
    for entry in entries:
        mapped[entry['symbol'].casefold()].add(entry['address'])
    names = {entry['symbol']:entry['address'] for entry in entries
             if len(mapped[entry['symbol'].casefold()]) == 1}
    compiled_source = v.D / 'recovered' / v.UNIT
    idr_text = forms.IDR.read_text()
    sysutils = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
    evidence = read(forms.FROZEN)
    require(v.sha(native.__data__) == evidence['pins']['binary_sha256'], 'Different frozen native image')
    fields = {}
    for symbol,(ca,code,va,raw) in bodies.items():
        lr = [{(f.offset, f.width, f.kind): f.target for f in address_fields(decode(blob, at), at, image)}
              for image, at, blob in ((compiled,ca,code),(native,va,raw))]
        for site in lr[0].keys() & lr[1].keys():
            c,n=(side[site] for side in lr)
            fields.setdefault((c,n), set()).add(symbol)
    results = {}
    why = {}

    def add(ca, va, witness):
        if (ca, va) not in fields:
            return
        require(results.get(ca, va) == va, 'Conflicting retained address binding')
        results[ca]=va
        why[ca]=witness

    helpers = (
      ('objects', lambda: v.objects.pin(compiled,native,names,index,v.s)),
      ('graphics', lambda: v.graphics.pin(compiled,native,names,index,v.s,text,
                      (compiled_source/'Graphics.pas').read_text(encoding='latin1'),idr_text)),
      ('locale', lambda: v.syslocale.pin(compiled,native,names,index,v.s,
                      sysutils.read_text(encoding='latin1'),idr_text)),
      ('extra', lambda: v.extra.pin(compiled,native,names,index,v.s,entries,text)),
      ('extra2', lambda: v.extra2.pin(compiled,native,names,index,v.s,entries,text)),
      ('theme', lambda: v.theme_state.pin(compiled,native,names,index,v.s,entries,
                      (compiled_source/'UxTheme.pas').read_text(encoding='latin1'),
                      (compiled_source/'Themes.pas').read_text(encoding='latin1'),idr_text)),
      ('wide runtime', lambda: v.wide_runtime.pin(compiled,native,names,index)),
      ('multimon', lambda: v.multimon_state.pin(compiled,native,names,index,v.s,entries,
                      (compiled_source/'MultiMon.pas').read_text(encoding='latin1'),idr_text)),
    )
    diagnostics = {}
    for label, apply in helpers:
        try:
            pairs, report, *_ = apply()
            for ca,va in pairs.items():
                add(ca,va,dict(kind='verified repository anchor', helper=label,
                               report=[r for r in report if str(ca) in str(r) and str(va) in str(r)]))
        except (AssertionError, ValueError, KeyError, TypeError) as error:
            diagnostics[label]=str(error) or repr(error)
    compiled_map, native_idr = symbols(entries)
    for filename in ('terra-vcl-20261116-c/native-idr-evidence.map', 'fast-vcl-129/native-identities.map'):
        path = v.D / 'experiments' / filename
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            native_idr[name.casefold()].add(int(addr, 16))
    dialog = v.load('_retained_vcl_dialog_data', v.D/'experiments/vcl-dialogs-window-lookup-20261119/verify.py')
    for ca, va, note in dialog.dialog_data((compiled,native), compiled_map, native_idr):
        add(ca,va,dict(kind='independent dialog writers', detail=note))
    image_list = v.load('_retained_vcl_loadres', v.D/'experiments/imagelist-construction-20261118/verify.py')
    def at(name):
        address, = compiled_map[1,name.casefold()]
        return address
    try:
        loader = at('System.LoadResString')
        if (loader,0x407ae0) in fields:
            address, abi = image_list.runtime_boundary(native,compiled,text,at,0x407ae0,
                                                       'System.LoadResString',native_idr)
            add(address,0x407ae0,abi)
    except (AssertionError, ValueError, KeyError) as error:
        diagnostics['resource loader']=str(error) or repr(error)
    cr, nr = relocation_types(compiled), relocation_types(native)
    address_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            address_names[entry['address']].add(entry['symbol'].casefold())
    for ca,va in fields:
        matched = sorted(name for name in address_names[ca] if compiled_map[1,name]=={ca} and native_idr[name]=={va})
        if matched:
            add(ca,va,dict(kind='unique code name in MAP and IDR', names=matched))

    for row in evidence['native_boundaries']:
        kind = row.get('kind')
        a,b = row.get('compiled_cell'), row.get('native_cell')
        if (a,b) not in fields:
            continue
        if kind == 'retained_resource_import_cell':
            require(cr.get(a) == nr.get(b) == 3, 'Missing resource indirection relocation')
            cp,np=(int.from_bytes(image_bytes(image,at,4),'little') for image,at in ((compiled,a),(native,b)))
            require((cp,np)==(row['compiled_descriptor'],row['native_descriptor']), 'Changed resource descriptor')
            c_module,c_text=resource_string_identity(compiled,cp)
            n_module,n_text=resource_string_identity(native,np)
            require(c_module==names['SysInit.HInstance'] and n_module==row['module'] and c_text==n_text
                and {str(k):v for k,v in c_text.items()}==row['texts'],'Changed resource module or translations')
            add(a,b,row)
        elif kind in ('native_class_reference_cell','named_exception_class_cell'):
            shape = v.scene.class_cell(compiled,a,native,b)
            if shape and shape['compiled_class']['name']==shape['native_class']['name'] and (
                shape['compiled_class']['instance_size']==shape['native_class']['instance_size']):
                add(a,b,shape)
    return results, why, diagnostics
