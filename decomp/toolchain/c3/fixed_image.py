"""Address-preserving, mixed-source PE reconstruction (not a Pascal decompiler).

Exported projects build without reading the input EXE. NASM reassembles indexed
instructions; the remaining bytes are explicit, hash-pinned opaque material.
No instruction is credited as reassembled unless its NASM output is byte-exact.
"""
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import struct
import urllib.request
import zipfile

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_REG
import pefile
from address_link import load_pe

ROOT = Path(__file__).resolve().parents[2]
TARGET = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
SCHEMA = 1
DEFAULT_PROJECT = ROOT / '.local/mixed-asm'
NASM_ARCHIVE_SHA256 = 'e0ba5157007abc7b1a65118a96657a961ddf55f7e3f632ee035366dfce039ca4'
PROLOGUE = '''; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x{origin:08x}
; Explicit ModRM direction: NASM otherwise chooses a different, equivalent
; register-register opcode. Operands, not original encoded bytes, define ModRM.
%define c3_eax 0
%define c3_ecx 1
%define c3_edx 2
%define c3_ebx 3
%define c3_esp 4
%define c3_ebp 5
%define c3_esi 6
%define c3_edi 7
%define c3_al 0
%define c3_cl 1
%define c3_dl 2
%define c3_bl 3
%define c3_ah 4
%define c3_ch 5
%define c3_dh 6
%define c3_bh 7
%macro c3rr 3
    db %1, 0xc0 + ((c3_ %+ %2) << 3) + (c3_ %+ %3)
%endmacro
%macro c3_at 3+
    times %1 - ($-$$) db 0
    %3
    times (%1 + %2) - ($-$$) db 0
%endmacro
%macro opaque 3
    incbin "../opaque.bin", %2, %3
%endmacro
'''


def digest(data):
    return hashlib.sha256(data).hexdigest()


def write_json(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def nasm_path(explicit=None):
    candidates = [explicit, os.environ.get('C3_NASM'), shutil.which('nasm'),
                  ROOT / '.local/toolchains/nasm/nasm-3.01/nasm.exe']
    for candidate in candidates:
        if candidate and Path(candidate).is_file():
            return Path(candidate).resolve()
    raise RuntimeError('NASM missing: pass --nasm PATH or set C3_NASM. See docs/mixed-build.md.')


def setup_nasm():
    """Portable dependency, with a pinned downloaded archive; no installer."""
    directory = ROOT / '.local/toolchains/nasm'
    directory.mkdir(parents=True, exist_ok=True)
    archive = directory / 'nasm-3.01-win64.zip'
    if not archive.exists():
        urllib.request.urlretrieve('https://www.nasm.us/pub/nasm/releasebuilds/3.01/win64/'
                                   'nasm-3.01-win64.zip', archive)
    if digest(archive.read_bytes()) != NASM_ARCHIVE_SHA256:
        raise ValueError('NASM archive does not match the pinned download SHA-256')
    with zipfile.ZipFile(archive) as package:
        for name in ('nasm-3.01/nasm.exe', 'nasm-3.01/ndisasm.exe', 'nasm-3.01/LICENSE'):
            target = inside(directory, name)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(package.read(name))
    print(str(nasm_path()))


def inside(root, relative):
    path = (root / relative).resolve()
    if not path.is_relative_to(root.resolve()):
        raise ValueError('Project path escapes project directory: ' + str(relative))
    return path


@dataclass
class Instruction:
    address: int
    raw: bytes
    text: str
    fallback: str = ''

    @property
    def end(self):
        return self.address + len(self.raw)


def nasm_text(ins):
    """Conservative Intel-to-NASM translation; actual encoding is always checked."""
    mnemonic, operands = ins.mnemonic, ins.op_str
    load = {0x03,0x0b,0x13,0x1b,0x23,0x2b,0x33,0x3b,0x8a,0x8b}
    store = {0x01,0x09,0x11,0x19,0x21,0x29,0x31,0x39,0x88,0x89,0x84,0x85,0x86,0x87}
    if (len(ins.bytes) == 2 and ins.encoding.modrm_offset == 1
            and len(ins.operands) == 2 and all(op.type == X86_OP_REG for op in ins.operands)
            and ins.bytes[0] in load | store):
        registers = [ins.reg_name(op.reg) for op in ins.operands]
        if ins.bytes[0] in store:
            registers.reverse()
        return 'c3rr 0x%02x, %s, %s ; %s %s' % (ins.bytes[0], *registers, mnemonic, operands)
    operands = re.sub(r'st\((\d)\)', r'st\1', operands)
    operands = operands.replace('xmmword ptr ', 'oword ')
    operands = re.sub(r'\bptr\s+', '', operands)
    # Capstone exposes the target VA, not the branch displacement. ORG makes
    # those numeric targets meaningful, including calls to other source chunks.
    if ins.operands and ins.operands[0].type == X86_OP_IMM:
        if mnemonic == 'jmp' or (mnemonic.startswith('j') and mnemonic != 'jecxz'):
            operands = ('short ' if len(ins.bytes) == 2 else 'near ') + operands
        elif mnemonic == 'call':
            operands = 'near ' + operands
        elif mnemonic == 'push' and ins.encoding.imm_size in (1,2,4):
            operands = 'strict ' + {1:'byte',2:'word',4:'dword'}[ins.encoding.imm_size] + ' ' + operands
    elif ins.encoding.imm_size in (1, 2, 4) and ',' in operands:
        # Do not let the assembler silently shorten an original imm32 to imm8.
        parts = operands.rsplit(',', 1)
        if re.fullmatch(r'\s*-?(?:0x[0-9a-f]+|\d+)\s*', parts[1]):
            size = {1: 'byte', 2: 'word', 4: 'dword'}[ins.encoding.imm_size]
            operands = parts[0] + ', strict ' + size + ' ' + parts[1].strip()
    if ins.encoding.disp_size in (1, 4) and '[' in operands:
        # Preserve encoded displacement width. This is distinct from operand size.
        width = 'byte' if ins.encoding.disp_size == 1 else 'dword'
        operands = operands.replace('[', '[' + width + ' ')
    return mnemonic + (' ' + operands if operands else '')


def decode_index(pe, index):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    instructions = {}
    chunks = {(part['start'], part['end']) for item in index['ranges'].values()
              for part in item['chunks']}
    base = pe.OPTIONAL_HEADER.ImageBase
    undecoded = []
    for start, end in sorted(chunks):
        if end <= start:
            raise ValueError('Invalid native range')
        section = pe.get_section_by_rva(start - base)
        if section is None or not section.Characteristics & 0x20000000:
            raise ValueError('Native range outside an executable section')
        if end - base > section.VirtualAddress + section.SizeOfRawData:
            raise ValueError('Native range crosses raw section boundary')
        data = pe.get_data(start - base, end - start)
        consumed = 0
        for ins in md.disasm(data, start):
            record = Instruction(ins.address, bytes(ins.bytes), nasm_text(ins))
            old = instructions.get(ins.address)
            if old and old.raw != record.raw:
                raise ValueError('Conflicting instruction bytes in native index')
            instructions[ins.address] = record
            consumed += len(ins.bytes)
        if consumed != end - start:
            undecoded.append({'start': start + consumed, 'end': end})
    # Shared tails count once; conflicting boundaries remain opaque, not guessed.
    accepted, conflicts = [], []
    for record in sorted(instructions.values(), key=lambda row: row.address):
        if accepted and accepted[-1].end > record.address:
            previous = accepted.pop()
            conflicts.append((previous.address, max(previous.end, record.end)))
        elif conflicts and conflicts[-1][1] > record.address:
            conflicts[-1] = (conflicts[-1][0], max(conflicts[-1][1], record.end))
        else:
            accepted.append(record)
    return accepted, {'indexed_chunks': len(chunks), 'undecoded_ranges': undecoded,
                      'conflicting_ranges': conflicts}


def source_text(origin, offset, size, instructions):
    lines = PROLOGUE.format(origin=origin).splitlines()
    source_map = {}
    cursor = 0
    for ins in instructions:
        relative = ins.address - origin
        if relative < cursor or ins.end > origin + size:
            raise ValueError('Instruction overlaps or crosses assembly chunk')
        if relative > cursor:
            lines.append('opaque 0x%x, 0x%x, 0x%x' % (cursor, offset + cursor, relative - cursor))
        body = ins.text if not ins.fallback else 'db ' + ','.join('0x%02x' % x for x in ins.raw)
        lines.append('c3_at 0x%x, %d, %s ; VA=%08X%s' %
                     (relative, len(ins.raw), body, ins.address,
                      ' OPAQUE-INSTRUCTION: ' + ins.fallback if ins.fallback else ''))
        source_map[len(lines)] = ins
        cursor = relative + len(ins.raw)
    if cursor < size:
        lines.append('opaque 0x%x, 0x%x, 0x%x' % (cursor, offset + cursor, size - cursor))
    return '\n'.join(lines) + '\n', source_map


def assemble(nasm, source, output):
    # All includes are relative to the source directory, not the calling shell.
    result = subprocess.run([str(nasm), '-O0', '-f', 'bin', source.name, '-o', str(output)],
                            cwd=source.parent, text=True, capture_output=True)
    return result.returncode, result.stderr


def export_chunk(project, nasm, item, instructions, original):
    source = project / item['source']
    output = project / 'build' / (source.stem + '.bin')
    for _ in range(8):
        text, source_map = source_text(item['va'], item['file_offset'], item['size'], instructions)
        source.write_text(text, encoding='utf-8', newline='\n')
        code, error = assemble(nasm, source, output)
        if code:
            changed = 0
            overflow = 0
            for line in error.splitlines():
                match = re.search(re.escape(source.name) + r':(\d+): error:', line)
                if match and int(match[1]) in source_map:
                    record = source_map[int(match[1])]
                    # A too-long instruction causes downstream TIMES errors.
                    # Repair the increases in overrun, not every later victim.
                    negative = re.search(r'TIMES value -(\d+) is negative', line)
                    if negative:
                        amount = int(negative[1])
                        introduced = amount > overflow
                        overflow = amount
                        if not introduced:
                            continue
                    if not record.fallback:
                        record.fallback = 'NASM rejects encoding: ' + line.split('error:', 1)[1].strip()
                        changed += 1
            if not changed:
                raise RuntimeError('Assembly failed for ' + str(source) + '\n' + error)
            continue
        data = output.read_bytes()
        if len(data) != item['size']:
            raise RuntimeError('Assembler changed chunk size')
        changed = 0
        for record in instructions:
            start = record.address - item['va']
            if data[start:start + len(record.raw)] != record.raw:
                if record.fallback:
                    raise RuntimeError('Opaque instruction encoding changed')
                record.fallback = 'NASM selects another encoding; original bytes retained explicitly'
                changed += 1
        if changed:
            continue
        if data != original[item['file_offset']:item['file_offset'] + item['size']]:
            raise RuntimeError('Unexplained byte difference in assembly chunk')
        item['source_sha256'] = digest(source.read_bytes())
        item['baseline_sha256'] = digest(data)
        item['instructions'] = len(instructions)
        item['reassembled_instructions'] = sum(not record.fallback for record in instructions)
        item['reassembled_bytes'] = sum(len(record.raw) for record in instructions if not record.fallback)
        item['opaque_instruction_bytes'] = sum(len(record.raw) for record in instructions if record.fallback)
        item['fallbacks'] = [{'va': row.address, 'size': len(row.raw), 'reason': row.fallback}
                             for row in instructions if row.fallback]
        return item
    raise RuntimeError('Assembly repair did not converge: ' + str(source))


def export_project(binary, index_path, project, nasm, workers=4, expected=TARGET):
    original = binary.read_bytes()
    if digest(original) != expected:
        raise ValueError('Input EXE hash differs from the pinned target')
    index = json.loads(index_path.read_text(encoding='utf-8'))
    if index['snapshot']['sha256'].lower() != expected:
        raise ValueError('Native index belongs to another EXE')
    if project.exists() and any(project.iterdir()):
        raise ValueError('Export directory is not empty; use a new directory to preserve edits')
    (project / 'asm').mkdir(parents=True, exist_ok=True)
    (project / 'build').mkdir()
    pe = load_pe(original)
    instructions, analysis = decode_index(pe, index)
    print('Decoded %d distinct indexed instructions; exporting mixed project' % len(instructions), flush=True)
    # The opaque template has ZEROES at every indexed instruction, including
    # fallbacks. Those instructions must come from the assembly source, never a
    # hidden second copy of the original code in the template.
    opaque = bytearray(original)
    for ins in instructions:
        off = pe.get_offset_from_rva(ins.address - pe.OPTIONAL_HEADER.ImageBase)
        opaque[off:off + len(ins.raw)] = bytes(len(ins.raw))
    (project / 'opaque.bin').write_bytes(opaque)
    groups, section_rows = [], []
    for number, section in enumerate(pe.sections):
        name = section.Name.rstrip(b'\0').decode('ascii', errors='replace')
        va = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        rows = [row for row in instructions if va <= row.address < va + section.SizeOfRawData]
        section_rows.append({'name': name, 'va': va, 'raw_offset': section.PointerToRawData,
                             'raw_size': section.SizeOfRawData, 'virtual_size': section.Misc_VirtualSize,
                             'executable': bool(section.Characteristics & 0x20000000),
                             'indexed_instruction_bytes': sum(len(row.raw) for row in rows)})
        if not rows:
            continue
        begin, row_index = 0, 0
        while begin < section.SizeOfRawData:
            end = min(begin + 65536, section.SizeOfRawData)
            block_rows = []
            while row_index < len(rows) and rows[row_index].address < va + end:
                row = rows[row_index]
                end = max(end, row.end - va)
                block_rows.append(row)
                row_index += 1
            item = {'source': 'asm/%02d_%08x.asm' % (number, va + begin), 'va': va + begin,
                    'file_offset': section.PointerToRawData + begin, 'size': end - begin}
            groups.append((item, block_rows))
            begin = end
    def run(group):
        return export_chunk(project, nasm, group[0], group[1], original)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        chunks = list(pool.map(run, groups))
    version = subprocess.check_output([str(nasm), '-v'], text=True).strip()
    manifest = {'schema': SCHEMA, 'kind': 'fixed-address-mixed-source',
                'original_sha256': expected, 'original_size': len(original),
                'index_sha256': digest(index_path.read_bytes()),
                'opaque_sha256': digest(opaque), 'image_base': pe.OPTIONAL_HEADER.ImageBase,
                'entry_va': pe.OPTIONAL_HEADER.ImageBase + pe.OPTIONAL_HEADER.AddressOfEntryPoint,
                'nasm_version': version, 'nasm_sha256': digest(nasm.read_bytes()),
                'sections': section_rows, 'analysis': analysis, 'chunks': chunks,
                'coverage': coverage(section_rows, chunks, len(original)),
                'runtime_tested': False, 'reference_path': str(binary.resolve()),
                'claim': 'Mixed assembly/binary reconstruction; NOT recovered standalone Delphi sources'}
    write_json(project / 'project.json', manifest)
    print(json.dumps(manifest['coverage'], indent=2), flush=True)
    return manifest


def coverage(sections, chunks, size):
    regenerated = sum(row['reassembled_bytes'] for row in chunks)
    fallback = sum(row['opaque_instruction_bytes'] for row in chunks)
    executable = sum(row['raw_size'] for row in sections if row['executable'])
    indexed = regenerated + fallback
    return {'nasm_reassembled_instructions': sum(row['reassembled_instructions'] for row in chunks),
            'nasm_reassembled_bytes': regenerated, 'opaque_indexed_instruction_bytes': fallback,
            'executable_section_raw_bytes': executable,
            'unindexed_executable_section_bytes': executable - indexed,
            'other_pe_bytes': size - executable,
            'warning': 'Unindexed executable bytes include both embedded data and unknown code; '
                       'none are counted as recovered source. ASM coverage is not Pascal recovery.'}


def exported_body(pe, name):
    exports = {row.name.decode('ascii'): row.address for row in pe.DIRECTORY_ENTRY_EXPORT.symbols
               if row.name and not row.forwarder}
    if 'Address_' + name in exports:
        getter = pe.get_data(exports['Address_' + name], 6)
        if len(getter) != 6 or getter[0] != 0xb8 or getter[5] != 0xc3:
            raise ValueError('Unsupported Pascal address getter: ' + name)
        return struct.unpack_from('<I', getter, 1)[0]
    if name in exports:
        return pe.OPTIONAL_HEADER.ImageBase + exports[name]
    raise ValueError('Pascal export not found: ' + name)


def compile_pascal(project, settings):
    def dependency(name):
        path = Path(name)
        return path if path.is_absolute() else inside(project, name)
    compiler = dependency(settings['compiler'])
    if digest(compiler.read_bytes()) != settings['compiler_sha256']:
        raise ValueError('Delphi compiler changed')
    for item in settings['libraries']:
        if digest(dependency(item['path']).read_bytes()) != item['sha256']:
            raise ValueError('Delphi library changed: ' + item['path'])
    for item in settings.get('compiler_support', []):
        if digest(dependency(item['path']).read_bytes()) != item['sha256']:
            raise ValueError('Delphi compiler support file changed: ' + item['path'])
    directory = inside(project, settings.get('source_directory', 'pascal'))
    entry = settings.get('entry_point', 'Cossacks.dpr')
    output_image = settings.get('output_image', 'Cossacks.exe')
    if Path(entry).name != entry or Path(output_image).name != output_image:
        raise ValueError('Pascal entry/output must be local filenames')
    (directory / 'build').mkdir(exist_ok=True)
    # Reuse pinned repository source trees without copying whole library units
    # into each carrier. Extra search directories must stay inside the project;
    # their files are still covered by the layer's normal source hashes.
    source_dirs = [inside(project, name) for name in settings.get('unit_directories', [])]
    if any(not path.is_dir() for path in source_dirs):
        raise ValueError('Pascal source search directory is missing')
    library_search = ';'.join([str(dependency(settings['library_directory'])),
                               *(str(path) for path in source_dirs)])
    flags = ['-B','-Q','-GD','-Ebuild','-Nbuild','-U'+library_search,
             '-$O+','-$R-','-$Q-','-$B-',entry]
    if source_dirs:
        search = ';'.join(str(path) for path in source_dirs)
        flags[-1:-1] = ['-I'+search, '-R'+search]
    result = subprocess.run([str(compiler), *flags], cwd=directory, capture_output=True,
                            text=True, errors='replace')
    (directory / 'build/compiler.log').write_text(result.stdout + result.stderr, encoding='utf-8')
    if result.returncode:
        raise RuntimeError('Pascal compilation failed:\n' + result.stdout + result.stderr)
    return load_pe((directory / 'build' / output_image).read_bytes())


def reference_free(code, address, pe):
    from rtl_catalog import cfg
    ranges = [(pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress,
               pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + section.Misc_VirtualSize)
              for section in pe.sections]
    complete, references = cfg(code, address, ranges)
    relocations = [entry.rva for block in getattr(pe, 'DIRECTORY_ENTRY_BASERELOC', [])
                   for entry in block.entries if entry.type]
    rva = address - pe.OPTIONAL_HEADER.ImageBase
    return complete and not references and not any(rva <= item < rva + len(code) for item in relocations)


def export_pascal(project):
    """Batch-integrate only literally identical, reference-free compiled bodies.

    The generated Pascal workbench is copied and compiled again inside the mixed
    project. Its stubs/startup are NEVER installed into the game. Address-dependent
    bodies are deferred instead of 'fixing' relocations by guessing.
    """
    manifest_path = project / 'project.json'
    manifest = json.loads(manifest_path.read_text(encoding='utf-8'))
    if (project / 'pascal').exists():
        raise ValueError('Pascal sources already exported; refusing to overwrite edits')
    reference = (ROOT / 'game/cossacks.exe').read_bytes()
    if digest(reference) != manifest['original_sha256']:
        raise ValueError('Pascal integration reference differs from mixed project')
    native = load_pe(reference)
    session = json.loads((ROOT / '.local/match/session.json').read_text(encoding='utf-8'))
    if session['reference_sha256'] != manifest['original_sha256']:
        raise ValueError('Matching session belongs to another game')
    directory = project / 'pascal'
    directory.mkdir()
    sources = []
    for source in sorted((ROOT / '.local/build/project').iterdir()):
        if source.suffix.lower() in ('.pas','.dpr','.inc'):
            target = directory / source.name
            target.write_bytes(source.read_bytes())
            sources.append({'path': 'pascal/' + source.name, 'sha256': digest(target.read_bytes())})
    compiler = ROOT / '.local/toolchains/original/DCC32.EXE'
    library = ROOT / '.local/toolchains/lib'
    settings = {'compiler': str(compiler), 'compiler_sha256': digest(compiler.read_bytes()),
                'library_directory': str(library), 'sources': sources,
                'libraries': [{'path': str(path), 'sha256': digest(path.read_bytes())}
                              for path in sorted(library.glob('*.dcu'))]}
    compiled = compile_pascal(project, settings)
    accepted, skipped = [], []
    occupied = []
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for row in session['functions']:
        comparison = row['comparison']
        name, address, size = comparison['name'], row['address'], comparison['original_bytes']
        if not comparison['exact'] or comparison['raw_equal'] != size:
            skipped.append({'name':name,'reason':'requires ABI/reference relocation proof or is not exact'})
            continue
        target = exported_body(compiled, name)
        code = compiled.get_data(target - compiled.OPTIONAL_HEADER.ImageBase, size)
        original = native.get_data(address - native.OPTIONAL_HEADER.ImageBase, size)
        if code != original or len(code) != size or not reference_free(code, target, compiled):
            skipped.append({'name':name,'reason':'fresh compiler output is not literal and reference-free'})
            continue
        if any(address < end and address + size > start for start, end in occupied):
            raise ValueError('Pascal bodies overlap')
        occupied.append((address, address + size))
        accepted.append({'name':name,'unit':row['unit'],'va':address,'size':size,
                         'file_offset':native.get_offset_from_rva(address - native.OPTIONAL_HEADER.ImageBase),
                         'baseline_sha256':digest(code),'instructions':len(list(md.disasm(code,address)))})
    settings['functions'] = accepted
    settings['skipped'] = skipped
    settings['claim'] = 'Only listed reference-free bodies come from Pascal. Workbench stubs/startup are excluded.'
    manifest['pascal'] = settings
    write_json(manifest_path, manifest)
    print(json.dumps({'pascal_bodies':len(accepted),'pascal_bytes':sum(row['size'] for row in accepted),
                      'deferred':len(skipped),'claim':settings['claim']}, indent=2), flush=True)
    return settings


def pascal_sets(manifest):
    return ([manifest['pascal']] if manifest.get('pascal') else []) + manifest.get('pascal_layers', [])


def apply_pascal(project, manifest, rebuilt, allow_changes):
    # Only edited camera sources need the camera placement backend. Untouched
    # camera layers keep their normal pinned replay proofs when another module
    # is edited; reinterpreting them as camera edits can reject valid SEH bodies.
    camera_layers = [s for s in pascal_sets(manifest) if s.get('module')=='camera']
    camera_changed = allow_changes and any(
        digest(inside(project, source['path']).read_bytes()) != source['sha256']
        for settings in camera_layers for source in settings['sources'])
    if camera_changed:
        ordinary={**manifest,'pascal_layers':[s for s in manifest.get('pascal_layers',[])if s.get('module')!='camera']}
        coverage=apply_pascal(project,ordinary,rebuilt,allow_changes)
        from camera_edit import apply_camera
        return apply_camera(project,manifest,rebuilt,coverage)
    settings_list = pascal_sets(manifest)
    if not settings_list:
        return dict(manifest['coverage'])
    total, instructions, opaque_bytes, opaque_instructions, bodies = 0, 0, 0, 0, 0
    stock_bytes, stock_bodies = 0, 0
    owned = []
    layout = pefile.PE(data=bytes(rebuilt), fast_load=True)
    for settings in settings_list:
        layer_allow_changes = allow_changes and settings.get('module') != 'camera'
        for source in settings['sources']:
            if not layer_allow_changes and digest(inside(project, source['path']).read_bytes()) != source['sha256']:
                raise ValueError('Pascal source changed: pass --allow-changes')
        compiled = compile_pascal(project, settings)
        mapped = None
        if any('map_symbol' in r for r in settings['functions']):
            from library_batch import map_entries, unique_names
            from rtl_catalog import canonical
            directory = inside(project, settings.get('source_directory', 'pascal'))
            map_path = directory / 'build' / (Path(settings.get('entry_point', 'Cossacks.dpr')).stem + '.map')
            mapped = unique_names(map_entries(map_path.read_text(encoding='utf-8'), compiled))
        for row in settings['functions']:
            offset, end = row['file_offset'], row['file_offset'] + row['size']
            if offset < 0 or end > len(rebuilt) or end <= offset:
                raise ValueError('Invalid Pascal output range')
            if any(offset < b and end > a for a, b in owned):
                raise ValueError('Pascal layers have overlapping output ranges')
            # The file offset must represent this VA in the pinned PE layout,
            # not an arbitrary header/data overwrite selected by a manifest.
            expected = layout.get_offset_from_rva(row['va'] - manifest['image_base'])
            if expected != offset:
                raise ValueError('Pascal VA/file offset mismatch')
            owned.append((offset, end))
            if 'map_symbol' in row:
                target = mapped.get(canonical(row['map_symbol']))
                if target is None:
                    raise ValueError('Linked library symbol no longer unique: ' + row['name'])
            else:
                try:
                    target = exported_body(compiled, row['name'])
                except ValueError:
                    if 'link_proof' not in row:
                        raise
                    target = row['link_proof']['compiled_va']
            code = compiled.get_data(target - compiled.OPTIONAL_HEADER.ImageBase, row['size'])
            if 'link_proof' in row:
                if 'cfg_profile' in row['link_proof']:
                    from nested_save_link import replay as replay_nested
                    native_layout=pefile.PE(data=bytes(rebuilt),fast_load=True)
                    native_layout.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
                    code = replay_nested(code, target, compiled, row['va'], row['link_proof'], native_layout, layer_allow_changes)
                else:
                    from address_link import replay_link
                    code = replay_link(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
            elif not reference_free(code, target, compiled):
                raise ValueError('Pascal edit introduces unproven external references: ' + row['name'])
            if not layer_allow_changes and digest(code) != row['baseline_sha256']:
                raise ValueError('Pascal function differs from verified baseline: ' + row['name'])
            # A fixed-slot edit cannot grow/shrink a function; CFG and reference
            # validation reject overflow or an unproven new dependency.
            rebuilt[offset:end] = code
            total += row['size']
            instructions += row['instructions']
            bodies += 1
            if settings.get('origin') == 'stock_dcu':
                stock_bytes += row['size']
                stock_bodies += 1
            for chunk in manifest['chunks']:
                for fallback in chunk['fallbacks']:
                    if row['va'] <= fallback['va'] < row['va'] + row['size']:
                        opaque_bytes += fallback['size']
                        opaque_instructions += 1
    result = dict(manifest['coverage'])
    result['pascal_recompiled_bodies'] = bodies - stock_bodies
    result['pascal_recompiled_bytes'] = total - stock_bytes
    result['stock_dcu_linked_bodies'] = stock_bodies
    result['stock_dcu_linked_bytes'] = stock_bytes
    result['nasm_reassembled_bytes'] -= total - opaque_bytes
    result['nasm_reassembled_instructions'] -= instructions - opaque_instructions
    result['opaque_indexed_instruction_bytes'] -= opaque_bytes
    return result


def publish_project(project, destination, nasm):
    """Private-repository snapshot, including code, executable and dependencies.

    User-authorized private storage only. This does not grant a license to the
    game or Delphi compiler, nor does it turn opaque material into recovered code.
    """
    if destination.exists() and any(destination.iterdir()):
        raise ValueError('Snapshot destination is not empty; refusing to overwrite edits')
    manifest = json.loads((project / 'project.json').read_text(encoding='utf-8'))
    report = json.loads((project / 'build/report.json').read_text(encoding='utf-8'))
    executable = project / 'build/cossacks.exe'
    if (not report['whole_file_byte_exact'] or report['sha256'] != manifest['original_sha256']
            or digest(executable.read_bytes()) != report['sha256']):
        raise ValueError('Publish requires the verified, unmodified baseline build')
    destination.mkdir(parents=True, exist_ok=True)
    def copy(source, relative):
        target = inside(destination, relative)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, target)
        return target
    copy(project / 'opaque.bin', 'opaque.bin')
    for chunk in manifest['chunks']:
        source = inside(project, chunk['source'])
        if digest(source.read_bytes()) != chunk['source_sha256']:
            raise ValueError('Assembly source changed after baseline build')
        copy(source, chunk['source'])
    copy(nasm, 'tools/nasm.exe')
    license_path=next((p for p in (nasm.parent/'LICENSE',nasm.parent/'NASM-LICENSE') if p.is_file()),None)
    if license_path is None:
        raise ValueError('NASM license file not found beside the compiler')
    copy(license_path, 'tools/NASM-LICENSE')
    for settings in pascal_sets(manifest):
        for item in settings['sources']:
            source = inside(project, item['path'])
            if digest(source.read_bytes()) != item['sha256']:
                raise ValueError('Pascal source changed after baseline build')
            copy(source, item['path'])
        compiler = Path(settings['compiler'])
        if not compiler.is_absolute():
            compiler = inside(project, settings['compiler'])
        support = []
        for source in sorted(compiler.parent.iterdir()):
            if source.is_file() and '~' not in source.name and source.suffix.lower() in ('.exe','.dll'):
                relative = 'tools/Delphi7/bin/' + source.name
                target = copy(source, relative)
                support.append({'path':relative,'sha256':digest(target.read_bytes())})
        settings['compiler'] = 'tools/Delphi7/bin/' + compiler.name
        settings['compiler_support'] = support
        libraries = []
        for item in settings['libraries']:
            source = Path(item['path'])
            if not source.is_absolute():
                source = inside(project, item['path'])
            # The archived media has explicit DOS 8.3 aliases beside long names.
            # On an NTFS destination these can alias and overwrite a different
            # long-name file. '~' is not a Pascal unit identifier: only long-name
            # units are compiler inputs. Preserve their exact hashes instead.
            if '~' in source.name:
                continue
            relative = 'tools/Delphi7/lib/' + source.name
            target = copy(source, relative)
            if digest(target.read_bytes()) != item['sha256']:
                raise ValueError('Library changed before publishing')
            item['path'] = relative
            libraries.append(item)
        settings['libraries'] = libraries
        settings['library_directory'] = 'tools/Delphi7/lib'
    copy(executable, 'build/cossacks.exe')
    # Curated evidence is part of the portable project, not hidden in .local.
    # Generated candidate contracts are needed to validate later source edits.
    for pattern in ('*-report.json','*-candidates.json','batch-state.json','batch-events.jsonl',
                    'pipeline-state.json','pipeline-events.jsonl'):
        for source in sorted((project/'build').glob(pattern)):
            copy(source,'build/'+source.name)
    worker=ROOT/'.local/behavior-worker/behavior_worker.exe'
    if worker.is_file():
        copy(worker,'tools/behavior_worker.exe')
    pe_worker=ROOT/'.local/behavior-worker/pe_leaf_worker.exe'
    if pe_worker.is_file():
        copy(pe_worker,'tools/pe_leaf_worker.exe')
    if (project / 'build/source-edit-proof.json').is_file():
        copy(project / 'build/source-edit-proof.json', 'build/source-edit-proof.json')
        test_image = project / 'build/cossacks.source-edit-test.exe'
        if test_image.is_file():
            copy(test_image, 'build/cossacks.source-edit-test.exe')
    manifest['private_snapshot'] = True
    manifest['reference_path'] = str(ROOT / 'game/cossacks.exe')
    report['snapshot_output'] = 'build/cossacks.exe'
    write_json(destination / 'project.json', manifest)
    write_json(destination / 'build/report.json', report)
    print('Private mixed snapshot: ' + str(destination), flush=True)


def build_project(project, nasm, output=None, allow_changes=False, workers=4):
    manifest = json.loads((project / 'project.json').read_text(encoding='utf-8'))
    if manifest['schema'] != SCHEMA or manifest['kind'] != 'fixed-address-mixed-source':
        raise ValueError('Unsupported mixed project schema')
    template = inside(project, 'opaque.bin').read_bytes()
    if digest(template) != manifest['opaque_sha256'] or len(template) != manifest['original_size']:
        raise ValueError('Opaque material was changed or truncated')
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
        if not allow_changes and digest(data) != row['baseline_sha256']:
            raise ValueError('Assembler output differs from verified baseline')
        return row, data
    rebuilt = bytearray(template)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for row, data in pool.map(run, manifest['chunks']):
            rebuilt[row['file_offset']:row['file_offset'] + row['size']] = data
    final_coverage = apply_pascal(project, manifest, rebuilt, allow_changes)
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
    write_json(project / 'build/report.json', report)
    print(json.dumps(report, ensure_ascii=False, indent=2), flush=True)
    return report


def main(args=None):
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('setup')
    publish = commands.add_parser('publish')
    publish.add_argument('--project', type=Path, default=DEFAULT_PROJECT)
    publish.add_argument('--destination', type=Path, default=ROOT / 'mixed')
    publish.add_argument('--nasm', type=Path)
    pascal = commands.add_parser('pascal')
    pascal.add_argument('--project', type=Path, default=DEFAULT_PROJECT)
    export = commands.add_parser('export')
    export.add_argument('--binary', type=Path, default=ROOT / 'game/cossacks.exe')
    export.add_argument('--index', type=Path, default=ROOT / 'reference/native_ranges.json')
    export.add_argument('--project', type=Path, default=DEFAULT_PROJECT)
    build = commands.add_parser('build')
    build.add_argument('--project', type=Path, default=DEFAULT_PROJECT)
    build.add_argument('--output', type=Path)
    build.add_argument('--allow-changes', action='store_true')
    for command in (export, build):
        command.add_argument('--nasm', type=Path)
        command.add_argument('--workers', type=int, default=4)
    options = parser.parse_args(args)
    if options.command == 'setup':
        return setup_nasm()
    if options.command == 'pascal':
        export_pascal(options.project.resolve())
        return
    if options.command == 'publish':
        publish_project(options.project.resolve(), options.destination.resolve(), nasm_path(options.nasm))
        return
    if options.workers < 1 or options.workers > 32:
        parser.error('--workers must be between 1 and 32')
    project = options.project.resolve()
    bundled = project / 'tools/nasm.exe'
    nasm = nasm_path(options.nasm or (bundled if bundled.exists() else None))
    if options.command == 'export':
        export_project(options.binary.resolve(), options.index.resolve(), project, nasm, options.workers)
    else:
        build_project(project, nasm, options.output, options.allow_changes, options.workers)


if __name__ == '__main__':
    main()
