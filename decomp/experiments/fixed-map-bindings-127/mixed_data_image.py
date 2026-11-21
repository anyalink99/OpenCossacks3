"""Fixed-slot build with a source-owned data interval in the template and installer."""
from fixed_image_3ds_material import (SCHEMA, ROOT, ThreadPoolExecutor, Path, digest,
    inside, json, pefile, subprocess, write_json)
from setdown_data import load_template


def emit_source_strings(chunk, assembled, closed_ranges):
    """Replace only previously opaque fields with the certified D7 string representation."""
    if not chunk.get('source_strings'):
        return assembled
    import struct
    result = bytearray(assembled)
    previous = 0
    for field in chunk['source_strings']:
        offset, size = field['offset'], field['size']
        raw = field['text'].encode('ascii')
        if field['type'] == 'AnsiString':
            payload = struct.pack('<iI', -1, len(raw)) + raw + b'\0'
        elif field['type'] == 'ShortString' and 0 < len(raw) <= 255:
            payload = bytes([len(raw)]) + raw
        else:
            raise ValueError('Unsupported source string type')
        end = offset + size
        if not previous <= offset < end <= len(result) or len(payload) != size:
            raise ValueError('Overlapping or resized source string')
        if not any(lo <= offset and end <= hi for lo, hi in closed_ranges):
            raise ValueError('Source string is outside the chunk’s opaque reads')
        result[offset:end] = payload
        previous = end
    return bytes(result)


def opaque_reads(source, chunk):
    import re
    pattern = rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$'
    spans = []
    for m in re.finditer(pattern, source.read_bytes().replace(b'\r\n', b'\n'), re.M):
        offset, absolute, size = (int(v, 16) for v in m.groups())
        if absolute != chunk['file_offset'] + offset or size <= 0 or offset + size > chunk['size']:
            raise ValueError('Invalid opaque read in source-string chunk')
        if spans and spans[-1][1] == offset:
            spans[-1] = (spans[-1][0], offset + size)
        else:
            spans.append((offset, offset + size))
    return spans


def validate_string_ownership(manifest):
    from bisect import bisect_left

    fields = [(chunk['file_offset'] + f['offset'], f['size'])
              for chunk in manifest['chunks'] for f in chunk.get('source_strings', [])]
    if not fields:
        return
    layers = [manifest.get('pascal'), *manifest.get('pascal_layers', [])]
    bodies = sorted((r['file_offset'], r['file_offset'] + r['size'])
                    for layer in layers if layer for r in layer['functions'])
    starts = [lo for lo, hi in bodies]
    for start, size in fields:
        index = bisect_left(starts, start + size)
        if index and bodies[index - 1][1] > start:
            raise ValueError('Source string overlaps an installed Pascal function')


def build_project(project, nasm, output=None, allow_changes=False, workers=4, *, apply_pascal, assemble):
    manifest = json.loads((project / 'project.json').read_text(encoding='utf-8'))
    if manifest['schema'] != SCHEMA or manifest['kind'] != 'fixed-address-mixed-source':
        raise ValueError('Unsupported mixed project schema')
    validate_string_ownership(manifest)
    template = load_template(project, manifest)
    # Validate every source and output range before launching any assembler.
    ranges = []
    for row in manifest['chunks']:
        source = inside(project, row['source'])
        if not allow_changes and digest(source.read_bytes()) != row['source_sha256']:
            raise ValueError('Assembly source changed: pass --allow-changes to build intentional edits')
        start, end = row['file_offset'], row['file_offset'] + row['size']
        if start < 0 or end > len(template) or end <= start:
            raise ValueError('Invalid assembly output range')
        ranges.append((start, end))
    ordered = sorted(ranges)
    if any(left[1] > right[0] for left, right in zip(ordered, ordered[1:])):
        raise ValueError('Assembly output ranges overlap')
    (project / 'build').mkdir(exist_ok=True)
    def run(row):
        source = inside(project, row['source'])
        target = project / 'build' / (source.stem + '.bin')
        code, error = assemble(nasm, source, target)
        if code:
            raise RuntimeError(error)
        data = target.read_bytes()
        if len(data) != row['size']:
            raise ValueError('Modified assembly changed fixed-address chunk size')
        if row.get('source_strings'):
            data = emit_source_strings(row, data, opaque_reads(source, row))
        if not allow_changes and digest(data) != row['baseline_sha256']:
            raise ValueError('Assembler output differs from verified baseline')
        return row, data
    rebuilt = bytearray(template)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for row, data in pool.map(run, manifest['chunks']):
            rebuilt[row['file_offset']:row['file_offset'] + row['size']] = data
    final_coverage, data_report = apply_pascal(project, manifest, rebuilt, allow_changes)
    exact = digest(rebuilt) == manifest['original_sha256']
    if not allow_changes and not exact:
        raise ValueError('Whole-file byte identity failed; no EXE written')
    # Parse, but do not rewrite, headers. No loader/import/SEH/address layout changes.
    pe = pefile.PE(data=bytes(rebuilt), fast_load=True)
    if pe.OPTIONAL_HEADER.ImageBase != manifest['image_base']:
        raise ValueError('Image base changed')
    output = (output or project / 'build/cossacks.exe').resolve()
    protected = [(ROOT / 'game/cossacks.exe').resolve(),
                 Path(manifest.get('reference_path', ROOT / 'game/cossacks.exe')).resolve()]
    if output in protected:
        raise ValueError('Refusing to overwrite reference EXE')
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(rebuilt)
    report = {'schema': SCHEMA, 'output': str(output), 'sha256': digest(rebuilt), 'size': len(rebuilt),
              'whole_file_byte_exact': exact, 'source_edits_allowed': allow_changes,
              'assembly_chunks_built': len(manifest['chunks']), 'coverage': final_coverage,
              'runtime_tested': False, 'claim': manifest['claim'],
              'tool': {'version': subprocess.check_output([str(nasm), '-v'], text=True).strip(),
                       'sha256': digest(nasm.read_bytes())}}
    if data_report is not None:
        report['source_data'] = data_report
    write_json(project / 'build/report.json', report)
    print(json.dumps(report, ensure_ascii=False, indent=2), flush=True)
    return report
