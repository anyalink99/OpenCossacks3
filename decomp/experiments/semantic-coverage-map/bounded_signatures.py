"""Attribute bounded units using exact imports, relocations, and data consumers."""
from collections import defaultdict
import re

from capstone.x86 import X86_OP_IMM, X86_OP_MEM

from build import SCHEMA
from residual_layout import call_target, import_thunk
from residual_operands import bounded_jump_table, import_used


SIGNATURE_UNITS = {
    '_Unit6', '_Unit84', '_Unit154', '_Unit172', '_Unit173', '_Unit179', '_Unit368',
}
ANSI = re.compile(rb'[ -~]{2,160}\Z')
DIAGNOSTIC = re.compile(r'^(?:Syntax error|Internal error): Line: %d, Column: %d: .+')
DS_UNITS = {'dsBase', 'dsCommon', 'dsCompiler', 'dsLexer'}


def literal_reference(image, ins):
    """Return a relocated AnsiString or ASCII NUL literal and its raw bounds."""
    if ins.mnemonic in ('mov', 'push') and ins.imm_size == 4:
        target = image.relocations.get(ins.address + ins.imm_offset)
    elif ins.mnemonic == 'lea' and ins.disp_size == 4 and len(ins.operands) == 2:
        op = ins.operands[1]
        if op.type != X86_OP_MEM or op.mem.base or op.mem.index or op.mem.segment:
            return
        target = image.relocations.get(ins.address + ins.disp_offset)
    else:
        return
    row = image.row(target) if target is not None else None
    if not row or row[4] not in ('CODE', 'DATA'):
        return
    try:
        if target % 4 == 0 and image.dword(target - 8) == 0xffffffff:
            size = image.dword(target - 4)
            if 2 <= size <= 160:
                raw = image.read(target, size + 1)
                if raw[-1] == 0 and ANSI.fullmatch(raw[:-1]):
                    return target - 8, target + size + 1, raw[:-1].decode('ascii')
        # A literal may end just beyond a map label boundary.
        raw = image.read(target, 161)
        stop = raw.find(b'\0')
        if stop > 0 and ANSI.fullmatch(raw[:stop]):
            return target, target + stop + 1, raw[:stop].decode('ascii')
    except ValueError:
        return


def memory_dispatch_table(image, idr, program):
    """Verify a TMemoryManager installed from three exact relocated callbacks."""
    for instructions in program.values():
        for j, ins in enumerate(instructions[1:], 1):
            if idr.get(call_target(ins)) != ('system', 'SetMemoryManager'):
                continue
            source = instructions[j - 1]
            table = image.relocations.get(source.address + source.imm_offset)
            if not table or source.mnemonic != 'mov' or not source.op_str.startswith('eax, '):
                continue
            entries = {}
            named = set()
            for previous in instructions[:j - 1]:
                if previous.mnemonic != 'mov' or len(previous.operands) != 2:
                    continue
                dst, src = previous.operands
                if dst.type != X86_OP_MEM or dst.mem.base or dst.mem.index or src.type != X86_OP_IMM:
                    continue
                cell = image.relocations.get(previous.address + previous.disp_offset)
                target = image.relocations.get(previous.address + previous.imm_offset)
                owner = image.span(target) if target else None
                row = image.row(target) if target else None
                if cell in (table, table + 4, table + 8) and row and row[4] == 'CODE':
                    entries[cell] = target
                    if owner and owner[2] == target and idr.get(target, ('',))[0] == '_Unit6':
                        named.add(target)
            if len(entries) == 3 and len(set(entries.values())) == 3 and len(named) >= 2:
                return ins.address, table


def bounded_signatures(image, idr, bodies):
    imports = defaultdict(dict)
    targets = defaultdict(dict)
    literals = defaultdict(dict)
    unit_bodies = defaultdict(dict)
    thunk_cache = {}
    for address, instructions in bodies.items():
        unit = idr.get(address, ('',))[0]
        unit_bodies[unit][address] = instructions
        for ins in instructions:
            if occurrence := literal_reference(image, ins):
                literals[address][occurrence[2]] = ins.address
            if ins.mnemonic != 'call':
                continue
            target = call_target(ins)
            module = None
            if target:
                targets[address][target] = ins.address
                if target not in thunk_cache:
                    try:
                        thunk_cache[target] = import_thunk(image, target)
                    except ValueError:
                        thunk_cache[target] = None
                module = thunk_cache[target]
            else:
                module = import_used(image, ins)
            if module:
                imports[address][(module[0].lower(), module[1])] = ins.address

    unit_labels = {}
    for unit in sorted(SIGNATURE_UNITS - {'_Unit179'}):
        program = unit_bodies[unit]
        text = {key: site for va in program for key, site in literals[va].items()}
        apis = {key: site for va in program for key, site in imports[va].items()}
        calls = {idr.get(at, ()): site for va in program for at, site in targets[va].items()}
        if unit == '_Unit6' and (memory := memory_dispatch_table(image, idr, program)):
            site, table = memory
            unit_labels[unit] = ('rtl_vcl', f'System.SetMemoryManager at {site:#x} installs callbacks from {table:#x}')
        elif unit == '_Unit84':
            compression = {('ZLib', 'TCompressionStream', 'Create'),
                           ('ZLib', 'TDecompressionStream', 'Create')}
            if compression <= calls.keys() and ('Classes', 'TFileStream', 'Create') in calls:
                sites = ', '.join(f'{calls[signature]:#x}' for signature in sorted(compression))
                unit_labels[unit] = ('persistence', 'ZLib compression/decompression file-stream constructors at ' + sites)
        elif unit == '_Unit154':
            gl = {('opengl32.dll', 'glTexEnvf'), ('opengl32.dll', 'glTexEnvi')}
            if gl <= apis.keys() and {'tex0', 'tex1', 'primarycolor', 'rgb'} <= text.keys():
                unit_labels[unit] = ('render_assets',
                                     f'OpenGL texture combiner, glTexEnvi at {apis[("opengl32.dll", "glTexEnvi")]:#x}')
        elif unit in ('_Unit172', '_Unit173'):
            dll = ('kernel32.dll', 'GetProcAddress')
            if dll not in apis or ('kernel32.dll', 'LoadLibraryA') not in apis:
                continue
            if unit == '_Unit172' and {'alGetProcAddress', 'alEnable', 'alDisable'} <= text.keys():
                unit_labels[unit] = ('audio', f'OpenAL export loader, alGetProcAddress literal at {text["alGetProcAddress"]:#x}')
            if unit == '_Unit173' and {'ogg.dll', 'vorbis.dll', 'vorbisfile.dll'} <= text.keys():
                unit_labels[unit] = ('audio', f'Ogg/Vorbis loader, vorbis.dll literal at {text["vorbis.dll"]:#x}')
        elif unit == '_Unit368':
            names = {'eax', 'ecx', 'edx', 'ebx', 'esp', 'ebp', 'esi', 'edi'}
            if names <= text.keys() and any(name and name[0] == 'dsCommon' for name in calls):
                unit_labels[unit] = ('script_compiler', f'DS x86 assembler register names at {text["eax"]:#x}')

    result = {}
    for va in sorted(bodies):
        if image.row(va)[5] != SCHEMA['unknown'][0]:
            continue
        unit = idr.get(va, ('',))[0]
        if unit in unit_labels:
            result[va] = unit_labels[unit]
            continue
        strings = literals[va]
        syntax = sorted(text for text in strings if DIAGNOSTIC.match(text))
        ds_calls = [target for target in targets[va] if idr.get(target, ('',))[0] in DS_UNITS]
        gl_calls = sorted((site, name) for (dll, name), site in imports[va].items()
                          if dll == 'opengl32.dll' and name.startswith(('gl', 'wgl')))
        if len(syntax) >= 2 and ds_calls:
            result[va] = ('script_compiler',
                          f'DS parser diagnostics at {strings[syntax[0]]:#x} and {strings[syntax[1]]:#x}')
        elif unit == '_Unit179' and len(ds_calls) >= 2:
            sites = sorted(targets[va][at] for at in ds_calls)
            result[va] = ('script_compiler', f'DS parser/type calls at {sites[0]:#x}, {sites[1]:#x}')
        elif len(gl_calls) >= 2:
            site, name = gl_calls[0]
            result[va] = ('render_assets', f'OpenGL imports, including {name} at {site:#x}')
        elif {'#vendor_', '#vendor_else', '#vendor_endif'} <= strings.keys():
            result[va] = ('render_assets', f'Graphics vendor preprocessor directives at {strings["#vendor_"]:#x}')
        elif ({'Variables', 'CurrentState', 'ScenarioRecord'} <= strings.keys()
                and (unit == '_Unit323') and len(targets[va]) > 4):
            result[va] = ('persistence', f'State serialization keys at {strings["Variables"]:#x}')
    return result, unit_labels


VARIANT_SUFFIX = re.compile(r'^(VarTo(?:Int64|Int|Bool|Double|Date|Currency|LStr|WStr))(AsString|ViaOS|Any|Custom)$')


def variant_domains(image, idr, bodies):
    """Identify typed Delphi Variant dispatchers with native jump tables and callees."""
    result, tables = {}, []
    for va, instructions in bodies.items():
        if not instructions or not 0x418000 <= va < 0x421000:
            continue
        callees = {parts[1] for ins in instructions if (target := call_target(ins))
                   and len(parts := idr.get(target, ())) == 2 and parts[0] == 'variants'}
        families = defaultdict(set)
        for symbol in callees:
            if match := VARIANT_SUFFIX.fullmatch(symbol):
                families[match[1]].add(match[2])
        complete = [stem for stem, terms in families.items() if len(terms) >= 3
                    and {'ViaOS', 'Any'} <= terms]
        addresses = {ins.address for ins in instructions}
        typed = []
        for j, ins in enumerate(instructions[:26]):
            if ins.mnemonic != 'jmp' or j < 4:
                continue
            tag, widen = instructions[j - 4:j - 2]
            if ((tag.mnemonic, tag.op_str) not in [('mov', 'ax, word ptr [eax]'), ('mov', 'ax, word ptr [ebx]')]
                    or (widen.mnemonic, widen.op_str) != ('movzx', 'edx, ax')):
                continue
            if table := bounded_jump_table(image, instructions, j, addresses.__contains__):
                typed.append(table)
        if len(complete) == 1 and typed and 'VarCastError' in callees:
            stem = complete[0]
            terms = '/'.join(sorted(families[stem]))
            result[va] = ('rtl_vcl', f'Delphi Variants.{stem}, TVarType jump table at {typed[0][0]:#x} and {terms}')
            tables.extend((lo, hi, stem) for lo, hi, _ in typed)
        elif ({'VarCastAsOleStr', 'VarCastAsDispatch', 'VarCastAsInterface', 'VarCastRare',
                '@VarCopy', '@VarClear'} <= callees
              and sum(symbol.startswith('@VarFrom') for symbol in callees) >= 5):
            result[va] = ('rtl_vcl', 'Delphi Variants.VarCast, paired typed conversion and specialized fallback calls')
        elif ({'FindCustomVariantType', '@VarCopy', '@VarClear', 'VarInvalidOp', 'VarCastError'} <= callees
              and any(ins.mnemonic == 'and' and ins.op_str == 'ax, 0xfff' for ins in instructions[:25])):
            result[va] = ('rtl_vcl', 'Delphi Variants operator dispatch, TVarType mask and custom variant callbacks')
    return result, tables
