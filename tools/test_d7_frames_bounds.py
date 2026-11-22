"""d7_frames_bounds admits FS instructions only inside complete paired Delphi 7 finally frames."""
from pathlib import Path
import struct
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from address_link import LinkFailure
import d7_frames_bounds as fb

START, RUNTIME = 0x1000, 0x404D1C


def body(reg=0, zero=0, popped=2, runtime=RUNTIME, unlinks=1, cleanup_delta=0):
    """push ebp; mov ebp,esp; <registration>; nop; <unlink>; ret(cleanup); <handler>; pop ebp; ret"""
    raw = bytearray(b'\x55\x8b\xec')
    off = len(raw)
    raw += bytes([0x33, 0xC0 | reg << 3 | reg, 0x55, 0x68]) + b'\0\0\0\0'
    raw += bytes([0x64, 0xFF, 0x30 | reg, 0x64, 0x89, 0x20 | reg]) + b'\x90'
    positions = []
    for _ in range(unlinks):
        positions.append(len(raw))
        raw += bytes([0x33, 0xC0 | zero << 3 | zero, 0x58 + popped, 0x59, 0x59, 0x64, 0x89, popped << 3 | zero, 0x68]) + b'\0\0\0\0'
    cleanup = len(raw)
    raw += b'\xc3'
    handler = len(raw)
    raw += b'\xe9' + struct.pack('<i', runtime - (START + handler + 5))
    raw += b'\xeb' + struct.pack('<b', cleanup + cleanup_delta - (handler + 7))
    raw += b'\x5d\xc3'
    struct.pack_into('<I', raw, off + 4, START + handler)
    for u in positions:
        struct.pack_into('<I', raw, u + 9, START + handler + 7)
    relocations = {START + off + 4: 3, **{START + u + 9: 3 for u in positions}}
    return bytes(raw), relocations


def recognize(raw, relocations, runtimes=(RUNTIME,)):
    return fb.recognize(raw, START, START + len(raw), relocations, set(runtimes))


class FrameRecognition(unittest.TestCase):
    def test_canonical_frame(self):
        frames, allowed = recognize(*body())
        self.assertEqual(len(frames), 1)
        self.assertEqual(frames[0]['register'], 'eax')
        self.assertEqual(sorted(allowed.values()), ['install', 'push_previous', 'unlink'])

    def test_registration_register_and_unlink_register_may_differ(self):
        frames, _ = recognize(*body(reg=2, zero=0))
        self.assertEqual(frames[0]['register'], 'edx')

    def assertRefused(self, raw, relocations, reason, runtimes=(RUNTIME,)):
        with self.assertRaises(LinkFailure) as error:
            recognize(raw, relocations, runtimes)
        self.assertIn('frames_' + reason, str(error.exception))

    def test_unrelocated_handler_is_refused(self):
        raw, relocations = body()
        relocations = {k: v for k, v in relocations.items() if k != START + 3 + 4}
        self.assertRefused(raw, relocations, 'registration_target')

    def test_non_finally_runtime_is_refused(self):
        raw, relocations = body(runtime=0x404E00)
        self.assertRefused(raw, relocations, 'handler_runtime_not_finally')

    def test_missing_or_duplicate_unlink_is_refused(self):
        self.assertRefused(*body(unlinks=0), 'unlink_count')
        self.assertRefused(*body(unlinks=2), 'unlink_count')

    def test_cleanup_must_follow_the_unlink(self):
        self.assertRefused(*body(cleanup_delta=-1), 'unlink_or_cleanup_target')

    def test_unrelocated_continuation_is_refused(self):
        raw, relocations = body()
        relocations = {k: v for k, v in relocations.items() if k == START + 3 + 4}
        self.assertRefused(raw, relocations, 'unlink_or_cleanup_target')

    def test_unlink_with_wrong_register_pair_is_not_an_unlink(self):
        raw, relocations = body()
        changed = bytearray(raw)
        position = raw.index(bytes([0x64, 0x89, 0x10]))
        changed[position + 2] = 0x18   # mov fs:[eax], ebx while edx was popped
        self.assertRefused(bytes(changed), relocations, 'unlink_count')

    def test_no_registration_means_no_admitted_fs(self):
        frames, allowed = recognize(b'\x55\x8b\xec\x64\x89\x20\x5d\xc3', {})
        self.assertEqual((frames, allowed), ([], {}))



class NativeImage(unittest.TestCase):
    """Real pinned-image bodies; skipped when the materialized game image is absent."""

    @classmethod
    def setUpClass(cls):
        image = ROOT / 'decomp/game/cossacks.exe'
        if not image.is_file():
            raise unittest.SkipTest('pinned game image is not materialized')
        from recovery_compile_group import base
        cls.native = base.engine.load_image()

    def test_edx_registered_finally_with_tail_past_index(self):
        code, _, shape = fb.bounded(self.native, 0x41F608, 0x41F674, (RUNTIME,))
        self.assertEqual(len(code), 105)
        self.assertEqual([f['register'] for f in shape['frames']], ['edx'])

    def test_constructor_frame_removal(self):
        code, _, shape = fb.bounded(self.native, 0x4CD008, 0x4CD008 + 73, (RUNTIME,))
        self.assertEqual((len(code), shape['frames'], len(shape['constructor_pops'])), (73, [], 1))

    def test_bound_cutting_the_handler_is_refused(self):
        with self.assertRaises(LinkFailure):
            fb.bounded(self.native, 0x41F608, 0x41F663, (RUNTIME,))

    def test_wrong_finally_runtime_is_refused(self):
        with self.assertRaises(LinkFailure):
            fb.bounded(self.native, 0x41F608, 0x41F674, (0x404A68,))


if __name__ == '__main__':
    unittest.main()
