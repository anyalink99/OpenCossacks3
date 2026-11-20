"""Identify the typed TThread error, table and synchronization boundaries."""
import struct

THREADS = 'decomp/experiments/classes-threads-and-global-components-20261120/proof.json'
PRIORITY = 'decomp/experiments/delphi-stock-rtl-properties-20261120/proof.json'
CHECKS = 'decomp/experiments/rtl-core-20261116/proof.json'
SYNC = 'Classes.TThread.Synchronize'


def verified_native_witness(helper, root, native, ledger, path, symbol, va=None):
    rows = helper.read(root / path)['functions']
    witness, = (row for row in rows if row['symbol'] == symbol and (va is None or row['va'] == va))
    start, size = witness['va'], witness['size']
    owner, = (row for row in ledger if row['va'] == start and path in row['proof_sources'])
    helper.require(owner['ranges'] == [[start, start + size]]
                   and helper.v.sha(helper.v.image_bytes(native, start, size)) == witness['native_sha256'],
                   'Native witness changed: ' + symbol)
    return witness


def sync_overloads(helper, home, compiled, native, text, mapped, idr, index, root, ledger):
    key = SYNC.casefold()
    short_signature = 'procedure TThread.Synchronize(Method: TThreadMethod);'
    long_signature = 'class procedure TThread.Synchronize(ASyncRec: PSynchronizeRecord);'
    overloads = {}
    for address in mapped[1, key]:
        src = helper.source_check.source_owner(home / helper.CARRIER, SYNC, text, compiled, address, 37)
        overloads[src['declaration'].splitlines()[0]] = address
    helper.require(set(overloads) == {short_signature, long_signature}, 'Synchronization overloads changed in the MAP')
    witness = verified_native_witness(helper, root, native, ledger, THREADS, 'Classes.TThread.DoTerminate')
    short_va, = {p['native_target'] for p in witness['patches'] if p['relative'] and p['native_target'] in idr[key]}
    long_va, = idr[key] - {short_va}
    helper.require((short_va, long_va) == (0x42E240, 0x42E100) and
                   [chunk['end'] - chunk['start'] for chunk in index['ranges'][str(long_va)]['chunks']] == [229, 5],
                   'Native synchronization overloads changed')
    return overloads[short_signature], (overloads[long_signature], long_va,
            dict(symbol=SYNC, declaration=long_signature, short_native=short_va, witness=THREADS))


def priority_bindings(helper, root, native, compiled, mapped, idr, ledger):
    from address_link import relocation_types
    v = helper.v
    name = 'Classes.TThread.CheckThreadError'
    integer, boolean = sorted(mapped[1, name.casefold()])
    nint, nbool = sorted(idr[name.casefold()])
    helper.require((nint, nbool) == (0x42DFDC, 0x42E058), 'Different native TThread.CheckThreadError overloads')
    check = verified_native_witness(helper, root, native, ledger, CHECKS, name, nbool)
    ca = boolean
    va = nbool
    code, raw = v.image_bytes(compiled, ca, 23), v.image_bytes(native, va, 23)
    helper.require(check['size'] == 23, 'Unexpected Boolean error body size')
    imports = []
    for pe, at, body in [(compiled, ca, code), (native, va, raw)]:
        candidates = [i.operands[0].imm for i in v.decode(body, at) if i.mnemonic == 'call'
                      and helper.import_thunks(pe)(i.operands[0].imm) == (b'kernel32.dll', b'GetLastError')]
        api, = candidates
        imports.append(api)
    patches = v.prove_body(code, ca, compiled, raw, va, native, {integer: nint, imports[0]: imports[1]})
    yield ca, va, dict(symbol=name, declaration='procedure TThread.CheckThreadError(Success: Boolean);',
                       witness=CHECKS, compiled_body=code.hex(), native_body=raw.hex(), patches=patches)

    setter = verified_native_witness(helper, root, native, ledger, PRIORITY, 'Classes.TThread.SetPriority')
    recorded = helper.read(root / PRIORITY)['bindings']
    native_table, = {p['native_target'] for p in setter['patches']
                     if recorded.get(str(p['compiled_target']), {}).get('symbol') == 'TThreadPriority table'}
    table, = mapped[2, 'classes.priorities']
    values = (-15, -2, -1, 0, 1, 2, 15)
    value = struct.pack('<7i', *values)
    for pe, at in [(compiled, table), (native, native_table)]:
        helper.require(v.image_bytes(pe, at, len(value)) == value
                       and not any(at <= r < at + len(value) for r in relocation_types(pe)),
                       'Different signed TThreadPriority table')
    yield table, native_table, dict(symbol='Classes.Priorities', declaration='array[TThreadPriority] of Integer',
                                    values=list(values), witness=PRIORITY)
