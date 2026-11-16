"""Offline G0 packet resolver. Reads archived bytes; never opens the game process."""
import argparse
import copy
import json
import struct
import sys
from pathlib import Path

import capstone

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire

VERSION = 'c3-offline-1.0'
INVALID = (ValueError, TypeError, KeyError, OverflowError)
MAX_FRAMES = 256
MAX_DECODE = 65536
MAX_PACKET = 64 * 1024 * 1024


def alive(g, sequence):
    return g['registered_seq'] <= sequence and (g['retired_seq'] is None or sequence < g['retired_seq'])


def source_location(source, location_id):
    location = next((r for r in source['locations'] if r['location_id'] == location_id), None)
    if location is None:
        return None
    file = next(r for r in source['files'] if r['file_id'] == location['file_id'])
    raw = wire.blob(file['content_b64'])
    start, end = location['source_start'], location['source_end']
    line, column = wire.byte_position(raw, start)
    # A display excerpt is bounded; original bytes remain in the source packet.
    excerpt = raw[start:min(end, start + 512)].decode(file['encoding'], errors='backslashreplace')
    return dict(path=file['path'], file_id=file['file_id'], origin=file['origin'],
                sha256=file['sha256'], encoding=file['encoding'], line=line, byte_column=column,
                source_start=start, source_end=end, precision=location['precision'],
                excerpt=excerpt, excerpt_truncated=end - start > 512)


def ebp_frames(event, limit=MAX_FRAMES):
    """Bounded candidates from captured memory only; not a complete x86 unwinder."""
    raw = wire.blob(event['stack_b64'])
    base, pointer = event['stack_address'], event['registers']['ebp']
    frames, warnings, seen = [], [], set()
    while pointer and len(frames) < limit:
        if pointer in seen or pointer & 3 or pointer < max(base, event['registers']['esp']) or pointer + 8 > base + len(raw):
            warnings.append('EBP chain stopped: cycle, alignment or captured-stack boundary')
            break
        seen.add(pointer)
        next_pointer, pc = struct.unpack_from('<II', raw, pointer - base)
        if pc:
            frames.append(dict(pc=pc, pc_kind='return', method='ebp', generation_id=None, module_id=None))
        if next_pointer and next_pointer <= pointer:
            warnings.append('EBP chain stopped: non-increasing frame pointer')
            break
        pointer = next_pointer
    if pointer and len(frames) == limit:
        warnings.append('EBP chain stopped: frame limit')
    warnings.append('EBP frames are candidates; optimized/native transitions and full unwind are not proven')
    return frames, warnings


class Resolver:
    def __init__(self, event, source_maps, generations):
        wire.validate_fault(event)
        self.event, self.warnings = event, []
        self.sources, self.generations = {}, {}
        self.bad_sources, self.bad_generations = set(), set()
        for source in source_maps:
            identity = source.get('map_id') if isinstance(source, dict) else None
            try:
                wire.validate_source_map(source)
                previous = self.sources.get(identity)
                wire.check(previous is None or previous == source, 'Conflicting source map ID')
                self.sources[identity] = copy.deepcopy(source)
            except INVALID as error:
                if isinstance(identity, str): self.bad_sources.add(identity)
                self.warnings.append('Source packet rejected: ' + str(error))
        for generation in generations:
            identity = generation.get('generation_id') if isinstance(generation, dict) else None
            try:
                wire.validate_generation(generation)
                wire.check((generation['session_id'], generation['build_sha256']) ==
                           (event['session_id'], event['build_sha256']), 'Foreign generation session/build')
                previous = self.generations.get(identity)
                item = copy.deepcopy(generation)
                if previous is not None and previous != item:
                    # G0 allows a single retirement update of an immutable generation.
                    a, b = dict(previous), dict(item)
                    ar, br = a.pop('retired_seq'), b.pop('retired_seq')
                    wire.check(a == b and (ar is None or br is None), 'Conflicting generation ID')
                    item['retired_seq'] = ar if ar is not None else br
                self.generations[identity] = item
            except INVALID as error:
                if isinstance(identity, str): self.bad_generations.add(identity)
                self.warnings.append('Generation packet rejected: ' + str(error))
        self.decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        self.decoder.detail = True
        self.code = {key: wire.blob(g['code_b64']) for key, g in self.generations.items()}
        self.warned_missing = set()

    def generation_source(self, generation):
        identity = generation['source_map_id']
        source = self.sources.get(identity)
        if source is None or identity in self.bad_sources:
            if identity not in self.warned_missing:
                self.warnings.append('Missing or conflicting source snapshot: ' + identity)
                self.warned_missing.add(identity)
            return None
        try:
            wire.validate_generation(generation, source)
        except INVALID as error:
            self.warnings.append('Source/generation cross-reference rejected: ' + str(error))
            return None
        return source

    def instruction(self, generation, span, offset, return_pc=False):
        # Decode from a producer-supplied command boundary, never backwards from
        # an arbitrary PC. Prefixes/multibyte instructions make PC-1 unsound.
        start, end = span['start'], span['end']
        if offset - start > MAX_DECODE:
            return None, 'Instruction boundary exceeds bounded decode window'
        code = self.code[generation['generation_id']]
        stop = min(end, offset if return_pc else offset + 15)
        cursor = start
        for ins in self.decoder.disasm(code[start:stop], start):
            if ins.address != cursor:
                break
            cursor += ins.size
            if return_pc and cursor == offset:
                return (ins, '') if ins.group(capstone.CS_GRP_CALL) else (None, 'Preceding instruction is not CALL')
            if not return_pc and ins.address == offset:
                return ins, ''
            if cursor > offset:
                return None, 'PC is inside an instruction, not at its start'
        return None, 'Instruction boundary cannot be established from this span'

    def frame(self, frame):
        result = dict(frame, outcome='unknown', reason='', source=None, function_name=None)
        pc, is_return = frame['pc'], frame['pc_kind'] == 'return'
        candidates = []
        for key in self.event['generation_ids']:
            g = self.generations.get(key)
            if g is None or key in self.bad_generations or not alive(g, self.event['sequence']):
                continue
            lo, hi = g['base_address'], g['base_address'] + g['code_size']
            if (lo < pc <= hi) if is_return else (lo <= pc < hi):
                candidates.append(g)
        modules = [m for m in self.event['modules']
                   if ((m['base_address'] < pc <= m['base_address'] + m['image_size']) if is_return
                       else (m['base_address'] <= pc < m['base_address'] + m['image_size']))]
        if len(candidates) + len(modules) > 1:
            result['reason'] = 'Ambiguous overlapping address owners'
            return result
        if frame['generation_id'] is not None and (not candidates or candidates[0]['generation_id'] != frame['generation_id']):
            result['reason'] = 'Named generation is absent, retired, conflicting or does not own PC'
            return result
        if frame['module_id'] is not None and (not modules or modules[0]['module_id'] != frame['module_id']):
            result['reason'] = 'Named module does not own PC'
            return result
        if modules:
            module = modules[0]
            result.update(outcome='symbol-only', module_id=module['module_id'], module=copy.deepcopy(module),
                          rva=pc - module['base_address'], reason='Native module/RVA only; Pascal line map E is unavailable')
            return result
        if not candidates:
            result['reason'] = 'No matching live code generation or module; allocation slack is not code'
            return result
        generation = candidates[0]
        lo, hi = generation['base_address'], generation['base_address'] + generation['allocation_size']
        for identity in self.event['generation_ids']:
            other = self.generations.get(identity)
            if other is None or identity == generation['generation_id'] or identity in self.bad_generations:
                continue
            if alive(other, self.event['sequence']) and lo < other['base_address'] + other['allocation_size'] and other['base_address'] < hi:
                result['reason'] = 'Conflicting overlapping live allocations, including allocation slack'
                return result
        offset = pc - generation['base_address']
        spans = [s for s in generation['spans'] if
                 ((s['start'] < offset <= s['end']) if is_return else (s['start'] <= offset < s['end']))]
        result.update(generation_id=generation['generation_id'], code_offset=offset)
        if not spans:
            result['reason'] = 'Unmapped code gap; no nearest-line fallback'
            return result
        span = spans[0]
        result.update(function_name=span['function_name'], outcome='symbol-only')
        ins, reason = self.instruction(generation, span, offset, is_return)
        if ins is None:
            result['reason'] = reason
            return result
        result['instruction'] = dict(address=generation['base_address'] + ins.address,
                                     bytes=bytes(ins.bytes).hex(), mnemonic=ins.mnemonic, operands=ins.op_str)
        if frame['pc_kind'] == 'callsite' and not ins.group(capstone.CS_GRP_CALL):
            result['reason'] = 'Claimed callsite is not a decoded CALL'
            return result
        source = self.generation_source(generation)
        location = source_location(source, span['location_id']) if source and span['location_id'] else None
        if location is None:
            result['reason'] = span['reason'] or 'Source snapshot/location unavailable'
            return result
        result['source'] = location
        if location['source_start'] == location['source_end']:
            result['reason'] = 'Zero-width source location does not identify an instruction origin'
        elif span['precision'] != 'exact' or location['precision'] != 'exact':
            result['reason'] = 'Approximate source anchor; not an exact instruction origin'
        elif frame['method'] == 'scan':
            result['reason'] = 'Scanned address is a candidate, not a proven stack frame'
        elif frame['pc_kind'] == 'fault' and (frame['method'] != 'context' or
                pc != self.event['exception']['address'] or pc != self.event['registers']['eip']):
            result['reason'] = 'Fault frame disagrees with captured exception/context'
        elif is_return or frame['pc_kind'] == 'callsite':
            result.update(outcome='callsite', reason='Decoded CALL origin; does not identify the faulting native instruction')
            if frame['method'] == 'ebp':
                result['reason'] += '; EBP chain is heuristic'
        else:
            result.update(outcome='exact', reason='Fault instruction maps to this archived source span')
        return result

    def observations(self):
        results = []
        for row in self.event['last_observed'][:MAX_FRAMES]:
            result = dict(row, outcome='last-observed', source=None,
                          reason='Last observed context only; never a fault location')
            g = self.generations.get(row['generation_id'])
            if row['thread_id'] != self.event['thread_id']:
                result['reason'] += '; different thread'
            elif g is None or row['generation_id'] in self.bad_generations or not alive(g, row['sequence']):
                result['reason'] += '; generation absent/conflicting or not live at observation'
            else:
                source = self.generation_source(g)
                result['source'] = source_location(source, row['location_id']) if source else None
                if not alive(g, self.event['sequence']):
                    result['reason'] += '; generation retired before fault'
            results.append(result)
        return results


def resolve(event, source_maps=(), generations=(), *, walk_ebp=False):
    report = dict(schema_version=1, resolver_version=VERSION, event_id=None,
                  frames=[], last_observed=[], warnings=[])
    try:
        resolver = Resolver(event, source_maps, generations)
    except INVALID as error:
        report['warnings'] = ['Invalid fault packet: ' + str(error)]
        return report
    report.update(event_id=event['event_id'], session_id=event['session_id'],
                  build_sha256=event['build_sha256'], exception=copy.deepcopy(event['exception']),
                  registers=copy.deepcopy(event['registers']), capture_status=event['capture_status'])
    params = event['exception']['parameters']
    report['access'] = ({'operation': {0: 'read', 1: 'write', 8: 'execute'}.get(params[0], 'unknown'),
                         'address': params[1]} if event['exception']['code'] == 0xc0000005 and len(params) >= 2 else None)
    frames = list(event['frames'][:MAX_FRAMES])
    if not any(f['pc_kind'] == 'fault' and f['method'] == 'context' and f['pc'] == event['exception']['address'] for f in frames):
        frames.insert(0, dict(pc=event['exception']['address'], pc_kind='fault', method='context',
                              generation_id=None, module_id=None))
    if len(event['frames']) > MAX_FRAMES or len(event['last_observed']) > MAX_FRAMES:
        resolver.warnings.append('Frame/observation display limit reached; originals preserved in input')
    if walk_ebp:
        extra, warnings = ebp_frames(event, max(1, MAX_FRAMES - len(frames)))
        frames.extend(extra)
        resolver.warnings.extend(warnings)
    report['frames'] = [resolver.frame(f) for f in frames[:MAX_FRAMES]]
    report['last_observed'] = resolver.observations()
    if not event['context_b64']:
        resolver.warnings.append('Raw OS CONTEXT unavailable; decoded registers are producer-supplied')
    if event['capture_status'] != 'complete': resolver.warnings.append('Capture is partial')
    report['warnings'] = list(dict.fromkeys(resolver.warnings + event['notes']))
    return report


def text_report(report):
    # Escape control characters from captured paths/text before terminal display.
    def safe(value):
        return json.dumps(str(value), ensure_ascii=False)[1:-1]
    lines = [f"Event {safe(report['event_id'])}; resolver {report['resolver_version']}"]
    for frame in report['frames']:
        lines.append(f"0x{frame['pc']:08X} {frame['pc_kind']} [{frame['method']}] {frame['outcome']}: {safe(frame['reason'])}")
        source = frame.get('source')
        if source:
            lines.append(f"  {safe(source['path'])}:{source['line']} byte-column={source['byte_column']} ({source['precision']})")
            lines.append('  ' + safe(source['excerpt']))
        if 'module' in frame:
            lines.append(f"  {safe(frame['module']['path'])}+0x{frame['rva']:X}")
    for row in report['last_observed']:
        lines.append(f"Last observed: {safe(row['reason'])}")
        if row['source']:
            lines.append(f"  {safe(row['source']['path'])}:{row['source']['line']}")
    lines.extend('Warning: ' + safe(w) for w in report['warnings'])
    return '\n'.join(lines) + '\n'


def read_packet(path):
    with Path(path).open('rb') as stream:
        raw = stream.read(MAX_PACKET + 1)
    wire.check(len(raw) <= MAX_PACKET, 'Packet exceeds 64 MiB limit')
    return wire.loads(raw)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--event', required=True)
    parser.add_argument('--source-map', action='append', default=[])
    parser.add_argument('--generation', action='append', default=[])
    parser.add_argument('--walk-ebp', action='store_true')
    parser.add_argument('--json-out')
    parser.add_argument('--text-out')
    args = parser.parse_args(argv)
    warnings, sources, generations = [], [], []
    paths = [args.event] + args.source_map + args.generation
    outputs = [Path(p).resolve() for p in (args.json_out, args.text_out) if p]
    if len(outputs) != len(set(outputs)) or any(p.exists() for p in outputs):
        parser.error('Outputs must be distinct new files; input evidence is never overwritten')
    for names, destination in ((args.source_map, sources), (args.generation, generations)):
        for path in names:
            try: destination.append(read_packet(path))
            except (OSError,) + INVALID as error: warnings.append(f'Cannot read {path}: {error}')
    try:
        event = read_packet(args.event)
        report = resolve(event, sources, generations, walk_ebp=args.walk_ebp)
    except (OSError,) + INVALID as error:
        report = resolve(None)
        warnings.append(f'Cannot read fault packet: {error}')
    report['warnings'].extend(warnings)
    report['input_paths'] = paths
    serialized = json.dumps(report, ensure_ascii=False, indent=2) + '\n'
    for path, contents in ((args.json_out, serialized), (args.text_out, text_report(report))):
        if path:
            with Path(path).open('x', encoding='utf-8') as stream: stream.write(contents)
    if not args.json_out: print(serialized, end='')
    return 0 if report['event_id'] is not None else 2


if __name__ == '__main__':
    raise SystemExit(main())
