"""Prove the retained state and resources used by Delphi SysUtils locale code."""
from pathlib import Path
import sys

from address_link import ansi_literal, has_relocation, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import digest, read, require, v

HERE = Path(__file__).resolve().parent
RTL = v.D/'experiments/fast-rtl-123'
STATE = v.D/'experiments/fast-sysutils-138/typed_state.py'
SYSLOCALE = RTL/'typed_locale.py'
IDR = RTL/'native-identities.map'
FROZEN = v.D/'experiments/fast-vcl-117/proof.json'
SOURCE = v.D/'recovered/pascal-fast-rtl-123/SysUtils.pas'
UPSTREAM = SOURCE.parent/'upstream.json'
INPUTS = (HERE/'locale_settings.py', STATE, SYSLOCALE, IDR, FROZEN, SOURCE, UPSTREAM,
          STATE.parent/'native-identities.map')

FORMAT_FIELDS = (
    ('CurrencyString', 0x53, 4, 0x00, 0x14, 'string', b'\xb8'),
    ('CurrencyFormat', 0x7C, 1, 0x04, 0x1B, 'Byte', b'\xa2'),
    ('NegCurrFormat', 0xA0, 1, 0x05, 0x1C, 'Byte', b'\xa2'),
    ('CurrencyDecimals', 0xEA, 1, 0x08, 0x19, 'Byte', b'\xa2'),
    ('ShortDateFormat', 0x125, 4, 0x0C, 0x1F, 'string', b'\xb8'),
    ('LongDateFormat', 0x152, 4, 0x10, 0x20, 'string', b'\xb8'),
    ('ShortTimeFormat', 0x272, 4, 0x20, None, 'string', b'\xb8'),
    ('LongTimeFormat', 0x28F, 4, 0x24, None, 'string', b'\xb8'),
)
CALENDAR_RESOURCES = (
    ('ShortMonthNames', 0x2A, 0x3B, 12, 0x28, 0x423194, 0x8F28B4),
    ('LongMonthNames', 0x2F, 0x5E, 12, 0x58, 0x4231C4, 0x8F28E4),
    ('ShortDayNames', 0x8B, 0xAA, 7, 0x88, 0x4231F4, 0x8F2914),
    ('LongDayNames', 0x90, 0xCF, 7, 0xA4, 0x423210, 0x8F2930),
)


def slot(image, at):
    require(relocation_types(image).get(at)==3, 'Expected a relocated SysUtils address')
    return v.s.ptr(image, at)


def call(image, at):
    raw = v.image_bytes(image, at, 5)
    require(raw[0]==0xE8, 'Expected direct SysUtils call')
    return at + 5 + int.from_bytes(raw[1:], 'little', signed=True)


def writable(image, at, width):
    rva = at - image.OPTIONAL_HEADER.ImageBase
    section = image.get_section_by_rva(rva)
    require(section and section.Characteristics & 0x80000000
            and not section.Characteristics & 0x20000000, 'SysUtils storage is not writable data')
    offset = rva - section.VirtualAddress
    require(0 <= offset and offset+width <= section.Misc_VirtualSize, 'SysUtils storage exceeds its section')
    if offset+width <= section.SizeOfRawData:
        require(v.image_bytes(image,at,width)==bytes(width), 'SysUtils storage has a different initial value')


def locale_bindings(compiled, native, mapped, idr, rows, index, entries):
    require(not sys.flags.optimize, 'Reusable Delphi state witnesses require assertions')
    images = compiled, native
    source = SOURCE.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'],
            'Different pinned Delphi SysUtils source')
    native_entries = {at for candidates in idr.values() for at in candidates}
    for row in rows:
        start, end = row['va'], row['va'] + row['size']
        require(idr[row['original_symbol']] == {start}
                and not any(start < at < end for at in native_entries), 'Ambiguous SysUtils native owner')

    state = v.load('_new_sysutils_known_state', STATE)
    locale = v.load('_new_sysutils_known_layout', SYSLOCALE)
    names = {entry['symbol']: entry['address'] for entry in entries}
    idr_text = IDR.read_text()
    saved = (v.D/'experiments/fast-sysutils-138/native-identities.map').read_text()
    known, witnesses, _ = state.pin(compiled,native,names,index,v.s,source,saved)
    for evidence in witnesses:
        if evidence['native_initializer']==state.FORMAT_INIT:
            at = evidence['compiled_va']
            yield at, known[at], dict(kind='Paired LCType, default and typed store witness', evidence=evidence)

    spans, evidence = locale.pin(compiled,native,names,index,v.s,source,idr_text,FROZEN)
    location, = [row for row in spans if row['symbol']=='SysUtils.SysLocale']
    for label,offset in (('PriLangID',4),('FarEast',12)):
        yield location['rebuilt']+offset, location['native']+offset, dict(
            kind='Retained initialized TSysLocale field', field=label, witness=evidence[0])

    # Consecutive Delphi locale variables have the same typed layout in both images.
    currency_base = 0x424680, 0x8FF8A4
    settings = names['SysUtils.GetFormatSettings'], state.FORMAT_INIT
    strloc = names['SysUtils.GetLocaleStr'], 0x4105E4
    str_asg = names['System.@LStrAsg'], 0x405454
    concat = mapped[1,'system.@lstrcatn'], idr['system.@lstrcatn']
    for label,off,width,delta,selector,typ,opcode in FORMAT_FIELDS:
        require(f'  {label}: {typ};' in source, 'Unexpected SysUtils locale slot declaration')
        addresses = tuple(base+delta for base in currency_base)
        require(mapped[2,'sysutils.'+label.casefold()]=={addresses[0]}, 'Different locale data MAP slot')
        writers = []
        for i,(pe,owner,at) in enumerate(zip(images,settings,addresses)):
            require(v.image_bytes(pe,owner+off-1,1)==opcode and slot(pe,owner+off)==at,
                    'Different compiled locale variable destination')
            writable(pe,at,width)
            if selector is not None:
                prefix = v.image_bytes(pe,owner+off-48,48)
                loader = b'\xba'+selector.to_bytes(4,'little')+b'\x8b\xc3\xe8'
                pos = prefix.rfind(loader)
                require(pos>=0 and call(pe,owner+off-48+pos+7)==strloc[i],
                        'Locale selector does not feed the matched GetLocaleStr')
                if typ=='string':
                    require(call(pe,owner+off+4)==str_asg[i], 'Locale string destination lacks AnsiString assignment')
            else:
                require(v.image_bytes(pe,owner+off+4,5)==b'\xba\x04\x00\x00\x00' and
                        concat[i]=={call(pe,owner+off+9)}, 'Different four-term time format concatenation')
            writers.append(owner+off-1)
        yield *addresses,dict(kind='Typed locale writer and matched packed global layout',
                              symbol=label,width=width,selector=selector,writers=writers)

    months = names['SysUtils.GetMonthDayNames'],0x410694
    resource_modules = mapped[2,'sysinit.hinstance'], {0x8FD668}
    for label,dstfield,srcfield,count,delta,ca,va in CALENDAR_RESOURCES:
        require(f'  {label}: array[1..{count}] of string;' in source and
                f'  Def{label}: array[1..{count}] of Pointer' in source,
                'Different calendar destination or fallback array declaration')
        targets = tuple(b+delta for b in currency_base)
        require(mapped[2,'sysutils.'+label.casefold()]=={targets[0]} and
                mapped[2,'sysutils.def'+label.casefold()]=={ca}, 'Wrong Delphi calendar MAP slots')
        for pe,owner,dest,table in zip(images, months, targets, (ca,va)):
            require(slot(pe,owner+dstfield)==dest and slot(pe,owner+srcfield)==table,
                    'Different calendar initialization or fallback table')
            writable(pe,dest,4*count)
        texts = []
        for j in range(count):
            descriptors = [slot(pe,at+4*j) for pe,at in zip(images,(ca,va))]
            identities = [resource_string_identity(pe,descriptor) for pe,descriptor in zip(images,descriptors)]
            require(all(pair and modules=={pair[0]} for pair,modules in zip(identities,resource_modules))
                    and identities[0][1]==identities[1][1], 'Calendar fallback resource content differs')
            texts.append(identities[0][1])
        yield *targets,dict(kind='Typed initialized calendar name array',symbol=label,count=count)
        yield ca,va,dict(kind='Identical resource string arrays and paired module slots',
                         symbol='Def'+label,count=count,texts=texts)

    old_era = names['SysUtils.GetEraNamesAndYearOffsets'],0x41086C
    for label,offset in (('EnumEraNames',0x4F),('EnumEraYearOffsets',0x78)):
        callbacks = mapped[1,'sysutils.'+label.casefold()],idr['sysutils.'+label.casefold()]
        require(f'function {label}(' in source and ': Integer; stdcall;' in source,
                'Different era callback calling convention')
        result = []
        for pe,owner,entries in zip(images,old_era,callbacks):
            target=slot(pe,owner+offset)
            require(entries=={target} and
                    import_thunks(pe)(call(pe,owner+offset+4))==(b'kernel32.dll',b'EnumCalendarInfoA'),
                    'Different EnumCalendarInfoA callback')
            result.append(target)
        yield *result,dict(kind='Paired Windows era callback and stdcall procedure',symbol=label)

    for label,typ,delta in (('EraNames','string',0xD0),('EraYearOffsets','Integer',0xEC)):
        require('MaxEraCount = 7;' in source and f'  {label}: array [1..MaxEraCount] of {typ};' in source,
                'Different Japanese calendar array dimensions')
        targets = tuple(base+delta for base in currency_base)
        require(mapped[2,'sysutils.'+label.casefold()]=={targets[0]}, 'Wrong era array MAP storage')
        for pe,at in zip(images,targets):
            writable(pe,at,28)
        yield *targets,dict(kind='Typed era string or offset array storage',symbol=label,count=7)
        if label=='EraYearOffsets':
            for pe,owner,at in zip(images,old_era,targets):
                require(slot(pe,owner+0x5E)==at and
                        v.image_bytes(pe,owner+0x62,6)==b'\xc7\x00\xff\xff\xff\xff',
                        'Different era offset initialization loop')
            yield *(at-4 for at in targets),dict(kind='One-based integer array index bias',
                                                 symbol=label,element_width=4)

    literals = (('0',0x40D068,0x41236C),('m/d/yy',0x40D074,0x412378),('mmmm d, yyyy',0x40D084,0x412388),
                ('am',0x40D09C,0x4123A0),('pm',0x40D0A8,0x4123AC),('h',0x40D0B4,0x4123B8),
                ('hh',0x40D0C0,0x4123C4),(' AMPM',0x40D0CC,0x4123D0),('AMPM ',0x40D0DC,0x4123E0),
                (':mm',0x40D0EC,0x4123F0),(':mm:ss',0x40D0F8,0x4123FC),('1',0x40B6C8,0x410918))
    for text,ca,va in literals:
        expected = b'\xff'*4 + len(text).to_bytes(4,'little') + text.encode('ascii') + b'\0'
        require(f"'{text}'" in source and
                all(ansi_literal(pe,at)==expected for pe,at in zip(images,(ca,va))),
                'Different SysUtils AnsiString literal')
        yield ca,va,dict(kind='Identical compiled Delphi AnsiString record', text=text)

    western = 0x423314,0x8F2A34
    mask = v.image_bytes(compiled,western[0],4)
    require('TLangGroups = set of TLangGroup;' in source and
            mapped[2,'sysutils.westerngroups']=={western[0]} and
            all(v.image_bytes(pe,at,4)==mask and not has_relocation(pe,at,4)
                for pe,at in zip(images,western)), 'Different Western language group bitset')
    yield *western,dict(kind='Identical native Western locale bitset',mask=mask.hex())
