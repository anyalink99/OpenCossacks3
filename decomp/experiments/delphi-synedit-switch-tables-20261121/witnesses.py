"""Establish ownership and retained ABI references in guarded SynEdit tables."""
import json
import re

from runtime_slots import call,slot


def recover(ctx):
    v=ctx['v']
    require=ctx['h'].require
    compiled,native=ctx['compiled'],ctx['native']
    m,originals=ctx['m'],ctx['originals']
    images=compiled,native
    root=v.D/'recovered'/ctx['slug']/'upstream'
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(meta['input_sha256']==v.sha(native.__data__),'Different native Delphi class catalogue')
    bindings,owners={},{}

    def find(label):
        address,=m[1,label.casefold()]
        return address

    def set_binding(a,b,basis):
        require(bindings.setdefault((a,b),basis)==basis,'Different paired witness')
        return basis

    def own(q,basis):
        owners[q['va']]=basis
        set_binding(q['ca'],q['va'],basis)

    def virtual(cls,slot_offset,ca,va):
        cv,nv=v.s.class_identity(compiled,native,cls)
        info,=(p for p in meta['classes'] if p['name']==cls and p['vmt']==nv)
        require(any(x['offset']==slot_offset and x['address']==va for x in info['virtual_methods'])
                and slot(compiled,cv+slot_offset)==ca and slot(native,nv+slot_offset)==va,
                'Different paired dispatcher or constructor slot '+cls)
        return dict(kind='paired_native_virtual_slot',class_name=cls,offset=slot_offset,
                    receiver=(cv,nv),instance_size=info['size'])

    if ctx['slug']=='pascal-synedit78':
        q=originals[0x8BEEF8]
        cls='TSynPasSyn'
        unit='SynHighlighterPas'
        source=(root/(unit+'.pas')).read_text(encoding='latin1')
        require('TProcTableProc = procedure of object;' in source
                and 'fProcTable: array[#0..#255] of TProcTableProc;' in source
                and re.search(r'\n  MakeMethodTables;\s',source),
                'Different typed Pascal lexer method table')
        ca,va=find(unit+'.'+cls+'.Create'),0x8BF208
        basis=virtual(cls,44,ca,va)
        require(all(v.image_bytes(im,at+686,2)==b'\x8b\xc3' and call(im,at+688)==target
                    for im,at,target in zip(images,(ca,va),(q['ca'],q['va']))),
                'Different constructor call to the Pascal lexer table')
        own(q,dict(basis,kind='paired_lexer_constructor_method_table',constructor=(ca,va),operand=689))
        roles=set()
        for a,b in zip(q['cf'],q['nf']):
            if a.kind!='image_immediate' or q['va']<=b.target<q['va']+len(q['raw']):
                continue
            candidates=sorted(label for seg,label in ctx['by'][a.target]
                              if seg==1 and label.startswith(unit+'.'+cls+'.'))
            label,=candidates
            method=label.rsplit('.',1)[1]
            owner=next(i for i in q['ins'] if i.address-q['ca']<=a.offset<i.address+i.size-q['ca'])
            require(owner.mnemonic=='mov' and bytes(owner.bytes[:1])==b'\xc7'
                    and len(owner.operands)==2 and owner.operands[0].size==4
                    and 'fProcTable[I] := '+method in source
                    and 'procedure '+cls+'.'+method+';' in source and find(label)==a.target
                    ,
                    'Different typed method-address store '+method)
            roles.add(method)
            set_binding(a.target,b.target,dict(kind='paired_pascal_lexer_method_store',symbol=label,
                                               parent=q['va'],operand=a.offset))
        require(len(roles)==19,'Incomplete Pascal lexer callback catalogue')
        return owners,bindings

    src=(root/'SynEdit.pas').read_text(encoding='latin1')
    root_va=0x8B59C8
    q=originals[root_va]
    own(q,virtual('TCustomSynEdit',312,q['ca'],q['va']))
    require('procedure TCustomSynEdit.ExecuteCommand(Command: TSynEditorCommand; AChar: char;' in src,
            'Different command dispatcher Pascal signature')
    installed,ledger=ctx['installed'],ctx['accepted']

    def paired_installed(parent,offset,label,expected,statement):
        record=installed[parent]
        name=record['map_symbol']
        size=record['size']
        ca=find(name)
        require(ledger[parent]['ranges']==[[parent,parent+size]]
                and record['baseline_sha256']==v.sha(v.image_bytes(native,parent,size))
                and statement in src,'Different accepted editor parent ABI')
        ab=ctx['prior'].paired_fields(v,compiled,native,ca,parent,size)[offset]
        targets=tuple(f.target for f in ab)
        require(targets==(find(label),expected)
                and all(call(im,at+offset-1)==dest
                        for im,at,dest in zip(images,(ca,parent),targets)),
                'Different installed editor call for '+label)
        return targets,dict(kind='paired_call_from_exact_installed_pascal',symbol=label,parent=parent,operand=offset)

    for va,parent,site,stmt in ((0x8B4248,0x8B4058,147,'UndoItem;'),(0x8B39C0,0x8B37D0,140,'RedoItem;')):
        entry=originals[va]
        _,basis=paired_installed(parent,site,entry['label'],va,stmt)
        own(entry,basis)
    for va,parent,site,label,stmt in (
        (0x8A6A38,0x8B16C0,339,'SynEditTextBuffer.TSynEditUndoList.AddChange','fUndoList.AddChange('),
        (0x8A1304,0x8B16C0,618,'SynEditTypes.BufferCoord','BufferCoord('),
    ):
        targets,basis=paired_installed(parent,site,label,va,stmt)
        set_binding(*targets,basis)

    # Each target is named by its Pascal call under this fully verified parent.
    # The occurrence, native target and compiled declaration are all checked.
    calls=(
        (1757,0x8B5870,'SynEdit.SetSelectedTextEmpty','procedure SetSelectedTextEmpty;'),
        (4989,0x8B7F1C,'SynEdit.TCustomSynEdit.ClearAll','ecClearAll:'),
        (6380,0x8BA62C,'SynEdit.TCustomSynEdit.DoShiftTabKey','if not ReadOnly then DoShiftTabKey;'),
        (7702,0x8B9CA4,'SynEdit.TCustomSynEdit.DoCaseChange','if not ReadOnly then DoCaseChange(Command);'),
        (7807,0x8B49B0,'SynEdit.TCustomSynEdit.GotoBookMark','GotoBookMark(Command - ecGotoMarker0);'),
        (7906,0x8B495C,'SynEdit.TCustomSynEdit.ClearBookMark','ClearBookMark(CX);'),
        (7931,0x8B4A5C,'SynEdit.TCustomSynEdit.SetBookMark','SetBookMark(CX, Caret.Char, Caret.Line);'),
    )
    source=src[src.index('procedure TCustomSynEdit.ExecuteCommand('):]
    source=source[:source.index('\nprocedure TCustomSynEdit.',64)]
    for offset,va,label,statement in calls:
        ca=find(label)
        require(statement in source and all(call(im,at+offset-1)==dest
                           for im,at,dest in zip(images,(q['ca'],q['va']),(ca,va))),
                'Different typed call in editor dispatcher '+label)
        basis=dict(kind='paired_scoped_editor_dispatch_call',symbol=label,parent=root_va,operand=offset)
        if va in originals:
            own(originals[va],basis)
        else:
            set_binding(ca,va,basis)
    return owners,bindings
