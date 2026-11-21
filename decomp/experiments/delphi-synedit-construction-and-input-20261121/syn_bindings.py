"""Re-establish SynEdit keyboard aliases and retained VCL storage in the current MAP."""
from pathlib import Path
import json,re,sys
from address_link import address_fields, image_bytes, relocation_types, resource_string_identity
from graph_link import bounded_body
from runtime_slots import slot

ALIASES={
    'synedit-78':{
        'SynEditKeyCmds.TSynEditKeyStroke.SetKey':0x8A7A44,
        'SynEditKeyCmds.TSynEditKeyStroke.SetShift':0x8A7A50,
        'SynEditKeyCmds.TSynEditKeyStroke.SetKey2':0x8A7B28,
        'SynEditKeyCmds.TSynEditKeyStroke.SetShift2':0x8A7B34,
    },
    'fast-synedit-126':{
        'SynEditKeyCmds.TSynEditKeyStrokes.GetItem':0x8A7E98,
        'SynEditKeyCmds.TSynEditKeyStrokes.FindShortcut2':0x8A7E34,
    }
}

def recover(v,helper,exp,index,ledger,c,n,entries,txt,idr):
    require=helper.require
    mapped,_=helper.symbols(entries)
    known={}
    cr,nr=relocation_types(c),relocation_types(n)
    for name,va in (('Classes.TCollection.GetCount',0x425DDC),
                    ('Classes.TCollection.GetItem',0x425DE4),
                    ('SynEditKeyCmds.TSynEditKeyStroke.GetShortcut',0x8A7A28),
                    ('SynEditKeyCmds.TSynEditKeyStroke.GetShortcut2',0x8A7C0C)):
        ca,=mapped[1,name.casefold()]
        require(idr[name.casefold()]=={va},'Different named keyboard dependency')
        known[ca,va]=dict(kind='named_keyboard_dependency',symbol=name,width=4)
    accepted={q['va']:q for q in ledger['functions']}
    for module,wanted in ALIASES.items():
        ref=f'decomp/experiments/{module}/proof.json'
        source=json.loads((exp/module/'proof.json').read_bytes())
        for name,va in wanted.items():
            row,=(q for q in source['functions'] if q['va']==va and q.get('map_symbol',q.get('symbol','')).casefold()==name.casefold())
            ca,=mapped[1,name.casefold()]
            size=row['size']
            require(row['status']=='full_pascal_exact' and ref in accepted[va]['proof_sources']
                    and accepted[va]['ranges']==[[va,va+size]],'Missing accepted keyboard alias owner')
            code,cfg=bounded_body(c,ca,ca+size,profile='recovery')
            raw,ncfg=bounded_body(n,va,va+size,profile='recovery')
            require(len(code)==len(raw)==size and v.sha(raw)==row['native_sha256'],
                    'Frozen keyboard body extent or native hash differs')
            candidates={a:b for a,b in known}
            patches=v.prove_body(code,ca,c,raw,va,n,candidates)
            link=v.proof(dict(va=va,compiled_va=ca,size=size,compiled_sha256=v.sha(code),native_sha256=v.sha(raw),
                              patches=patches,profile='ordinary',instruction_sizes=[i.size for i in v.decode(code,ca)],
                              compiled_finally_handlers=[]))
            require(v.replay_link(code,ca,c,va,link)==raw,'Accepted keyboard helper did not replay')
            known[ca,va]=dict(kind='fresh_exact_accepted_alias',symbol=name,width=4,archive=ref,
                              source_bytes=size,native_sha256=v.sha(raw))
    before=list(sys.path)
    sys.path.insert(0,str(exp/'controls-paired-20261119'))
    try:
        resource=v.load('_syn_keyboard_resource_loader',exp/'vcl-listbox-text-20261119/listbox.py')
        a,b,receipt=resource.loader(c,n,mapped,idr,index)
    finally:
        sys.path[:]=before
    known[a,b]=dict(kind='keyboard_resource_loader_abi',symbol='System.LoadResString',width=4,
                    normalization=receipt['normalized_sha256'])
    a,b=0x45D6A4,0x8A6DA4
    key_source=(v.D/'recovered/pascal-synedit79/upstream/SynEditKeyCmds.pas').read_text(encoding='latin1')
    require('ESynKeyError = class(Exception);' in key_source
            and 'raise ESynKeyError.Create(SYNS_EDuplicateShortCut)' in key_source,
            'Different SynEdit keyboard exception declaration')
    cv,nv=v.s.class_identity(c,n,'ESynKeyError')
    ep=v.s.class_identity(c,n,'Exception')
    for im,base,vm,ex,rel in ((c,a,cv,ep[0],cr),(n,b,nv,ep[1],nr)):
        require(rel.get(base)==3 and slot(im,base)==vm==base+76
                and v.s.ptr(im,vm-40)==12 and slot(im,slot(im,vm-36))==ex,
                'Different ESynKeyError size, parent or class pointer')
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(len([q for q in meta['classes'] if q['name']=='ESynKeyError' and q['vmt']==nv
                 and q['size']==12 and q['parent']==ep[1]])==1,'Different native ESynKeyError metadata')
    known[a,b]=dict(kind='typed_keyboard_exception_vmt',symbol='ESynKeyError',width=4)

    original=v.load('_syn_mouse_control_owner',exp/'official-vcl-142/build.py')
    nmap={e['symbol']:e['address'] for e in entries if len(mapped[e['segment'],e['symbol'].casefold()])==1}
    bindings,reports=original.objects.pin(c,n,nmap,index,original.s)
    mouse,=(r for r in reports if r['symbol']=='Controls.Mouse')
    for a in mouse['compiled_cells']:
        require(bindings[a] in mouse['native_cells'],'Different native Mouse reference storage')
        known[a,bindings[a]]=dict(kind='typed_mouse_reference_cell',symbol='Controls.Mouse',width=4)
    return known
