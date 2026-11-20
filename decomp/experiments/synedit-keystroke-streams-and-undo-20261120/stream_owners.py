"""Verify the typed callees needed by the SynEdit key serializers and Undo."""
from pathlib import Path

from trial import read, require, v
from runtime_slots import call
from string_filer import exact, named
from synedit_bindings import SOURCE, EXPERIMENTS, shape
from helper_owners import INPUTS as HELPER_INPUTS, helper_bindings

HERE=Path(__file__).resolve().parent
ACTIONS=EXPERIMENTS/'synedit-edit-actions-and-key-filer-20261120/proof.json'
EDITING=EXPERIMENTS/'synedit-editing-20261115/proof.json'
INPUTS=(HERE/'stream_owners.py',EDITING,*HELPER_INPUTS)


def stream_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    validated={}
    for ca,va,evidence in helper_bindings(compiled,native,mapped,idr,[]):
        require(validated.setdefault(ca,va)==va, 'Conflicting previous source ABI binding')
        yield ca,va,evidence

    key_source=(SOURCE/'SynEditKeyCmds.pas').read_text(encoding='latin1')
    getter=0x45EA6C,0x8A7E98
    add=0x45E7F0,0x8A7C1C
    find=0x45EA08,0x8A7E34
    for label,pair,size,line,deps in (
        ('GetItem',getter,18,'function TSynEditKeyStrokes.GetItem(Index: Integer): TSynEditKeyStroke;',
         (named(mapped,idr,'Classes.TCollection.GetItem'),)),
        ('Add',add,12,'function TSynEditKeyStrokes.Add: TSynEditKeyStroke;',
         (named(mapped,idr,'Classes.TCollection.Add'),)),
        ('FindShortcut2',find,100,'function TSynEditKeyStrokes.FindShortcut2(SC, SC2: TShortcut): integer;',
         (getter,named(mapped,idr,'Classes.TCollection.GetCount'),
          named(mapped,idr,'SynEditKeyCmds.TSynEditKeyStroke.GetShortCut'),
          named(mapped,idr,'SynEditKeyCmds.TSynEditKeyStroke.GetShortCut2'))),
    ):
        require(line in key_source and mapped[1,'syneditkeycmds.tsyneditkeystrokes.'+label.casefold()]=={pair[0]},
                'Different typed SynEdit keystroke collection method')
        yield *pair,dict(kind='Complete paired typed keystroke collection method',symbol=label,
                         proof=exact(images,pair,size,deps))

    old=read(EDITING)['functions']
    for label,ca,va in (('SynEdit.RemoveGroupBreak',0x46A7E4,0x8B3FB8),
                        ('SynEdit.TCustomSynEdit.UpdateModifiedStatus',0x471AD8,0x8BBF40)):
        prior,=[r for r in old if r['va']==va and r['symbol']==label]
        size=prior['size']
        require(ca in mapped[1,label.casefold()] and v.sha(v.image_bytes(native,va,size))==prior['native_sha256']
                and shape(compiled,ca,size)==shape(native,va,size),'Different frozen Delphi undo helper')
        yield ca,va,dict(kind='Paired Delphi undo helper and frozen exact native owner',symbol=label,extent=size)

    pop=0x45D7D8,0x8A6C14
    text=(SOURCE/'SynEditTextBuffer.pas').read_text(encoding='latin1')
    require('function TSynEditUndoList.PopItem: TSynEditUndoItem;' in text and
            mapped[1,'synedittextbuffer.tsyneditundolist.popitem']=={pop[0]},'Different typed Undo list method')
    pop_proof=exact(images,pop,47,(named(mapped,idr,'Classes.TList.Get'),named(mapped,idr,'Classes.TList.Delete')))
    item=0x46AA74,0x8B4248
    source=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    require('procedure TCustomSynEdit.UndoItem;' in source and
            mapped[1,'synedit.tcustomsynedit.undoitem']=={item[0]}, 'Different Delphi undo-item entry')
    for pe,owner,off,target in zip(images,item,(0x41,0x44),pop):
        require(call(pe,owner+off)==target and v.image_bytes(pe,owner+off-9,9)==bytes.fromhex('8b45fc8b8090020000'),
                'Different undo list field receiver')
    opt=(next(iter(mapped[1,'synedit.tcustomsynedit.getoptions'])),next(iter(idr['synedit.tsynedit.getoptions'])))
    require(mapped[1,'synedit.tcustomsynedit.getoptions']=={opt[0]} and idr['synedit.tsynedit.getoptions']=={opt[1]}
            and tuple(call(pe,at+off) for pe,at,off in zip(images,item,(0x26,0x29)))==opt,
            'Different editor options read in the inherited UndoItem path')
    undo=0x46A884,0x8B4058
    require(validated.get(undo[0])==undo[1],'Missing independently verified Undo owner')
    for off in (0x92,0x1B7):
        require(tuple(call(pe,at+off) for pe,at in zip(images,undo))==item,'Different borrowed undo-item dispatch')
    yield *item,dict(kind='Retained UndoItem entry and typed PopItem caller',pop_proof=pop_proof)
    known={(p['compiled_target'],p['native_target']) for row in read(ACTIONS)['functions']
           for p in row['patches'] if p['evidence']=='pinned_symbol_binding'}
    for r in rows:
        pair=r['compiled_va'],r['va']
        require(pair in known and validated.get(pair[0])==pair[1]
                and mapped[1,r['symbol'].casefold()]=={pair[0]},'No good accepted caller for this native owner')


def prove_nested_stream(item,compiled,native,ca,bounds,mapped,index,pairs):
    """Prove both managed frames in WriteAddedKeystrokes with the ordinary linker."""
    from address_link import address_fields, closed_cfg, relocation_types

    va,size=item['va'],item['size']
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(size==308 and chunks==item['native_chunks'] and ca+size==bounds[ca]['upper_bound']
            and not any(x['start']<va+size and va<x['end'] for key,r in index['ranges'].items()
                        if int(key)!=va for x in r['chunks']), 'Different nested writer source extent')
    hc,=mapped[1,'system.@handlefinally']
    hn=0x404D1C
    roots=((0x24,0x126),(0x65,0x109),(0xFC,0x110),(0x119,0x12D))
    graphs=[]
    for pe,at,handler in ((compiled,ca,hc),(native,va,hn)):
        code=v.image_bytes(pe,at,size)
        ins=v.decode(code,at)
        fields=address_fields(ins,at,pe)
        closed_cfg(ins,at,fields,(handler,))
        linked_refs=[(f.offset,f.target-at) for f in fields if not f.relative and at<=f.target<at+size]
        relocs=relocation_types(pe)
        require(linked_refs==list(roots) and all(relocs.get(at+off)==3 and code[off-1]==0x68 for off,_ in roots),
                'Different nested writer exception or normal continuation entries')
        require(code[0x28:0x2E]==b'\x64\xff\x32\x64\x89\x22' and
                code[0x69:0x6F]==b'\x64\xff\x30\x64\x89\x20',
                'Different outer or inner Delphi exception-frame registration')
        for branch,resume in ((0x109,0x100),(0x126,0x11D)):
            require(code[branch]==0xE9 and at+branch+5+int.from_bytes(code[branch+1:branch+5],'little',signed=True)==handler
                    and code[branch+5]==0xEB and branch+7+int.from_bytes(code[branch+6:branch+7],'little',signed=True)==resume,
                    'Different nested writer @HandleFinally cleanup continuation')
        graphs.append((code,ins,dict(end=at+size,frames=2,
             instructions=[[i.address-at,i.size] for i in ins],
             fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])))
    (left,code,cfg),(right,_,native_cfg)=graphs
    patches=v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    indexed=sum(x['end']-x['start'] for x in chunks)
    symbol=item['symbol']
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,
             size=size,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
             profile='ordinary',status='full_pascal_exact',code=left.hex(),native=right.hex(),
             compiled_sha256=v.sha(left),native_sha256=v.sha(right),patches=patches,
             graph=cfg,native_graph=native_cfg,compiled_finally_handlers=[hc],
             instruction_sizes=[i.size for i in code])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right,'Nested writer link replay differs')
    return row
