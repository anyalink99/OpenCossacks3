"""Check the exact Delphi trap constructor and shared Unicode creation predicate."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from trial import read, require, v


BASE = Path(__file__).resolve().parents[1]
CALLBACKS = BASE/'tnt-win32-procedures-20261119'
win32 = v.load('_tnt_constructor_callback_witness', CALLBACKS/'win32_roles.py')
prior = win32.prior
NOTIFICATION = BASE/'vcl-notification-callers-20261119/definitions.py'
notify = v.load('_tnt_constructor_notification_witness', NOTIFICATION)
INPUTS = (Path(__file__).resolve(), CALLBACKS/'win32_roles.py', CALLBACKS/'proof.json',
          NOTIFICATION, notify.NOTIFICATION_PROOF, *win32.INPUTS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from win32.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    yield notify.notification(compiled, native, mapped, idr, map_text, pairs)
    cv, nv = v.s.class_identity(compiled, native, 'TWinControl')
    clazz = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(clazz and nv - 76 == 0x487898 and
            clazz['compiled_class']['instance_size'] == clazz['native_class']['instance_size'],
            'TWinControl constructor cast differs')
    yield cv - 76, nv - 76, clazz

    main, = mapped[1, 'controls.twincontrol.mainwndproc']
    require(idr['controls.twincontrol.mainwndproc'] == {0x48FAE0}, 'Native control main procedure identity differs')
    yield main, 0x48FAE0, dict(kind='Unique Delphi TWinControl.MainWndProc and native IDR owner')

    creation, = mapped[2, 'tntcontrols.unicodecreationcontrol']
    window = read(win32.WINDOW/'proof.json')
    creator, = [row for row in window['functions'] if row['va'] == 0x8E3A88]
    require(any(field['offset'] == 0xE6 and field['native_target'] == 0x8FB960 for field in creator['patches']),
            'Incoming Unicode control storage differs')
    yield creation, 0x8FB960, dict(kind='Accepted store and clear of the Unicode creation reference')


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    if item['va'] != 0x8E3078:
        return prior.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    va, size = item['va'], item['size']
    end = va + size
    require(size == 130 and end <= item['native_bound'] and ca + size <= bounds[ca]['upper_bound'] and
            index['ranges'][str(va)]['chunks'] == [dict(start=va, end=end)],
            'TNT class constructor bound differs')
    require(not any(c['start'] < end and c['end'] > va for key, other in index['ranges'].items()
                    if int(key) != va for c in other['chunks']), 'TNT class constructor overlaps a native owner')
    code = v.image_bytes(compiled, ca, size)
    raw = v.image_bytes(native, va, size)
    for body, address in ((code, ca), (raw, va)):
        instructions = v.decode(body, address)
        use, = [instruction for instruction in instructions if any(
            operand.type == X86_OP_MEM and operand.mem.segment for operand in instruction.operands)]
        memory, = [operand.mem for operand in use.operands if operand.type == X86_OP_MEM]
        require(use.address == address + 0x72 and memory.segment == X86_REG_FS and
                bytes(use.bytes) == bytes.fromhex('648f0500000000') and body[-1:] == b'\xc3',
                'Delphi constructor exception registration restore differs')
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
    row = dict(symbol=item['symbol'], name=item['symbol'].partition('.')[2], map_symbol=item['symbol'],
               va=va, compiled_va=ca, size=size, indexed_bytes=size, outside_index_bytes=0,
               native_chunks=item['native_chunks'], profile='ordinary', status='full_pascal_exact',
               code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
               constructor_unlink_offset=0x72, patches=patches, compiled_finally_handlers=[],
               instruction_sizes=[ins.size for ins in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'TNT class constructor replay differs')
    return row
