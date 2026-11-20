"""Compile and compare the SynEdit 2.0.6 buffer, search and Pascal highlighter."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = EXP.parents[1]
sys.path.insert(0, str(EXP / 'fast-synedit-126'))
import build as history
from address_link import (address_fields, decode, image_bytes, LinkFailure, prove_body,
                          relocation_types, replay_link, resource_string_identity, sha)
import d7_case_link
import except_bounds
import finally_bounds
import overlay
import tables

prior = history.prior
UNITS = ('SynEditTextBuffer', 'SynEditSearch', 'SynHighlighterPas')
SOURCE = history.D / 'recovered' / history.UNIT
IDR = EXP / 'fast-synedit-126/native-identities.map'
EXTERNAL_IDR = EXP / 'ui-synedit-20261116c/native-identities.map'
TABLE_WITNESS = EXP / 'synedit-78/tables.json'
PILOT_UNLOCK = EXP / 'ghidra-rpc-pilot-20261011/summary.json'
REGISTRY_SOURCE = history.D / 'reference/delphi7/Source/Rtl/Common/Registry.pas'
LEDGER = ROOT / 'recovery/accepted.json'
NATIVE_FINALLY = 0x404D1C
NATIVE_CLASS_HELPERS = (0x4048EC, 0x404944)
MULTI_FINALLY = history.load('_synedit_nested_finally', EXP / 'save-replay-10/scalar_result_bounds.py')
EXCEPT_IDENTITY = history.load('_synedit_except_identity', EXP / 'save-replay-01/runtime_identity.py')
DENSE_CASE = {'TSynPasSyn.GetDefaultAttribute'}
TWO_FINALLY = {'TSynEditStringList.SaveToFile', 'TSynPasSyn.EnumUserSettings', 'ReadDelphiSettings'}
EXTENDED_FINALLY = {'TSynEditStringList.InsertLines': 1, 'TSynEditStringList.LoadFromStream': 2,
                    'TSynPasSyn.Create': 1}


def read(path):
    return json.loads(path.read_bytes())


def save(path, document):
    path.write_bytes(history.ENC(document))


def idr_entries(path, names=None):
    for offset, name, va in re.findall(r'^\s*0001:([0-9a-fA-F]+)\s+(\S+)_([0-9a-fA-F]{8})\s*$',
                                       path.read_text(), re.M):
        if names is not None and name.casefold() not in names:
            continue
        address = int(va, 16)
        assert int(offset, 16) + 0x401000 == address
        yield name, address


def source_variant(path, variant):
    data = path.read_bytes()
    assert data.count(b'property DelphiVersion:') == 1
    data = data.replace(b'DelphiVersion', b'SynpasVersion')
    data = re.sub(rb'\bdvDelphi(?=\d)', b'dvSynpas', data)
    if variant == 'native-source':
        data, count = re.subn(rb"Result := '\{ Syntax highlighting \}'#13#10 \+.*?\bend;';",
                              b"Result := '{ Syntax highlighting }';", data, flags=re.S)
        assert count == 1
        for old, new in ((b'\\SOFTWARE\\Borland\\Delphi', b'\\SOFTWARE\\Unicorn\\Unicor'),
                         (b'\\Software\\Borland\\Delphi\\', b'\\Software\\Unicorn\\Unicor\\')):
            assert old in data
            data = data.replace(old, new)
    path.write_bytes(data)


def compile_probe(home, manifest, variant):
    upstream = read(SOURCE / 'upstream.json')
    for row in upstream['files']:
        assert sha((SOURCE / row['path']).read_bytes()) == row['sha256'], row['path']
    carrier = home / history.UNIT
    shutil.copytree(SOURCE, carrier, ignore=shutil.ignore_patterns('*.dcu', '*.drc', 'build', '__pycache__'))
    support = home / prior.RESOURCES
    support.mkdir(parents=True)
    for name in ('BUTTONS.RES', 'CONTROLS.RES', 'EXTDLGS.RES'):
        shutil.copyfile(history.D / 'recovered' / prior.RESOURCES / name, support / name)
    settings = history.settings(manifest)
    if variant in ('rtti', 'native-source'):
        source_variant(carrier / 'upstream/SynHighlighterPas.pas', variant)
    compiler_module = history.base.carrier_compile
    switches = {'unoptimized': ('-$O+', '-$O-'), 'checks': ('-$R-', '-$R+'),
                'assertions': ('-$C-', '-$C+')}
    if variant not in switches:
        compiled = compiler_module.compile_carrier(home, settings)
    else:
        # Keep the canonical compiler pin checks, paths and flags except the
        # single switch under comparison.
        original = compiler_module.subprocess.run
        old, new = switches[variant]

        def launch(command, **kwargs):
            assert command.count(old) == 1
            return original([new if argument == old else argument for argument in command], **kwargs)

        compiler_module.subprocess.run = launch
        try:
            compiled = compiler_module.compile_carrier(home, settings)
        finally:
            compiler_module.subprocess.run = original
    text = (carrier / 'build/SynProbe.map').read_text()
    return compiled, text


def proof_inputs():
    historical_maps = [
        (IDR, EXP / 'fast-synedit-126/inputs-sha256.json'),
        (EXTERNAL_IDR, EXP / 'ui-synedit-20261116c/inputs-sha256.json'),
        (TABLE_WITNESS, EXP / 'synedit-78/inputs-sha256.json'),
    ]
    for path, inventory in historical_maps:
        assert sha(path.read_bytes()) == read(inventory)[path.relative_to(history.D).as_posix()], path
    paths = {IDR, EXTERNAL_IDR, LEDGER, TABLE_WITNESS, PILOT_UNLOCK, SOURCE / 'upstream.json',
             EXP / 'fast-synedit-126/proof.json', EXP / 'synedit-78/proof.json', REGISTRY_SOURCE,
             Path(MULTI_FINALLY.__file__), Path(EXCEPT_IDENTITY.__file__),
             Path(history.__file__), Path(prior.__file__), Path(history.ctor.__file__),
             Path(prior.managed.__file__), Path(history.base.carrier_compile.__file__), Path(__file__)}
    paths.update(inventory for _, inventory in historical_maps)
    for module in (d7_case_link, except_bounds, finally_bounds, overlay, tables):
        paths.add(Path(module.__file__))
    return {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in sorted(paths)}


def map_context(compiled, text):
    entries = history.base.b.b.b.map_entries(text, compiled)
    by_name = defaultdict(set)
    for row in entries:
        if row['segment'] == 1:
            by_name[row['symbol'].casefold()].add(row['address'])
    names = {row['symbol']: row['address'] for row in entries}
    bounds = {}
    for unit in UNITS:
        bounds.update(history.code_symbols(text, compiled, unit, allow_methods=True))
        # The D7 MAP calls the unit initializer by the unit name itself.
        start = names[f'{unit}.{unit}']
        upper, = [end for lo, end in contributions(compiled, text, unit) if lo <= start < end]
        bounds[start] = dict(upper_bound=upper)
    native_named = defaultdict(set)
    at_native = defaultdict(set)
    for name, va in idr_entries(IDR):
        at_native[va].add(name)
        if '.sub_' not in name:
            native_named[name.casefold()].add(va)
    return entries, by_name, names, bounds, native_named, at_native


def exception_runtimes(compiled, native, entries, names, bindings):
    cr, nr, witnesses = EXCEPT_IDENTITY.verify(compiled, native, entries)
    ca = names['System.@RaiseAgain']
    va = 0x404D7C
    end = min(r['address'] for r in entries if r['segment']==1 and r['address']>ca)
    a, b = (image_bytes(pe, at, end-ca) for pe, at in ((compiled, ca), (native, va)))
    assert EXCEPT_IDENTITY.normalized(compiled, a, ca) == EXCEPT_IDENTITY.normalized(native, b, va)
    cr['raise_again'], nr['raise_again'] = ca, va
    witnesses.append(dict(symbol='System.@RaiseAgain', compiled_va=ca, native_entry=va,
                          named_compiled_map_span=end-ca, native_span_sha256=sha(b)))
    for name in ('any_except', 'done_except', 'raise_again'):
        bindings.add(cr[name], nr[name], 'paired stock exception runtime ABI: '+name)
    return cr, nr, witnesses


def contributions(pe, text, unit, segment='0001', kind='CODE'):
    if segment == '0001':
        section = next(s for s in pe.sections if s.Characteristics & 0x20)
    else:
        section = next(s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'data', b'.data'))
    base = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
    pattern = rf'^\s*{segment}:([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+C={kind}\s+.*\bM={unit}\s'
    return [(base + int(at, 16), base + int(at, 16) + int(size, 16))
            for at, size in re.findall(pattern, text, re.M)]


class Bindings:
    def __init__(self):
        self.votes = defaultdict(lambda: defaultdict(set))

    def add(self, compiled, native, evidence):
        self.votes[compiled][native].add(evidence)

    def pairs(self):
        return {ca: next(iter(destinations)) for ca, destinations in self.votes.items()
                if len(destinations) == 1}

    def grounds(self, ca):
        destinations = self.votes.get(ca, {})
        return sorted(next(iter(destinations.values()))) if len(destinations) == 1 else []


def accepted_replays(compiled, native, by_name, manifest, ledger, bindings):
    verified = {}
    errors = {}
    for layer in manifest['pascal_layers']:
        if layer.get('source_directory') not in (history.UNIT, 'pascal-ui-synedit-20261116c'):
            continue
        for row in layer['functions']:
            va, size = row['va'], row['size']
            name = row.get('map_symbol', '')
            proof = row.get('link_proof')
            if va not in ledger or not proof:
                continue
            candidates = by_name[name.casefold()]
            native_raw = image_bytes(native, va, size)
            assert sha(native_raw) == row['baseline_sha256']
            # The alternative UI carrier moves compiled addresses. Accept its
            # native ownership, but replay patches only from this precise carrier.
            if len(candidates) == 1:
                bindings.add(next(iter(candidates)), va, 'accepted manifest and native SHA: '+name)
            ca = proof['compiled_va']
            if ca not in candidates:
                continue
            code = image_bytes(compiled, ca, size)
            try:
                replay = d7_case_link.replay if proof.get('cfg_profile') == d7_case_link.PROFILE else replay_link
                assert replay(code, ca, compiled, va, proof) == native_raw
            except (ValueError, AssertionError) as error:
                errors[name] = str(error)
                continue
            verified[va] = dict(symbol=name, size=size, compiled_va=ca,
                                layer=layer['module'], native_sha256=row['baseline_sha256'])
            for patch in proof['patches']:
                if patch['evidence'] == 'pinned_symbol_binding':
                    bindings.add(patch['compiled_target'], patch['native_target'],
                                 'full accepted replay: '+name)
    return verified, errors


def pe_region_end(pe, address):
    section = pe.get_section_by_rva(address - pe.OPTIONAL_HEADER.ImageBase)
    return pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + section.SizeOfRawData


def writable_zero(pe, start, end):
    rva = start - pe.OPTIONAL_HEADER.ImageBase
    section = pe.get_section_by_rva(rva)
    assert section.Characteristics & 0x80000000
    assert section.VirtualAddress <= rva <= rva + end - start <= section.VirtualAddress + section.Misc_VirtualSize
    assert pe.get_memory_mapped_image()[rva:rva + end - start] == bytes(end - start)


def initialization(compiled, native, text, names, native_named, bindings, spans):
    result = {}
    for unit in UNITS:
        (start, end), = contributions(compiled, text, unit, '0002', 'BSS')
        ca, cf = (names[f'{unit}.{symbol}'] for symbol in (unit, 'Finalization'))
        va, = native_named[f'{unit}.initialization'.casefold()]
        vf, = native_named[f'{unit}.finalization'.casefold()]
        # Identify initialization and finalization addresses as a paired entry
        # in each image's relocated unit table, with the D7 counter in writable BSS.
        records = []
        for pe, init, fini, expected in ((compiled, ca, cf, start), (native, va, vf, None)):
            relocs = relocation_types(pe)
            found = [site for site, kind in relocs.items() if kind == 3 and relocs.get(site+4) == 3
                     and image_bytes(pe, site, 8) == struct.pack('<II', init, fini)]
            table, = found
            code = image_bytes(pe, init, 7)
            assert code[:2] == b'\x83\x2d' and code[-1:] == b'\x01' and relocs[init+2] == 3
            cell = int.from_bytes(code[2:6], 'little')
            assert expected is None or cell == expected
            assert image_bytes(pe, fini+17, 2) == b'\xff\x05' and relocs[fini+19] == 3
            assert prior.ptr(pe, fini+19) == cell
            writable_zero(pe, cell, cell+end-start)
            records.append(dict(init=init, finalization=fini, table_entry=table, bss=cell, bss_size=end-start))
        bindings.add(start, records[1]['bss'], 'paired Delphi unit table and init/fini counter')
        for phase, a, b in (('init', ca, va), ('finalization', cf, vf)):
            if phase == 'finalization':
                c_limit, n_limit = ca, va
            else:
                (clo, chi), = contributions(compiled, text, unit)
                assert clo <= a < chi
                c_limit, n_limit = chi, min(b + 32, pe_region_end(native, b))
            try:
                proof = exact_body(compiled, native, a, b, c_limit, n_limit, names, bindings, spans)
            except LinkFailure as error:
                proof = dict(error=str(error))
            records.append(dict(phase=phase, proof=proof))
        result[unit] = records
    return result


def exact_body(compiled, native, ca, va, cu, nu, names, bindings, spans, label=''):
    handler = names['System.@HandleFinally']
    if label in DENSE_CASE:
        code, *_ = d7_case_link.bounded(compiled, ca, cu, (handler,))
        raw, *_ = d7_case_link.bounded(native, va, nu, (NATIVE_FINALLY,))
        patches, graph, native_graph = d7_case_link.prove(
            code, ca, compiled, raw, va, native, bindings.pairs(), spans, (NATIVE_FINALLY,))
        row = make_proof(ca, va, code, raw, graph, native_graph, patches, handler)
        row['instruction_sizes'] = [size for _, size in graph['instructions']]
        row['cfg_profile'] = d7_case_link.PROFILE
        assert d7_case_link.replay(code, ca, compiled, va, link_proof(row)) == raw
        return row
    if label in EXTENDED_FINALLY:
        is_constructor = label == 'TSynPasSyn.Create'
        helpers = ('System.@ClassCreate', 'System.@AfterConstruction')
        code, graph = finally_bounds.bounded(
            compiled, ca, cu, handler, EXTENDED_FINALLY[label],
            tuple(names[name] for name in helpers) if is_constructor else ())
        raw, native_graph = finally_bounds.bounded(
            native, va, nu, NATIVE_FINALLY, EXTENDED_FINALLY[label],
            NATIVE_CLASS_HELPERS if is_constructor else ())
    elif label.endswith('.Create'):
        c_helpers = tuple(names[name] for name in ('System.@ClassCreate', 'System.@AfterConstruction'))
        code, graph = history.ctor.constructor_body(compiled, ca, cu, c_helpers)
        raw, native_graph = history.ctor.constructor_body(native, va, nu, NATIVE_CLASS_HELPERS)
    elif label in TWO_FINALLY:
        code, graph = MULTI_FINALLY.bounded(compiled, ca, cu, handler, 2)
        raw, native_graph = MULTI_FINALLY.bounded(native, va, nu, NATIVE_FINALLY, 2)
    else:
        code, graph = prior.managed.bounded(compiled, ca, cu, handler)
        raw, native_graph = prior.managed.bounded(native, va, nu, NATIVE_FINALLY)
    patches = prove_body(code, ca, compiled, raw, va, native, bindings.pairs(),
                         spans=spans, finally_handlers=(NATIVE_FINALLY,))
    row = make_proof(ca, va, code, raw, graph, native_graph, patches, handler)
    row['instruction_sizes'] = [i.size for i in decode(code, ca)]
    assert replay_link(code, ca, compiled, va, link_proof(row)) == raw
    return row


def make_proof(ca, va, code, raw, graph, native_graph, patches, handler):
    return dict(va=va, compiled_va=ca, size=len(code), code=code.hex(), native=raw.hex(),
                compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches, graph=graph,
                native_graph=native_graph, compiled_finally_handlers=[handler])


def link_proof(row):
    proof = history.proof(row)
    if row.get('cfg_profile') == d7_case_link.PROFILE:
        proof.update(cfg_profile=row['cfg_profile'], compiled_case_shape=row['graph'],
                     native_case_shape=row['native_graph'])
    return proof


def registration_binding(compiled, native, names, bindings):
    witness = read(TABLE_WITNESS)
    va = witness['root_va']
    ca = names['SynHighlighterPas.SynHighlighterPas']
    symbol = 'SynEditHighlighter.RegisterPlaceableHighlighter'
    writer_name = 'SynHighlighterPas.MakeIdentTable'
    assert sha(image_bytes(native, va, witness['root_size'])) == witness['root_sha256']
    targets = [(names[writer_name], names[symbol]), (0x8BD5B8, 0x8A1728)]
    for (pe, root), (writer, register) in zip(((compiled, ca), (native, va)), targets):
        for site, target in ((witness['writer_call']-va, writer), (witness['registration_call']-va, register)):
            call = tables.one(pe, root+site)
            if call.mnemonic != 'call' or call.operands[0].imm != target:
                return  # A compiler-profile probe may move or change the call instructions.
    bindings.add(names[symbol], 0x8A1728, 'source registration call and pinned native initializer')


def vmt_bindings(compiled, native, bindings):
    for name in ('TSynEditFileWriter', 'TSynEditFiler', 'TSynPasSyn', 'TSynEditSearch', 'TRegistry'):
        cv, nv = prior.class_identity(compiled, native, name)
        for pe, at in ((compiled, cv), (native, nv)):
            assert relocation_types(pe).get(at-76) == 3 and prior.ptr(pe, at-76) == at
        bindings.add(cv, nv, 'named Delphi VMT and instance extent: '+name)
        bindings.add(cv-76, nv-76, 'relocated VMT self pointer: '+name)


def supplementary_names(mapped, bindings):
    targets = {'classes.tstream.setposition', 'classes.tlist.setcount', 'registry.tregistry.openkeyreadonly',
               'registry.tregistry.getkeynames', 'registry.tregistry.setrootkey', 'registry.tregistry.closekey'}
    native = defaultdict(set)
    for name, va in idr_entries(EXTERNAL_IDR, targets):
        native[name.casefold()].add(va)
    for name in sorted(targets):
        ca, = mapped[name]
        va, = native[name]
        bindings.add(ca, va, 'unique extended Delphi IDR: '+name)


def registry_constructor(compiled, native, names, bindings):
    # The pinned Delphi 7 source has two Registry.TRegistry.Create overloads.
    # The zero-explicit-argument overload selects HKEY_CURRENT_USER=$80000001
    # and KEY_ALL_ACCESS=$F003F. The LongWord overload instead stores ECX.
    assert 'constructor TRegistry.Create;' in REGISTRY_SOURCE.read_text(encoding='latin1')
    symbol = 'Registry.TRegistry.Create'
    candidates = sorted(va for _, va in idr_entries(EXTERNAL_IDR, {symbol.casefold()}))
    cv = names[symbol]
    profile = bytes.fromhex('ba010000808bc6e8')
    if image_bytes(compiled, cv+0x12, len(profile)) != profile:
        return
    va, = [at for at in candidates if image_bytes(native, at+0x12, len(profile)) == profile]
    for pe, at in ((compiled, cv), (native, va)):
        assert image_bytes(pe, at+0x1e, 7) == bytes.fromhex('c746183f000f00')
    bindings.add(cv, va, 'Registry.pas default HKEY_CURRENT_USER/KEY_ALL_ACCESS overload')


def highlighter_resources(compiled, native, names, bindings):
    """Match referenced resourcestring cells by all texts and pinned module owner."""
    module_c = names['SysInit.HInstance']
    module_n = 0x8FD668
    rows = []
    labels = ('TSynPasSyn.Create', 'TSynPasSyn.IsFilterStored')
    for label in labels:
        ca = names['SynHighlighterPas.'+label]
        va = bindings.pairs().get(ca)
        if va is None:
            continue
        size = 0x30b if label.endswith('Create') else 86
        try:
            fields = [dict((field.offset, field) for field in address_fields(
                decode(image_bytes(pe, at, size), at), at, pe)
                if field.kind == 'image_memory' and field.read_width == 4)
                for pe, at in ((compiled, ca), (native, va))]
        except LinkFailure:
            continue
        for offset in sorted(fields[0].keys() & fields[1].keys()):
            cc, nc = (field[offset].target for field in fields)
            if relocation_types(compiled).get(cc) != 3 or relocation_types(native).get(nc) != 3:
                continue
            cd, nd = prior.ptr(compiled, cc), prior.ptr(native, nc)
            c_text = resource_string_identity(compiled, cd)
            n_text = resource_string_identity(native, nd)
            if c_text and n_text and c_text[0] == module_c and n_text[0] == module_n and c_text[1] == n_text[1]:
                bindings.add(cc, nc, 'paired Delphi resourcestring cell and all languages')
                rows.append(dict(method=label, offset=offset, compiled_cell=cc, native_cell=nc,
                                 compiled_descriptor=cd, native_descriptor=nd, texts=c_text[1]))
    return rows


def scoped_call_bindings(home, compiled, native, names, bindings, index, at_native):
    """Check native calls in independently bounded lexical/virtual owners."""
    source_home = home / history.UNIT / 'upstream'
    editor = (source_home / 'SynEdit.pas').read_text(encoding='latin1')
    assert 'TSynEditStringList(Lines).InsertLines(CaretY, CountLines(P));' in editor
    symbol = 'SynEditTextBuffer.TSynEditStringList.InsertLines'
    consumer = names['SynEdit.InsertNormal']
    native_consumer = 0x8B1304
    assert any(name.startswith('SynEdit.') for name in at_native[native_consumer])
    sites = (consumer+0x1D9, native_consumer+0x191)
    if any(r['start'] <= sites[1] and sites[1]+5 <= r['end']
           for r in index['ranges'][str(native_consumer)]['chunks']):
        prefix = bytes.fromhex('8b40e88b902c0200008b45088b40088b40e88b8044020000')
        for pe, site, target in ((compiled, sites[0], names[symbol]), (native, sites[1], 0x8A61C4)):
            if image_bytes(pe, site-len(prefix), len(prefix)) != prefix:
                break
            call = tables.one(pe, site)
            if call.mnemonic != 'call' or tables.target(call) != target:
                break
        else:
            bindings.add(names[symbol], 0x8A61C4, 'paired typed InsertNormal call storing Lines into EAX')

    source = (source_home / 'SynHighlighterPas.pas').read_text(encoding='latin1')
    assert all(fragment in source for fragment in ('function ReadDelphiSettings(settingIndex:',
                                                   'function ReadDelphiSetting(settingTag:',
                                                   'then Result := ReadDelphi2Or3(settingTag,attri,key)',
                                                   'else Result := ReadDelphi4OrMore(settingTag,attri,key)'))
    prefix = 'SynHighlighterPas.'
    scope = (
        ('TSynPasSyn.UseUserSettings', 0x8C039C, 'ReadDelphiSettings', 0x8BFFEC, (0xA,)),
        ('ReadDelphiSettings', 0x8BFFEC, 'ReadDelphiSetting', 0x8BFF40,
         (0x124,0x13B,0x14F,0x163,0x176,0x18A,0x19D,0x1B1)),
        ('ReadDelphiSetting', 0x8BFF40, 'ReadDelphi2Or3', 0x8BFD7C, (0x52,)),
        ('ReadDelphiSetting', 0x8BFF40, 'ReadDelphi4OrMore', 0x8BFE74, (0x63,)),
    )
    for parent, parent_va, callee, callee_va, offsets in scope:
        parent_ca, callee_ca = (names[prefix+symbol] for symbol in (parent, callee))
        assert any(name.startswith(prefix) for name in at_native[callee_va])
        if bindings.pairs().get(parent_ca) != parent_va:
            continue
        paired = True
        for pe, entry, callee_at in ((compiled, parent_ca, callee_ca), (native, parent_va, callee_va)):
            for offset in offsets:
                call = tables.one(pe, entry+offset)
                if call.mnemonic != 'call' or tables.target(call) != callee_at:
                    paired = False
                    break
        if paired:
            bindings.add(callee_ca, callee_va, f'paired lexical call from {parent} at {offsets}')


def reuse_undo_unlock(compiled, native, names, bindings, ledger):
    """Rebind an accepted ten-byte pilot body to its typed SynEdit method."""
    va = 0x8A6C8C
    assert ledger[va]['ranges'] == [[va, va+10]]
    assert 'experiments/ghidra-rpc-pilot-20261011/summary.json' in ledger[va]['proof_sources']
    owners = read(PILOT_UNLOCK)['rows']
    old, = [r for r in owners if r.get('va')==va and r.get('accepted')]
    ca = names['SynEditTextBuffer.TSynEditUndoList.Unlock']
    size = old['native_size']
    assert size == 10
    assert all(sha(image_bytes(pe, at, size)) == old['final_validation']['native_sha256']
               for pe, at in ((compiled, ca), (native, va)))
    lock = names['SynEdit.TCustomSynEdit.LockUndo']
    unlock = names['SynEdit.TCustomSynEdit.UnlockUndo']
    assert bindings.pairs()[lock] == 0x8B8854 and unlock-lock == 0x1c
    for pe, at, target in ((compiled, unlock, ca), (native, 0x8B8870, va)):
        assert image_bytes(pe, at, 9) == bytes.fromhex('538bd88b8390020000')
        assert image_bytes(pe, at+14, 6) == bytes.fromhex('8b8394020000')
        for offset in (9, 20):
            call = tables.one(pe, at+offset)
            assert call.mnemonic=='call' and tables.target(call)==target
    bindings.add(ca, va, 'accepted pilot SHA and paired UnlockUndo calls on the two typed fields')


def table_reports(home, compiled, text, native, names, bounds, at_native, existing, bindings, variant):
    if variant not in ('baseline', 'rtti', 'native-source'):
        return {}
    source = (home / history.UNIT / 'upstream/SynHighlighterPas.pas').read_text(encoding='latin1')
    token_owner = tables.token_owner(compiled, native, names, bindings, source, prior.class_identity, prior.ptr)
    ca, va = (r['writer'] for r in token_owner)
    try:
        tokens = tables.token_proof(compiled, native, ca, va, bounds[ca]['upper_bound'],
                                   min(a for a in at_native if a > va), bindings.pairs())
    except LinkFailure as error:
        tokens = dict(error=str(error))
    init_va, = [address for address, r in existing.items()
                if r['symbol'] == 'SynHighlighterPas.TSynPasSyn.InitIdent']
    installed = read(EXP / 'synedit-78/proof.json')['functions']
    old, = [r for r in installed if r['va'] == init_va and r['symbol'].endswith('.InitIdent')]
    ca, size = old['compiled_va'], old['size']
    keywords = tables.keyword_table(compiled, native, ca, init_va,
                                    image_bytes(compiled, ca, size), image_bytes(native, init_va, size),
                                    old['patches'], names, source)
    cv, nv = prior.class_identity(compiled, native, 'TSynPasSyn')
    version_property = 'DelphiVersion' if variant == 'baseline' else 'SynpasVersion'
    left = tables.version_rtti(compiled, cv, prior.ptr, version_property)
    right = tables.version_rtti(native, nv, prior.ptr, 'SynpasVersion')
    for label in ('getter', 'stored', 'default', 'width'):
        assert left[label] == right[label], label
    assert bindings.pairs()[left['setter']] == right['setter']
    rtti = dict(compiled=left, native=right,
                enum_spelling_matches=left['enum']==right['enum'] and left['values']==right['values'],
                property_names_match=left['properties']==right['properties'])
    return dict(token_owner=token_owner, tokens=tokens, keywords=keywords, version_rtti=rtti)


def ordinal_predictions(entries, at_native, bindings):
    guesses = {}
    for unit in UNITS:
        rows = sorted((r for r in entries if r['segment'] == 1 and r['symbol'].startswith(unit+'.')),
                      key=lambda row: row['address'])
        starts = sorted(va for va, names in at_native.items() if any(s.startswith(unit+'.') for s in names))
        start_set = set(starts)
        known = bindings.pairs()
        delta = Counter(known[r['address']] - r['address'] for r in rows
                        if r['address'] in known and known[r['address']] in start_set)
        for row in rows:
            ca = row['address']
            if ca in known:
                guesses[ca] = known[ca], 'bound'
                continue
            # Anchored identical layout is a diagnostic hypothesis. Each
            # anonymous entry still needs its own independent ownership proof.
            choices = [ca+d for d in delta if ca+d in start_set]
            if len(choices) == 1:
                guesses[ca] = choices[0], 'layout candidate'
    return guesses


def inspect(home, compiled, text, native, index, manifest, pins, variant, apply_overlay=False):
    entries, mapped, names, bounds, named, at_native = map_context(compiled, text)
    ledger = {row['va']:row for row in read(LEDGER)['functions']}
    bindings = Bindings()
    existing, rejected_existing = accepted_replays(compiled, native, mapped, manifest, ledger, bindings)
    for ca, va in history.terminals(compiled, native, names)[0].items():
        bindings.add(ca, va, 'fast-synedit-126 ABI')
    for label, native_vas in named.items():
        if len(mapped[label]) == len(native_vas) == 1:
            bindings.add(next(iter(mapped[label])), next(iter(native_vas)), 'pinned IDR: '+label)
    supplementary_names(mapped, bindings)
    registry_constructor(compiled, native, names, bindings)
    data_bindings = {}
    spans = prior.static_arrays(compiled, native, names, text)
    resources = history.resources(compiled, native, names, data_bindings)
    for ca, va in data_bindings.items():
        bindings.add(ca, va, 'fast-synedit-126 resource')
    vmt_bindings(compiled, native, bindings)
    extra_resources = highlighter_resources(compiled, native, names, bindings)
    if variant in ('baseline', 'rtti', 'native-source'):
        scoped_call_bindings(home, compiled, native, names, bindings, index, at_native)
        reuse_undo_unlock(compiled, native, names, bindings, ledger)
        runtimes = exception_runtimes(compiled, native, entries, names, bindings)
    else:
        runtimes = None
    registration_binding(compiled, native, names, bindings)
    initialization_report = initialization(compiled, native, text, names, named, bindings, spans)
    table_report = table_reports(home, compiled, text, native, names, bounds, at_native,
                                 existing, bindings, variant)
    guesses = ordinal_predictions(entries, at_native, bindings)
    starts = sorted(at_native)
    installed = {row['va']: row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 for row in layer['functions']}
    results = []
    for e in entries:
        ca, symbol = e['address'], e['symbol']
        if ca not in bounds or not symbol.startswith(tuple(unit+'.' for unit in UNITS)):
            continue
        unit, label = symbol.split('.', 1)
        if label in (unit, 'Finalization'):
            continue
        item = dict(compiled_va=ca, symbol=symbol)
        if ca not in guesses:
            results.append(dict(item, verdict='unresolved native owner'))
            continue
        va, owner = guesses[ca]
        cu = bounds[ca]['upper_bound']
        index_end = max((ch['end'] for ch in index['ranges'].get(str(va), {}).get('chunks', [])), default=va)
        ni = bisect_right(starts, va)
        nu = starts[ni] if ni < len(starts) else max(va+128, index_end)
        if va in existing:
            results.append(dict(item, va=va, verdict='accepted fresh replay', **{
                k:v for k,v in existing[va].items() if k not in ('compiled_va', 'symbol')}))
            continue
        if va in installed:
            item.update(installed_layer=True)
        item.update(va=va, owner=owner, owner_evidence=bindings.grounds(ca), compiled_bound=cu, native_bound=nu)
        if label == 'TSynPasSyn.MakeMethodTables' and table_report:
            tokens = table_report['tokens']
            if 'size' in tokens:
                results.append(dict(item, verdict='strict table replay', proof=tokens))
            else:
                results.append(dict(item, verdict='token table comparison failed', detail=tokens['error']))
            continue
        try:
            if label in except_bounds.SHAPES and runtimes:
                proof = except_bounds.prove(compiled, native, ca, va, cu, nu, label, bindings.pairs(), runtimes)
                verdict = 'strict exception replay'
            else:
                proof = exact_body(compiled, native, ca, va, cu, nu, names, bindings, spans, label)
                verdict = 'strict body replay'
        except LinkFailure as error:
            results.append(dict(item, verdict=error.reason, detail=str(error),
                                compiled_slot_hex=image_bytes(compiled, ca, cu-ca).hex(),
                                native_slot_hex=image_bytes(native, va, nu-va).hex()))
        else:
            results.append(dict(item, verdict=verdict, proof=proof))
    report = dict(schema=1, variant=variant, pins=pins, results=results, resources=resources + extra_resources,
                  tables=table_report,
                  bss_spans=spans, initialization=initialization_report,
                  exception_abi=runtimes[2] if runtimes else [],
                  failed_accepted_replays=rejected_existing)
    report['inputs'] = proof_inputs()
    carrier = home / history.UNIT
    report['sources'] = {p.relative_to(carrier).as_posix(): sha(p.read_bytes())
                         for p in sorted(carrier.rglob('*')) if p.suffix.lower() in ('.pas', '.dpr', '.inc', '.res')}
    report['compiled_artifacts'] = {name: sha((carrier / 'build' / name).read_bytes())
                                    for name in ('SynProbe.dll', 'SynProbe.map', 'compiler.log')}
    report['binding_evidence'] = {
        str(ca): dict(native=va, evidence=bindings.grounds(ca)) for ca, va in sorted(bindings.pairs().items())
    }
    matched_vas = {r['va'] for r in results if r['verdict'] in overlay.PROVED}
    matched_vas.update(q['proof']['va'] for records in initialization_report.values() for q in records[2:]
                       if 'va' in q['proof'])
    report['native_idr_without_replay'] = [
        dict(va=va, names=sorted(owners)) for va, owners in sorted(at_native.items())
        if va not in matched_vas and any(s.startswith(tuple(u+'.' for u in UNITS)) for s in owners)
    ]
    report['remaining_source_units'] = {
        unit: sum(r['segment']==1 and r['symbol'].startswith(unit+'.') for r in entries)
        for unit in history.SOURCE_UNITS if unit not in UNITS
    }
    save(home / 'comparison.json', report)
    overview = dict(variant=variant, units={})
    for unit in UNITS:
        rows = [r for r in results if r['symbol'].startswith(unit+'.')]
        proved = [r.get('proof', r) for r in rows if r['verdict'] in overlay.PROVED]
        overview['units'][unit] = dict(comparison=dict(Counter(r['verdict'] for r in rows)),
                                       methods=len(rows), match_count=len(proved),
                                       match_bytes=sum(r['size'] for r in proved))
    if apply_overlay:
        layer = overlay.produce(ROOT, home, native, compiled, manifest, index, ledger, report,
                                home / history.UNIT / 'upstream', link_proof)
        save(home / 'overlay.json', layer)
        overview['overlay'] = {
            status: dict(count=sum(r['status']==status for r in layer['rows']),
                         bytes=sum(r['size'] for r in layer['rows'] if r['status']==status))
            for status in ('prior_source', 'prior_ledger', 'local_candidate', 'compiler_lifecycle', 'compiler_unit_table')}
        overview['full_image_sha256'] = layer['full_image_sha256']
        overview['overlay_skipped'] = layer['blocked']
        archive = dict(schema=1, summary=overview, inputs=report['inputs'], pins=pins,
                       sources=report['sources'], cached_coordination=layer['snapshot'],
                       rows=layer['rows'], tables=report['tables'], resources=report['resources'],
                       bss_spans=report['bss_spans'], exception_abi=report['exception_abi'],
                       native_idr_without_replay=report['native_idr_without_replay'],
                       remaining_source_units=report['remaining_source_units'])
        used = {p['compiled_target'] for r in layer['rows'] if 'proof' in r for p in r['proof']['patches']}
        archive['binding_evidence'] = {str(ca): report['binding_evidence'][str(ca)] for ca in sorted(used)
                                       if str(ca) in report['binding_evidence']}
        save(home / 'evidence.json', archive)
    save(home / 'summary.json', overview)
    print('Output:', home)
    print(json.dumps(overview, indent=2))
    return report


def main():
    if sys.flags.optimize:
        raise RuntimeError('Run the proof with assertions enabled')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--variant', choices=('baseline', 'rtti', 'native-source', 'unoptimized', 'checks', 'assertions'),
                        default='baseline')
    parser.add_argument('--overlay', action='store_true', help='Replay isolated verified slots onto a reference copy')
    parser.add_argument('--check', action='store_true', help='Compare the native-source overlay with archived evidence')
    args = parser.parse_args()
    if args.check:
        args.variant, args.overlay = 'native-source', True
    if args.overlay and args.variant not in ('baseline', 'native-source'):
        parser.error('--overlay requires the canonical compiler profile')
    native, index, manifest, pins = history.base.p.inputs()
    home = ROOT / '.local' / 'synedit-module' / (args.variant + '-' + uuid4().hex[:8])
    home.mkdir(parents=True)
    compiled, text = compile_probe(home, manifest, args.variant)
    inspect(home, compiled, text, native, index, manifest, pins, args.variant, args.overlay)
    if args.check:
        assert (home / 'evidence.json').read_bytes() == (HERE / 'evidence.json').read_bytes(), 'Recorded evidence differs'


if __name__ == '__main__':
    main()
