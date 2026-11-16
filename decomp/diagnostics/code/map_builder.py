"""Host reference for final-pass maps and immutable generation snapshots.

This is not a live-game hook or a crash-handler-safe native registry.
"""
import base64
import copy
import threading

from decomp.diagnostics.contracts import wire


class MapBuilder:
    def __init__(self, source_map, *, session_id, build_sha256, generation_id, program_name):
        wire.validate_source_map(source_map)
        self.source_map = copy.deepcopy(source_map)
        self.identity = dict(session_id=wire.text(session_id), build_sha256=wire.sha(build_sha256),
                             generation_id=wire.text(generation_id), program_name=wire.text(program_name))
        self.locations = {r['location_id']: r for r in source_map['locations']}
        self.origins = {}
        self.final_commands = []
        self.final_ids = set()
        self.encoded = []
        self.position = 0
        self.state = 'collecting'

    def origin(self, command_id, function_name, location_id=None, *, precision='unknown', reason=''):
        wire.check(self.state == 'collecting', 'Origins must precede final encoding')
        wire.text(command_id); wire.text(function_name)
        wire.check(command_id not in self.origins, 'Duplicate logical command ID')
        wire.check(precision in ('exact', 'anchor', 'unknown'), 'Invalid origin precision')
        if location_id is None:
            wire.check(precision == 'unknown', 'Unmapped command cannot be exact')
            wire.text(reason)
        else:
            wire.check(location_id in self.locations and precision != 'unknown', 'Unknown source location')
            if self.locations[location_id]['precision'] == 'anchor':
                wire.check(precision == 'anchor', 'Cannot promote an approximate source location')
            if precision == 'anchor':
                wire.text(reason)
        self.origins[command_id] = dict(function_name=function_name, location_id=location_id,
                                       precision=precision, reason=reason)

    def append_final(self, final_id, *, origin_id=None, function_name=None, generated_reason=None):
        wire.check(self.state == 'collecting', 'Final order is fixed once encoding begins')
        wire.text(final_id)
        wire.check(final_id not in self.final_ids, 'Duplicate final command ID')
        if origin_id is None:
            origin = dict(function_name=wire.text(function_name), location_id=None,
                          precision='unknown', reason=wire.text(generated_reason))
        else:
            wire.check(origin_id in self.origins, 'Missing logical command origin')
            wire.check(generated_reason is None and function_name is None, 'Ambiguous final origin')
            origin = copy.deepcopy(self.origins[origin_id])
        self.final_commands.append((final_id, origin))
        self.final_ids.add(final_id)

    def record_encoding(self, final_id, start, end):
        wire.check(self.state in ('collecting', 'encoding'), 'Builder is not writable')
        wire.uint(start); wire.uint(end)
        index = len(self.encoded)
        wire.check(index < len(self.final_commands) and self.final_commands[index][0] == final_id,
                   'Encoding must follow final flattened command order')
        wire.check(start == self.position and start <= end, 'Unexpected final encoder Position')
        self.state = 'encoding'
        self.encoded.append((start, end))
        self.position = end

    def abort(self, reason):
        wire.check(self.state != 'sealed', 'Cannot abort an already sealed generation')
        self.state = 'aborted'
        self.abort_reason = wire.text(reason)

    def seal(self, relocated_code, *, base_address, allocation_size, registered_seq):
        wire.check(self.state in ('collecting', 'encoding'), 'Builder is not sealable')
        wire.check(isinstance(relocated_code, bytes), 'Supply an owned final byte snapshot')
        wire.check(len(self.encoded) == len(self.final_commands), 'Final commands are missing encoding results')
        wire.check(self.position == len(relocated_code), 'Position differs from final code bytes')
        spans = [dict(start=lo, end=hi, **origin)
                 for (_, origin), (lo, hi) in zip(self.final_commands, self.encoded) if lo != hi]
        generation = dict(schema_version=1, kind='generation', **self.identity,
                          source_map_id=self.source_map['map_id'], base_address=base_address,
                          allocation_size=allocation_size, code_size=self.position,
                          code_sha256=wire.digest(relocated_code),
                          code_b64=base64.b64encode(relocated_code).decode('ascii'),
                          registered_seq=registered_seq, retired_seq=None, spans=spans)
        wire.validate_generation(generation, self.source_map)
        self.state = 'sealed'
        return generation


class GenerationRegistry:
    """Normal host-side synchronization only; native C capture must use a safe snapshot protocol."""
    def __init__(self, session_id, build_sha256):
        self.session_id, self.build_sha256 = wire.text(session_id), wire.sha(build_sha256)
        self._sources, self._generations = {}, {}
        self._sequence = -1
        self._lock = threading.RLock()

    def register_source(self, source_map):
        wire.validate_source_map(source_map)
        item = copy.deepcopy(source_map)
        with self._lock:
            previous = self._sources.get(item['map_id'])
            wire.check(previous is None or previous == item, 'Source ID reused with different content')
            self._sources[item['map_id']] = item

    def register(self, generation):
        item = copy.deepcopy(generation)
        wire.validate_generation(item)
        with self._lock:
            wire.check(item['session_id'] == self.session_id and item['build_sha256'] == self.build_sha256,
                       'Wrong build or session')
            wire.check(item['source_map_id'] in self._sources, 'Source map is not registered')
            wire.validate_generation(item, self._sources[item['source_map_id']])
            previous = self._generations.get(item['generation_id'])
            if previous is not None:
                wire.check(previous == item, 'Generation ID reused or modified')
                return
            wire.check(item['retired_seq'] is None, 'Register live generations before retirement')
            sequence = item['registered_seq']
            wire.check(sequence > self._sequence, 'Registration sequence is not monotonic')
            lo, hi = item['base_address'], item['base_address'] + item['allocation_size']
            for other in self._generations.values():
                if other['retired_seq'] is None:
                    a, b = other['base_address'], other['base_address'] + other['allocation_size']
                    wire.check(not (lo < b and a < hi), 'Live allocations overlap')
            self._generations[item['generation_id']] = item
            self._sequence = sequence

    def retire(self, generation_id, sequence):
        wire.uint(sequence, 1 << 64)
        with self._lock:
            wire.check(generation_id in self._generations, 'Unknown generation')
            previous = self._generations[generation_id]
            if previous['retired_seq'] is not None:
                wire.check(previous['retired_seq'] == sequence, 'Conflicting retirement')
                return
            wire.check(sequence > self._sequence, 'Retirement sequence is not monotonic')
            updated = copy.deepcopy(previous)
            updated['retired_seq'] = sequence
            wire.validate_generation(updated, self._sources[updated['source_map_id']])
            self._generations[generation_id] = updated
            self._sequence = sequence

    def snapshot(self, sequence):
        wire.uint(sequence, 1 << 64)
        with self._lock:
            generations = [copy.deepcopy(g) for g in self._generations.values()
                           if g['registered_seq'] <= sequence
                           and (g['retired_seq'] is None or sequence < g['retired_seq'])]
            maps = sorted({g['source_map_id'] for g in generations})
            return dict(session_id=self.session_id, build_sha256=self.build_sha256, sequence=sequence,
                        generations=generations, source_maps=[copy.deepcopy(self._sources[k]) for k in maps])
