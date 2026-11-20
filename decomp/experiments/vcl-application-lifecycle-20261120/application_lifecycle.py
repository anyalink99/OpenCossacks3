"""Bind TApplication exception callback cells and retained Win32 state."""
from pathlib import Path

from address_link import ansi_literal, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
REG = v.load('_vcl_app_extent', REG_PATH)
IME = v.load('_vcl_app_version_flag', IME_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, IME_PATH, FORMS, *IME.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native TApplication method differs: '+symbol)
        if symbol.endswith('.Destroy'):
            vmts = v.s.class_identity(compiled,native,'TApplication')
            require(all(rel.get(vm-4)==3 and v.s.ptr(pe,vm-4)==at for pe,rel,vm,at in zip(images,relocs,vmts,(ca,na))),
                    'Application VMT destructor differs')
        yield ca, na, dict(kind='Paired Delphi MAP and native VCL application entry', symbol=symbol)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    source = FORMS.read_text(encoding='latin1')
    require("(AnsiLastChar(Msg) > '.') then Msg := Msg + '.';" in source, 'Application message punctuation source differs')
    short = 0x496468, 0x47CC44
    long = 0x496474, 0x47CC50
    require(all(v.image_bytes(pe,at,2)==b'\x01.' for pe,at in zip(images,short)) and
            all(ansi_literal(pe,at)==bytes.fromhex('ffffffff010000002e00') for pe,at in zip(images,long)),
            'Application exception punctuation pools differ')
    yield *short, dict(kind='Exact Delphi single-character shortstring comparison', text='.')
    yield *long, dict(kind='Exact Delphi AnsiString punctuation suffix', text='.')
    names = ('HandleException','ShowException','CheckIniChange')
    methods = {}
    for name in names:
        symbol = 'forms.tapplication.'+name.casefold()
        ca, = mapped[1,symbol]
        na, = idr[symbol]
        methods[name] = (ca,na)
        yield ca, na, dict(kind='Named Delphi and native application method', symbol=symbol)
    c_start, = mapped[1,'forms.tapplication.create']
    n_start, = idr['forms.tapplication.create']
    require(n_start==0x47B1E4, 'Native TApplication constructor differs')
    for suffix, off, ca, na in (('HandleException',0x26,0x4C5778,0x8FC3A4),
                                 ('ShowException',0x40,0x4C5854,0x8FC74C)):
        declaration = 'Application'+suffix
        require(f'Classes.{declaration} := {suffix};' in source and f'Classes.{declaration} := nil;' in source,
                'Application callback ownership source differs')
        c_var, = mapped[2,'classes.'+declaration.casefold()]
        slots = []
        for pe,rel,start,cell,method in zip(images,relocs,(c_start,n_start),(ca,na),methods[suffix]):
            at = start+off
            raw = v.image_bytes(pe,at-1,26)
            require(raw[:1]==b'\xa1' and raw[5:13]==bytes.fromhex('6683780200750ea1') and
                    raw[17:22]==bytes.fromhex('895804c700') and
                    all(rel.get(at+i)==3 and v.s.ptr(pe,at+i)==cell for i in (0,12)) and
                    rel.get(at+21)==3 and v.s.ptr(pe,at+21)==method and rel.get(cell)==3,
                    'Application constructor does not assign expected method and Self to callback')
            storage = v.s.ptr(pe,cell)
            section = pe.get_section_by_rva(storage-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                    'Application callback TMethod storage is not writable data')
            slots.append(storage)
        require(slots[0]==c_var, 'Application callback storage lacks Delphi data symbol')
        yield ca, na, dict(kind='Known constructor assignment of Delphi TMethod callback', symbol='Classes.'+declaration,
                           method=methods[suffix], callbacks=slots, constructor=(c_start,n_start), offset=off)
