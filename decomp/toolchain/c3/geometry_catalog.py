"""Compile an ignored upstream geometry probe and search for literal body matches.

Candidate findings are NOT recovered Cossacks source. Only complete, contiguous,
reference-free native bodies are accepted, and all ambiguous addresses are kept.
Nothing is added to the library catalog or the recovered Pascal automatically.
"""
import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import hashlib
from pathlib import Path
import re
import subprocess

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
import pefile

from inventory import ROOT, TARGET, image, save
from rtl_catalog import cfg, map_symbols


def conditional_interface(text):
    """Select the three interface conditions of the inspected D7 upstream.

    This is not a general Delphi preprocessor. Unknown conditions fail closed;
    a different source revision needs its compiler configuration reviewed first.
    """
    conditions = {'FPC': False, 'FPC_HAS_TYPE_EXTENDED': False,
                  'GEOMETRY_NO_ASM': False}
    active, stack, pieces, previous = True, [], [], 0
    for directive in re.finditer(r'\{\$([^}]+)\}', text):
        if active:
            pieces.append(text[previous:directive.start()])
        words = directive[1].strip().upper().split()
        kind = words[0]
        if kind in ('IFDEF', 'IFNDEF'):
            if len(words) != 2 or words[1] not in conditions:
                raise ValueError('Unreviewed interface condition: '+directive[0])
            selected = conditions[words[1]] == (kind == 'IFDEF')
            stack.append((active, selected, False))
            active = active and selected
        elif kind == 'ELSE':
            if not stack or stack[-1][2]:
                raise ValueError('Unpaired or duplicate ELSE')
            parent, selected, _ = stack[-1]
            stack[-1] = (parent, selected, True)
            active = parent and not selected
        elif kind == 'ENDIF':
            if not stack:
                raise ValueError('Unpaired ENDIF')
            active = stack.pop()[0]
        elif kind == 'I' and words == ['I', 'GLSCENE.INC']:
            # Compile the actual include with DCC32; this scanner only selects
            # the reviewed interface predicates, not compiler/library features.
            pass
        else:
            raise ValueError('Unreviewed interface directive: '+directive[0])
        previous = directive.end()
    if stack:
        raise ValueError('Unclosed interface condition')
    if active:
        pieces.append(text[previous:])
    return ''.join(pieces)


def public_headers(text):
    parts = re.split(r'(?im)^implementation\s*$', text)
    if len(parts) != 2:
        raise ValueError('Expected one upstream implementation section')
    pattern = r'(?ims)^\s*((function|procedure)\s+(\w+)\s*(?:\([^)]*\))?\s*(?::[^;]+)?;)'
    headers = [{'heading':r[0], 'kind':r[1], 'name':r[2]} for r in re.findall(pattern,conditional_interface(parts[0]))]
    names = [h['name'] for h in headers]
    counts = Counter(n.lower() for n in names)
    return headers, counts


def retention_probe(headers):
    types, anchors, exports = [], [], []
    for index, header in enumerate(headers):
        typename, anchor = 'TTarget{:04d}'.format(index), 'Keep{:04d}'.format(index)
        prototype = re.sub(r'^(function|procedure)\s+\w+',r'\1',header['heading'],count=1,flags=re.I)
        # These inputs use only simple numeric/nil default values; reject any
        # unexpected default rather than truncating a quoted or nested value.
        prototype = re.sub(r'\s*=\s*(?:nil|True|False|[-+]?\d+(?:\.\d+)?)\b','',prototype,flags=re.I)
        if '=' in prototype:
            raise ValueError('Unsupported default in '+header['heading'])
        types.append(typename+' = '+prototype)
        anchors.append('function '+anchor+': Pointer;\nvar Target: '+typename+';\nbegin\n'+
                       '  Target := GLVectorGeometry.'+header['name']+';\n  Result := @Target;\nend;')
        exports.append(anchor)
    return 'library GeometryCatalogProbe;\nuses GLVectorTypes, GLCrossPlatform, GLVectorGeometry;\ntype\n'+\
        '\n'.join(types)+'\n'+'\n'.join(anchors)+'\nexports\n  '+',\n  '.join(exports)+';\nbegin end.\n'


def literal_hits(native, probe, functions, symbols, all_symbols):
    ranges = lambda pe: [(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
                         pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize)
                        for s in pe.sections]
    native_ranges, probe_ranges = ranges(native), ranges(probe)
    native_relocations, probe_relocations = relocation_rvas(native), relocation_rvas(probe)
    probe_bodies, wanted = [], set()
    for symbol,code in probe_spans(probe,symbols,all_symbols):
        address, size = symbol['address'], len(code)
        if has_relocations(probe_relocations,address-probe.OPTIONAL_HEADER.ImageBase,size):
            continue
        closed, refs = cfg(code,address,probe_ranges)
        if closed and not refs:
            probe_bodies.append((symbol,code))
            wanted.add(code)
    sizes = {len(code) for code in wanted}
    # Native boundaries come from the independently built index, never from the
    # length of generated functions or from a prefix ending at its first RET.
    eligible = defaultdict(list)
    for function in functions:
        address, size = function['ea'], function['size']
        if size not in sizes or function['chunks'] != [[address,address+size]]:
            continue
        code = native.get_data(address-native.OPTIONAL_HEADER.ImageBase,size)
        if code not in wanted or has_relocations(native_relocations,address-native.OPTIONAL_HEADER.ImageBase,size):
            continue
        closed, refs = cfg(code,address,native_ranges)
        if closed and not refs:
            eligible[code].append(address)
    hits = []
    for symbol,code in probe_bodies:
        addresses = eligible.get(code,[])
        if addresses:
            hits.append({'symbol':symbol['symbol'],'probe_address':symbol['address'],
                         'matches':[{'size':len(code),'native_addresses':addresses,
                                     'code_sha256':hashlib.sha256(code).hexdigest()}],
                         'ambiguous':len(addresses)!=1})
    return hits


def relocation_rvas(pe):
    return sorted({entry.rva for block in getattr(pe,'DIRECTORY_ENTRY_BASERELOC',[])
                   for entry in block.entries if entry.type})


def has_relocations(relocations, low, size):
    at = bisect_left(relocations, low)
    return at < len(relocations) and relocations[at] < low+size


def structural_body(code, address, image_ranges, relocations, image_base):
    """A candidate fingerprint, NOT a proof of reference/callee equivalence.

    Keep every opcode, register, scalar constant and internal branch byte.
    Only explicit direct-call operands and relocated image-address operands
    may be masked. Every masked field stays in the report for later review.
    """
    closed, _ = cfg(code, address, image_ranges)
    if not closed:
        return None
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    masked, references = bytearray(code), []
    in_image = lambda target: any(lo <= target < hi for lo, hi in image_ranges)
    for instruction in decoder.disasm(code, address):
        call = instruction.group(capstone.CS_GRP_CALL)
        jump = instruction.group(capstone.CS_GRP_JUMP)
        for operand in instruction.operands:
            kind, target, offset, width = None, None, None, None
            if operand.type == X86_OP_IMM and call:
                target = operand.imm
                if address <= target < address+len(code):
                    continue  # Internal calls also retain their exact offset.
                kind = 'direct_call'
                offset, width = instruction.imm_offset, instruction.imm_size
            elif operand.type == X86_OP_IMM and not jump and in_image(operand.imm):
                kind, target = 'image_immediate', operand.imm
                offset, width = instruction.imm_offset, instruction.imm_size
            elif operand.type == X86_OP_MEM and operand.mem.base == 0 and in_image(operand.mem.disp):
                kind, target = 'image_memory', operand.mem.disp
                offset, width = instruction.disp_offset, instruction.disp_size
            if kind is None:
                continue
            if not offset or width != 4:
                return None
            field = instruction.address+offset
            if kind != 'direct_call' and field-image_base not in relocations:
                return None  # Do not guess that a scalar is an image address.
            at = field-address
            masked[at:at+width] = b'\0'*width
            references.append({'kind':kind, 'offset':at, 'operand_width':operand.size,
                               'target':target})
    shape = tuple((r['kind'],r['offset'],r['operand_width']) for r in references)
    return (bytes(masked),shape), references


def linked_body(probe, address, limit):
    """Derive a contiguous reachable probe span independently of native size.

    A next MAP symbol/contribution bounds traversal. Follow both sides of every
    branch, including branches past an early RET; reject gaps and tail jumps.
    """
    if limit <= address:
        return None
    code = probe.get_data(address-probe.OPTIONAL_HEADER.ImageBase,limit-address)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    pending, visited, occupied = [address], set(), set()
    while pending:
        at = pending.pop()
        if at in visited:
            continue
        if not address <= at < address+len(code) or at in occupied:
            return None
        instruction = next(decoder.disasm(code[at-address:],at,count=1),None)
        if not instruction or at+instruction.size > limit:
            return None
        visited.add(at)
        occupied.update(range(at,at+instruction.size))
        if instruction.group(capstone.CS_GRP_RET):
            continue
        if instruction.group(capstone.CS_GRP_JUMP):
            if not instruction.operands or instruction.operands[0].type != X86_OP_IMM:
                return None
            target = instruction.operands[0].imm
            if not address <= target < limit:
                return None
            pending.append(target)
            if instruction.mnemonic == 'jmp':
                continue
        pending.append(at+instruction.size)
    end = max(occupied)+1
    if occupied != set(range(address,end)):
        return None
    return code[:end-address]


def probe_spans(probe, symbols, all_symbols):
    boundaries = sorted({s['address'] for s in all_symbols})
    for symbol in symbols:
        at = bisect_left(boundaries,symbol['address'])
        if at+1 == len(boundaries):
            continue
        code = linked_body(probe,symbol['address'],boundaries[at+1])
        if code is not None:
            yield symbol,code


def structural_hits(native, probe, functions, symbols, all_symbols):
    ranges = lambda pe: [(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
                         pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize)
                        for s in pe.sections]
    native_ranges, probe_ranges = ranges(native), ranges(probe)
    native_relocations, probe_relocations = set(relocation_rvas(native)), set(relocation_rvas(probe))
    spans = []
    for symbol,code in probe_spans(probe,symbols,all_symbols):
        shaped = structural_body(code,symbol['address'],probe_ranges,
                                 probe_relocations,probe.OPTIONAL_HEADER.ImageBase)
        if shaped is not None:
            spans.append((symbol,len(code),shaped))
    wanted_sizes = {size for _,size,_ in spans}
    candidates = defaultdict(list)
    for function in functions:
        address, size = function['ea'], function['size']
        if size not in wanted_sizes or function['chunks'] != [[address,address+size]]:
            continue
        code = native.get_data(address-native.OPTIONAL_HEADER.ImageBase,size)
        if len(code) != size:
            continue
        shaped = structural_body(code,address,native_ranges,native_relocations,
                                 native.OPTIONAL_HEADER.ImageBase)
        if shaped is not None:
            key, references = shaped
            candidates[(size,key)].append({'address':address,'references':references})
    rows = []
    for symbol,size,(key,refs) in spans:
        matches = candidates.get((size,key),[])
        if matches:
            rows.append({'symbol':symbol['symbol'],'probe_address':symbol['address'],
                         'size':size,'probe_references':refs,'matches':matches,
                         'ambiguous':len(matches)!=1,'status':'structural_candidate_not_proof'})
    return rows


def main(args):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--upstream', type=Path, default=ROOT/'.local/upstream/GLScene')
    parser.add_argument('--structural', action='store_true',
                        help='Also report address-masked candidates; never promote them to proof')
    options = parser.parse_args(args)
    upstream = options.upstream.resolve()
    vector_source = upstream/'Source/base/glvectorgeometry.pas'
    text = vector_source.read_text(encoding='utf-8')
    headers, counts = public_headers(text)
    if not headers:
        raise ValueError('No public geometry declarations')
    native, _ = image()
    directory = ROOT/'.local/geometry-catalog'
    directory.mkdir(parents=True, exist_ok=True)
    source = directory/'GeometryCatalogProbe.dpr'
    # Generated analysis artifact; never the game program and never executed.
    source.write_text(retention_probe(headers),encoding='utf-8')
    compiler = ROOT/'.local/toolchains/original/DCC32.EXE'
    units = [upstream/'Source/base',upstream/'Source/platform',upstream/'Source',ROOT/'.local/toolchains/lib']
    command = [str(compiler),'-B','-Q','-GD','-$O+','-$R-','-$Q-','-$B-',
               '-U'+';'.join(map(str,units)),'-I'+str(upstream/'Source'),
               '-N'+str(directory),'-E'+str(directory),str(source)]
    result = subprocess.run(command,cwd=directory,capture_output=True,text=True,errors='replace')
    (directory/'compiler.log').write_text(result.stdout+result.stderr,encoding='utf-8')
    if result.returncode:
        raise RuntimeError('Upstream geometry probe did not compile:\n'+result.stdout+result.stderr)
    binary = source.with_suffix('.dll')
    probe = pefile.PE(str(binary))
    all_symbols = map_symbols(source.with_suffix('.map').read_text(),probe)
    symbols = [s for s in all_symbols
               if s['unit'].lower() == 'glvectorgeometry']
    from json import loads
    index = loads((ROOT/'reference/native_ranges.json').read_text())
    if index['snapshot']['sha256'] != TARGET:
        raise ValueError('Native index belongs to another binary')
    findings = literal_hits(native,probe,index['snapshot']['functions'],symbols,all_symbols)
    structural = structural_hits(native,probe,index['snapshot']['functions'],symbols,all_symbols) if options.structural else []
    inputs = [vector_source,upstream/'Source/base/glvectortypes.pas',
              upstream/'Source/platform/glcrossplatform.pas',upstream/'Source/glscene.inc',compiler,source,binary]
    report = {'schema':1,'input_sha256':TARGET,'scope':'Upstream candidates, not recovered source or complete module proof',
              'inputs':[{'path':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in inputs],
              'public_declarations':len(headers),'overloaded_names':sum(v>1 for v in counts.values()),
              'linked_symbols':len(symbols),'findings':findings,
              'structural_findings':structural,'structural_requested':options.structural}
    save('.local/geometry_candidates.json',report)
    print('Geometry probe: {} typed retention anchors, {} linked symbols; {} literal body candidates, {} unambiguous.'.format(
        len(headers),len(symbols),len(findings),sum(not r['ambiguous'] for r in findings)))
    print('Candidates only; review ABI, source, names and unit ownership before recovery.')
    if options.structural:
        print('Structural candidates: {} symbols, {} single-address; {} include unresolved references. NOT proof.'.format(
            len(structural),sum(not r['ambiguous'] for r in structural),
            sum(bool(r['probe_references']) for r in structural)))
    return 0


if __name__ == '__main__':
    import sys
    sys.exit(main(sys.argv[1:]))
