"""Unit and end-to-end verification tests for merge-free declarative data_layers."""
from __future__ import annotations

import json
from pathlib import Path
import struct
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import data_layers as dl


def make_write(blob: bytes, va: int, file_offset: int, size: int, symbol: str, role: str, reloc_target_va=None):
    raw = blob[file_offset:file_offset + size]
    return dict(
        va=va,
        file_offset=file_offset,
        size=size,
        bytes_hex=raw.hex(),
        baseline_sha256=dl.sha256(raw),
        symbol=symbol,
        role=role,
        reloc_target_va=reloc_target_va,
    )


def run_tests():
    blob = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    bsha = dl.sha256(blob)

    # 1. Two parallel contributors editing DISJOINT VAs inside the EXACT SAME 64 KB segment (0x57xxxx)
    #    - Layer A (Niotid): TXCoverManager.InstanceSize (0x00574738, file_offset 0x173B38, 4 B)
    #    - Layer B (FG): TXSeasonSet.InstanceSize   (0x00576A20, file_offset 0x175E20, 4 B)
    #    - Layer C (reloc):  FastcodeUpperCaseIA32       (0x008F2C9C, file_offset 0x4E8E9C, 4 B -> 0x0040BCEC)
    layer_a = dict(
        schema=1, name='parallel-niotid-20261214', route='class-metadata-witness',
        evidence='decomp/experiments/class-metadata-witness-202-20261214/proof.json',
        binary_sha256=bsha,
        writes=[make_write(blob, 0x00574738, 0x00574738 - 0x400C00, 4, 'XCover.TXCoverManager.InstanceSize', 'vmt_header:InstanceSize')],
    )
    layer_b = dict(
        schema=1, name='parallel-FG-20261214', route='class-metadata-witness',
        evidence='decomp/experiments/class-metadata-witness-202-20261214/proof.json',
        binary_sha256=bsha,
        writes=[make_write(blob, 0x00576A20, 0x00576A20 - 0x400C00, 4, 'XSeason.TXSeasonSet.InstanceSize', 'vmt_header:InstanceSize')],
    )
    # Find file_offset of 0x008F2C9C in DATA section
    data_off = 0x008F2C9C - (0x008EE000 - 0x004EC400) if False else None
    # Read exact file_offset from fastcode-uppercase-slot proof.json!
    fc_proof = json.loads((ROOT / 'decomp/experiments/fastcode-uppercase-slot-20261214/proof.json').read_bytes())
    fc_cell = fc_proof['cells'][0]['chunk']
    fc_target = struct.unpack('<I', blob[fc_cell['file_offset']:fc_cell['file_offset'] + 4])[0]
    layer_c = dict(
        schema=1, name='parallel-data-reloc-20261214', route='initialized-globals',
        evidence='decomp/experiments/fastcode-uppercase-slot-20261214/proof.json',
        binary_sha256=bsha,
        writes=[make_write(blob, fc_cell['va'], fc_cell['file_offset'], 4,
                           'FastcodeUpperCaseUnit.FastcodeUpperCaseIA32', 'data_pointer', reloc_target_va=fc_target)],
    )

    with tempfile.TemporaryDirectory() as tmp:
        d = Path(tmp)
        for lyr in (layer_a, layer_b, layer_c):
            (d / f"{lyr['name']}.json").write_text(json.dumps(lyr, indent=2) + '\n', encoding='utf-8')
        loaded = dl.load_layers(d)
        assert len(loaded) == 3

        # Positive: poisoned-opaque replay restores 100% byte-exact 5,768,048 B baseline!
        out, summary = dl.verify_and_apply(blob, loaded, blob, poisoned_replay=True)
        assert out == blob
        assert summary['layers'] == 3 and summary['writes'] == 3 and summary['bytes'] == 12

        # Positive: inventory_owners yields all 3 cleanly in O(M)
        owners = list(dl.inventory_owners(loaded, blob))
        assert len(owners) == 3 and sum(o['size'] for o in owners) == 12

        # Negative 1: overlapping write across two layers MUST be refused
        bad_overlap = dict(layer_b, name='overlap-test', writes=[layer_a['writes'][0]])
        try:
            dl.verify_and_apply(blob, [layer_a, bad_overlap], blob)
            raise AssertionError('Overlap should have been refused')
        except ValueError as e:
            assert 'Overlapping data_layer write' in str(e)

        # Negative 2: byte tamper MUST be refused
        bad_bytes = json.loads(json.dumps(layer_a))
        bad_bytes['writes'][0]['bytes_hex'] = 'deadbeef'
        try:
            dl.verify_and_apply(blob, [bad_bytes], blob)
            raise AssertionError('Tampered bytes should have been refused')
        except ValueError as e:
            assert 'Emitted bytes differ' in str(e)

        # Negative 3: fake reloc_target_va on a non-relocated InstanceSize MUST be refused
        bad_reloc = json.loads(json.dumps(layer_a))
        bad_reloc['writes'][0]['reloc_target_va'] = 0x12345678
        try:
            dl.verify_and_apply(blob, [bad_reloc], blob)
            raise AssertionError('Missing PE reloc should have been refused')
        except ValueError as e:
            assert 'Missing PE HIGHLOW reloc' in str(e)

    print(json.dumps({'passed': True, 'tests': 5, 'summary': summary}))


if __name__ == '__main__':
    run_tests()
