"""Prove address-independent stock RTL bodies against the pinned game binary.

This conservative first pass excludes every call, external branch, relocation,
absolute image reference, and incomplete CFG. It does NOT turn masked IDR hits
into matching evidence. DCUs are linked by DCC32, not rebuilt from RTL source.
"""
import hashlib
import json
import re
import subprocess
import struct
from collections import defaultdict

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
import pefile

from inventory import ROOT, TARGET, image, save


def canonical(name):
    return name.lower().replace('@', '').replace('_', '')


def map_symbols(text, pe):
    code_base = pe.OPTIONAL_HEADER.ImageBase + next(s.VirtualAddress for s in pe.sections if s.Characteristics & 0x20)
    contributions, publics = [], set()
    for line in text.splitlines():
        match = re.match(r'\s*0001:([0-9A-Fa-f]{8})\s+(.*)', line)
        if not match:
            continue
        offset, rest = int(match[1], 16), match[2].split()
        if len(rest) > 1 and 'C=CODE' in rest:
            owner = next((x[2:] for x in rest if x.startswith('M=')), None)
            if owner:
                contributions.append((code_base+offset, code_base+offset+int(rest[0],16), owner))
        elif len(rest) == 1:
            publics.add((code_base+offset,rest[0]))
    result = []
    for address, name in sorted(publics):
        owners = [owner for lo,hi,owner in contributions if lo <= address < hi]
        if len(owners) != 1:
            continue
        owner = owners[0]
        if not name.lower().startswith(owner.lower()+'.'):
            name = owner+'.'+name
        result.append({'address':address,'symbol':name,'unit':owner})
    return result


def cfg(data, address, image_ranges):
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    pending, visited, occupied, references = [address], {}, set(), set()
    end = address+len(data)
    while pending:
        at = pending.pop()
        if at in visited:
            continue
        if not address <= at < end or at in occupied:
            return False, ['invalid or overlapping CFG edge']
        instruction = next(decoder.disasm(data[at-address:],at,count=1),None)
        if not instruction or at+instruction.size > end:
            return False, ['instruction outside owned span']
        visited[at] = instruction
        occupied.update(range(at,at+instruction.size))
        is_jump = instruction.group(capstone.CS_GRP_JUMP)
        is_call = instruction.group(capstone.CS_GRP_CALL)
        if is_call:
            references.add('call requires identity proof')
        for operand in instruction.operands:
            if operand.type == X86_OP_MEM and operand.mem.base == 0 and operand.mem.index == 0:
                references.add('absolute memory operand')
            if operand.type == X86_OP_IMM and not is_jump and not is_call:
                if any(low <= operand.imm < high for low,high in image_ranges):
                    references.add('immediate image address')
        if instruction.group(capstone.CS_GRP_RET):
            continue
        if is_jump:
            if not instruction.operands or instruction.operands[0].type != X86_OP_IMM:
                return False, ['indirect jump requires identity proof']
            target = instruction.operands[0].imm
            if not address <= target < end:
                return False, ['external branch requires identity proof']
            pending.append(target)
            if instruction.mnemonic == 'jmp':
                continue
        pending.append(at+instruction.size)
    return occupied == set(range(address,end)), sorted(references)


def main():
    native, _ = image()
    root_command = [str(ROOT/'target/release/decomp.exe')]
    subprocess.run(root_command+['compile','probes/LibraryProbe.dpr'],cwd=ROOT,check=True)
    probe_file = ROOT/'.local/build/LibraryProbe/LibraryProbe.exe'
    probe = pefile.PE(str(probe_file))
    subprocess.run(root_command+['metadata','--binary',str(probe_file),
                              '--output','.local/rtl_metadata.json'],cwd=ROOT,check=True)
    probe_metadata = json.loads((ROOT/'.local/rtl_metadata.json').read_text())
    native_metadata = json.loads((ROOT/'reference/delphi_metadata.json').read_text())
    index = json.loads((ROOT/'reference/native_ranges.json').read_text())
    if index['snapshot']['sha256'] != TARGET or native_metadata['input_sha256'] != TARGET:
        raise RuntimeError('Reference evidence targets another binary')
    functions = {f['ea']:f for f in index['snapshot']['functions']}
    candidates = defaultdict(set)
    # IDR names are identification candidates. Only a byte+CFG proof below
    # authorizes their inclusion in the maintained matching catalog.
    for line in (ROOT.parent/'derived/cossacks_idr.map').read_text().splitlines():
        match = re.match(r'\s*0001:[0-9A-Fa-f]+\s+(.+)_([0-9A-Fa-f]{8})\s*$',line)
        if match and '.sub_' not in match[1]:
            candidates[canonical(match[1])].add(int(match[2],16))
    symbols = map_symbols(probe_file.with_suffix('.map').read_text(),probe)
    ranges = lambda pe: [(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
                         pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize) for s in pe.sections]
    matches, rejected = [], []
    fingerprint = json.loads((ROOT/'reference/compiler_fingerprints.json').read_text())
    if fingerprint['input_sha256'] != TARGET:
        raise RuntimeError('Compiler fingerprints target another binary')
    d7 = next(v for v in fingerprint['versions'] if v['version']==7)
    signatures = {canonical(r['symbol']):r for r in d7['matches']}
    identities = []
    seen = set()
    for symbol in symbols:
        addresses = candidates.get(canonical(symbol['symbol']),set())
        if len(addresses) != 1:
            continue
        address = next(iter(addresses))
        if address in seen:
            continue
        function = functions.get(address)
        if not function or len(function['chunks']) != 1 or function['chunks'][0][0] != address:
            continue
        size = function['size']
        signature = signatures.get(canonical(symbol['symbol']))
        if signature and signature['addresses'] == [address]:
            # Identification spans can include EH thunks omitted by Ghidra.
            # This does not establish callee body equality or repair ownership.
            identity_size = signature['size']
            identities.append({'symbol':symbol['symbol'],'unit':symbol['unit'],
                               'address':'0x{:08X}'.format(address),'end':'0x{:08X}'.format(address+identity_size),
                               'size':identity_size,'indexed_body_size':size,'status':'identified_not_body_matched',
                               'evidence':'unique IDR D7 masked signature and corresponding DCC32 MAP symbol',
                               'unmasked_bytes':signature['unmasked_bytes']})
        original = native.get_data(address-native.OPTIONAL_HEADER.ImageBase,size)
        rebuilt = probe.get_data(symbol['address']-probe.OPTIONAL_HEADER.ImageBase,size)
        if len(original) != size or original != rebuilt:
            rejected.append({'symbol':symbol['symbol'],'address':address,'reason':'raw bytes differ'})
            continue
        closed, refs = cfg(original,address,ranges(native))
        closed_probe, refs_probe = cfg(rebuilt,symbol['address'],ranges(probe))
        if not closed or not closed_probe or refs or refs_probe:
            rejected.append({'symbol':symbol['symbol'],'address':address,
                             'reason':'unresolved control flow or address references','details':refs+refs_probe})
            continue
        seen.add(address)
        matches.append({'symbol':symbol['symbol'],'unit':symbol['unit'],
                        'address':'0x{:08X}'.format(address),'end':'0x{:08X}'.format(address+size),
                        'size':size,'proof':'raw_and_complete_reference_free_cfg',
                        'probe_address':symbol['address'],'code_sha256':hashlib.sha256(original).hexdigest()})
    classes = {c['name']:c for c in native_metadata['classes']}
    verified_types, type_evidence = [], []
    for candidate in probe_metadata['classes']:
        original = classes.get(candidate['name'])
        unit = original.get('unit') if original else None
        unit_evidence = 'RTTI unit name'
        if original and not unit and not candidate['unit']:
            # Classes without published RTTI have no unit name. Infer it only
            # from a unique method family containing a proven machine body.
            owners = {r['unit'] for r in matches if r['symbol'].split('.')[1:-1] == [candidate['name']]}
            if not owners:
                native_slots = {r['address'] for r in original['virtual_methods']+original['dynamic_methods']}
                # Destructors live in the negative VMT header, not in the
                # positive virtual-method list. Bind only the concrete header
                # address and a named method of this exact class family.
                native_slots.add(struct.unpack('<I', native.get_data(original['vmt']-4-native.OPTIONAL_HEADER.ImageBase,4))[0])
                owners = {s['unit'] for s in symbols if s['symbol'].split('.')[1:-1] == [candidate['name']]
                          and candidates.get(canonical(s['symbol']),set()) & native_slots}
                unit_evidence = 'named method family bound to concrete native VMT header/virtual/DTI slots'
            if len(owners) == 1:
                unit = next(iter(owners))
                if unit_evidence == 'RTTI unit name':
                    unit_evidence = 'unique method family with proven body'
        if unit and (candidate['unit'] is None or unit == candidate['unit']) and original['size'] == candidate['size'] and original['parent_name'] == candidate['parent_name']:
            if len(original['virtual_methods']) == len(candidate['virtual_methods']):
                verified_types.append(unit+'.'+candidate['name'])
                type_evidence.append({'name':unit+'.'+candidate['name'],'native_vmt':original['vmt'],
                                      'probe_vmt':candidate['vmt'],'instance_size':original['size'],
                                      'parent':original['parent_name'],'virtual_slots':len(original['virtual_methods']),
                                      'unit_evidence':unit_evidence})
    save('reference/library_matches.json',{
        'input_sha256':TARGET, 'method':'DCC32-linked stock DCUs; literal bytes and complete reference-free CFG',
        'probe_sha256':hashlib.sha256(probe_file.read_bytes()).hexdigest(),
        'compiler_sha256':hashlib.sha256((ROOT/'.local/toolchains/original/DCC32.EXE').read_bytes()).hexdigest(),
        'probe_source_sha256':hashlib.sha256((ROOT/'probes/LibraryProbe.dpr').read_bytes()).hexdigest(),
        'matches':matches,'identities':[r for r in identities if int(r['address'],16) not in seen],
        'types':sorted(verified_types),'type_evidence':type_evidence,'constants':{}})
    save('.local/rtl_rejections.json',rejected)
    print('Stock RTL: {} proven reference-free functions ({} bytes); {} matching type layouts; {} not proven'.format(
        len(matches),sum(m['size'] for m in matches),len(verified_types),len(rejected)))
    return 0


if __name__ == '__main__':
    main()
