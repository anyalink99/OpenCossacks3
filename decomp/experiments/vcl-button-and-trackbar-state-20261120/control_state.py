"""Pin VCL style sets and the button-count and glyph-cache producers."""
from pathlib import Path
import re

from address_link import image_bytes, readonly_literal, relocation_types
from trial import require, v


HERE = Path(__file__).resolve().parent
REG = v.D / 'experiments/tnt-unicode-registration-20261119/registration.py'
CARRIER = v.D / 'recovered/pascal-vcl-142'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
BUTTONS = CARRIER / 'Buttons.pas'
CONTROLS = CARRIER / 'Controls.pas'
COMCTRLS = CARRIER / 'ComCtrls.pas'
INPUTS = (HERE / 'control_state.py', REG, BUTTONS, CONTROLS, COMCTRLS, CLASSES)
support = v.load('_button_state_owner', REG)
prove_owner = support.prove_owner


def bit_set(source, typename, *members):
    text, = re.findall(r'\b'+typename+r' = set of \(([^)]+)\);',source,re.S)
    enum = [name.strip() for name in text.split(',')]
    return sum(1 << enum.index(name) for name in members)


def state_field(image, at, name, expected):
    section = image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
    require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
            'Invalid VCL state storage: '+name)
    offset = at - image.OPTIONAL_HEADER.ImageBase - section.VirtualAddress
    require(0 <= offset and offset+4 <= section.Misc_VirtualSize, 'VCL state leaves data segment')
    if offset+4 <= section.SizeOfRawData:
        require(image_bytes(image,at,4)==bytes(4), 'Different retained VCL initial value')
    else:
        require(offset >= section.SizeOfRawData, 'Partial retained VCL initial value')
    require(expected==0, 'Unexpected VCL initial value')


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = BUTTONS.read_text(encoding='latin1')
    require(all(snippet in source for snippet in (
        'ControlStyle := ControlStyle - [csOpaque]','ControlStyle := ControlStyle + [csOpaque];',
        'GlyphCache: TGlyphCache = nil;', 'ButtonCount: Integer = 0;',
        'Inc(ButtonCount);','Dec(ButtonCount);','if GlyphCache = nil then GlyphCache := TGlyphCache.Create;',
        'GlyphCache := nil;')), 'Different speedbutton flag or lifecycle source')
    require('ComponentState * [csLoading, csUpdating] = [] then' in COMCTRLS.read_text(encoding='latin1'),
            'Different trackbar orientation guard')
    opaque = bit_set(CONTROLS.read_text(encoding='latin1'),'TControlStyle','csOpaque')
    busy = bit_set(CLASSES.read_text(encoding='latin1'),'TComponentState','csLoading','csUpdating')
    for ca,va,size,value,meaning in (
        (0x446274,0x448BA0,4,opaque,'csOpaque'),
        (0x461E64,0x45378C,2,busy,'csLoading and csUpdating'),
        (0x461E68,0x453790,2,0,'empty component state'),
    ):
        payload = value.to_bytes(size,'little')
        require(all(readonly_literal(pe,at,size)==payload for pe,at in zip((compiled,native),(ca,va))),
                'Different Delphi ordinal-set literal')
        yield ca,va,dict(kind='Exact Delphi ordinal-set literal', meaning=meaning, value=value, width=size)

    vmts = v.s.class_identity(compiled,native,'TGlyphCache')
    for symbol,owner,nslot in (
        ('Buttons.ButtonCount','Buttons.TSpeedButton.Create',0x8F3858),
        ('Buttons.GlyphCache','Buttons.TButtonGlyph.Create',0x8F3854),
    ):
        cslot, = mapped[2,symbol.casefold()]
        left, = mapped[1,owner.casefold()]
        right, = idr[owner.casefold()]
        observations = []
        for pe,at,slot,vmt in zip((compiled,native),(left,right),(cslot,nslot),vmts):
            refs = relocation_types(pe)
            state_field(pe,slot,symbol,0)
            if symbol.endswith('ButtonCount'):
                field = at+0x99
                require(refs.get(field)==3 and v.s.ptr(pe,field)==slot and
                        image_bytes(pe,field-2,2)==b'\xff\x05','Missing 32-bit button count increment')
                observations.append(dict(owner=at,increment=field-2))
            else:
                guard,store = at+0x5B,at+0x6F
                cc = store-10
                require(refs.get(guard)==refs.get(store)==refs.get(cc)==3 and
                        v.s.ptr(pe,guard)==v.s.ptr(pe,store)==slot and
                        image_bytes(pe,guard-2,2)==b'\x83\x3d' and
                        image_bytes(pe,guard+4,6)==b'\x00\x75\x11\xb2\x01\xa1' and
                        image_bytes(pe,store-1,1)==b'\xa3', 'Different glyph cache initializer')
                self_cell = v.s.ptr(pe,cc)
                require(self_cell==vmt-76 and refs.get(self_cell)==3 and v.s.ptr(pe,self_cell)==vmt,
                        'Initializer constructs another glyph cache class')
                target = support.direct_call(pe,store-6)
                candidates = mapped[1,'buttons.tglyphcache.create'] if pe is compiled else idr['buttons.tglyphcache.create']
                require(candidates=={target}, 'Different TGlyphCache constructor')
                observations.append(dict(owner=at,guard=guard-2,store=store-1,vmt=vmt,constructor=target))
        yield cslot,nslot,dict(kind='Typed VCL initial state and constructor data flow',
                              symbol=symbol, observations=observations)
