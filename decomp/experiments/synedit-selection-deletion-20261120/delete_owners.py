"""Prove lexical selection deletion and its byte-exact typed dependencies."""
from pathlib import Path
import re

from address_link import relocation_types
from clipboard_owners import INPUTS as CLIPBOARD_INPUTS, clipboard_bindings, exact_prefix
from primitive_owners import INPUTS as PRIMITIVE_INPUTS, primitive_bindings
from runtime_slots import call
from synedit_bindings import EXPERIMENTS, SOURCE
from trial import read, require, v

HERE = Path(__file__).resolve().parent
PRIOR = EXPERIMENTS/'synedit-selection-primitives-20261120/proof.json'
FROZEN = (
    ('ui-synedit-20261116c',0x45C820,0x8A5C5C,'SynEditTextBuffer.TSynEditStringList.DeleteLines'),
    ('synedit-78',0x461F18,0x8AB420,'SynEdit.TrimTrailingSpaces'),
    ('synedit-78',0x45971C,0x8A2E58,'SynEditMiscProcs.SwapInt'),
    ('fast-synedit-126',0x46EB54,0x8B8FC0,'SynEdit.TCustomSynEdit.MBCSGetSelRangeInLineWhenColumnSelectionMode'),
    ('fast-synedit-126',0x471FC4,0x8BC388,'SynEdit.TCustomSynEdit.ProperSetLine'),
)
INPUTS = (HERE/'delete_owners.py', PRIOR, *dict.fromkeys((*CLIPBOARD_INPUTS,*PRIMITIVE_INPUTS)),
          *(EXPERIMENTS/path/'proof.json' for path in sorted({r[0] for r in FROZEN})))


def delete_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    known={}
    for ca,va,evidence in primitive_bindings(compiled,native,mapped,idr,[]):
        require(known.setdefault(ca,va)==va,'Conflicting previous SynEdit selection binding')
        yield ca,va,evidence
    row,=rows
    child=row['compiled_va'],row['va']
    require(known.get(child[0])==child[1],'Missing paired lexical frame target')
    caller,=[r for r in read(PRIOR)['functions'] if r['symbol']=='SynEdit.TCustomSynEdit.SetSelTextPrimitiveEx']
    witness,=row['accepted_callers']
    offset=witness['offset']-1
    require(witness['path']==PRIOR.relative_to(v.ROOT).as_posix() and
            (caller['compiled_va'],caller['va'])==(witness['caller_compiled'],witness['caller_va'])
            and any(p['offset']==offset+1 and (p['compiled_target'],p['native_target'])==child
                    and p['evidence']=='pinned_symbol_binding' for p in caller['patches']),
            'Different frozen SynEdit lexical deletion call')
    for pe,at,target,side in zip(images,(caller['compiled_va'],caller['va']),child,('compiled','native')):
        require(v.sha(v.image_bytes(pe,at,caller['size']))==caller[side+'_sha256']
                and v.image_bytes(pe,at+offset-1,1)==b'\x55' and call(pe,at+offset)==target,
                'Different exact caller or parent frame argument')
    yield *child,dict(kind='Nested Pascal DeleteSelection reached from installed dual-frame setter',
                     caller=caller['symbol'],offset=offset,proof=witness['path'])

    for module,ca,va,symbol in FROZEN:
        path=EXPERIMENTS/module/'proof.json'
        owner,=[r for r in read(path)['functions'] if r['va']==va and r['symbol']==symbol]
        size=owner['size']
        require(mapped[1,symbol.casefold()]=={ca} and v.sha(v.image_bytes(native,va,size))==owner['native_sha256'],
                'Different frozen selection-deletion routine')
        exact_prefix(images,(ca,va),size)
        yield ca,va,dict(kind='Frozen matching Pascal selection helper',symbol=symbol,
                         proof=path.relative_to(v.D).as_posix(),extent=size)

    source=(SOURCE/'SynEdit.pas').read_text(encoding='latin1')
    enum,=re.findall(r'TSynEditorOption\s*=\s*\((.*?)\);',source,re.S)
    values=re.findall(r'\beo[A-Za-z]+\b',re.sub(r'//[^\n]*','',enum))
    members=('eoScrollPastEol','eoTrimTrailingSpaces')
    mask=sum(1<<values.index(name) for name in members).to_bytes(4,'little')
    flags=0x467DAC,0x8B12DC
    require('Options >= ['+', '.join(members)+']' in source and mask==bytes.fromhex('00000404')
            and all(v.image_bytes(pe,at,4)==mask and not any(at+k in relocation_types(pe) for k in range(4))
                    for pe,at in zip(images,flags)),'Different two-option Delphi set operand')
    yield *flags,dict(kind='Paired enumerated selection trimming mask',members=members,mask=mask.hex())

    lines=0x471DF4,0x8BC1C0
    declaration='procedure TCustomSynEdit.DoLinesDeleted(FirstLine, Count: integer);'
    require(declaration in source and mapped[1,'synedit.tcustomsynedit.dolinesdeleted']=={lines[0]}
            and 'DoLinesDeleted( BB.Line, BE.Line - BB.Line + MarkOffset );' in source,
            'Different line deletion callback declaration')
    for pe,at,target in zip(images,child,lines):
        require(v.image_bytes(pe,at+0x321,14)==bytes.fromhex('034dfc8b55088bd08b45088b40e8')
                and call(pe,at+0x32F)==target and
                v.image_bytes(pe,target,22)==bytes.fromhex('5356575583c4f8894c24048914248bf08b86e8020000'),
                'Different lexical receiver, line range registers or native mark-list load')
    yield *lines,dict(kind='Paired DoLinesDeleted receiver and two Integer arguments',
                     symbol='SynEdit.TCustomSynEdit.DoLinesDeleted',shared_prefix=22)
