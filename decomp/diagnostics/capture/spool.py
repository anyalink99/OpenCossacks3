"""Normal-path report persistence and explicit exception correlation.

This Python module is for an offline/helper process, never a VEH/crash callback.
"""
import copy
import hashlib
import json
import os
import tempfile
from collections import OrderedDict
from pathlib import Path

from decomp.diagnostics.contracts import wire


class Spool:
    def __init__(self, directory):
        self.directory = Path(directory)
        self.packets = self.directory / 'packets'
        self.reports = self.directory / 'reports'
        self.packets.mkdir(parents=True, exist_ok=True)
        self.reports.mkdir(parents=True, exist_ok=True)

    @staticmethod
    def _write(directory, raw):
        identity = hashlib.sha256(raw).hexdigest()
        target = directory / (identity + '.json')
        if target.exists():
            wire.check(target.read_bytes() == raw, 'Spool hash identity has conflicting content')
            return identity
        temporary = None
        try:
            with tempfile.NamedTemporaryFile(dir=directory, suffix='.partial', delete=False) as stream:
                temporary = Path(stream.name)
                stream.write(raw)
                stream.flush()
                os.fsync(stream.fileno())
            # Filename is derived from the content, never a captured source path.
            os.replace(temporary, target)
            temporary = None
            return identity
        finally:
            if temporary is not None:
                temporary.unlink(missing_ok=True)

    def persist(self, event, snapshot, classification, *, dropped_before=0):
        wire.validate_fault(event)
        wire.check(classification in ('reported', 'unhandled', 'unclassified-first-chance'), 'Unknown classification')
        wire.uint(dropped_before, 1 << 64)
        wire.check((snapshot['session_id'], snapshot['build_sha256'], snapshot['sequence']) ==
                   (event['session_id'], event['build_sha256'], event['sequence']), 'Snapshot/event identity differs')
        sources = wire.unique(snapshot['source_maps'], 'map_id')
        generations = wire.unique(snapshot['generations'], 'generation_id')
        for source in sources.values(): wire.validate_source_map(source)
        wire.check(set(event['generation_ids']) == set(generations), 'Captured generation snapshot is incomplete')
        for g in generations.values():
            wire.check(g['source_map_id'] in sources, 'Captured source snapshot is missing')
            wire.validate_generation(g, sources[g['source_map_id']])
            wire.check((g['session_id'], g['build_sha256']) == (event['session_id'], event['build_sha256']),
                       'Foreign generation in capture snapshot')
            wire.check(g['registered_seq'] <= event['sequence'] and
                       (g['retired_seq'] is None or event['sequence'] < g['retired_seq']), 'Captured generation is not live')
        manifest = dict(schema_version=1, kind='diagnostic-spool-report', classification=classification,
                        event_id=event['event_id'], session_id=event['session_id'], dropped_before=dropped_before,
                        source_maps=[], generations=[])
        for source in sources.values(): manifest['source_maps'].append(self._write(self.packets, wire.canonical(source)))
        for g in generations.values(): manifest['generations'].append(self._write(self.packets, wire.canonical(g)))
        manifest['fault_event'] = self._write(self.packets, wire.canonical(event))
        raw = (json.dumps(manifest, sort_keys=True, separators=(',', ':')) + '\n').encode('utf-8')
        # A manifest becomes visible only after all referenced packet writes succeeded.
        identity = self._write(self.reports, raw)
        return self.reports / (identity + '.json')


class Broker:
    """Bounded, single-consumer helper model; native producer has a separate ring."""
    def __init__(self, spool, max_pending=16):
        wire.check(type(max_pending) is int and 0 < max_pending <= 4096, 'Invalid pending limit')
        self.spool, self.limit = spool, max_pending
        self.pending = OrderedDict()
        self.dropped = 0

    def observe(self, event, snapshot):
        wire.validate_fault(event)
        key = (event['session_id'], event['event_id'])
        previous = self.pending.get(key)
        if previous is not None:
            wire.check(previous == (event, snapshot), 'Same event ID has different capture bytes')
            return True
        if len(self.pending) >= self.limit:
            self.dropped += 1
            return False
        self.pending[key] = copy.deepcopy((event, snapshot))
        return True

    def report(self, session_id, event_id, *, thread_id, classification):
        key = (session_id, event_id)
        wire.check(key in self.pending, 'No captured first-chance event with this identity')
        event, snapshot = self.pending[key]
        wire.check(event['thread_id'] == thread_id, 'Report marker belongs to a different thread')
        path = self.spool.persist(event, snapshot, classification, dropped_before=self.dropped)
        # An I/O failure leaves the event pending; no silent success or retry loop.
        del self.pending[key]
        return path


def load_report(path):
    """Read a local spool manifest; all references are checked SHA256 packet names."""
    path = Path(path)
    raw = path.read_bytes()
    wire.check(path.stem == wire.digest(raw), 'Manifest filename/hash mismatch')
    def pairs(rows):
        item = {}
        for k, v in rows:
            wire.check(k not in item, 'Duplicate manifest key')
            item[k] = v
        return item
    manifest = json.loads(raw, object_pairs_hook=pairs)
    wire.fields(manifest, ('schema_version', 'kind', 'classification', 'event_id', 'session_id',
                           'dropped_before', 'source_maps', 'generations', 'fault_event'))
    wire.check(type(manifest['schema_version']) is int and manifest['schema_version'] == 1 and
               manifest['kind'] == 'diagnostic-spool-report', 'Unsupported report manifest')
    packet_dir = path.parent.parent / 'packets'
    def packet(identity):
        wire.sha(identity)
        data = (packet_dir / (identity + '.json')).read_bytes()
        wire.check(wire.digest(data) == identity, 'Archived packet hash mismatch')
        return wire.loads(data)
    event = packet(manifest['fault_event'])
    wire.check(event['event_id'] == manifest['event_id'] and event['session_id'] == manifest['session_id'],
               'Manifest/event mismatch')
    return (event, [packet(x) for x in wire.array(manifest['source_maps'])],
            [packet(x) for x in wire.array(manifest['generations'])], manifest)
