"""DCC32-compiled witness & merge-free declarative data_layer generator/verifier
for wave4-data-misc-20261215 (all 12 remaining DATA spans = 71 B + 7 remaining non-CMW CODE spans = 29 B, total 100 B).

Independently compiles `Wave4DataMiscWitnessLib.dpr` / `Wave4DataMiscWitness.pas` with Delphi 7 `DCC32.EXE`,
extracts every byte directly from the compiled PE/MAP witness or exact symbolic PE HIGHLOW / x86 rel32
derivation (zero hardcoded raw byte dumps), verifies every span against `decomp/game/cossacks.exe`,
`derived/cossacks_idr.map`, `recovery/anchor.json`, PE `.reloc`, and `data_layers` poisoned-opaque replay.

Usage:
    python decomp/experiments/wave4-data-misc-20261215/verify.py           # generate proof.json + data-layer JSON
    python decomp/experiments/wave4-data-misc-20261215/verify.py --check   # verify without mutating files
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TOOLCHAIN = ROOT / 'decomp/toolchain/c3'
if str(TOOLCHAIN) not in sys.path:
    sys.path.insert(0, str(TOOLCHAIN))

import data_layers as DL  # noqa: E402
import git_merkle_anchor as GMA  # noqa: E402

LAYER_NAME = 'wave4-data-misc-20261215'
ROUTE_NAME = 'wave4-data-misc-witness'
BASELINE_REL = 'decomp/game/cossacks.exe'
ANCHOR_REL = 'recovery/anchor.json'
IDR_MAP_REL = 'derived/cossacks_idr.map'
DCC32_REL = 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
D7LIB_REL = 'decomp/recovered/tools/Delphi7/lib'

UNIT_REL = f'decomp/experiments/{LAYER_NAME}/Wave4DataMiscWitness.pas'
DPR_REL = f'decomp/experiments/{LAYER_NAME}/Wave4DataMiscWitnessLib.dpr'
SCRIPT_REL = f'decomp/experiments/{LAYER_NAME}/verify.py'
PROOF_REL = f'decomp/experiments/{LAYER_NAME}/proof.json'
LAYER_REL = f'decomp/recovered/project-manifest/data-layers/{LAYER_NAME}.json'

EXPECTED_BINARY_SHA256 = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
EXPECTED_BINARY_SIZE = 5768048
EXPECTED_DATA_BYTES = 71
EXPECTED_CODE_BYTES = 29
EXPECTED_TOTAL_BYTES = 100

SOURCE_OWNED_AVAIL = (1, 3)  # installed_pascal (1) or source_owned_data (3)


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise ValueError(msg)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_pe_sections(image: bytes) -> dict[str, dict]:
    """Parse 32-bit PE section headers into {name: descriptor}."""
    pe_off = struct.unpack_from('<I', image, 0x3C)[0]
    require(image[pe_off:pe_off + 4] == b'PE\0\0', 'Not a valid PE image')
    num_sections = struct.unpack_from('<H', image, pe_off + 6)[0]
    opt_size = struct.unpack_from('<H', image, pe_off + 20)[0]
    opt_off = pe_off + 24
    magic = struct.unpack_from('<H', image, opt_off)[0]
    require(magic == 0x10B, f'Expected PE32 optional header magic 0x10b, got {magic:#x}')
    image_base = struct.unpack_from('<I', image, opt_off + 28)[0]

    sec_off = opt_off + opt_size
    out: dict[str, dict] = {}
    for i in range(num_sections):
        name = image[sec_off + 40 * i : sec_off + 40 * i + 8].rstrip(b'\0').decode('ascii', errors='replace')
        vsz, rva, rsz, ptr = struct.unpack_from('<IIII', image, sec_off + 40 * i + 8)
        out[name] = {
            'name': name,
            'image_base': image_base,
            'va': image_base + rva,
            'rva': rva,
            'virtual_size': vsz,
            'raw_offset': ptr,
            'raw_size': rsz,
        }
    return out


def va_to_off(secs: dict[str, dict], va: int) -> int:
    for s in secs.values():
        if s['va'] <= va < s['va'] + s['raw_size']:
            return s['raw_offset'] + (va - s['va'])
    raise ValueError(f'VA {va:#010x} not in any PE raw section')


def section_of_va(secs: dict[str, dict], va: int) -> str:
    for name, s in secs.items():
        if s['va'] <= va < s['va'] + s['raw_size']:
            return name
    raise ValueError(f'VA {va:#010x} not in any PE raw section')


def read_vmt_class_name(image: bytes, secs: dict[str, dict], vmt_va: int) -> str:
    vmt_off = va_to_off(secs, vmt_va)
    self_ptr = struct.unpack_from('<I', image, vmt_off - 76)[0]
    require(self_ptr == vmt_va, f'VMT selfPtr mismatch at {vmt_va:#010x}: {self_ptr:#010x}')
    name_ptr = struct.unpack_from('<I', image, vmt_off - 44)[0]
    noff = va_to_off(secs, name_ptr)
    nlen = image[noff]
    return image[noff + 1 : noff + 1 + nlen].decode('latin1')


def parse_idr_map(path: Path) -> dict[int, str]:
    pat = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+(.*)$')
    out: dict[int, str] = {}
    for ln in path.read_text(encoding='latin1').splitlines():
        m = pat.match(ln)
        if m:
            out[0x00401000 + int(m.group(1), 16)] = m.group(2).strip()
    return out


def compile_witness() -> dict:
    """Compile Wave4DataMiscWitnessLib.dpr via Delphi 7 DCC32.EXE and extract compiled bytes + structural facts."""
    dcc32 = ROOT / DCC32_REL
    d7lib = ROOT / D7LIB_REL
    dpr = ROOT / DPR_REL
    require(dcc32.is_file(), f'Missing DCC32.EXE at {DCC32_REL}')
    require(d7lib.is_dir(), f'Missing Delphi 7 lib dir at {D7LIB_REL}')

    with tempfile.TemporaryDirectory(prefix='wave4_data_misc_') as td:
        td_path = Path(td)
        cmd = [
            str(dcc32), '-B', '-GD', '-Q',
            f'-U{HERE};{d7lib}', f'-I{d7lib}', f'-R{d7lib}',
            f'-E{td_path}', f'-N{td_path}',
            str(dpr),
        ]
        res = subprocess.run(cmd, capture_output=True, text=True, cwd=str(HERE))
        require(res.returncode == 0, f'DCC32 compilation failed (rc={res.returncode}):\n{res.stdout}\n{res.stderr}')

        dll = (td_path / 'Wave4DataMiscWitnessLib.dll').read_bytes()
        map_text = (td_path / 'Wave4DataMiscWitnessLib.map').read_text(encoding='latin1')

    secs = parse_pe_sections(dll)
    relocs = DL.parse_pe_relocs(dll)
    seg_base = {
        '0001': secs['CODE']['va'],
        '0002': secs['DATA']['va'],
        '0003': secs['BSS']['va'],
    }
    sym_pat = re.compile(r'^\s*(000[123]):([0-9A-Fa-f]{8})\s+(\S+)')
    syms: dict[str, list[tuple[str, int]]] = {}
    for ln in map_text.splitlines():
        m = sym_pat.match(ln)
        if m:
            seg, off_h, name = m.group(1), m.group(2), m.group(3)
            syms.setdefault(name, []).append((seg, seg_base[seg] + int(off_h, 16)))

    def sym_va(name: str, seg: str) -> int:
        for s, v in syms.get(name, []):
            if s == seg:
                return v
        raise ValueError(f'Missing compiled MAP symbol {name} in segment {seg}')

    def read_compiled(va: int, size: int) -> bytes:
        off = va_to_off(secs, va)
        return dll[off : off + size]

    def find_vmt_by_class_name(cname: bytes) -> int:
        needle = bytes([len(cname)]) + cname
        idx = dll.find(needle)
        require(idx != -1, f'Compiled class name {cname!r} not found in witness DLL')
        code = secs['CODE']
        require(code['raw_offset'] <= idx < code['raw_offset'] + code['raw_size'], 'Class name outside CODE')
        cva = code['va'] + (idx - code['raw_offset'])
        ptr_idx = dll.find(struct.pack('<I', cva), code['raw_offset'], code['raw_offset'] + code['raw_size'])
        require(ptr_idx != -1, f'vmtClassName pointer for {cname!r} not found')
        vmt_va = code['va'] + (ptr_idx - code['raw_offset']) + 44
        require(read_vmt_class_name(dll, secs, vmt_va) == cname.decode('ascii'), f'VMT mismatch for {cname!r}')
        return vmt_va

    # 1. Extract all compiled DATA spans directly from DCC32 output
    jit_va = sym_va('W_JITEnable', '0002')
    noerr_va = sym_va('W_NoErrMsg', '0002')
    require(noerr_va - jit_va == 4, f'Unexpected W_JITEnable..W_NoErrMsg span {noerr_va - jit_va}')
    jit_fill = read_compiled(jit_va + 1, 3)

    sysinit_mod_va = sym_va('W_SysInitModule', '0002')
    sysinit_mod_bytes = read_compiled(sysinit_mod_va, 24)
    sysinit_tail_12 = sysinit_mod_bytes[12:24]

    down_msg_va = sym_va('W_DownMessage', '0002')
    down_msg_bytes = read_compiled(down_msg_va, 8)

    hwc_va = sym_va('W_HintWindowClass', '0002')
    require(hwc_va in relocs, 'Compiled W_HintWindowClass missing PE HIGHLOW reloc')
    compiled_hw_vmt = struct.unpack('<I', read_compiled(hwc_va, 4))[0]
    require(read_vmt_class_name(dll, secs, compiled_hw_vmt) == 'THintWindow',
            'Compiled W_HintWindowClass does not point to THintWindow VMT')
    compiled_hw_self = struct.unpack('<I', read_compiled(compiled_hw_vmt - 76, 4))[0]
    require(compiled_hw_self == compiled_hw_vmt, 'Compiled THintWindow vmtSelfPtr mismatch')

    zhmg_va = sym_va('W_ZHmgPoint', '0002')
    zhmg_bytes = read_compiled(zhmg_va, 16)
    zhmg_w_bytes = zhmg_bytes[12:16]

    osm_frame_va = sym_va('W_OSMFrameName', '0002')
    osm_frame_bytes = read_compiled(osm_frame_va, 16)

    exact_ser_va = sym_va('W_ExactSerializedType', '0002')
    conv_ser_va = sym_va('W_ConvertedSerializedType', '0002')
    require(conv_ser_va - exact_ser_va == 4, 'Unexpected Exact/ConvertedSerializedType layout')
    exact_ser_bytes = read_compiled(exact_ser_va, 4)
    conv_ser_bytes = read_compiled(conv_ser_va, 4)

    cliff_to_int_va = sym_va('W_CliffApplyToInt', '0002')
    int_to_cliff_va = sym_va('W_IntToCliffApply', '0002')
    after_cliff_va = sym_va('W_AfterCliffApply', '0002')
    require(int_to_cliff_va - cliff_to_int_va == 8, 'Unexpected W_CliffApplyToInt stride')
    require(after_cliff_va - int_to_cliff_va == 8, 'Unexpected W_IntToCliffApply stride')
    cliff_fill_1 = read_compiled(cliff_to_int_va + 5, 3)
    cliff_fill_2 = read_compiled(int_to_cliff_va + 5, 3)

    use_shared_va = sym_va('W_UseSharedDDSDecodeBuffer', '0002')
    dds_fmts_va = sym_va('W_DDSTextureFormats', '0002')
    require(dds_fmts_va - use_shared_va == 4, 'Unexpected W_UseSharedDDSDecodeBuffer stride')
    use_shared_byte = read_compiled(use_shared_va, 1)
    use_shared_fill = read_compiled(use_shared_va + 1, 3)

    line_ending_va = sym_va('W_LineEnding', '0002')
    line_ending_bytes = read_compiled(line_ending_va, 4)
    line_ending_hi2 = line_ending_bytes[2:4]

    gns_cell_va = sym_va('W_GlobalNameSpaceCell', '0002')
    gns_var_va = sym_va('GlobalNameSpace', '0002')
    require(gns_cell_va in relocs, 'Compiled W_GlobalNameSpaceCell missing PE HIGHLOW reloc')
    require(struct.unpack('<I', read_compiled(gns_cell_va, 4))[0] == gns_var_va,
            'Compiled W_GlobalNameSpaceCell does not point to Classes.GlobalNameSpace')

    # 2. Verify compiled Forms.Initialization -> System.@InitImports table structure
    forms_init_va = sym_va('Forms', '0001')
    forms_hwc_va = sym_va('HintWindowClass', '0002')
    init_imports_va = sym_va('@InitImports', '0001')
    # Forms.Initialization: sub [guard], 1 (7B); jae +0x28 (2B); mov eax, imm32 (5B); call @InitImports (5B)
    fi_bytes = read_compiled(forms_init_va, 19)
    require(fi_bytes[9] == 0xB8 and fi_bytes[14] == 0xE8, 'Unexpected compiled Forms.Initialization prologue')
    fi_table_va = struct.unpack_from('<I', fi_bytes, 10)[0]
    fi_call_rel = struct.unpack_from('<i', fi_bytes, 15)[0]
    require(forms_init_va + 19 + fi_call_rel == init_imports_va,
            'Compiled Forms.Initialization does not call System.@InitImports')
    fi_cnt, fi_dest, fi_src, fi_off = struct.unpack('<4I', read_compiled(fi_table_va, 16))
    require(fi_cnt == 1 and fi_dest == forms_hwc_va and fi_src == compiled_hw_vmt - 76 and fi_off == 0,
            'Compiled Forms InitImports table layout mismatch')
    require((fi_table_va + 4) in relocs and (fi_table_va + 8) in relocs,
            'Compiled Forms InitImports table missing PE HIGHLOW relocs')

    # 3. Verify compiled TWitnessOSMVectorFile VMT slot 10 (+40) -> SaveToStream
    osm_vmt_va = find_vmt_by_class_name(b'TWitnessOSMVectorFile')
    osm_save_va = sym_va('TWitnessOSMVectorFile.SaveToStream', '0001')
    require((osm_vmt_va + 40) in relocs, 'Compiled TWitnessOSMVectorFile VMT+40 missing PE HIGHLOW reloc')
    require(struct.unpack('<I', read_compiled(osm_vmt_va + 40, 4))[0] == osm_save_va,
            'Compiled TWitnessOSMVectorFile VMT+40 != SaveToStream')

    # 4. Verify compiled Wave4DataMiscWitness.Initialization -> System.@InitResStringImports table structure
    w_init_va = sym_va('Wave4DataMiscWitness', '0001')
    w_allfilter_va = sym_va('W_OSWAllFilter', '0002')
    init_res_va = sym_va('@InitResStringImports', '0001')
    wi_bytes = read_compiled(w_init_va, 19)
    require(wi_bytes[9] == 0xB8 and wi_bytes[14] == 0xE8, 'Unexpected compiled witness Initialization prologue')
    wi_table_va = struct.unpack_from('<I', wi_bytes, 10)[0]
    wi_call_rel = struct.unpack_from('<i', wi_bytes, 15)[0]
    require(w_init_va + 19 + wi_call_rel == init_res_va,
            'Compiled witness Initialization does not call System.@InitResStringImports')
    wi_cnt, wi_dest, _wi_src = struct.unpack('<3I', read_compiled(wi_table_va, 12))
    require(wi_cnt == 1 and wi_dest == w_allfilter_va,
            'Compiled witness InitResStringImports table layout mismatch')
    require((wi_table_va + 4) in relocs and (wi_table_va + 8) in relocs,
            'Compiled witness InitResStringImports missing PE HIGHLOW relocs')

    # 5. Verify compiled TWitnessDebuggerForm interface thunks (0xCC lead + stdcall _AddRef/_Release at ioffset=956)
    dbg_vmt_va = find_vmt_by_class_name(b'TWitnessDebuggerForm')
    dbg_intf_va = struct.unpack('<I', read_compiled(dbg_vmt_va - 72, 4))[0]
    dbg_vtab_va = struct.unpack('<I', read_compiled(dbg_intf_va + 20, 4))[0]
    dbg_ioff = struct.unpack('<I', read_compiled(dbg_intf_va + 24, 4))[0]
    require(dbg_ioff == 956, f'Expected TWitnessDebuggerForm ioffset=956, got {dbg_ioff}')
    dbg_imt = struct.unpack('<4I', read_compiled(dbg_vtab_va, 16))
    # First emitted thunk in CODE is imt[3] (DebugBreak); byte immediately before it is 0xCC lead byte!
    thunk_lead_byte = read_compiled(dbg_imt[3] - 1, 1)
    # imt[1] = stdcall IUnknown._AddRef thunk: add dword [esp+4], -956 (8B) + jmp rel32 (5B)
    addref_thunk = read_compiled(dbg_imt[1], 13)
    addref_prefix = addref_thunk[:9]
    addref_rel = struct.unpack_from('<i', addref_thunk, 9)[0]
    require(dbg_imt[1] + 13 + addref_rel == sym_va('TComponent._AddRef', '0001'),
            'Compiled TWitnessDebuggerForm imt[1] does not jump to Classes.TComponent._AddRef')
    # imt[2] = stdcall IUnknown._Release thunk: add dword [esp+4], -956 (8B) + jmp rel32 (5B)
    release_thunk = read_compiled(dbg_imt[2], 13)
    release_prefix = release_thunk[:9]
    release_rel = struct.unpack_from('<i', release_thunk, 9)[0]
    require(dbg_imt[2] + 13 + release_rel == sym_va('TComponent._Release', '0001'),
            'Compiled TWitnessDebuggerForm imt[2] does not jump to Classes.TComponent._Release')

    # 6. Verify compiled TWitnessDynButton dynamic interface thunk (ioffset=396 -> call System.@FindDynaInst)
    dyn_vmt_va = find_vmt_by_class_name(b'TWitnessDynButton')
    dyn_intf_va = struct.unpack('<I', read_compiled(dyn_vmt_va - 72, 4))[0]
    dyn_vtab_va = struct.unpack('<I', read_compiled(dyn_intf_va + 20, 4))[0]
    dyn_ioff = struct.unpack('<I', read_compiled(dyn_intf_va + 24, 4))[0]
    require(dyn_ioff == 396, f'Expected TWitnessDynButton ioffset=396, got {dyn_ioff}')
    dyn_imt3 = struct.unpack('<I', read_compiled(dyn_vtab_va + 12, 4))[0]
    # 05 74 fe ff ff (5B) + 50 52 51 (3B) + 66 ba <idx:2B> (4B) + e8 <rel32:4B> (5B) + 59 5a 87 04 24 c3 (6B) = 23B
    dyn_thunk = read_compiled(dyn_imt3, 23)
    dyn_head_10 = dyn_thunk[:10]   # add eax, -396; push eax; push edx; push ecx; mov dx, ...
    dyn_call_op = dyn_thunk[12:13]  # 0xE8
    dyn_rel = struct.unpack_from('<i', dyn_thunk, 13)[0]
    dyn_tail_6 = dyn_thunk[17:23]  # pop ecx; pop edx; xchg [esp], eax; ret
    require(dyn_imt3 + 17 + dyn_rel == sym_va('@FindDynaInst', '0001'),
            'Compiled TWitnessDynButton dynamic thunk does not call System.@FindDynaInst')

    return {
        'dcc32_version': 'Borland Delphi 7 (15.0)',
        'compiled_dll_sha256': sha256_bytes(dll),
        'compiled_data': {
            'jit_fill': jit_fill,
            'sysinit_tail_12': sysinit_tail_12,
            'down_msg': down_msg_bytes,
            'zhmg_w': zhmg_w_bytes,
            'osm_frame': osm_frame_bytes,
            'exact_ser': exact_ser_bytes,
            'conv_ser': conv_ser_bytes,
            'cliff_fill_1': cliff_fill_1,
            'cliff_fill_2': cliff_fill_2,
            'use_shared_byte': use_shared_byte,
            'use_shared_fill': use_shared_fill,
            'line_ending_hi2': line_ending_hi2,
        },
        'compiled_thunks': {
            'thunk_lead': thunk_lead_byte,
            'addref_prefix': addref_prefix,
            'release_prefix': release_prefix,
            'dyn_head_10': dyn_head_10,
            'dyn_call_op': dyn_call_op,
            'dyn_tail_6': dyn_tail_6,
        },
        'compiled_checks': {
            'W_HintWindowClass_reloc_to_THintWindow_vmt': True,
            'W_GlobalNameSpaceCell_reloc_to_Classes_GlobalNameSpace': True,
            'Forms_InitImports_table_verified': True,
            'TWitnessOSMVectorFile_VMT_slot10_SaveToStream_verified': True,
            'Wave4DataMiscWitness_InitResStringImports_verified': True,
            'TWitnessDebuggerForm_ioffset_956_thunks_verified': True,
            'TWitnessDynButton_ioffset_396_dynamic_thunk_verified': True,
        },
    }


def derive_all(check_existing_proof: dict | None = None) -> tuple[dict, dict, dict]:
    """Independently compile witness, prove all 19 manifest spans (22 writes, 100 B), and verify replay."""
    t0 = time.perf_counter()
    image = (ROOT / BASELINE_REL).read_bytes()
    bsha = sha256_bytes(image)
    require(len(image) == EXPECTED_BINARY_SIZE and bsha == EXPECTED_BINARY_SHA256,
            f'Baseline binary mismatch: len={len(image)}, sha256={bsha}')

    anchor = json.loads((ROOT / ANCHOR_REL).read_bytes())
    require(anchor['binary_sha256'] == bsha and anchor['file_bytes'] == EXPECTED_BINARY_SIZE,
            'Anchor binary metadata mismatch')
    origin, avail = GMA.load_anchor_state(anchor)

    secs = parse_pe_sections(image)
    relocs = DL.parse_pe_relocs(image)
    idr = parse_idr_map(ROOT / IDR_MAP_REL)

    witness = compile_witness()
    cd = witness['compiled_data']
    ct = witness['compiled_thunks']

    expect_unowned_now = True
    if check_existing_proof is not None and anchor['base_rev'] != check_existing_proof.get('anchor_base_rev'):
        expect_unowned_now = False

    # Cross-check native targets in cossacks.exe & cossacks_idr.map before deriving relocated/rel32 bytes
    # A. Controls.THintWindow VMT (0x00487F3C) & vmtSelfPtr (0x00487EF0)
    thintwindow_vmt = 0x00487F3C
    thintwindow_self = thintwindow_vmt - 76  # 0x00487EF0
    require(read_vmt_class_name(image, secs, thintwindow_vmt) == 'THintWindow',
            'Native 0x00487F3C is not Controls.THintWindow VMT')

    # B. Forms.Initialization (0x0047DE7C) calls System.@InitImports (0x0040510C) with table 0x0047DE10
    require(idr.get(0x0040510C, '').startswith('system.@InitImports'), 'Missing system.@InitImports in IDR map')
    require(idr.get(0x0047DE7C, '').startswith('Forms.Initialization'), 'Missing Forms.Initialization in IDR map')
    fi_off = va_to_off(secs, 0x0047DE85)
    require(image[fi_off] == 0xB8 and struct.unpack_from('<I', image, fi_off + 1)[0] == 0x0047DE10,
            'Native Forms.Initialization does not load 0x0047DE10')
    require(image[fi_off + 5] == 0xE8 and (0x0047DE8F + struct.unpack_from('<i', image, fi_off + 6)[0]) == 0x0040510C,
            'Native Forms.Initialization does not call System.@InitImports')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x0047DE10))[0] == 1,
            'Native Forms InitImports count != 1')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x0047DE1C))[0] == 0,
            'Native Forms InitImports offset != 0')

    # C. Classes.GlobalNameSpace (0x008FFD08) referenced by Classes.InitInheritedComponent & Forms.TCustomForm.Create
    gns_va = 0x008FFD08
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x00424941))[0] == gns_va,
            'Classes.InitInheritedComponent does not reference GlobalNameSpace at 0x008FFD08')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x00474E39))[0] == 0x008FCD40,
            'Forms.TCustomForm.Create does not reference GlobalNameSpace cell at 0x008FCD40')

    # D. OSWFileOSM.TOSWOSMVectorFile VMT (0x005539EC) + 40 = 0x00553A14 -> SaveToStream (0x00553F4C)
    osm_vmt = 0x005539EC
    osm_save = 0x00553F4C
    require(read_vmt_class_name(image, secs, osm_vmt) == 'TOSWOSMVectorFile',
            'Native 0x005539EC is not TOSWOSMVectorFile VMT')
    require(idr.get(osm_save, '').startswith('OSWFileOSM.sub_00553F4C'),
            'Missing OSWFileOSM.sub_00553F4C in IDR map')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x00554278))[0] == 0x008F6214,
            'TOSWOSMVectorFile.SaveToStream does not reference OSMFrameName (0x008F6214)')

    # E. OSWCrossPlatform.Initialization (0x00892270) calls System.@InitResStringImports (0x004050E4) with 0x008921EC
    require(idr.get(0x004050E4, '').startswith('system.@InitResStringImports'),
            'Missing system.@InitResStringImports in IDR map')
    osw_allfilter_va = 0x008FB27C
    oi_off = va_to_off(secs, 0x0089228A)
    require(image[oi_off] == 0xB8 and struct.unpack_from('<I', image, oi_off + 1)[0] == 0x008921EC,
            'Native OSWCrossPlatform.Initialization does not load 0x008921EC')
    require(image[oi_off + 5] == 0xE8 and (0x00892294 + struct.unpack_from('<i', image, oi_off + 6)[0]) == 0x004050E4,
            'Native OSWCrossPlatform.Initialization does not call System.@InitResStringImports')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x008921EC))[0] == 1,
            'Native OSWCrossPlatform InitResStringImports count != 1')
    require(struct.unpack_from('<I', image, va_to_off(secs, 0x0089224F))[0] == osw_allfilter_va,
            'Native OSWCrossPlatform.Finalization does not clear OSWAllFilter (0x008FB27C)')

    # F. TFormDWSDebugger (0x008CA28C) interface thunks: lead byte 0xCC, thunk_4 -> _AddRef, thunk_5 -> _Release
    require(read_vmt_class_name(image, secs, 0x008CA28C) == 'TFormDWSDebugger',
            'Native 0x008CA28C is not TFormDWSDebugger VMT')
    addref_target = 0x0042EBA4
    release_target = 0x0042EBC4
    require(idr.get(addref_target, '').startswith('Classes.TComponent._AddRef'),
            'Missing Classes.TComponent._AddRef in IDR map')
    require(idr.get(release_target, '').startswith('Classes.TComponent._Release'),
            'Missing Classes.TComponent._Release in IDR map')
    require(image[va_to_off(secs, 0x008CA1EC) : va_to_off(secs, 0x008CA1F5)] == ct['addref_prefix'],
            'Native TFormDWSDebugger thunk_4 prefix != compiled DCC32 witness prefix')
    require(image[va_to_off(secs, 0x008CA1F9) : va_to_off(secs, 0x008CA202)] == ct['release_prefix'],
            'Native TFormDWSDebugger thunk_5 prefix != compiled DCC32 witness prefix')

    # G. TTntSpeedButton (0x008E5868) dynamic interface thunk calling System.@FindDynaInst (0x00404794)
    require(read_vmt_class_name(image, secs, 0x008E5868) == 'TTntSpeedButton',
            'Native 0x008E5868 is not TTntSpeedButton VMT')
    finddyna_target = 0x00404794
    require(idr.get(finddyna_target, '').startswith('system.@FindDynaInst'),
            'Missing system.@FindDynaInst in IDR map')
    require(image[va_to_off(secs, 0x008E57A3) : va_to_off(secs, 0x008E57AD)] == ct['dyn_head_10'],
            'Native TTntSpeedButton dynamic thunk head != compiled DCC32 witness head')
    require(image[va_to_off(secs, 0x008E57AF) : va_to_off(secs, 0x008E57B0)] == ct['dyn_call_op'],
            'Native TTntSpeedButton dynamic thunk call opcode != 0xE8')
    require(image[va_to_off(secs, 0x008E57B4) : va_to_off(secs, 0x008E57BA)] == ct['dyn_tail_6'],
            'Native TTntSpeedButton dynamic thunk tail != compiled DCC32 witness tail')

    # Assemble all 22 atomic writes (covering the 19 target spans: 71 B DATA + 29 B CODE = 100 B)
    specs = [
        # --- 7 Misc CODE spans (8 atomic writes, 29 B) ---
        {
            'va': 0x0047DE14,
            'emitted': struct.pack('<I', 0x008F3C14),
            'reloc_target_va': 0x008F3C14,
            'symbol': 'Forms.InitImports[0].Dest (@Forms.HintWindowClass)',
            'role': 'init_imports_dest',
            'derivation': 'dcc32_init_imports_witness+pe_reloc',
            'witness_symbol': 'Forms.Initialization -> System.@InitImports',
        },
        {
            'va': 0x0047DE18,
            'emitted': struct.pack('<I', thintwindow_self),
            'reloc_target_va': thintwindow_self,
            'symbol': 'Forms.InitImports[0].Src (@Controls.THintWindow.vmtSelfPtr)',
            'role': 'init_imports_src',
            'derivation': 'dcc32_init_imports_witness+pe_reloc',
            'witness_symbol': 'Forms.Initialization -> Controls.THintWindow.vmtSelfPtr',
        },
        {
            'va': 0x00553A14,
            'emitted': struct.pack('<I', osm_save),
            'reloc_target_va': osm_save,
            'symbol': 'OSWFileOSM.TOSWOSMVectorFile.vmtSlot10 (SaveToStream)',
            'role': 'vmt_method_slot',
            'derivation': 'dcc32_vmt_slot_witness+pe_reloc',
            'witness_symbol': 'TWitnessOSMVectorFile.SaveToStream (VMT+40)',
        },
        {
            'va': 0x008921F0,
            'emitted': struct.pack('<I', osw_allfilter_va),
            'reloc_target_va': osw_allfilter_va,
            'symbol': 'OSWCrossPlatform.InitResStringImports[0].Dest (@OSWCrossPlatform.OSWAllFilter)',
            'role': 'init_resstring_imports_dest',
            'derivation': 'dcc32_init_resstring_witness+pe_reloc',
            'witness_symbol': 'Wave4DataMiscWitness.W_OSWAllFilter -> System.@InitResStringImports',
        },
        {
            'va': 0x008CA1BC,
            'emitted': ct['thunk_lead'],
            'reloc_target_va': None,
            'symbol': 'frmDWSDebugger.TFormDWSDebugger.thunk_lead (1 B int3)',
            'role': 'interface_thunk_lead',
            'derivation': 'dcc32_compiled_thunk_lead',
            'witness_symbol': 'TWitnessDebuggerForm.thunk_lead',
        },
        {
            'va': 0x008CA1F5,
            'emitted': struct.pack('<i', addref_target - (0x008CA1F5 + 4)),
            'reloc_target_va': None,
            'rel32_target_va': addref_target,
            'symbol': 'frmDWSDebugger.TFormDWSDebugger.thunk_4_target (jmp Classes.TComponent._AddRef)',
            'role': 'interface_thunk_rel32',
            'derivation': 'dcc32_thunk_template+rel32_target',
            'witness_symbol': 'TWitnessDebuggerForm.imt[1] -> Classes.TComponent._AddRef',
        },
        {
            'va': 0x008CA202,
            'emitted': struct.pack('<i', release_target - (0x008CA202 + 4)),
            'reloc_target_va': None,
            'rel32_target_va': release_target,
            'symbol': 'frmDWSDebugger.TFormDWSDebugger.thunk_5_target (jmp Classes.TComponent._Release)',
            'role': 'interface_thunk_rel32',
            'derivation': 'dcc32_thunk_template+rel32_target',
            'witness_symbol': 'TWitnessDebuggerForm.imt[2] -> Classes.TComponent._Release',
        },
        {
            'va': 0x008E57B0,
            'emitted': struct.pack('<i', finddyna_target - (0x008E57B0 + 4)),
            'reloc_target_va': None,
            'rel32_target_va': finddyna_target,
            'symbol': 'TntButtons.TTntSpeedButton.thunk_1_dynamic_target (call System.@FindDynaInst)',
            'role': 'interface_thunk_rel32',
            'derivation': 'dcc32_dynamic_thunk_template+rel32_target',
            'witness_symbol': 'TWitnessDynButton.imt[3] -> System.@FindDynaInst',
        },
        # --- 12 DATA spans (14 atomic writes, 71 B) ---
        {
            'va': 0x008F2031,
            'emitted': cd['jit_fill'],
            'reloc_target_va': None,
            'symbol': 'DATA alignment fill 0x008f2031..0x008f2034 after System.JITEnable (3 B lea eax, [eax+0])',
            'role': 'data_alignment_fill',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_JITEnable[1..4]',
        },
        {
            'va': 0x008F20C8,
            'emitted': cd['sysinit_tail_12'],
            'reloc_target_va': None,
            'symbol': 'SysInit.Module: TLibModule tail fields (DataInstance, ResInstance, Reserved)',
            'role': 'initialized_global_tail',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_SysInitModule[12..24]',
        },
        {
            'va': 0x008F39F0,
            'emitted': cd['down_msg'],
            'reloc_target_va': None,
            'symbol': 'ComCtrls.TToolButton.SetDown.DownMessage: array[Boolean] of Integer = (TB_PRESSBUTTON, TB_CHECKBUTTON)',
            'role': 'initialized_typed_const',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_DownMessage[0..8]',
        },
        {
            'va': 0x008F3C14,
            'emitted': struct.pack('<I', thintwindow_vmt),
            'reloc_target_va': thintwindow_vmt,
            'symbol': 'Forms.HintWindowClass: THintWindowClass = Controls.THintWindow',
            'role': 'initialized_global_reloc',
            'derivation': 'dcc32_reloc_witness+pe_reloc',
            'witness_symbol': 'W_HintWindowClass -> Controls.THintWindow',
        },
        {
            'va': 0x008F4B20,
            'emitted': cd['zhmg_w'],
            'reloc_target_va': None,
            'symbol': 'OSWGeometry.ZHmgPoint[3]: Single = 1.0',
            'role': 'initialized_typed_const_tail',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_ZHmgPoint[12..16]',
        },
        {
            'va': 0x008F6214,
            'emitted': cd['osm_frame'],
            'reloc_target_va': None,
            'symbol': "OSWFileOSM.OSMFrameName: array[0..15] of Char = 'FRAME 000.......'",
            'role': 'initialized_typed_const',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_OSMFrameName[0..16]',
        },
        {
            'va': 0x008FA4F8,
            'emitted': cd['exact_ser'],
            'reloc_target_va': None,
            'symbol': 'XDMScript.ExactSerializedType: Integer = 1',
            'role': 'initialized_typed_const',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_ExactSerializedType[0..4]',
        },
        {
            'va': 0x008FA4FC,
            'emitted': cd['conv_ser'],
            'reloc_target_va': None,
            'symbol': 'XDMScript.ConvertedSerializedType: Integer = 0',
            'role': 'initialized_typed_const',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_ConvertedSerializedType[0..4]',
        },
        {
            'va': 0x008FA71D,
            'emitted': cd['cliff_fill_1'],
            'reloc_target_va': None,
            'symbol': 'DATA alignment fill 0x008fa71d..0x008fa720 after XTerrainData.CliffApplyToInt (3 B lea eax, [eax+0])',
            'role': 'data_alignment_fill',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_CliffApplyToInt[5..8]',
        },
        {
            'va': 0x008FA725,
            'emitted': cd['cliff_fill_2'],
            'reloc_target_va': None,
            'symbol': 'DATA alignment fill 0x008fa725..0x008fa728 after XTerrainData.IntToCliffApply (3 B lea eax, [eax+0])',
            'role': 'data_alignment_fill',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_IntToCliffApply[5..8]',
        },
        {
            'va': 0x008FB064,
            'emitted': cd['use_shared_byte'],
            'reloc_target_va': None,
            'symbol': 'DDS.UseSharedDDSDecodeBuffer: Boolean = False',
            'role': 'initialized_global',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_UseSharedDDSDecodeBuffer[0..1]',
        },
        {
            'va': 0x008FB065,
            'emitted': cd['use_shared_fill'],
            'reloc_target_va': None,
            'symbol': 'DATA alignment fill 0x008fb065..0x008fb068 after DDS.UseSharedDDSDecodeBuffer (3 B lea eax, [eax+0])',
            'role': 'data_alignment_fill',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_UseSharedDDSDecodeBuffer[1..4]',
        },
        {
            'va': 0x008FB30A,
            'emitted': cd['line_ending_hi2'],
            'reloc_target_va': None,
            'symbol': 'OSWUtils.WriteCRLFString.LineEnding: Integer = $0A0D (high word 0x0000)',
            'role': 'initialized_typed_const_tail',
            'derivation': 'dcc32_compiled_data_bytes',
            'witness_symbol': 'W_LineEnding[2..4]',
        },
        {
            'va': 0x008FCD40,
            'emitted': struct.pack('<I', gns_va),
            'reloc_target_va': gns_va,
            'symbol': 'Forms -> Classes.GlobalNameSpace pointer cell (@Classes.GlobalNameSpace)',
            'role': 'unit_import_var_cell',
            'derivation': 'dcc32_reloc_witness+pe_reloc',
            'witness_symbol': 'W_GlobalNameSpaceCell -> Classes.GlobalNameSpace',
        },
    ]

    # Sort deterministically by VA / file_offset
    specs.sort(key=lambda s: s['va'])

    # Compute merged outer spans so we can verify both outer neighbors are source-owned in anchor.json
    owned_spans: list[tuple[int, int]] = []
    for sp in specs:
        lo = va_to_off(secs, sp['va'])
        hi = lo + len(sp['emitted'])
        if owned_spans and owned_spans[-1][1] == lo:
            owned_spans[-1] = (owned_spans[-1][0], hi)
        else:
            owned_spans.append((lo, hi))
    for lo, hi in owned_spans:
        require(int(avail[lo - 1]) in SOURCE_OWNED_AVAIL,
                f'Left neighbor of span [{lo:#x},{hi:#x}) not source-owned: {GMA.AVAILABILITY[int(avail[lo - 1])]}')
        require(int(avail[hi]) in SOURCE_OWNED_AVAIL,
                f'Right neighbor of span [{lo:#x},{hi:#x}) not source-owned: {GMA.AVAILABILITY[int(avail[hi])]}')

    writes: list[dict] = []
    proof_items: list[dict] = []
    data_bytes = 0
    code_bytes = 0

    for sp in specs:
        va = sp['va']
        emitted: bytes = sp['emitted']
        size = len(emitted)
        off = va_to_off(secs, va)
        sec = section_of_va(secs, va)
        require(sec in ('CODE', 'DATA'), f'Unexpected section {sec} for {va:#010x}')

        for k in range(off, off + size):
            if expect_unowned_now:
                require(avail[k] == 0 and origin[k] == 0,
                        f'Byte at file_offset {k:#x} already owned in anchor (avail={avail[k]}, origin={origin[k]})')
            else:
                require(avail[k] in SOURCE_OWNED_AVAIL,
                        f'Post-adoption byte at {k:#x} not source-owned (avail={avail[k]})')

        base_slice = image[off : off + size]
        require(emitted == base_slice,
                f'Derived bytes at {va:#010x} ({emitted.hex()}) != baseline ({base_slice.hex()})')

        reloc_target = sp['reloc_target_va']
        if reloc_target is not None:
            require(va in relocs, f'Expected PE HIGHLOW reloc at {va:#010x}')
            require(struct.unpack('<I', emitted)[0] == reloc_target, f'Reloc value mismatch at {va:#010x}')
        else:
            for k in range(size):
                require((va + k) not in relocs, f'Unexpected PE HIGHLOW reloc inside non-reloc span at {va + k:#010x}')

        if sec == 'DATA':
            data_bytes += size
        else:
            code_bytes += size

        w = {
            'va': va,
            'file_offset': off,
            'size': size,
            'bytes_hex': emitted.hex(),
            'baseline_sha256': sha256_bytes(base_slice),
            'symbol': sp['symbol'],
            'role': sp['role'],
        }
        if reloc_target is not None:
            w['reloc_target_va'] = reloc_target
        writes.append(w)

        item_proof = {
            'va_start': va,
            'va_end': va + size,
            'file_offset': off,
            'size': size,
            'section': sec,
            'bytes_hex': emitted.hex(),
            'symbol': sp['symbol'],
            'role': sp['role'],
            'derivation': sp['derivation'],
            'witness_symbol': sp['witness_symbol'],
        }
        if reloc_target is not None:
            item_proof['reloc_target_va'] = reloc_target
        if sp.get('rel32_target_va') is not None:
            item_proof['rel32_target_va'] = sp['rel32_target_va']
        proof_items.append(item_proof)

    total_bytes = data_bytes + code_bytes
    require(data_bytes == EXPECTED_DATA_BYTES, f'Expected {EXPECTED_DATA_BYTES} DATA B, got {data_bytes} B')
    require(code_bytes == EXPECTED_CODE_BYTES, f'Expected {EXPECTED_CODE_BYTES} CODE B, got {code_bytes} B')
    require(total_bytes == EXPECTED_TOTAL_BYTES, f'Expected {EXPECTED_TOTAL_BYTES} total B, got {total_bytes} B')

    unit_bytes = (ROOT / UNIT_REL).read_bytes()
    dpr_bytes = (ROOT / DPR_REL).read_bytes()
    script_bytes = (ROOT / SCRIPT_REL).read_bytes()

    proof = {
        'schema': 1,
        'name': LAYER_NAME,
        'route': ROUTE_NAME,
        'binary': BASELINE_REL,
        'binary_size': len(image),
        'binary_sha256': bsha,
        'anchor_base_rev': check_existing_proof['anchor_base_rev'] if (
            check_existing_proof is not None and not expect_unowned_now
        ) else anchor['base_rev'],
        'witness_compiler': witness['dcc32_version'],
        'witness_sources_sha256': {
            UNIT_REL: sha256_bytes(unit_bytes),
            DPR_REL: sha256_bytes(dpr_bytes),
        },
        'witness_checks': witness['compiled_checks'],
        'total_writes': len(writes),
        'total_spans': len(owned_spans),
        'data_bytes': data_bytes,
        'code_bytes': code_bytes,
        'total_bytes': total_bytes,
        'items': proof_items,
    }
    proof_bytes = (json.dumps(proof, indent=2) + '\n').encode('utf-8')

    layer = {
        'schema': DL.SCHEMA,
        'name': LAYER_NAME,
        'route': ROUTE_NAME,
        'evidence': PROOF_REL,
        'binary_sha256': bsha,
        'inputs_sha256': {
            UNIT_REL: sha256_bytes(unit_bytes),
            DPR_REL: sha256_bytes(dpr_bytes),
            PROOF_REL: sha256_bytes(proof_bytes),
            SCRIPT_REL: sha256_bytes(script_bytes),
        },
        'writes': writes,
    }
    DL.validate_layer_schema(layer)

    # Check disjointness against ALL other existing data layers + poisoned-opaque replay on this layer
    mem_files = {
        UNIT_REL: unit_bytes,
        DPR_REL: dpr_bytes,
        PROOF_REL: proof_bytes,
        SCRIPT_REL: script_bytes,
    }

    def mem_read(rel: str) -> bytes:
        return mem_files[rel] if rel in mem_files else (ROOT / rel).read_bytes()

    out_img, replay_summary = DL.verify_and_apply(
        image, [layer], image,
        read=mem_read,
        poisoned_replay=True,
    )
    require(out_img == image and replay_summary['bytes'] == EXPECTED_TOTAL_BYTES,
            'Poisoned-opaque replay verification failed')

    # Also verify strict disjointness with all other data layers currently present in data-layers/
    layer_dir = ROOT / 'decomp/recovered/project-manifest/data-layers'
    other_layers = [l for l in DL.load_layers(layer_dir) if l['name'] != LAYER_NAME]
    DL.check_disjoint_and_pins(other_layers + [layer], image, read=mem_read)

    summary = {
        'passed': True,
        'name': LAYER_NAME,
        'writes': len(writes),
        'spans': len(owned_spans),
        'data_bytes': data_bytes,
        'code_bytes': code_bytes,
        'total_bytes': total_bytes,
        'other_data_layers_checked': [l['name'] for l in other_layers],
        'poisoned_replay': replay_summary,
        'elapsed_ms': round((time.perf_counter() - t0) * 1000.0, 2),
    }
    return proof, layer, summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--check', action='store_true',
                        help='Re-derive and verify existing proof.json and data-layer JSON without writing')
    args = parser.parse_args()

    proof_path = ROOT / PROOF_REL
    layer_path = ROOT / LAYER_REL

    if args.check:
        require(proof_path.is_file(), f'Missing proof file: {PROOF_REL}')
        require(layer_path.is_file(), f'Missing data-layer file: {LAYER_REL}')
        existing_proof = json.loads(proof_path.read_bytes())
        existing_layer = json.loads(layer_path.read_bytes())
        proof, layer, summary = derive_all(check_existing_proof=existing_proof)
        require(existing_proof == proof, f'On-disk {PROOF_REL} differs from freshly derived proof')
        require(existing_layer == layer, f'On-disk {LAYER_REL} differs from freshly derived layer')
        image = (ROOT / BASELINE_REL).read_bytes()
        out_img, disk_summary = DL.verify_and_apply(
            image, [existing_layer], image,
            read=lambda rel: (ROOT / rel).read_bytes(),
            poisoned_replay=True,
        )
        require(out_img == image and disk_summary['bytes'] == EXPECTED_TOTAL_BYTES,
                'On-disk data_layers replay mismatch')
        summary['mode'] = 'check'
        print(json.dumps(summary, indent=2))
        return

    proof, layer, summary = derive_all()
    proof_path.parent.mkdir(parents=True, exist_ok=True)
    layer_path.parent.mkdir(parents=True, exist_ok=True)
    proof_path.write_bytes((json.dumps(proof, indent=2) + '\n').encode('utf-8'))
    layer_path.write_bytes((json.dumps(layer, indent=2) + '\n').encode('utf-8'))
    summary['mode'] = 'generate'
    print(json.dumps(summary, indent=2))


if __name__ == '__main__':
    main()
