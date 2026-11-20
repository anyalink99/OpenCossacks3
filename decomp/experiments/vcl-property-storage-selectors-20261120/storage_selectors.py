"""Resolve static stored-property setters through Delphi 7 RTTI."""
from pathlib import Path
import re
from struct import unpack

from address_link import image_bytes, relocation_types
from trial import require, v


HERE = Path(__file__).resolve().parent
REG = v.D / 'experiments/tnt-unicode-registration-20261119/registration.py'
RTL = v.D / 'reference/delphi7/Source/Rtl'
TYPINFO = RTL / 'Common/TypInfo.pas'
SYSTEM = RTL / 'Sys/System.pas'
VCL = v.D / 'recovered/pascal-vcl-142'
INPUTS = (HERE / 'storage_selectors.py', REG, TYPINFO, SYSTEM,
          *(VCL / (unit + '.pas') for unit in ('ComCtrls','Controls','Forms','ExtCtrls')))
strict = v.load('_stored_property_extent', REG).prove_owner
PROPERTIES = {
    'ComCtrls.TListColumn.IsWidthStored': ('ComCtrls', 'TListColumn', 'Width'),
    'Controls.TControl.IsBiDiModeStored': ('ExtCtrls', 'TPanel', 'BiDiMode'),
    'Controls.TControl.IsColorStored': ('ExtCtrls', 'TPanel', 'Color'),
    'Forms.TControlScrollBar.IsIncrementStored': ('Forms', 'TControlScrollBar', 'Increment'),
}


def short_string(image, address):
    length, = image_bytes(image, address, 1)
    return image_bytes(image, address + 1, length).decode('ascii'), address + length + 1


def storage_procedure(image, vmt, unit, cls, property_name):
    relocs = relocation_types(image)
    type_slot = vmt - 60
    require(relocs.get(type_slot) == 3, 'Invalid class type info slot')
    info = v.s.ptr(image, type_slot)
    require(image_bytes(image, info, 1) == b'\x07', 'Expected tkClass type')
    class_text, header = short_string(image, info + 1)
    unit_text, local_props = short_string(image, header + 10)
    require((unit_text, class_text) == (unit, cls) and
            relocs.get(header) == 3 and v.s.ptr(image, header) == vmt, 'Different property declaring class')
    count, = unpack('<H', image_bytes(image, local_props, 2))
    require(0 < count < 256, 'Unexpected local RTTI property count')
    matches = []
    field = local_props + 2
    for _ in range(count):
        name, following = short_string(image, field + 26)
        if name == property_name:
            target_slot = field + 12
            require(relocs.get(target_slot) == 3, 'Property uses a dynamic or inline stored predicate')
            matches.append((target_slot, v.s.ptr(image, target_slot)))
        field = following
    (position, target), = matches
    return dict(vmt=vmt, type_info=info, property_slot=position, predicate=target)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    typinfo = TYPINFO.read_text(encoding='latin1')
    kinds = re.search(r'TTypeKind\s*=\s*\(([^)]+)\)', typinfo)[1]
    require([kind.strip() for kind in kinds.split(',')].index('tkClass') == 7 and
            re.search(r'TPropData = packed record\s*PropCount: Word;', typinfo),
            'Different class kind or property count layout')
    require(re.search(r'\btkClass:\s*\(\s*ClassType: TClass;\s*ParentInfo: PPTypeInfo;\s*'
                      r'PropCount: SmallInt;\s*UnitName: ShortStringBase;\s*\{PropData: TPropData\}\)', typinfo), 'Different class RTTI layout')
    require(re.search(r'TPropInfo = packed record\s*PropType: PPTypeInfo;\s*GetProc: Pointer;'
                      r'\s*SetProc: Pointer;\s*StoredProc: Pointer;\s*Index: Integer;\s*Default: Longint;'
                      r'\s*NameIndex: SmallInt;\s*Name: ShortString;', typinfo), 'Different property RTTI layout')
    require(re.search(r'\bvmtTypeInfo\s*=\s*-60;', SYSTEM.read_text(encoding='latin1')),
            'Different VMT type info slot')
    name = item['symbol']
    owner, _cls, method = name.split('.')
    unit, cls, property_name = PROPERTIES[name]
    source = (VCL / (owner + '.pas')).read_text(encoding='latin1')
    require(re.search(r'\bproperty\s+' + property_name + r'\s*:[^;]+\bstored\s+' + method + r'\b',
                      source), 'Missing matching Pascal stored clause')
    vmts = v.s.class_identity(compiled, native, cls)
    evidence = [storage_procedure(image, vmt, unit, cls, property_name)
                for image, vmt in zip((compiled,native),vmts)]
    require([row['predicate'] for row in evidence] == [ca,item['va']], 'Stored callback owner differs')
    row = strict(item, compiled, native, ca, bounds, mapped, index, pairs)
    row['ownership'] = dict(kind='Paired published property RTTI', unit=unit, declaring_class=cls,
                            property=property_name, compiled=evidence[0], native=evidence[1])
    return row


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    return ()
