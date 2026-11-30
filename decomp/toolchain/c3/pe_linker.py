"""Delphi 7 linker structures generated from a typed text description (cossacks_pe.toml).

    image = Image(load('cossacks_pe.toml'), variant='drm-free')
    for region in image.regions():          # file offset, VA, bytes and NASM text of each structure
        ...

Rules implemented here are those of the Delphi 7 linker 2.25 (checked against a fresh link by check.py --oracle):
  * sections follow each other at section_alignment (VA) and file_alignment (raw); raw size is the virtual size
    rounded up to file_alignment, zero for sections without raw data, whose raw pointer is the running offset;
  * one reserved, unnamed record follows the last section: next VA, next raw offset, zero sizes;
  * SizeOfCode / SizeOfInitializedData / SizeOfUninitializedData sum the raw sizes of sections flagged
    CNT_CODE / CNT_INITIALIZED_DATA / CNT_UNINITIALIZED_DATA; SizeOfImage ends at the aligned end of the last section;
  * data directories record the RVA and content size of the section named in the description;
  * import directory: descriptors (ILT, stamp and chain zero), then one IAT per library, then for each library
    its NUL-terminated name and for each routine a hint word (0) and its name, every string padded to an even
    offset (the layout of decomp/experiments/pe-import-layout-20261124/layout.py);
  * export directory: header, function RVAs in reverse clause order, name RVAs and ordinals sorted by name,
    module name, then the names in sorted order, without padding;
  * TLS directory: .tls start and end, the index variable, AddressOfCallBacks at the directory's own
    SizeOfZeroFill field; its four VAs are the last relocation block of .reloc, closed by ABSOLUTE entries;
  * every section's raw data is padded with zeros from its virtual size to its raw size.
"""
import struct

try:
    import tomllib
except ImportError:  # Python 3.10
    import tomli as tomllib

SECTION_FLAGS = {
    'CNT_CODE': 0x20, 'CNT_INITIALIZED_DATA': 0x40, 'CNT_UNINITIALIZED_DATA': 0x80,
    'MEM_DISCARDABLE': 0x02000000, 'MEM_NOT_CACHED': 0x04000000, 'MEM_NOT_PAGED': 0x08000000,
    'MEM_SHARED': 0x10000000, 'MEM_EXECUTE': 0x20000000, 'MEM_READ': 0x40000000, 'MEM_WRITE': 0x80000000,
}
FILE_FLAGS = {
    'RELOCS_STRIPPED': 0x1, 'EXECUTABLE_IMAGE': 0x2, 'LINE_NUMS_STRIPPED': 0x4, 'LOCAL_SYMS_STRIPPED': 0x8,
    'AGGRESSIVE_WS_TRIM': 0x10, 'LARGE_ADDRESS_AWARE': 0x20, 'BYTES_REVERSED_LO': 0x80, '32BIT_MACHINE': 0x100,
    'DEBUG_STRIPPED': 0x200, 'REMOVABLE_RUN_FROM_SWAP': 0x400, 'NET_RUN_FROM_SWAP': 0x800, 'SYSTEM': 0x1000,
    'DLL': 0x2000, 'UP_SYSTEM_ONLY': 0x4000, 'BYTES_REVERSED_HI': 0x8000,
}
DLL_FLAGS = {'DYNAMIC_BASE': 0x40, 'FORCE_INTEGRITY': 0x80, 'NX_COMPAT': 0x100, 'NO_ISOLATION': 0x200,
             'NO_SEH': 0x400, 'NO_BIND': 0x800, 'WDM_DRIVER': 0x2000, 'TERMINAL_SERVER_AWARE': 0x8000}
MACHINES = {'I386': 0x14C}
MAGICS = {'PE32': 0x10B}
SUBSYSTEMS = {'NATIVE': 1, 'WINDOWS_GUI': 2, 'WINDOWS_CUI': 3}
DIRECTORIES = ['EXPORT', 'IMPORT', 'RESOURCE', 'EXCEPTION', 'SECURITY', 'BASERELOC', 'DEBUG', 'ARCHITECTURE',
               'GLOBALPTR', 'TLS', 'LOAD_CONFIG', 'BOUND_IMPORT', 'IAT', 'DELAY_IMPORT', 'COM_DESCRIPTOR', 'RESERVED']
HIGHLOW, ABSOLUTE = 3, 0


def require(test, message):
    if not test:
        raise ValueError(message)


def load(path):
    with open(path, 'rb') as f:
        return tomllib.load(f)


def loads(text):
    return tomllib.loads(text)


def align(value, alignment):
    return (value + alignment - 1) // alignment * alignment


def flags(names, table):
    value = 0
    for name in names:
        require(name in table, 'Unknown flag ' + name)
        value |= table[name]
    return value


def version(text):
    major, minor = (int(part) for part in text.split('.'))
    return major, minor


# 16-bit encodings of the DOS stub instructions (the closed set the stub uses)
REG16 = {'ax': 0, 'cx': 1, 'dx': 2, 'bx': 3, 'sp': 4, 'bp': 5, 'si': 6, 'di': 7}
REG8 = {'al': 0, 'cl': 1, 'dl': 2, 'bl': 3, 'ah': 4, 'ch': 5, 'dh': 6, 'bh': 7}
SEGMENT_PUSH = {'es': 0x06, 'cs': 0x0E, 'ss': 0x16, 'ds': 0x1E}
SEGMENT_POP = {'es': 0x07, 'ss': 0x17, 'ds': 0x1F}


def encode16(instruction):
    op, _, rest = instruction.partition(' ')
    args = [a.strip() for a in rest.split(',')] if rest else []
    if op == 'nop' and not args:
        return b'\x90'
    if op == 'push' and len(args) == 1 and args[0] in SEGMENT_PUSH:
        return bytes([SEGMENT_PUSH[args[0]]])
    if op == 'pop' and len(args) == 1 and args[0] in SEGMENT_POP:
        return bytes([SEGMENT_POP[args[0]]])
    if op == 'int' and len(args) == 1:
        return bytes([0xCD, int(args[0], 0)])
    if op == 'mov' and len(args) == 2 and args[0] in REG16:
        return bytes([0xB8 + REG16[args[0]]]) + struct.pack('<H', int(args[1], 0))
    if op == 'mov' and len(args) == 2 and args[0] in REG8:
        return bytes([0xB0 + REG8[args[0]], int(args[1], 0)])
    raise ValueError('Unsupported DOS stub instruction ' + instruction)


def nasm_string(data):
    """NASM `db` operands for bytes: printable runs quoted, the rest numeric."""
    parts, run = [], ''
    for b in data:
        c = chr(b)
        if 32 <= b < 127 and c != "'":
            run += c
            continue
        if run:
            parts.append("'" + run + "'")
            run = ''
        parts.append(str(b))
    if run:
        parts.append("'" + run + "'")
    return ', '.join(parts)


class Emitter:
    """Bytes and the equivalent NASM lines of one structure."""

    def __init__(self, name, file_offset, va):
        self.name, self.file_offset, self.va = name, file_offset, va
        self.data = bytearray()
        self.lines = []
        self.fields = []  # (relative offset, size, field name)

    def field(self, name, fmt, value, text=None):
        packed = struct.pack('<' + fmt, value)
        self.fields.append((len(self.data), len(packed), name))
        self.data += packed
        op = {1: 'db', 2: 'dw', 4: 'dd'}[len(packed)]
        operand, _, note = (text if text is not None else hex(value)).partition(' ; ')
        self.lines.append('    %s %s ; %s' % (op, operand, name + (' (%s)' % note if note else '')))

    def bytes(self, name, data):
        if not data:
            return
        self.fields.append((len(self.data), len(data), name))
        self.data += data
        if not any(data):
            self.lines.append('    times %d db 0 ; %s' % (len(data), name))
        else:
            self.lines.append('    db %s ; %s' % (nasm_string(data), name))

    def code16(self, name, instructions):
        start = len(self.data)
        self.lines.append('bits 16')
        for ins in instructions:
            self.data += encode16(ins)
            self.lines.append('    %s ; %s' % (ins, name))
        self.lines.append('bits 32')
        self.fields.append((start, len(self.data) - start, name))

    def zero_to(self, name, size):
        require(len(self.data) <= size, name + ' overflows its space')
        self.bytes(name, bytes(size - len(self.data)))

    def asm(self):
        head = ['; %s, generated by pe_linker.py from the linker description' % self.name,
                'bits 32', 'org %#x' % self.va]
        return ('\n'.join(head + self.lines) + '\n').encode('ascii')


class Region:
    def __init__(self, name, file_offset, va, data, asm, fields):
        self.name, self.file_offset, self.va, self.data, self.asm, self.fields = name, file_offset, va, bytes(data), asm, fields

    @property
    def end(self):
        return self.file_offset + len(self.data)


class Image:
    def __init__(self, desc, variant='drm-free'):
        require(desc.get('schema') == 1, 'Unknown description schema')
        require(variant in desc['variants'], 'Unknown variant ' + variant)
        self.desc, self.variant = desc, desc['variants'][variant]
        opt = desc['optional_header']
        self.base, self.salign, self.falign = opt['image_base'], opt['section_alignment'], opt['file_alignment']
        self.symbols = desc['layout']['symbols']
        self.imports_data, self.import_strings = self._imports()
        self.exports_data = None
        self.sections = self._layout()
        self.exports_data = self._exports()
        self.tls_data = self._tls()

    # ---- layout -------------------------------------------------------------------------------------------
    def content_size(self, section):
        kind = section.get('content', 'layout')
        if kind == 'layout':
            return self.desc['layout']['section_sizes'][section['name']]
        if kind == 'imports':
            return len(self.imports_data)
        if kind == 'exports':
            return self.export_size()
        if kind == 'tls_directory':
            return 24
        raise ValueError('Unknown section content ' + kind)

    def _layout(self):
        opt = self.desc['optional_header']
        va = align(opt['size_of_headers'], self.salign)
        raw = opt['size_of_headers']
        rows = []
        for s in self.desc['sections']:
            vsize = self.content_size(s)
            rsize = align(vsize, self.falign) if s.get('raw_data', True) else 0
            rows.append(dict(name=s['name'], va=va, vsize=vsize, raw=raw, rsize=rsize,
                             chars=flags(s['characteristics'], SECTION_FLAGS)))
            va = align(va + vsize, self.salign)
            raw += rsize
        for s in self.variant.get('append_sections', []):
            rows.append(dict(name=s['name'], va=va, vsize=s['virtual_size'], raw=raw, rsize=s['raw_size'],
                             chars=flags(s['characteristics'], SECTION_FLAGS), appended=True))
            va = align(va + s['virtual_size'], self.salign)
            raw += s['raw_size']
        self.next_va, self.next_raw = va, raw
        return rows

    def section(self, name):
        found = [s for s in self.sections if s['name'] == name]
        require(len(found) == 1, 'Unknown section ' + name)
        return found[0]

    def rva(self, symbol):
        require(symbol in self.symbols, 'Unknown symbol ' + symbol)
        return self.symbols[symbol] - self.base

    def entry_rva(self):
        entry = self.variant.get('entry', self.desc['optional_header']['entry'])
        if isinstance(entry, str):
            return self.rva(entry)
        return self.section(entry['section'])['va'] + entry['offset']

    # ---- imports ------------------------------------------------------------------------------------------
    def _imports(self):
        imp = self.desc['imports']
        require(imp.get('hints', 'zero') == 'zero', 'Only zero hints are described')
        groups = [(lib['dll'], lib['functions']) for lib in imp['library']]
        sec = next(s for s in self.desc['sections'] if s.get('content') == 'imports')
        # the import section's RVA depends only on the sections before it
        rva = align(self.desc['optional_header']['size_of_headers'], self.desc['optional_header']['section_alignment'])
        for s in self.desc['sections']:
            if s is sec:
                break
            require(s.get('content', 'layout') == 'layout', 'Generated section before .idata')
            rva = align(rva + self.desc['layout']['section_sizes'][s['name']], self.desc['optional_header']['section_alignment'])
        iat = (len(groups) + 1) * 20
        names = iat + sum(4 * (len(f) + 1) for _, f in groups)
        out = bytearray(names)
        strings = []  # (offset, end, role, library, routine)

        def append(text, role, dll, routine=None):
            offset = len(out)
            out.extend(text.encode('ascii') + b'\0')
            strings.append((offset, len(out), role, dll, routine))
            if len(out) % 2:
                out.append(0)
            return rva + offset

        for index, (dll, functions) in enumerate(groups):
            struct.pack_into('<5I', out, index * 20, 0, 0, 0, append(dll, 'library', dll), rva + iat)
            for f in functions:
                address = rva + len(out)
                out.extend(b'\0\0')  # hint
                append(f, 'routine', dll, f)
                struct.pack_into('<I', out, iat, address)
                iat += 4
            iat += 4
        self.import_rva = rva
        return bytes(out), strings

    # ---- exports ------------------------------------------------------------------------------------------
    def export_entries(self):
        clause = self.desc['exports']['clause']
        entries = [e if isinstance(e, dict) else dict(name=e, symbol=e) for e in clause]
        return list(reversed(entries))  # Delphi 7: function index follows reverse declaration order

    def export_size(self):
        exp = self.desc['exports']
        entries = self.export_entries()
        n = len(entries)
        return 40 + 10 * n + len(exp['module']) + 1 + sum(len(e['name']) + 1 for e in entries)

    def _exports(self):
        exp = self.desc['exports']
        sec = next(s for s in self.sections if s['name'] == self.desc['data_directories']['EXPORT'])
        base = sec['va']
        entries = self.export_entries()
        n = len(entries)
        e = Emitter('export directory', sec['raw'], self.base + base)
        functions, names, ordinals = base + 40, base + 40 + 4 * n, base + 40 + 8 * n
        module = ordinals + 2 * n
        by_name = sorted(range(n), key=lambda i: entries[i]['name'].encode('ascii'))
        name_rva, cursor = {}, module + len(exp['module']) + 1
        for i in by_name:
            name_rva[i] = cursor
            cursor += len(entries[i]['name']) + 1
        major, minor = version(exp['version'])
        e.field('Characteristics', 'I', 0)
        e.field('TimeDateStamp', 'I', exp['timestamp'])
        e.field('MajorVersion', 'H', major)
        e.field('MinorVersion', 'H', minor)
        e.field('Name', 'I', module, '%#x ; RVA of %s' % (module, exp['module']))
        e.field('Base', 'I', exp['ordinal_base'])
        e.field('NumberOfFunctions', 'I', n)
        e.field('NumberOfNames', 'I', n)
        e.field('AddressOfFunctions', 'I', functions)
        e.field('AddressOfNames', 'I', names)
        e.field('AddressOfNameOrdinals', 'I', ordinals)
        for i, entry in enumerate(entries):
            e.field('function %d: %s' % (exp['ordinal_base'] + i, entry['symbol']), 'I', self.rva(entry['symbol']),
                    '%#x - %#x' % (self.symbols[entry['symbol']], self.base))
        for i in by_name:
            e.field('name of ' + entries[i]['name'], 'I', name_rva[i])
        for i in by_name:
            e.field('ordinal index of ' + entries[i]['name'], 'H', i)
        e.bytes('module name', exp['module'].encode('ascii') + b'\0')
        for i in by_name:
            e.bytes('export name', entries[i]['name'].encode('ascii') + b'\0')
        require(len(e.data) == self.export_size(), 'Export size rule')
        self.export_emitter = e
        return bytes(e.data)

    # ---- TLS ----------------------------------------------------------------------------------------------
    def _tls(self):
        tls = self.desc['tls']
        sec = self.section(self.desc['data_directories']['TLS'])
        data = self.section(tls['data'])
        e = Emitter('TLS directory', sec['raw'], self.base + sec['va'])
        require(tls['callbacks'] == 'own-zero-field', 'Only the Delphi 7 callback convention is described')
        e.field('StartAddressOfRawData', 'I', self.base + data['va'], '%#x ; %s' % (self.base + data['va'], tls['data']))
        e.field('EndAddressOfRawData', 'I', self.base + data['va'] + data['vsize'])
        e.field('AddressOfIndex', 'I', self.base + self.rva(tls['index']), '%#x ; %s' % (self.base + self.rva(tls['index']), tls['index']))
        e.field('AddressOfCallBacks', 'I', self.base + sec['va'] + 16, '%#x ; own SizeOfZeroFill: empty list' % (self.base + sec['va'] + 16))
        e.field('SizeOfZeroFill', 'I', tls['size_of_zero_fill'])
        e.field('Characteristics', 'I', tls['characteristics'])
        self.tls_emitter = e
        return bytes(e.data)

    def tls_relocation_block(self):
        tls = self.desc['tls']
        rdata = self.section(self.desc['data_directories']['TLS'])
        reloc = self.section(self.desc['data_directories']['BASERELOC'])
        entries = [(HIGHLOW << 12) | ((rdata['va'] + k) & 0xFFF) for k in (0, 4, 8, 12)]
        entries += [ABSOLUTE << 12] * tls['relocation_padding']
        size = 8 + 2 * len(entries)
        page = rdata['va'] & ~0xFFF
        at = reloc['vsize'] - size  # the TLS block closes the relocation table
        e = Emitter('TLS relocation block', reloc['raw'] + at, self.base + reloc['va'] + at)
        e.field('VirtualAddress (page of %s)' % rdata['name'], 'I', page)
        e.field('SizeOfBlock', 'I', size)
        for k in range(4):
            e.field('HIGHLOW at TLS directory +%d' % (4 * k), 'H', entries[k],
                    '(%d << 12) | ((%#x + %d) & 0xfff)' % (HIGHLOW, rdata['va'], 4 * k))
        for k in range(tls['relocation_padding']):
            e.field('ABSOLUTE padding entry', 'H', 0)
        return e

    # ---- headers ------------------------------------------------------------------------------------------
    def headers(self):
        d, opt, coff = self.desc, self.desc['optional_header'], self.desc['coff']
        dos, stub = d['dos_header'], d['dos_stub']
        e = Emitter('PE headers', 0, self.base)
        require(dos['signature'] == 'MZ', 'DOS signature')
        e.bytes('e_magic', b'MZ')
        for name, key in (('e_cblp', 'bytes_on_last_page'), ('e_cp', 'pages'), ('e_crlc', 'relocations'),
                          ('e_cparhdr', 'header_paragraphs'), ('e_minalloc', 'min_alloc'), ('e_maxalloc', 'max_alloc'),
                          ('e_ss', 'initial_ss'), ('e_sp', 'initial_sp'), ('e_csum', 'checksum'), ('e_ip', 'initial_ip'),
                          ('e_cs', 'initial_cs'), ('e_lfarlc', 'relocation_table'), ('e_ovno', 'overlay')):
            e.field(name, 'H', dos[key])
        e.bytes('e_res, e_oemid, e_oeminfo, e_res2', bytes(0x3C - len(e.data)))
        e.field('e_lfanew', 'I', dos['pe_header'])
        require(len(e.data) == dos['header_paragraphs'] * 16, 'DOS stub start')
        e.code16('DOS stub', stub['code'])
        message_at = len(e.data) - dos['header_paragraphs'] * 16
        require(f"mov dx, {message_at:#x}" in stub['code'], 'DOS stub message offset')
        e.bytes('DOS stub message', stub['message'].encode('ascii'))
        e.bytes('DOS stub trailer', stub['trailer'].encode('ascii'))
        e.zero_to('zero fill to PE header', dos['pe_header'])
        sections = self.sections
        reserved = self.variant.get('reserved_record', True)
        e.bytes('PE signature', b'PE\0\0')
        e.field('Machine', 'H', MACHINES[coff['machine']])
        e.field('NumberOfSections', 'H', len(sections))
        e.field('TimeDateStamp', 'I', coff['timestamp'])
        e.field('PointerToSymbolTable', 'I', coff['symbol_table'])
        e.field('NumberOfSymbols', 'I', coff['symbols'])
        e.field('SizeOfOptionalHeader', 'H', 96 + 8 * opt['rva_and_sizes'])
        e.field('Characteristics', 'H', flags(coff['characteristics'], FILE_FLAGS), '%#x ; %s' % (
            flags(coff['characteristics'], FILE_FLAGS), ' | '.join(coff['characteristics'])))
        linker = version(opt['linker_version'])
        total = lambda flag: sum(s['rsize'] for s in sections if s['chars'] & SECTION_FLAGS[flag])
        e.field('Magic', 'H', MAGICS[opt['magic']])
        e.field('MajorLinkerVersion', 'B', linker[0])
        e.field('MinorLinkerVersion', 'B', linker[1])
        e.field('SizeOfCode', 'I', total('CNT_CODE'))
        e.field('SizeOfInitializedData', 'I', total('CNT_INITIALIZED_DATA'))
        e.field('SizeOfUninitializedData', 'I', total('CNT_UNINITIALIZED_DATA'))
        entry = self.entry_rva()
        e.field('AddressOfEntryPoint', 'I', entry)
        e.field('BaseOfCode', 'I', self.section(opt['base_of_code'])['va'])
        e.field('BaseOfData', 'I', self.section(opt['base_of_data'])['va'])
        e.field('ImageBase', 'I', self.base)
        e.field('SectionAlignment', 'I', self.salign)
        e.field('FileAlignment', 'I', self.falign)
        for label, key in (('OperatingSystem', 'os_version'), ('Image', 'image_version'), ('Subsystem', 'subsystem_version')):
            major, minor = version(opt[key])
            e.field('Major%sVersion' % label, 'H', major)
            e.field('Minor%sVersion' % label, 'H', minor)
        e.field('Win32VersionValue', 'I', opt['win32_version_value'])
        e.field('SizeOfImage', 'I', align(sections[-1]['va'] + sections[-1]['vsize'], self.salign))
        e.field('SizeOfHeaders', 'I', opt['size_of_headers'])
        e.field('CheckSum', 'I', opt['checksum'])
        e.field('Subsystem', 'H', SUBSYSTEMS[opt['subsystem']])
        e.field('DllCharacteristics', 'H', flags(opt['dll_characteristics'], DLL_FLAGS))
        for name in ('stack_reserve', 'stack_commit', 'heap_reserve', 'heap_commit', 'loader_flags'):
            e.field(name, 'I', opt[name])
        e.field('NumberOfRvaAndSizes', 'I', opt['rva_and_sizes'])
        dirs = d['data_directories']
        require(set(dirs) <= set(DIRECTORIES[:opt['rva_and_sizes']]), 'Unknown data directory')
        for name in DIRECTORIES[:opt['rva_and_sizes']]:
            s = self.section(dirs[name]) if name in dirs else dict(va=0, vsize=0, name='')
            e.field('%s directory RVA' % name, 'I', s['va'], '%#x ; %s' % (s['va'], s['name']) if s['va'] else '0')
            e.field('%s directory size' % name, 'I', s['vsize'])
        for s in sections:
            self._record(e, s['name'], s['vsize'], s['va'], s['rsize'], s['raw'], s['chars'])
        if reserved:
            self._record(e, '', 0, self.next_va, 0, self.next_raw,
                         flags(d['reserved_record']['characteristics'], SECTION_FLAGS))
        e.zero_to('zero fill to SizeOfHeaders', opt['size_of_headers'])
        return e

    def _record(self, e, name, vsize, va, rsize, raw, chars):
        label = name or 'reserved record'
        e.bytes(label + ' Name', name.encode('ascii').ljust(8, b'\0'))
        e.field(label + ' VirtualSize', 'I', vsize)
        e.field(label + ' VirtualAddress', 'I', va)
        e.field(label + ' SizeOfRawData', 'I', rsize)
        e.field(label + ' PointerToRawData', 'I', raw)
        e.field(label + ' PointerToRelocations', 'I', 0)
        e.field(label + ' PointerToLinenumbers', 'I', 0)
        e.field(label + ' NumberOfRelocations', 'H', 0)
        e.field(label + ' NumberOfLinenumbers', 'H', 0)
        names = [k for k, v in SECTION_FLAGS.items() if chars & v]
        e.field(label + ' Characteristics', 'I', chars, '%#x ; %s' % (chars, ' | '.join(names)))

    # ---- regions ------------------------------------------------------------------------------------------
    def padding(self, name):
        s = self.section(name)
        start = s['raw'] + s['vsize']
        return Region(name + ' file-alignment padding', start, self.base + s['va'] + s['vsize'],
                      bytes(s['rsize'] - s['vsize']), None, [])

    def import_name(self, library):
        hits = [x for x in self.import_strings if x[2] == 'library' and x[3] == library]
        require(len(hits) >= 1, 'Unknown import library ' + library)
        sec = self.section(self.desc['data_directories']['IMPORT'])
        out = []
        for offset, end, _, dll, _ in hits:
            out.append(Region('import library name ' + dll, sec['raw'] + offset, self.base + sec['va'] + offset,
                              self.imports_data[offset:end], None, []))
        return out

    def regions(self):
        """Every structure this description produces, as (name, file offset, VA, bytes, NASM text)."""
        out = []
        h = self.headers()
        out.append(Region('PE headers', 0, self.base, h.data, h.asm(), h.fields))
        imp = self.section(self.desc['data_directories']['IMPORT'])
        out.append(Region('import directory', imp['raw'], self.base + imp['va'], self.imports_data, None, []))
        e = self.export_emitter
        out.append(Region('export directory', e.file_offset, e.va, e.data, e.asm(), e.fields))
        t = self.tls_emitter
        out.append(Region('TLS directory', t.file_offset, t.va, t.data, t.asm(), t.fields))
        r = self.tls_relocation_block()
        out.append(Region('TLS relocation block', r.file_offset, r.va, r.data, r.asm(), r.fields))
        for s in self.sections:
            if s['rsize'] > s['vsize'] and not s.get('appended'):
                out.append(self.padding(s['name']))
        return out
