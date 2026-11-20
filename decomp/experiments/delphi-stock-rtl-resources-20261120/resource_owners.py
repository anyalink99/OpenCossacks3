"""Bind retained Delphi thread state and the locale slot used to format time."""
from pathlib import Path

from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
RTL = v.D/'recovered/pascal-fast-rtl-123'
LOCALE = EXP/'sysutils-locale-settings-20261120/locale_settings.py'
LOCALE_PROOF = LOCALE.with_name('proof.json')
THREAD_PROOF = EXP/'classes-threads-and-global-components-20261120/proof.json'
locale = v.load('_stock_resources_locale', LOCALE)
INPUTS = (Path(__file__).resolve(), RTL/'SysUtils.pas', RTL/'Classes.pas',
          LOCALE, LOCALE_PROOF, THREAD_PROOF, *locale.INPUTS)


def verify_origin(carrier):
    require(read(carrier/'upstream.json')==read(HERE/'origin.json')=={'sources':{}},
            'The resource fixture must use the pinned existing source files')


def thread_count(compiled, native, mapped, idr):
    source = (RTL/'Classes.pas').read_text(encoding='latin1')
    require('ThreadCount: Integer;' in source and 'InterlockedIncrement(ThreadCount);' in source
            and 'InterlockedDecrement(ThreadCount);' in source, 'Changed thread count source ownership')
    addresses = (0x41B87C, 0x8FFD40)
    entries = (0x4191E4, 0x42DC44)
    require(mapped[2,'classes.threadcount']=={addresses[0]}
            and mapped[1,'classes.removethread']=={entries[0]} and idr['classes.removethread']=={entries[1]},
            'Different thread count or decrement routine')
    cthunk, nthunk = (locale.call(pe,at+5) for pe,at in zip((compiled,native),entries))
    prior, = [row for row in read(THREAD_PROOF)['functions'] if row['va']==entries[1]]
    require(prior['symbol']=='Classes.RemoveThread' and prior['size']==11,
            'Missing accepted thread-count decrement proof')
    for pe, at, slot, thunk in zip((compiled,native),entries,addresses,(cthunk,nthunk)):
        require(locale.slot(pe,at+1)==slot and v.image_bytes(pe,at,1)==b'\x68'
                and import_thunks(pe)(thunk)==(b'kernel32.dll',b'InterlockedDecrement'),
                'Different Win32 counter ABI or storage')
        locale.writable(pe,slot,4)
    left, right = (v.image_bytes(pe,at,11) for pe,at in zip((compiled,native),entries))
    require(v.sha(right)==prior['native_sha256'], 'Changed accepted decrement body')
    v.prove_body(left,entries[0],compiled,right,entries[1],native,
                 {cthunk:nthunk, addresses[0]:addresses[1]})
    yield *addresses, dict(kind='Paired Integer counter verified against the accepted atomic decrement',
                           width=4, native_decrement=entries[1])


def time_format(compiled, native, mapped, idr):
    src = (RTL/'SysUtils.pas').read_text(encoding='latin1')
    require('DateTimeToString(Result, LongTimeFormat, DateTime);' in src
            and "LongTimeFormat := TimePrefix + HourFormat + ':mm:ss' + TimePostfix;" in src
            and 'LongTimeFormat: string;' in src, 'Changed Pascal time formatting roles')
    addresses = (0x41B6A4, 0x8FF8C8)
    writers = (0x40B328, 0x41208C)
    functions = (0x409310, 0x40FC6C)
    require(mapped[1,'sysutils.getformatsettings']=={writers[0]}
            and idr['sysutils.getformatsettings']=={writers[1]}
            and mapped[2,'sysutils.longtimeformat']=={addresses[0]}
            and mapped[1,'sysutils.timetostr']=={functions[0]}
            and idr['sysutils.datetostr']=={functions[1]}, 'Changed current or historical locale identity')
    proof = read(LOCALE_PROOF)
    init, = [row for row in proof['functions'] if row['va']==writers[1]]
    proof_binding, = [row for row in proof['bindings'].values() if row.get('symbol')=='LongTimeFormat']
    require(v.sha(v.image_bytes(native,writers[1],init['size']))==init['native_sha256']
            and proof_binding['writers'][1]==writers[1]+0x28E and proof_binding['width']==4,
            'Changed accepted native LongTimeFormat producer')
    short_slot = locale.slot(native,writers[1]+0x125)
    require(short_slot!=addresses[1] and short_slot==0x8FF8B0, 'Date and time formats must be distinct')
    for pe, writer, at, cell in zip((compiled,native),writers,functions,addresses):
        locale.writable(pe,cell,4)
        require(v.image_bytes(pe,writer+0x28E,1)==b'\xb8'
                and locale.slot(pe,writer+0x28F)==cell and locale.slot(pe,at+0xB)==cell
                and v.image_bytes(pe,writer+0x293,6)==b'\xba\x04\0\0\0\xe8',
                'Different long time format initializer or named consumer')
    require(locale.call(compiled,writers[0]+0x298) in mapped[1,'system.@lstrcatn'],
            'Time format writer does not concatenate the four Pascal components')
    yield *addresses, dict(kind='Paired proved LongTimeFormat storage; the native IDR DateToStr label is an alias',
                           native_writer=writers[1]+0x28E, native_short_date_format=short_slot,
                           prior_proof=LOCALE_PROOF.relative_to(v.D).as_posix())


def stock_bindings(compiled, native, mapped, idr, rows, map_text, pairs):
    labels = {row['symbol'] for row in rows}
    if 'Classes.AddThread' in labels:
        yield from thread_count(compiled,native,mapped,idr)
    if 'SysUtils.TimeToStr' in labels:
        yield from time_format(compiled,native,mapped,idr)
