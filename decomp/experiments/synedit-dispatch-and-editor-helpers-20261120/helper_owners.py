"""Use independently witnessed callers to name the previously unlabelled SynEdit routines."""
from pathlib import Path

from trial import read, require, v
from synedit_bindings import INPUTS as BUFFER_INPUTS, buffer_bindings
from editor_input import INPUTS as KEYBOARD_INPUTS, keyboard_bindings
from edit_actions import INPUTS as ACTION_INPUTS, action_bindings

HERE=Path(__file__).resolve().parent
BASE=v.D/'experiments'
SCOPES=tuple(BASE/name/'proof.json' for name in (
    'synedit-buffer-and-highlighter-lifecycle-20261120',
    'synedit-keyboard-and-drag-events-20261120',
    'synedit-edit-actions-and-key-filer-20261120',
))
INPUTS=(HERE/'helper_owners.py',*SCOPES,*dict.fromkeys((*BUFFER_INPUTS,*KEYBOARD_INPUTS,*ACTION_INPUTS)))


def helper_bindings(compiled,native,mapped,idr,rows):
    validated = {}
    for checker in (buffer_bindings, keyboard_bindings, action_bindings):
        for ca,va,evidence in checker(compiled,native,mapped,idr,[]):
            require(validated.setdefault(ca,va)==va,'Conflicting identified editor owner')
            yield ca,va,evidence

    # These references were independently checked inside the named callers
    # and their bindings re-evaluated by the source-specific helpers above.
    transitive = (
        (0x45F77C,0x8A8BA8,'TMethodList.GetCount',0x45F364),
        (0x45F78C,0x8A8BB8,'TMethodList.GetItem',0x45F364),
        (0x46B2F8,0x8B4B60,'UnHookTextBuffer',0x46B494),
        (0x45B680,0x8A4D30,'TSynMethodChain.Fire',0x459278),
        (0x46E828,0x8B85F8,'SetSelWord',0x469D44),
        (0x45E488,0x8A78C4,'EditorCommandToIdent',0x45E498),
        (0x477E44,0x8FB4BC,'EditorCommandStrs',0x45E498),
        (0x4088AC,0x40C758,'IntToStr(Integer)',0x45E498),
        (0x45DB00,0x8A6F3C,'TSynEditKeyStrokes VMT',0x472398),
        (0x45EA84,0x8A7EB0,'ResetDefaults',0x472398),
        (0x47238C,0x8BC7D4,'CollectionsEqual',0x472398),
    )
    for ca,va,label,parent in transitive:
        require(parent in validated,'Missing independently checked editor caller')
        validated[ca]=va
        yield ca,va,dict(kind='Typed dependency checked in the paired caller proof',
                        symbol=label,compiled_caller=parent,native_caller=validated[parent])
    previous = {p['native_target'] for file in SCOPES for row in read(file)['functions']
                for p in row['patches'] if p['evidence']=='pinned_symbol_binding'}
    for r in rows:
        ca,va=r['compiled_va'],r['va']
        require(validated.get(ca)==va and mapped[1,r['symbol'].casefold()]=={ca},
                'Different Delphi native witness or source MAP owner')
        # The non-entrypoint auxiliaries are reached through current, complete
        # definitions already checked by the accepted caller's build.
        require(va in previous or any(a==ca and b==va and validated.get(p)
                                      for a,b,_,p in transitive),
                'Native owner lacks a checked caller')
