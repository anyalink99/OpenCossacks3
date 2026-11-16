"""Version 1 diagnostic interchange checks. Pure host code; no game execution."""
import base64
import binascii
import hashlib
import json
import re

VERSION = 1
U32 = 1 << 32
REGISTERS = ('eax', 'ebx', 'ecx', 'edx', 'esi', 'edi', 'ebp', 'esp', 'eip', 'eflags')


class ContractError(ValueError):
    pass


def check(ok, message):
    if not ok:
        raise ContractError(message)


def uint(value, limit=U32):
    check(type(value) is int and 0 <= value < limit, 'Unsigned integer out of range')
    return value


def text(value):
    check(isinstance(value, str) and bool(value), 'Nonempty string required')
    return value


def sha(value):
    check(isinstance(value, str) and re.fullmatch('[0-9a-f]{64}', value), 'SHA256 required')
    return value


def digest(data):
    return hashlib.sha256(data).hexdigest()


def blob(value):
    check(isinstance(value, str), 'Base64 string required')
    try:
        return base64.b64decode(value, validate=True)
    except (binascii.Error, ValueError) as error:
        raise ContractError('Invalid base64') from error


def fields(obj, required, optional=()):
    check(isinstance(obj, dict), 'Object required')
    check(set(required) <= obj.keys(), 'Missing fields: ' + str(set(required) - obj.keys()))
    check(obj.keys() <= set(required) | set(optional), 'Unknown fields: ' + str(obj.keys() - set(required) - set(optional)))


def envelope(obj, kind, required):
    fields(obj, ('schema_version', 'kind', *required), ('extensions',))
    check(type(obj['schema_version']) is int and obj['schema_version'] == VERSION, 'Unsupported version')
    check(obj['kind'] == kind, 'Wrong packet kind')
    if 'extensions' in obj:
        check(isinstance(obj['extensions'], dict), 'extensions must be an object')


def array(value):
    check(isinstance(value, list), 'Array required')
    return value


def unique(rows, key):
    out = {}
    for row in array(rows):
        check(isinstance(row, dict) and key in row, 'Missing identity ' + key)
        identity = text(row[key])
        check(identity not in out, 'Duplicate ' + key)
        out[identity] = row
    return out


def content(row):
    data = blob(row['content_b64'])
    check(digest(data) == sha(row['sha256']), 'Content hash mismatch')
    encoding = text(row['encoding'])
    # V1 positions refer to compiler/source bytes, never UTF-16 code units.
    check(encoding.lower() in ('utf-8', 'ascii', 'cp1251', 'cp1252', 'latin-1'), 'Unsupported byte encoding')
    try:
        data.decode(encoding, errors='strict')
    except UnicodeError as error:
        raise ContractError('Content does not match encoding') from error
    return data


def byte_position(data, offset):
    """One-based line, zero-based byte column; CRLF is one newline."""
    uint(offset, len(data) + 1)
    starts = [0]
    for match in re.finditer(b'\r\n|\r|\n', data):
        starts.append(match.end())
    import bisect
    index = bisect.bisect_right(starts, offset) - 1
    return index + 1, offset - starts[index]


def validate_source_map(obj):
    envelope(obj, 'source_map', ('map_id', 'files', 'merged', 'segments', 'locations'))
    text(obj['map_id'])
    fields(obj['merged'], ('encoding', 'sha256', 'content_b64'))
    merged = content(obj['merged'])
    files = unique(obj['files'], 'file_id')
    raw_files = {}
    for key, row in files.items():
        fields(row, ('file_id', 'path', 'origin', 'encoding', 'sha256', 'content_b64'))
        text(row['path']); text(row['origin'])
        raw_files[key] = content(row)
    cursor = 0
    for row in array(obj['segments']):
        fields(row, ('merged_start', 'merged_end', 'file_id', 'source_start', 'source_end', 'precision', 'reason'))
        start, end = uint(row['merged_start'], len(merged) + 1), uint(row['merged_end'], len(merged) + 1)
        check(start == cursor and start < end, 'Segments must partition merged bytes in order')
        cursor = end
        check(row['precision'] in ('exact', 'anchor', 'synthetic'), 'Invalid segment precision')
        if row['file_id'] is None:
            check(row['precision'] == 'synthetic' and row['source_start'] is None and row['source_end'] is None,
                  'Only synthetic segments have no source')
            text(row['reason'])
        else:
            check(row['file_id'] in files and row['precision'] != 'synthetic', 'Unknown segment source')
            raw = raw_files[row['file_id']]
            lo, hi = uint(row['source_start'], len(raw) + 1), uint(row['source_end'], len(raw) + 1)
            check(lo <= hi, 'Reversed source interval')
            if row['precision'] == 'exact':
                check(merged[start:end] == raw[lo:hi], 'Exact source bytes differ')
            else:
                text(row['reason'])
    check(cursor == len(merged), 'Merged source is not fully described')
    locations = unique(obj['locations'], 'location_id')
    for row in locations.values():
        fields(row, ('location_id', 'file_id', 'source_start', 'source_end', 'precision', 'reason'))
        check(row['file_id'] in files, 'Unknown location file')
        raw = raw_files[row['file_id']]
        lo, hi = uint(row['source_start'], len(raw) + 1), uint(row['source_end'], len(raw) + 1)
        check(lo <= hi and row['precision'] in ('exact', 'anchor'), 'Invalid source location')
        if row['precision'] != 'exact':
            text(row['reason'])
    return obj


def validate_generation(obj, source_map=None):
    envelope(obj, 'generation', ('session_id', 'build_sha256', 'generation_id', 'program_name',
             'source_map_id', 'base_address', 'allocation_size', 'code_size', 'code_sha256',
             'code_b64', 'registered_seq', 'retired_seq', 'spans'))
    for key in ('session_id', 'generation_id', 'program_name', 'source_map_id'):
        text(obj[key])
    sha(obj['build_sha256'])
    base, allocation, size = (uint(obj[k]) for k in ('base_address', 'allocation_size', 'code_size'))
    check(0 < size <= allocation and base + allocation <= U32, 'Invalid code allocation')
    code = blob(obj['code_b64'])
    check(len(code) == size and digest(code) == sha(obj['code_sha256']), 'Code length/hash mismatch')
    start = uint(obj['registered_seq'], 1 << 64)
    if obj['retired_seq'] is not None:
        check(uint(obj['retired_seq'], 1 << 64) > start, 'Retirement must follow registration')
    locations = None
    if source_map is not None:
        validate_source_map(source_map)
        check(obj['source_map_id'] == source_map['map_id'], 'Wrong source map')
        locations = {row['location_id'] for row in source_map['locations']}
    cursor = 0
    for row in array(obj['spans']):
        fields(row, ('start', 'end', 'function_name', 'location_id', 'precision', 'reason'))
        lo, hi = uint(row['start'], size + 1), uint(row['end'], size + 1)
        check(cursor <= lo < hi, 'Code intervals overlap or are unsorted')
        cursor = hi
        text(row['function_name'])
        check(row['precision'] in ('exact', 'anchor', 'unknown'), 'Invalid code precision')
        if row['location_id'] is None:
            check(row['precision'] == 'unknown', 'Missing location cannot be exact')
            text(row['reason'])
        else:
            text(row['location_id'])
            check(row['precision'] != 'unknown', 'Unknown code must not claim a source location')
            if locations is not None:
                check(row['location_id'] in locations, 'Unknown location ID')
            if row['precision'] == 'anchor':
                text(row['reason'])
    return obj


def validate_fault(obj):
    envelope(obj, 'fault_event', ('session_id', 'build_sha256', 'event_id', 'thread_id', 'sequence',
             'exception', 'registers', 'context_b64', 'stack_address', 'stack_b64', 'modules',
             'generation_ids', 'frames', 'last_observed', 'capture_status', 'notes'))
    text(obj['session_id']); text(obj['event_id']); sha(obj['build_sha256'])
    uint(obj['thread_id']); uint(obj['sequence'], 1 << 64)
    fields(obj['exception'], ('code', 'flags', 'address', 'parameters'))
    for key in ('code', 'flags', 'address'):
        uint(obj['exception'][key])
    params = array(obj['exception']['parameters'])
    check(len(params) <= 15, 'Too many exception parameters')
    for value in params:
        uint(value)
    fields(obj['registers'], REGISTERS)
    for value in obj['registers'].values():
        uint(value)
    blob(obj['context_b64'])
    stack = blob(obj['stack_b64'])
    check(uint(obj['stack_address']) + len(stack) <= U32, 'Stack wraps address space')
    modules = unique(obj['modules'], 'module_id')
    intervals = []
    for row in modules.values():
        fields(row, ('module_id', 'path', 'sha256', 'base_address', 'image_size'))
        text(row['path']); sha(row['sha256'])
        base, size = uint(row['base_address']), uint(row['image_size'])
        check(size > 0 and base + size <= U32, 'Invalid module range')
        intervals.append((base, base + size))
    intervals.sort()
    check(all(a[1] <= b[0] for a, b in zip(intervals, intervals[1:])), 'Overlapping modules')
    ids = array(obj['generation_ids'])
    for identity in ids:
        text(identity)
    check(len(ids) == len(set(ids)), 'Duplicate generation ID')
    for row in array(obj['frames']):
        fields(row, ('pc', 'pc_kind', 'method', 'generation_id', 'module_id'))
        uint(row['pc'])
        check(row['pc_kind'] in ('fault', 'return', 'callsite'), 'Unknown PC kind')
        check(row['method'] in ('context', 'ebp', 'scan', 'instrumented'), 'Unknown frame method')
        check(row['generation_id'] is None or row['generation_id'] in ids, 'Frame generation absent from snapshot')
        check(row['module_id'] is None or row['module_id'] in modules, 'Frame module absent from snapshot')
        check(row['generation_id'] is None or row['module_id'] is None, 'Frame cannot name two owners')
    for row in array(obj['last_observed']):
        fields(row, ('thread_id', 'generation_id', 'location_id', 'sequence'))
        uint(row['thread_id']); text(row['generation_id']); text(row['location_id'])
        check(uint(row['sequence'], 1 << 64) <= obj['sequence'], 'Observation is in the future')
    check(obj['capture_status'] in ('complete', 'partial'), 'Unknown capture status')
    for value in array(obj['notes']):
        text(value)
    return obj


def validate(obj):
    check(isinstance(obj, dict), 'Packet must be an object')
    validators = {'source_map': validate_source_map, 'generation': validate_generation, 'fault_event': validate_fault}
    check(obj.get('kind') in validators, 'Unsupported packet kind')
    return validators[obj['kind']](obj)


def canonical(obj):
    validate(obj)
    return (json.dumps(obj, ensure_ascii=False, sort_keys=True, separators=(',', ':'), allow_nan=False) + '\n').encode('utf-8')


def loads(data):
    def pairs(items):
        out = {}
        for key, value in items:
            check(key not in out, 'Duplicate JSON key')
            out[key] = value
        return out
    def constant(value):
        raise ContractError('Non-finite JSON number: ' + value)
    return validate(json.loads(data, object_pairs_hook=pairs, parse_constant=constant))
