"""Synthetic contract checks only. Does not execute generated native code."""
import base64
import copy
import ctypes
import json
import unittest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import wire


def encoded(raw):
    return base64.b64encode(raw).decode('ascii')


def source(raw):
    return dict(encoding='utf-8', sha256=wire.digest(raw), content_b64=encoded(raw))


def examples():
    raw = b'x := y;\r\n'
    source_map = dict(schema_version=1, kind='source_map', map_id='map-example-1',
        files=[dict(file_id='file-1', path='scripts/example.script', origin='synthetic-fixture', **source(raw))],
        merged=source(raw),
        segments=[dict(merged_start=0, merged_end=len(raw), file_id='file-1', source_start=0,
                       source_end=len(raw), precision='exact', reason='')],
        locations=[dict(location_id='loc-1', file_id='file-1', source_start=0, source_end=7,
                        precision='exact', reason='')])
    code = bytes.fromhex('8b00c3')
    generation = dict(schema_version=1, kind='generation', session_id='session-example-1',
        build_sha256='1' * 64, generation_id='generation-example-1', program_name='example',
        source_map_id=source_map['map_id'], base_address=0x10000000, allocation_size=4096,
        code_size=len(code), code_sha256=wire.digest(code), code_b64=encoded(code),
        registered_seq=1, retired_seq=None,
        spans=[dict(start=0, end=2, function_name='Example', location_id='loc-1', precision='exact', reason=''),
               dict(start=2, end=3, function_name='Example', location_id=None, precision='unknown', reason='epilogue')])
    registers = dict.fromkeys(wire.REGISTERS, 0)
    registers.update(eip=generation['base_address'], esp=0x20000000)
    fault = dict(schema_version=1, kind='fault_event', session_id=generation['session_id'],
        build_sha256=generation['build_sha256'], event_id='fault-example-1', thread_id=1, sequence=2,
        exception=dict(code=0xc0000005, flags=0, address=registers['eip'], parameters=[0, 0]),
        registers=registers, context_b64='', stack_address=registers['esp'], stack_b64='', modules=[],
        generation_ids=[generation['generation_id']],
        frames=[dict(pc=registers['eip'], pc_kind='fault', method='context',
                     generation_id=generation['generation_id'], module_id=None)],
        last_observed=[], capture_status='partial', notes=['Synthetic fixture: no OS CONTEXT or stack capture'])
    return source_map, generation, fault


class Contracts(unittest.TestCase):
    def setUp(self):
        self.s, self.g, self.f = examples()

    def reject(self, obj, edit, validator=wire.validate):
        changed = copy.deepcopy(obj)
        edit(changed)
        with self.assertRaises(wire.ContractError):
            validator(changed)

    def test_packets_roundtrip_and_cross_reference(self):
        for obj in (self.s, self.g, self.f):
            self.assertEqual(obj, wire.loads(wire.canonical(obj)))
        wire.validate_generation(self.g, self.s)

    def test_exact_bytes_and_hashes(self):
        self.reject(self.s, lambda x: x['merged'].update(sha256='0' * 64))
        self.reject(self.s, lambda x: x['segments'][0].update(source_start=1))
        self.reject(self.g, lambda x: x.update(code_sha256='0' * 64))
        self.reject(self.g, lambda x: x.update(code_size=2))

    def test_partition_and_unknown_code(self):
        self.reject(self.s, lambda x: x['segments'][0].update(merged_start=1))
        self.reject(self.s, lambda x: x['segments'][0].update(merged_end=2))
        self.reject(self.g, lambda x: x['spans'][1].update(start=1))
        self.reject(self.g, lambda x: x['spans'][1].update(precision='exact'))
        self.g['spans'] = self.g['spans'][:1]  # Unmapped tail is legal, not guessed.
        wire.validate_generation(self.g, self.s)

    def test_uint_and_address_lifetime_limits(self):
        for value in (-1, True, 1.0, 1 << 32):
            self.reject(self.g, lambda x, v=value: x.update(base_address=v))
        self.reject(self.g, lambda x: x.update(base_address=0xfffffff0))
        self.reject(self.g, lambda x: x.update(allocation_size=0))
        self.reject(self.g, lambda x: x.update(retired_seq=1))

    def test_source_and_snapshot_references(self):
        self.reject(self.s, lambda x: x['locations'][0].update(file_id='absent'))
        self.reject(self.s, lambda x: x['files'].append(copy.deepcopy(x['files'][0])))
        self.reject(self.g, lambda x: x.update(source_map_id='other'), lambda x: wire.validate_generation(x, self.s))
        self.reject(self.g, lambda x: x['spans'][0].update(location_id='missing'), lambda x: wire.validate_generation(x, self.s))
        self.reject(self.f, lambda x: x['frames'][0].update(generation_id='missing'))

    def test_source_coordinates(self):
        raw = '\u00e9\r\nb\nc\rd'.encode('utf-8')
        for offset, expected in [(0, (1, 0)), (2, (1, 2)), (4, (2, 0)), (6, (3, 0)), (8, (4, 0)), (9, (4, 1))]:
            self.assertEqual(expected, wire.byte_position(raw, offset))
        with self.assertRaises(wire.ContractError):
            wire.byte_position(raw, len(raw) + 1)

    def test_synthetic_and_anchor_are_not_exact(self):
        segment = self.s['segments'][0]
        segment.update(file_id=None, source_start=None, source_end=None, precision='synthetic', reason='generated header')
        wire.validate_source_map(self.s)
        self.reject(self.s, lambda x: x['segments'][0].update(precision='exact'))
        self.reject(self.s, lambda x: x['segments'][0].update(reason=''))

    def test_versions_duplicate_keys_nonfinite_and_bad_encoding(self):
        self.reject(self.s, lambda x: x.update(schema_version=2))
        self.reject(self.s, lambda x: x.update(unplanned_field=1))
        self.reject(self.s, lambda x: x['merged'].update(content_b64='%%%'))
        self.reject(self.s, lambda x: x['merged'].update(encoding='utf-16'))
        for payload in ('{"kind":"source_map","kind":"generation"}', '{"x":NaN}'):
            with self.assertRaises(wire.ContractError):
                wire.loads(payload)

    def test_module_overlap_and_access_parameters_preserved(self):
        module = dict(module_id='m1', path='engine.exe', sha256='2' * 64, base_address=0x400000, image_size=0x1000)
        self.f['modules'] = [module, dict(module, module_id='m2')]
        with self.assertRaises(wire.ContractError):
            wire.validate_fault(self.f)
        self.f['modules'] = []
        self.f['exception']['parameters'] = [8, 0x1234]
        self.assertEqual(8, wire.loads(wire.canonical(self.f))['exception']['parameters'][0])

    def test_x86_descriptor_layout(self):
        class Descriptor(ctypes.LittleEndianStructure):
            _pack_ = 1
            _fields_ = [(name, ctypes.c_uint32) for name in (
                'Size', 'Version', 'ThreadId', 'ExceptionCode', 'ExceptionFlags', 'ExceptionAddress', 'ParameterCount')]
            _fields_ += [('Parameters', ctypes.c_uint32 * 15)]
            _fields_ += [(name, ctypes.c_uint32) for name in (
                'ContextData', 'ContextSize', 'StackAddress', 'StackData', 'StackSize', 'SequenceLo', 'SequenceHi')]
        self.assertEqual(116, ctypes.sizeof(Descriptor))
        self.assertEqual(88, Descriptor.ContextData.offset)
        self.assertEqual(112, Descriptor.SequenceHi.offset)


if __name__ == '__main__':
    if sys.argv[1:] == ['--examples']:
        print(json.dumps(list(examples()), ensure_ascii=False, indent=2))
    else:
        unittest.main()
