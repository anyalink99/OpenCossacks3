"""Bind the named TFileStream and its non-rights constructor overload."""
from pathlib import Path

from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from trial import require, v


CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
INPUTS = Path(__file__).resolve(), CLASSES


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    cv, nv = v.s.class_identity(compiled, native, 'TFileStream')
    stream = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(stream and stream['compiled_class']['name'] == stream['native_class']['name'] == 'TFileStream' and
            stream['compiled_class']['instance_size'] == stream['native_class']['instance_size'] == 8,
            'TFileStream class and layout differ')
    yield cv - 76, nv - 76, stream

    classes = CLASSES.read_text(encoding='latin1')
    wrapper = 'constructor TFileStream.Create(const FileName: string; Mode: Word);'
    worker = 'constructor TFileStream.Create(const FileName: string; Mode: Word; Rights: Cardinal);'
    require(wrapper + '\nbegin' in classes and 'Create(Filename, Mode, 0);' in classes and worker in classes,
            'TFileStream constructor overload declarations differ')
    ca, target = sorted(mapped[1, 'classes.tfilestream.create'])
    va, existing = sorted(idr['classes.tfilestream.create'])
    require((va, existing) == (0x42817C, 0x4281C0) and
            index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + 66)] and
            index['ranges'][str(existing)]['chunks'][0]['start'] == existing,
            'Native stream constructor owners differ')
    refs = {**pairs, target: existing}
    for symbol, addr in (('system.@classcreate', 0x4048EC), ('system.@afterconstruction', 0x404944)):
        entry, = mapped[1, symbol]
        require(idr[symbol] == {addr}, 'Unverified Delphi constructor runtime ' + symbol)
        refs[entry] = addr
    left = v.image_bytes(compiled, ca, 66)
    right = v.image_bytes(native, va, 66)
    params = bytes.fromhex('668b4508506a0033d28bc6')
    require(left[0x15:0x20] == right[0x15:0x20] == params,
            'Constructor wrapper does not pass Mode with zero Windows rights')
    for raw, start in ((left, ca), (right, va)):
        segment_uses = [ins for ins in v.decode(raw, start)
                        if any(op.type == X86_OP_MEM and op.mem.segment == X86_REG_FS for op in ins.operands)]
        use, = segment_uses
        require(use.address - start == 0x30 and bytes(use.bytes) == bytes.fromhex('648f0500000000'),
                'Constructor wrapper does not restore the Delphi FS exception registration')
    patches = v.prove_body(left, ca, compiled, right, va, native, refs)
    require({row['native_target'] for row in patches if row['evidence'] == 'pinned_symbol_binding'} ==
            {0x4048EC, 0x404944, existing}, 'Unexpected call in TFileStream constructor')
    yield ca, va, dict(kind='Complete TFileStream wrapper and rights overload', declarations=[wrapper, worker],
                      constructor_unlink_offset=0x30, patches=patches,
                      native_sha256=v.sha(right), compiled_sha256=v.sha(left))
