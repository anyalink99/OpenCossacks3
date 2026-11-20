"""Bind VCL tab, combo-box and list-box object access and errors."""
from pathlib import Path
import re

from address_link import relocation_types, resource_string_identity
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
LIST_PATH = BASE / 'vcl-listbox-text-20261119/listbox.py'
REG = v.load('_vcl_item_object_extent', REG_PATH)
LIST = v.load('_vcl_item_object_error', LIST_PATH)
CARRIER = v.D / 'recovered/pascal-vcl-142'
STRINGS = v.D / 'reference/delphi7/Source/Vcl/ComStrs.pas'
INPUTS = (Path(__file__).resolve(), REG_PATH, LIST_PATH, STRINGS, *LIST.INPUTS,
          CARRIER / 'StdCtrls.pas', CARRIER / 'ComCtrls.pas')
prove_owner = REG.prove_owner


def virtual_objects(compiled,native,mapped):
    for unit,cls,method,slot,va in (
        ('ComCtrls','TTabStrings','GetObject',24,0x4510E0),
        ('ComCtrls','TTabStrings','PutObject',36,0x451260),
        ('StdCtrls','TCustomComboBoxStrings','GetObject',24,0x469768),
        ('StdCtrls','TListBoxStrings','GetObject',24,0x46C194),
    ):
        ca, = mapped[1,f'{unit}.{cls}.{method}'.casefold()]
        vmts = v.s.class_identity(compiled,native,cls)
        require(all(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at
                    for pe,vm,at in zip((compiled,native),vmts,(ca,va))),
                'VCL item object method slot differs: '+cls+'.'+method)
        yield ca,va,dict(kind='Named VCL TStrings object method',cls=cls,slot=slot,vmts=vmts)


def tab_resources(compiled,native,mapped):
    owner, = mapped[2,'sysinit.hinstance']
    declarations = STRINGS.read_text(encoding='latin1')
    source = (CARRIER/'ComCtrls.pas').read_text(encoding='latin1')
    for name, method, ca, va, offset, native_method in (
        ('sTabFailGetObject','GetObject',0x4C57C4,0x8FC4FC,0x4D,0x4510E0),
        ('sTabFailSetObject','PutObject',0x4C5558,0x8FBBA8,0x50,0x451260),
    ):
        compiled_method, = mapped[1,('comctrls.ttabstrings.'+method).casefold()]
        literal, = re.findall(r"^\s*"+name+r"\s*=\s*'([^']+)';",declarations,re.M)
        require('TabControlError(Format('+name+', [Index]));' in source, 'Tab exception source differs')
        for pe,at,unit,entry in ((compiled,ca,owner,compiled_method),(native,va,0x8FD668,native_method)):
            reloc=relocation_types(pe)
            require(reloc.get(at)==3 and reloc.get(entry+offset)==3 and
                    v.s.ptr(pe,entry+offset)==at and
                    resource_string_identity(pe,v.s.ptr(pe,at))==(unit,{0:literal}),
                    'The tab item error resource name or content differs')
        yield ca,va,dict(kind='Owned VCL tab object resource string',symbol=name,text=literal)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from virtual_objects(compiled,native,mapped)
    yield from tab_resources(compiled,native,mapped)
    yield from LIST.bindings(compiled,native,mapped,idr,map_text,pairs,index)
