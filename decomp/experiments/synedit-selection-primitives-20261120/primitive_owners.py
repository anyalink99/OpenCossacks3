"""Verify the lexical selection helpers and retained caret implementation."""
from pathlib import Path

from address_link import address_fields, closed_cfg, relocation_types
from clipboard_owners import INPUTS as CLIP_INPUTS, clipboard_bindings, exact_prefix
from runtime_slots import call
from synedit_bindings import SOURCE, EXPERIMENTS
from trial import read, require, v

HERE = Path(__file__).resolve().parent
CLIPBOARD = EXPERIMENTS/'synedit-clipboard-and-selection-20261120/proof.json'
OLD = (
    ('synedit-78',0x463590,0x8ACABC,'IncPaintLock'),
    ('fast-synedit-126',0x4629D4,0x8ABEB0,'DecPaintLock'),
    ('synedit-78',0x467184,0x8B06B4,'InternalSetCaretY'),
)
INPUTS = (HERE/'primitive_owners.py', CLIPBOARD, *CLIP_INPUTS,
          *(EXPERIMENTS/module/'proof.json' for module in sorted({r[0] for r in OLD})))


def primitive_bindings(compiled,native,mapped,idr,rows):
    images = compiled,native
    known = {}
    for ca,va,evidence in clipboard_bindings(compiled,native,mapped,idr,[]):
        require(known.setdefault(ca,va)==va,'Different paired selection binding')
        yield ca,va,evidence
    proofs = read(CLIPBOARD)['functions']
    consumers = {(p['compiled_target'],p['native_target']) for r in proofs for p in r['patches']
                 if p['evidence']=='pinned_symbol_binding'}
    for row in rows:
        ca,va = row['compiled_va'],row['va']
        require(known.get(ca)==va and (ca,va) in consumers,'Missing clipboard caller ownership')
    for module,ca,va,method in OLD:
        label = 'SynEdit.TCustomSynEdit.'+method
        path = EXPERIMENTS/module/'proof.json'
        previous, = [r for r in read(path)['functions'] if r['va']==va and r['symbol']==label]
        size = previous['size']
        require(mapped[1,label.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==previous['native_sha256'],
                'Different frozen selection paint or caret helper')
        exact_prefix(images,(ca,va),size)
        yield ca,va,dict(kind='Frozen exact Delphi paint or caret routine',symbol=label,
                         proof=path.relative_to(v.D).as_posix())

    source = (SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    caret = 0x46BCF0,0x8B557C
    lock = 0x463590,0x8ACABC
    require('procedure TCustomSynEdit.EnsureCursorPosVisibleEx(ForceToMiddle: Boolean);' in source
            and mapped[1,'synedit.tcustomsynedit.ensurecursorposvisibleex']=={caret[0]},
            'Different Pascal caret visibility declaration')
    for pe,at,off,target in zip(images,caret,(0xF,0xE),lock):
        require(v.image_bytes(pe,at+off-8,8)==bytes.fromhex('8bda8945fc8b45fc')
                and call(pe,at+off)==target,'Different caret Boolean, receiver or paint-lock use')
    yield *caret,dict(kind='Paired caret implementation receives the same Boolean and begins paint lock',
                      symbol='SynEdit.TCustomSynEdit.EnsureCursorPosVisibleEx')
    body = source.split('procedure TCustomSynEdit.SetSelTextPrimitiveEx(PasteMode:',1)[1].split(
                        'procedure TCustomSynEdit.',1)[0]
    prefix_root = 0x468740,0x8B1D14
    for label,offset,a,b,depth in (('DeleteSelection',0x6A,0x467A4C,0x8B0F7C,0x25),
                                   ('InsertText',0x8D,0x468698,0x8B1C4C,0)):
        require('  procedure '+label+';' in body and '\n      '+label+';' in body
                and mapped[1,'synedit.'+label.casefold()]=={a}, 'Different Pascal lexical helper')
        pair = a,b
        for pe,at,target in zip(images,prefix_root,pair):
            require(v.image_bytes(pe,at+offset-1,1)==b'\x55' and call(pe,at+offset)==target,
                    'Selection lexical call no longer passes the parent frame')
        if depth:
            exact_prefix(images,pair,depth)
        else:
            # Different local frame sizes precede this identical capture and
            # dispatch through the caller's PChar and selection-mode locals.
            capture = bytes.fromhex('8b45088b40e88b982c0200008b45088b40e88bb0240200008b45088a40e32c01')
            require(all(v.image_bytes(pe,at+off,len(capture))==capture
                        for pe,at,off in zip(images,pair,(0x1C,0x23))),
                    'InsertText no longer captures the parent receiver and paste mode')
        yield *pair,dict(kind='Pascal lexical helper with matching parent EBP ABI',
                         symbol=label,caller=list(prefix_root),call_offset=offset)


def prove_selection_frames(item,compiled,native,ca,bounds,mapped,index,pairs):
    """Check all managed frames around the complete ordinary linked body."""
    va,size = item['va'],item['size']
    symbol = item['symbol']
    chunks = index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size==bounds[ca]['upper_bound']
            and not any(x['start']<va+size and va<x['end'] for key,r in index['ranges'].items()
                        if int(key)!=va for x in r['chunks']), 'Different selection source extent')
    hc, = mapped[1,'system.@handlefinally']
    hn = 0x404D1C
    frames = ((0x19,0xED,0xE0,0xE4,0xF4), (0x3D,0xD0,0xB5,0xB9,0xD7))
    graphs = []
    for pe,at,handler in ((compiled,ca,hc),(native,va,hn)):
        code = v.image_bytes(pe,at,size)
        ins = v.decode(code,at)
        fields = address_fields(ins,at,pe)
        closed_cfg(ins,at,fields,(handler,))
        refs = {(f.offset, f.target-at) for f in fields if not f.relative and at<=f.target<at+size}
        expected = {(reg,thunk) for reg,thunk,_,_,_ in frames}
        relocs = relocation_types(pe)
        for reg,thunk,resume,cleanup,normal_target in frames:
            end = thunk+7
            expected.add((resume,normal_target))
            require(code[reg-1]==0x68 and code[reg+4:reg+10]==b'\x64\xff\x30\x64\x89\x20'
                    and code[resume-1]==0x68 and code[resume-4:resume-1]==b'\x64\x89\x10'
                    and code[thunk]==0xE9 and at+thunk+5+int.from_bytes(code[thunk+1:thunk+5],'little',signed=True)==handler
                    and code[thunk+5]==0xEB and end+int.from_bytes(code[thunk+6:end],'little',signed=True)==cleanup,
                    'Different Delphi selection frame registration or continuation')
        require(refs==expected and all(relocs.get(at+off)==3 for off,_ in expected),
                'Different selection exception/normal targets or HIGHLOW relocations')
        graphs.append((code,ins,dict(end=at+size,frames=len(frames),
             instructions=[[i.address-at,i.size] for i in ins],
             fields=[dict(offset=f.offset,target=f.target,relative=f.relative) for f in fields])))
    (left,code,cfg),(right,_,native_cfg) = graphs
    patches = v.prove_body(left,ca,compiled,right,va,native,pairs,finally_handlers=(hn,))
    indexed = sum(x['end']-x['start'] for x in chunks)
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,
               size=size,native_chunks=chunks,indexed_bytes=indexed,outside_index_bytes=size-indexed,
               profile='ordinary',status='full_pascal_exact',code=left.hex(),native=right.hex(),
               compiled_sha256=v.sha(left),native_sha256=v.sha(right),patches=patches,
               graph=cfg,native_graph=native_cfg,compiled_finally_handlers=[hc],instruction_sizes=[i.size for i in code])
    require(v.replay_link(left,ca,compiled,va,v.proof(row))==right,'Clipboard link replay differs')
    return row
