"""Whole-file accounting and source ownership, without changing recovery inputs.

Reuses the preceding read-only semantic classifier. Every output interval has
an independent build-origin and source-availability classification. No heuristic
string, label, reconstructed ASM or compiler DCU receives Pascal source credit.
"""
from __future__ import annotations

import argparse
from array import array
from collections import Counter
import contextlib
import csv
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import sys
import tempfile
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
ORIGINS = ['retained_opaque', 'native_assembly_translation',
           'literal_instruction_fallback', 'stock_dcu', 'installed_pascal',
           'source_data_route']
AVAILABILITY = ['no_accepted_pascal', 'installed_pascal',
                'proved_pascal_not_installed', 'source_owned_data']


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def dump(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n',
                    encoding='utf-8', newline='\n')


def load_storage_adapter(experiment, read):
    script = f'decomp/experiments/{experiment}/physical.py'
    read(script)
    spec = importlib.util.spec_from_file_location('_physical_' + experiment, ROOT / script)
    adapter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(adapter)
    return adapter


def storage_adapters(manifest, read):
    class_witness_202_20261214 = 'class-metadata-witness-202-20261214'
    if any(r['source'].startswith('class_metadata_witness_202a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_202_20261214, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 202 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_202_20261214, adapter
        return
    class_witness_201_20261214 = 'class-metadata-witness-201-20261214'
    if any(r['source'].startswith('class_metadata_witness_201a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_201_20261214, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 201 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_201_20261214, adapter
        return
    fastcode_uppercase_slot_20261214 = 'fastcode-uppercase-slot-20261214'
    if any(r['source'].startswith('fastcode-uppercase-data/') for r in manifest['chunks']):
        adapter = load_storage_adapter(fastcode_uppercase_slot_20261214, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed FastcodeUpperCaseSlot chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield fastcode_uppercase_slot_20261214, adapter
        return
    vmt_header_pointers_4_20261214 = 'vmt-header-pointers-4-20261214'
    if any(r['source'].startswith('vmt_header_pointers_33/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_header_pointers_4_20261214, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed VMT header pointer 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_header_pointers_4_20261214, adapter
        return
    initialized_globals_37_20261208 = 'initialized-globals-37-20261208'
    if any(r['source'].startswith('initialized_globals_37_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_37_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-37 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_37_20261208, adapter
        return
    initialized_globals_36_20261208 = 'initialized-globals-36-20261208'
    if any(r['source'].startswith('initialized_globals_36_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_36_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-36 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_36_20261208, adapter
        return
    class_witness_71_20261208 = 'class-metadata-witness-71-20261208'
    if any(r['source'].startswith('class_metadata_witness_71a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_71_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 71 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_71_20261208, adapter
        return
    class_witness_67_20261208 = 'class-metadata-witness-67-20261208'
    if any(r['source'].startswith('class_metadata_witness_67a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_67_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 67 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_67_20261208, adapter
        return
    class_witness_72_20261209 = 'class-metadata-witness-72-20261209'
    if any(r['source'].startswith('class_metadata_witness_72a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_72_20261209, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 72 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_72_20261209, adapter
        return
    class_witness_38_20261207 = 'class-metadata-witness-38-20261207'
    if any(r['source'].startswith('class_metadata_witness_38a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_38_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 38 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_38_20261207, adapter
        return
    class_witness_52_20261208 = 'class-metadata-witness-52-20261208'
    if any(r['source'].startswith('class_metadata_witness_52a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_52_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 52 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_52_20261208, adapter
        return
    relocation_block_layout_16_20261208 = 'relocation-block-layout-16-20261208'
    if any(r['source'].startswith('relocation_block_layout_32o/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_16_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 16 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_16_20261208, adapter
        return
    owned_field_relocations_25_20261208 = 'owned-field-relocations-25-20261208'
    if any(r['source'].startswith('owned_field_relocations_01z/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_25_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 25 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_25_20261208, adapter
        return
    initialized_globals_35_20261208 = 'initialized-globals-35-20261208'
    if any(r['source'].startswith('initialized_globals_35_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_35_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-35 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_35_20261208, adapter
        return
    initialized_globals_34_20261208 = 'initialized-globals-34-20261208'
    if any(r['source'].startswith('initialized_globals_34_35/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_34_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_34_20261208, adapter
        return
    initialized_globals_33_20261208 = 'initialized-globals-33-20261208'
    if any(r['source'].startswith('initialized_globals_33_34/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_33_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_33_20261208, adapter
        return
    initialized_globals_revision_1_20261207 = 'initialized-globals-revision-1-20261207'
    if any(r['source'].startswith('initialized_globals_rev_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_revision_1_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            # data revision: the superseded owner records (superseded.json) leave the earlier adapter's owners
            def composed(reader, current, blob, previous=original, name=name):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return adapter.retain(reader, name, previous.owners(reader, dict(current, chunks=prior["chunks"]), blob))
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_revision_1_20261207, adapter
        return
    class_witness_70_20261208 = 'class-metadata-witness-70-20261208'
    if any(r['source'].startswith('class_metadata_witness_70a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_70_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 70 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_70_20261208, adapter
        return
    class_witness_66_20261208 = 'class-metadata-witness-66-20261208'
    if any(r['source'].startswith('class_metadata_witness_66a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_66_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 66 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_66_20261208, adapter
        return
    class_witness_65_20261208 = 'class-metadata-witness-65-20261208'
    if any(r['source'].startswith('class_metadata_witness_65a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_65_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 65 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_65_20261208, adapter
        return
    class_witness_64_20261208 = 'class-metadata-witness-64-20261208'
    if any(r['source'].startswith('class_metadata_witness_64a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_64_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 64 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_64_20261208, adapter
        return
    class_witness_63_20261208 = 'class-metadata-witness-63-20261208'
    if any(r['source'].startswith('class_metadata_witness_63a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_63_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 63 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_63_20261208, adapter
        return
    class_witness_62_20261208 = 'class-metadata-witness-62-20261208'
    if any(r['source'].startswith('class_metadata_witness_62a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_62_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 62 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_62_20261208, adapter
        return
    class_witness_61_20261208 = 'class-metadata-witness-61-20261208'
    if any(r['source'].startswith('class_metadata_witness_61a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_61_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 61 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_61_20261208, adapter
        return
    initialized_globals_32_20261208 = 'initialized-globals-32-20261208'
    if any(r['source'].startswith('initialized_globals_32_33/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_32_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_32_20261208, adapter
        return
    initialized_globals_31_20261208 = 'initialized-globals-31-20261208'
    if any(r['source'].startswith('initialized_globals_31_32/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_31_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_31_20261208, adapter
        return
    linked_resource_descriptors_4_20261208 = 'linked-resource-descriptors-4-20261208'
    if any(r['source'].startswith('resource_import_cells_4/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(linked_resource_descriptors_4_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed resource import cell v4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linked_resource_descriptors_4_20261208, adapter
        return
    class_witness_51_20261208 = 'class-metadata-witness-51-20261208'
    if any(r['source'].startswith('class_metadata_witness_51a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_51_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 51 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_51_20261208, adapter
        return
    class_witness_48_20261207 = 'class-metadata-witness-48-20261207'
    if any(r['source'].startswith('class_metadata_witness_48a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_48_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 48 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_48_20261207, adapter
        return
    compiled_typeinfo_vmt_interfaces_2_20261207 = 'compiled-typeinfo-vmt-interfaces-2-20261207'
    if any(r['source'].startswith('compiled_typeinfo_vmt_interfaces_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_vmt_interfaces_2_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled VMT interface batch 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_vmt_interfaces_2_20261207, adapter
        return
    relocation_block_layout_15_20261208 = 'relocation-block-layout-15-20261208'
    if any(r['source'].startswith('relocation_block_layout_32n/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_15_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 15 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_15_20261208, adapter
        return
    owned_field_relocations_24_20261208 = 'owned-field-relocations-24-20261208'
    if any(r['source'].startswith('owned_field_relocations_01y/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_24_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 24 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_24_20261208, adapter
        return
    initialized_globals_30_20261208 = 'initialized-globals-30-20261208'
    if any(r['source'].startswith('initialized_globals_30_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_30_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-30 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_30_20261208, adapter
        return
    initialized_globals_29_20261208 = 'initialized-globals-29-20261208'
    if any(r['source'].startswith('initialized_globals_29_30/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_29_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_29_20261208, adapter
        return
    compiled_literal_pools_12_20261208 = 'compiled-literal-pools-12-20261208'
    if any(r['source'].startswith('compiled_literal_pools_12_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_12_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 12 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_12_20261208, adapter
        return
    compiled_pool_pointers_4_20261208 = 'compiled-pool-pointers-4-20261208'
    if any(r['source'].startswith('compiled_pool_pointers_4_34/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_pool_pointers_4_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled pool-pointer v4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_pool_pointers_4_20261208, adapter
        return
    typed_constant_literal_tail_2_20261208 = 'typed-constant-literal-tail-2-20261208'
    if any(r['source'].startswith('typed_constant_literal_tail_2_33/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(typed_constant_literal_tail_2_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed-constant literal tail v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_constant_literal_tail_2_20261208, adapter
        return
    compiled_pool_pointers_3_20261207 = 'compiled-pool-pointers-3-20261207'
    if any(r['source'].startswith('compiled_pool_pointers_3_33/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_pool_pointers_3_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled pool-pointer v3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_pool_pointers_3_20261207, adapter
        return
    class_witness_50_20261207 = 'class-metadata-witness-50-20261207'
    if any(r['source'].startswith('class_metadata_witness_50a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_50_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 50 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_50_20261207, adapter
        return
    class_witness_60_20261208 = 'class-metadata-witness-60-20261208'
    if any(r['source'].startswith('class_metadata_witness_60a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_60_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 60 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_60_20261208, adapter
        return
    compiled_typeinfo_tails_83_20261208 = 'compiled-typeinfo-tails-83-20261208'
    if any(r['source'].startswith('compiled_typeinfo_tails_83_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_83_20261208, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 83 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_83_20261208, adapter
        return
    compiled_typeinfo_tails_82_20261207 = 'compiled-typeinfo-tails-82-20261207'
    if any(r['source'].startswith('compiled_typeinfo_tails_82_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_82_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 82 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_82_20261207, adapter
        return
    class_witness_37_20261207 = 'class-metadata-witness-37-20261207'
    if any(r['source'].startswith('class_metadata_witness_37a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_37_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 37 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_37_20261207, adapter
        return
    class_witness_45_20261207 = 'class-metadata-witness-45-20261207'
    if any(r['source'].startswith('class_metadata_witness_45a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_45_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 45 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_45_20261207, adapter
        return
    compiled_typeinfo_tails_79_20261207 = 'compiled-typeinfo-tails-79-20261207'
    if any(r['source'].startswith('compiled_typeinfo_tails_79_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_79_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 79 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_79_20261207, adapter
        return
    class_witness_36_20261207 = 'class-metadata-witness-36-20261207'
    if any(r['source'].startswith('class_metadata_witness_36a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_36_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 36 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_36_20261207, adapter
        return
    compiled_typeinfo_tails_81_20261207 = 'compiled-typeinfo-tails-81-20261207'
    if any(r['source'].startswith('compiled_typeinfo_tails_81_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_81_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 81 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_81_20261207, adapter
        return
    initialized_globals_28_20261207 = 'initialized-globals-28-20261207'
    if any(r['source'].startswith('initialized_globals_28_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_28_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-28 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_28_20261207, adapter
        return
    enum_subrange_typeinfo_2_20261207 = 'enum-subrange-typeinfo-2-20261207'
    if any(r['source'].startswith('enum_subrange_typeinfo_2_33/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(enum_subrange_typeinfo_2_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed subrange tail v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield enum_subrange_typeinfo_2_20261207, adapter
        return
    compiled_typeinfo_vmt_interfaces_20261207 = 'compiled-typeinfo-vmt-interfaces-20261207'
    if any(r['source'].startswith('compiled_typeinfo_vmt_interfaces_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_vmt_interfaces_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled VMT interface chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_vmt_interfaces_20261207, adapter
        return
    compiled_body_trailers_6_20261207 = 'compiled-body-trailers-6-20261207'
    if any(r['source'].startswith('compiled_body_trailers_6_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_6_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body trailer 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_6_20261207, adapter
        return
    compiled_typeinfo_tails_78_20261207 = 'compiled-typeinfo-tails-78-20261207'
    if any(r['source'].startswith('compiled_typeinfo_tails_78_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_78_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 78 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_78_20261207, adapter
        return
    linker_alignment_fill_45_20261207 = 'linker-alignment-fill-45-20261207'
    if any(r.get('alignment_fill45_proof') == 'linker-alignment-fill-45-20261207' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_45_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_45_20261207, adapter
        return
    linker_alignment_fill_typed_16_20261207 = 'linker-alignment-fill-typed-16-20261207'
    if any(r.get('alignment_fill_typed16_proof') == 'linker-alignment-fill-typed-16-20261207' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_16_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_16_20261207, adapter
        return
    relocation_block_layout_14_20261207 = 'relocation-block-layout-14-20261207'
    if any(r['source'].startswith('relocation_block_layout_32m/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_14_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_14_20261207, adapter
        return
    owned_field_relocations_23_20261207 = 'owned-field-relocations-23-20261207'
    if any(r['source'].startswith('owned_field_relocations_01x/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_23_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 23 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_23_20261207, adapter
        return
    class_witness_35_20261207 = 'class-metadata-witness-35-20261207'
    if any(r['source'].startswith('class_metadata_witness_35a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_35_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 35 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_35_20261207, adapter
        return
    compiled_body_trailers_5_20261207 = 'compiled-body-trailers-5-20261207'
    if any(r['source'].startswith('compiled_body_trailers_5_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_5_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body trailer 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_5_20261207, adapter
        return
    class_witness_43_20261207 = 'class-metadata-witness-43-20261207'
    if any(r['source'].startswith('class_metadata_witness_43a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_43_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 43 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_43_20261207, adapter
        return
    compiled_literal_pools_11_20261207 = 'compiled-literal-pools-11-20261207'
    if any(r['source'].startswith('compiled_literal_pools_11_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_11_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_11_20261207, adapter
        return
    initialized_globals_27_20261207 = 'initialized-globals-27-20261207'
    if any(r['source'].startswith('initialized_globals_27_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_27_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-27 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_27_20261207, adapter
        return
    linker_alignment_fill_typed_15_20261207 = 'linker-alignment-fill-typed-15-20261207'
    if any(r.get('alignment_fill_typed15_proof') == 'linker-alignment-fill-typed-15-20261207' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_15_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_15_20261207, adapter
        return
    relocation_block_layout_13_20261207 = 'relocation-block-layout-13-20261207'
    if any(r['source'].startswith('relocation_block_layout_32l/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_13_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 13 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_13_20261207, adapter
        return
    owned_field_relocations_22_20261207 = 'owned-field-relocations-22-20261207'
    if any(r['source'].startswith('owned_field_relocations_01w/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_22_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 22 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_22_20261207, adapter
        return
    class_witness_42_20261207 = 'class-metadata-witness-42-20261207'
    if any(r['source'].startswith('class_metadata_witness_42a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_42_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 42 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_42_20261207, adapter
        return
    class_witness_34_20261207 = 'class-metadata-witness-34-20261207'
    if any(r['source'].startswith('class_metadata_witness_34a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_34_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 34 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_34_20261207, adapter
        return
    compiled_typeinfo_library_elements_2_20261207 = 'compiled-typeinfo-library-elements-2-20261207'
    if any(r['source'].startswith('compiled_typeinfo_library_elements_2/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_library_elements_2_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed library TypeInfo v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_library_elements_2_20261207, adapter
        return
    dynamic_method_indices_20261207 = 'dynamic-method-indices-20261207'
    if any(r['source'].startswith('dynamic_method_indices/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(dynamic_method_indices_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed dynamic-method-indices chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield dynamic_method_indices_20261207, adapter
        return
    compiled_typeinfo_tails_77_20261206 = 'compiled-typeinfo-tails-77-20261206'
    if any(r['source'].startswith('compiled_typeinfo_tails_77_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_77_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 77 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_77_20261206, adapter
        return
    linker_alignment_fill_44_20261207 = 'linker-alignment-fill-44-20261207'
    if any(r.get('alignment_fill44_proof') == 'linker-alignment-fill-44-20261207' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_44_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_44_20261207, adapter
        return
    relocation_block_layout_12_20261207 = 'relocation-block-layout-12-20261207'
    if any(r['source'].startswith('relocation_block_layout_32k/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_12_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 12 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_12_20261207, adapter
        return
    owned_field_relocations_21_20261207 = 'owned-field-relocations-21-20261207'
    if any(r['source'].startswith('owned_field_relocations_01v/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_21_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 21 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_21_20261207, adapter
        return
    class_witness_41_20261207 = 'class-metadata-witness-41-20261207'
    if any(r['source'].startswith('class_metadata_witness_41a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_41_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 41 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_41_20261207, adapter
        return
    class_witness_33_20261207 = 'class-metadata-witness-33-20261207'
    if any(r['source'].startswith('class_metadata_witness_32d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_33_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 33 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_33_20261207, adapter
        return
    compiled_typeinfo_tails_76_20261206 = 'compiled-typeinfo-tails-76-20261206'
    if any(r['source'].startswith('compiled_typeinfo_tails_76_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_76_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 76 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_76_20261206, adapter
        return
    class_witness_40_20261207 = 'class-metadata-witness-40-20261207'
    if any(r['source'].startswith('class_metadata_witness_40a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_40_20261207, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 40 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_40_20261207, adapter
        return
    compiled_typeinfo_tails_75_20261206 = 'compiled-typeinfo-tails-75-20261206'
    if any(r['source'].startswith('compiled_typeinfo_tails_75_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_75_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 75 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_75_20261206, adapter
        return
    relocation_block_layout_11_20261206 = 'relocation-block-layout-11-20261206'
    if any(r['source'].startswith('relocation_block_layout_32j/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_11_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_11_20261206, adapter
        return
    owned_field_relocations_20_20261206 = 'owned-field-relocations-20-20261206'
    if any(r['source'].startswith('owned_field_relocations_01u/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_20_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 20 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_20_20261206, adapter
        return
    linker_alignment_fill_typed_14_20261206 = 'linker-alignment-fill-typed-14-20261206'
    if any(r.get('alignment_fill_typed14_proof') == 'linker-alignment-fill-typed-14-20261206' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_14_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_14_20261206, adapter
        return
    class_witness_32_20261206 = 'class-metadata-witness-32-20261206'
    if any(r['source'].startswith('class_metadata_witness_32c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_32_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 32 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_32_20261206, adapter
        return
    compiled_typeinfo_tails_74_20261205 = 'compiled-typeinfo-tails-74-20261205'
    if any(r['source'].startswith('compiled_typeinfo_tails_74_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_74_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 74 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_74_20261205, adapter
        return
    class_witness_31_20261206 = 'class-metadata-witness-31-20261206'
    if any(r['source'].startswith('class_metadata_witness_32b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_31_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 31 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_31_20261206, adapter
        return
    compiled_literal_pools_10_20261206 = 'compiled-literal-pools-10-20261206'
    if any(r['source'].startswith('compiled_literal_pools_10_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_10_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 10 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_10_20261206, adapter
        return
    typed_constant_literal_fill_2_20261206 = 'typed-constant-literal-fill-2-20261206'
    if any(r['source'].startswith('typed_constant_literal_fill_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(typed_constant_literal_fill_2_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed-constant literal fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_constant_literal_fill_2_20261206, adapter
        return
    linker_alignment_fill_typed_emitted_2_20261206 = 'linker-alignment-fill-typed-emitted-2-20261206'
    if any(r['source'].startswith('alignment_fill_typed_emitted_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_emitted_2_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed emitted alignment fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_emitted_2_20261206, adapter
        return
    linker_alignment_fill_43_20261206 = 'linker-alignment-fill-43-20261206'
    if any(r.get('alignment_fill43_proof') == 'linker-alignment-fill-43-20261206' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_43_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_43_20261206, adapter
        return
    linker_alignment_fill_typed_13_20261206 = 'linker-alignment-fill-typed-13-20261206'
    if any(r.get('alignment_fill_typed13_proof') == 'linker-alignment-fill-typed-13-20261206' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_13_20261206, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_13_20261206, adapter
        return
    layout10 = 'relocation-block-layout-10-20261206'
    if any(r['source'].startswith('relocation_block_layout_32i/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(layout10, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current['chunks'] == manifest['chunks'], 'Different installed relocation block layout')
                return previous.owners(reader, dict(current, chunks=prior['chunks']), blob)
            yield name, SimpleNamespace(owners=composed)
        yield layout10, adapter
        return
    relocations19 = 'owned-field-relocations-19-20261206'
    if any(r['source'].startswith('owned_field_relocations_01t/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocations19, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current['chunks'] == manifest['chunks'], 'Different installed relocation chunks')
                return previous.owners(reader, dict(current, chunks=prior['chunks']), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocations19, adapter
        return
    stock_sizes = 'stock-class-sizes-20261206'
    if any(r['source'].startswith('stock_class_sizes_01/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(stock_sizes, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current['chunks'] == manifest['chunks'], 'Different installed stock class size chunks')
                return previous.owners(reader, dict(current, chunks=prior['chunks']), blob)
            yield name, SimpleNamespace(owners=composed)
        yield stock_sizes, adapter
        return
    stock_tables = 'stock-tables-20261206'
    if any(r['source'].startswith('stock-table-data/') for r in manifest['chunks']):
        adapter = load_storage_adapter(stock_tables, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current['chunks'] == manifest['chunks'], 'Different installed stock table chunks')
                return previous.owners(reader, dict(current, chunks=prior['chunks']), blob)
            yield name, SimpleNamespace(owners=composed)
        yield stock_tables, adapter
        return
    class_witness_28_20261205 = 'class-metadata-witness-28-20261205'
    if any(r['source'].startswith('class_metadata_witness_31y/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_28_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 28 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_28_20261205, adapter
        return
    class_witness_27_20261205 = 'class-metadata-witness-27-20261205'
    if any(r['source'].startswith('class_metadata_witness_31x/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_27_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 27 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_27_20261205, adapter
        return
    class_witness_26_20261205 = 'class-metadata-witness-26-20261205'
    if any(r['source'].startswith('class_metadata_witness_31w/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_26_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 26 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_26_20261205, adapter
        return
    class_witness_25_20261205 = 'class-metadata-witness-25-20261205'
    if any(r['source'].startswith('class_metadata_witness_31v/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_25_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 25 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_25_20261205, adapter
        return
    compiled_typeinfo_tails_73_20261205 = 'compiled-typeinfo-tails-73-20261205'
    if any(r['source'].startswith('compiled_typeinfo_tails_73_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_73_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 73 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_73_20261205, adapter
        return
    linker_alignment_fill_42_20261204 = 'linker-alignment-fill-42-20261204'
    if any(r.get('alignment_fill42_proof') == 'linker-alignment-fill-42-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_42_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_42_20261204, adapter
        return
    relocation_block_layout_9_20261205 = 'relocation-block-layout-9-20261205'
    if any(r['source'].startswith('relocation_block_layout_32h/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_9_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_9_20261205, adapter
        return
    owned_field_relocations_18_20261205 = 'owned-field-relocations-18-20261205'
    if any(r['source'].startswith('owned_field_relocations_01s/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_18_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 18 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_18_20261205, adapter
        return
    linker_alignment_fill_declared_emitted_2_20261204 = 'linker-alignment-fill-declared-emitted-2-20261204'
    if any(r['source'].startswith('alignment_fill_declared_emitted_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_declared_emitted_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed declared emitted alignment fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_declared_emitted_2_20261204, adapter
        return
    linker_alignment_fill_41_20261204 = 'linker-alignment-fill-41-20261204'
    if any(r.get('alignment_fill41_proof') == 'linker-alignment-fill-41-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_41_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_41_20261204, adapter
        return
    compiled_typeinfo_tails_72_20261205 = 'compiled-typeinfo-tails-72-20261205'
    if any(r['source'].startswith('compiled_typeinfo_tails_72_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_72_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 72 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_72_20261205, adapter
        return
    data_alignment_fill_4_20261205 = 'data-alignment-fill-4-20261205'
    if any(r['source'].startswith('data_alignment_fill_04/') for r in manifest['chunks']):
        adapter = load_storage_adapter(data_alignment_fill_4_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed data-alignment-fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield data_alignment_fill_4_20261205, adapter
        return
    class_witness_30_20261205 = 'class-metadata-witness-30-20261205'
    if any(r['source'].startswith('class_metadata_witness_32a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_30_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 30 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_30_20261205, adapter
        return
    compiled_typeinfo_tails_71_20261205 = 'compiled-typeinfo-tails-71-20261205'
    if any(r['source'].startswith('compiled_typeinfo_tails_71_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_71_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 71 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_71_20261205, adapter
        return
    code_pointer_cells_1_20261205 = 'code-pointer-cells-1-20261205'
    if any(r['source'].startswith('code_pointer_cells_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(code_pointer_cells_1_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed code-pointer cell chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield code_pointer_cells_1_20261205, adapter
        return
    typed_constant_strings_1_20261205 = 'typed-constant-string-objects-1-20261205'
    if any(r['source'].startswith('typed_constant_strings_01/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(typed_constant_strings_1_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed constant string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_constant_strings_1_20261205, adapter
        return
    chunk_split_fields_1_20261205 = 'chunk-split-fields-1-20261205'
    if any(r['source'].startswith('chunk_split_fields_01/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(chunk_split_fields_1_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunk split field chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield chunk_split_fields_1_20261205, adapter
        return
    property_accessor_pointers_2_20261205 = 'property-accessor-pointers-2-20261205'
    if any(r['source'].startswith('property_accessors_30b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(property_accessor_pointers_2_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed property accessor 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield property_accessor_pointers_2_20261205, adapter
        return
    initialized_globals_26_20261205 = 'initialized-globals-26-20261205'
    if any(r['source'].startswith('initialized_globals_26_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_26_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-26 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_26_20261205, adapter
        return
    linker_alignment_fill_37_20261204 = 'linker-alignment-fill-37-20261204'
    if any(r.get('alignment_fill37_proof') == 'linker-alignment-fill-37-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_37_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_37_20261204, adapter
        return
    linker_alignment_fill_typed_12_20261204 = 'linker-alignment-fill-typed-12-20261204'
    if any(r.get('alignment_fill_typed12_proof') == 'linker-alignment-fill-typed-12-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_12_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_12_20261204, adapter
        return
    c_layer_data_tails_1_20261205 = 'c-layer-data-tails-1-20261205'
    if any(r['source'].startswith('c_layer_data_tails_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(c_layer_data_tails_1_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed c-layer-data-tails chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield c_layer_data_tails_1_20261205, adapter
        return
    class_witness_24_20261205 = 'class-metadata-witness-24-20261205'
    if any(r['source'].startswith('class_metadata_witness_31u/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_24_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 24 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_24_20261205, adapter
        return
    owned_field_relocations_17_20261205 = 'owned-field-relocations-17-20261205'
    if any(r['source'].startswith('owned_field_relocations_01r/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_17_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 17 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_17_20261205, adapter
        return
    compiled_typeinfo_tails_70_20261205 = 'compiled-typeinfo-tails-70-20261205'
    if any(r['source'].startswith('compiled_typeinfo_tails_70_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_70_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 70 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_70_20261205, adapter
        return
    class_witness_23_20261205 = 'class-metadata-witness-23-20261205'
    if any(r['source'].startswith('class_metadata_witness_31t/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_23_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 23 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_23_20261205, adapter
        return
    linker_alignment_fill_36_20261204 = 'linker-alignment-fill-36-20261204'
    if any(r.get('alignment_fill36_proof') == 'linker-alignment-fill-36-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_36_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_36_20261204, adapter
        return
    linker_alignment_fill_35_20261204 = 'linker-alignment-fill-35-20261204'
    if any(r.get('alignment_fill35_proof') == 'linker-alignment-fill-35-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_35_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_35_20261204, adapter
        return
    initialized_globals_25_20261205 = 'initialized-globals-25-20261205'
    if any(r['source'].startswith('initialized_globals_25_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_25_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-25 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_25_20261205, adapter
        return
    data_alignment_fill_3_20261205 = 'data-alignment-fill-3-20261205'
    if any(r['source'].startswith('data_alignment_fill_03/') for r in manifest['chunks']):
        adapter = load_storage_adapter(data_alignment_fill_3_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed data-alignment-fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield data_alignment_fill_3_20261205, adapter
        return
    relocation_block_layout_8_20261205 = 'relocation-block-layout-8-20261205'
    if any(r['source'].startswith('relocation_block_layout_32g/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_8_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_8_20261205, adapter
        return
    owned_field_relocations_16_20261205 = 'owned-field-relocations-16-20261205'
    if any(r['source'].startswith('owned_field_relocations_01q/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_16_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 16 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_16_20261205, adapter
        return
    initialized_globals_24_20261205 = 'initialized-globals-24-20261205'
    if any(r['source'].startswith('initialized_globals_24_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_24_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-24 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_24_20261205, adapter
        return
    initialized_globals_23_20261205 = 'initialized-globals-23-20261205'
    if any(r['source'].startswith('initialized_globals_23_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_23_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-23 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_23_20261205, adapter
        return
    initialized_globals_22_20261205 = 'initialized-globals-22-20261205'
    if any(r['source'].startswith('initialized_globals_22_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_22_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-22 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_22_20261205, adapter
        return
    initialized_globals_21_20261205 = 'initialized-globals-21-20261205'
    if any(r['source'].startswith('initialized_globals_21_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_21_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-21 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_21_20261205, adapter
        return
    linker_alignment_fill_34_20261204 = 'linker-alignment-fill-34-20261204'
    if any(r.get('alignment_fill34_proof') == 'linker-alignment-fill-34-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_34_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_34_20261204, adapter
        return
    linker_alignment_fill_typed_11_20261204 = 'linker-alignment-fill-typed-11-20261204'
    if any(r.get('alignment_fill_typed11_proof') == 'linker-alignment-fill-typed-11-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_11_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_11_20261204, adapter
        return
    relocation_block_layout_7_20261205 = 'relocation-block-layout-7-20261205'
    if any(r['source'].startswith('relocation_block_layout_32f/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_7_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_7_20261205, adapter
        return
    owned_field_relocations_15_20261205 = 'owned-field-relocations-15-20261205'
    if any(r['source'].startswith('owned_field_relocations_01p/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_15_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 15 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_15_20261205, adapter
        return
    compiled_wide_literal_pools_2_20261205 = 'compiled-wide-literal-pools-2-20261205'
    if any(r['source'].startswith('compiled_wide_literal_pools_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_wide_literal_pools_2_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled WideString literal-pool 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_wide_literal_pools_2_20261205, adapter
        return
    compiled_literal_pools_9_20261205 = 'compiled-literal-pools-9-20261205'
    if any(r['source'].startswith('compiled_literal_pools_9_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_9_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_9_20261205, adapter
        return
    initialized_globals_20_20261205 = 'initialized-globals-20-20261205'
    if any(r['source'].startswith('initialized_globals_20_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_20_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-20 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_20_20261205, adapter
        return
    initialized_globals_19_20261205 = 'initialized-globals-19-20261205'
    if any(r['source'].startswith('initialized_globals_19_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_19_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-19 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_19_20261205, adapter
        return
    compiled_pool_pointers_2_20261205 = 'compiled-pool-pointers-2-20261205'
    if any(r['source'].startswith('compiled_pool_pointers_2_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_pool_pointers_2_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled pool-pointer chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_pool_pointers_2_20261205, adapter
        return
    linker_alignment_fill_33_20261204 = 'linker-alignment-fill-33-20261204'
    if any(r.get('alignment_fill33_proof') == 'linker-alignment-fill-33-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_33_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_33_20261204, adapter
        return
    linker_alignment_fill_32_20261204 = 'linker-alignment-fill-32-20261204'
    if any(r.get('alignment_fill32_proof') == 'linker-alignment-fill-32-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_32_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_32_20261204, adapter
        return
    linker_alignment_fill_typed_10_20261204 = 'linker-alignment-fill-typed-10-20261204'
    if any(r.get('alignment_fill_typed10_proof') == 'linker-alignment-fill-typed-10-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_10_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_10_20261204, adapter
        return
    class_witness_22_20261205 = 'class-metadata-witness-22-20261205'
    if any(r['source'].startswith('class_metadata_witness_31s/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_22_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 22 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_22_20261205, adapter
        return
    compiled_literal_pools_8_20261205 = 'compiled-literal-pools-8-20261205'
    if any(r['source'].startswith('compiled_literal_pools_8_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_8_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_8_20261205, adapter
        return
    initialized_globals_17_20261205 = 'initialized-globals-17-20261205'
    if any(r['source'].startswith('initialized_globals_17_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_17_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-17 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_17_20261205, adapter
        return
    owned_field_relocations_14_20261205 = 'owned-field-relocations-14-20261205'
    if any(r['source'].startswith('owned_field_relocations_01o/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_14_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_14_20261205, adapter
        return
    compiled_thunk_targets_3_20261204 = 'compiled-thunk-targets-3-20261204'
    if any(r['source'].startswith('compiled_thunk_targets_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_thunk_targets_3_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled thunk target batch 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_thunk_targets_3_20261204, adapter
        return
    compiled_typeinfo_tails_55_20261204 = 'compiled-typeinfo-tails-55-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_55_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_55_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 55 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_55_20261204, adapter
        return
    class_witness_21_20261205 = 'class-metadata-witness-21-20261205'
    if any(r['source'].startswith('class_metadata_witness_31r/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_21_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 21 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_21_20261205, adapter
        return
    class_reflection_tables_2_20261205 = 'class-reflection-tables-2-20261205'
    if any(r['source'].startswith('class_reflection_tables_2/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_reflection_tables_2_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class-reflection-tables-2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_reflection_tables_2_20261205, adapter
        return
    class_typeinfo_counts_4_20261205 = 'class-typeinfo-counts-4-20261205'
    if any(r['source'].startswith('class_typeinfo_counts_33/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_typeinfo_counts_4_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed TypeInfo NameIndex v4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_typeinfo_counts_4_20261205, adapter
        return
    initialized_globals_16_20261205 = 'initialized-globals-16-20261205'
    if any(r['source'].startswith('initialized_globals_16_01/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_16_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-16 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_16_20261205, adapter
        return
    class_witness_20_20261204 = 'class-metadata-witness-20-20261204'
    if any(r['source'].startswith('class_metadata_witness_31q/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_20_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 20 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_20_20261204, adapter
        return
    class_witness_19_20261204 = 'class-metadata-witness-19-20261204'
    if any(r['source'].startswith('class_metadata_witness_31p/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_19_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 19 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_19_20261204, adapter
        return
    class_witness_18_20261204 = 'class-metadata-witness-18-20261204'
    if any(r['source'].startswith('class_metadata_witness_31o/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_18_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 18 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_18_20261204, adapter
        return
    compiled_thunk_targets_2_20261204 = 'compiled-thunk-targets-2-20261204'
    if any(r['source'].startswith('compiled_thunk_targets_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_thunk_targets_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled thunk target batch 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_thunk_targets_2_20261204, adapter
        return
    compiled_typeinfo_tails_66_20261204 = 'compiled-typeinfo-tails-66-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_66_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_66_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 66 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_66_20261204, adapter
        return
    class_witness_17_20261204 = 'class-metadata-witness-17-20261204'
    if any(r['source'].startswith('class_metadata_witness_31n/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_17_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 17 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_17_20261204, adapter
        return
    relocation_block_layout_6_20261205 = 'relocation-block-layout-6-20261205'
    if any(r['source'].startswith('relocation_block_layout_32e/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_6_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_6_20261205, adapter
        return
    owned_field_relocations_13_20261205 = 'owned-field-relocations-13-20261205'
    if any(r['source'].startswith('owned_field_relocations_01n/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_13_20261205, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 13 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_13_20261205, adapter
        return
    data_alignment_fill_2_20261204 = 'data-alignment-fill-2-20261204'
    if any(r['source'].startswith('data_alignment_fill_02/') for r in manifest['chunks']):
        adapter = load_storage_adapter(data_alignment_fill_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed data-alignment-fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield data_alignment_fill_2_20261204, adapter
        return
    linker_alignment_fill_31_20261204 = 'linker-alignment-fill-31-20261204'
    if any(r.get('alignment_fill31_proof') == 'linker-alignment-fill-31-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_31_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_31_20261204, adapter
        return
    linker_alignment_fill_typed_9_20261204 = 'linker-alignment-fill-typed-9-20261204'
    if any(r.get('alignment_fill_typed9_proof') == 'linker-alignment-fill-typed-9-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_9_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_9_20261204, adapter
        return
    initialized_globals_15_20261204 = 'initialized-globals-15-20261204'
    if any(r['source'].startswith('initialized_globals_15_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_15_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-15 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_15_20261204, adapter
        return
    compiled_literal_pools_7_20261204 = 'compiled-literal-pools-7-20261204'
    if any(r['source'].startswith('compiled_literal_pools_7_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_7_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_7_20261204, adapter
        return
    initialized_globals_14_20261204 = 'initialized-globals-14-20261204'
    if any(r['source'].startswith('initialized_globals_14_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_14_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_14_20261204, adapter
        return
    class_witness_16_20261204 = 'class-metadata-witness-16-20261204'
    if any(r['source'].startswith('class_metadata_witness_31m/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_16_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 16 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_16_20261204, adapter
        return
    initialized_globals_13_20261204 = 'initialized-globals-13-20261204'
    if any(r['source'].startswith('initialized_globals_13_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_13_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-13 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_13_20261204, adapter
        return
    compiled_typeinfo_tails_49_20261204 = 'compiled-typeinfo-tails-49-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_49_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_49_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 49 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_49_20261204, adapter
        return
    compiled_body_trailers_4_20261204 = 'compiled-body-trailers-4-20261204'
    if any(r['source'].startswith('compiled_body_trailers_4_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_4_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body trailer 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_4_20261204, adapter
        return
    interface_thunk_witness_4_20261204 = 'interface-thunk-witness-4-20261204'
    if any(r['source'].startswith('interface_thunk_witness_4_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(interface_thunk_witness_4_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed interface thunk witness 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield interface_thunk_witness_4_20261204, adapter
        return
    interface_thunk_witness_3_20261204 = 'interface-thunk-witness-3-20261204'
    if any(r['source'].startswith('interface_thunk_witness_3_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(interface_thunk_witness_3_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed interface thunk witness 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield interface_thunk_witness_3_20261204, adapter
        return
    data_alignment_fill_20261204 = 'data-alignment-fill-20261204'
    if any(r['source'].startswith('data_alignment_fill_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(data_alignment_fill_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed data-alignment-fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield data_alignment_fill_20261204, adapter
        return
    compiled_literal_pools_6_20261204 = 'compiled-literal-pools-6-20261204'
    if any(r['source'].startswith('compiled_literal_pools_6_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_6_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_6_20261204, adapter
        return
    class_witness_15_20261204 = 'class-metadata-witness-15-20261204'
    if any(r['source'].startswith('class_metadata_witness_31l/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_15_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 15 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_15_20261204, adapter
        return
    vmt_header_pointers_3_20261204 = 'vmt-header-pointers-3-20261204'
    if any(r['source'].startswith('vmt_header_pointers_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_header_pointers_3_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed vmt-header-pointers-3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_header_pointers_3_20261204, adapter
        return
    interface_thunk_witness_2_20261204 = 'interface-thunk-witness-2-20261204'
    if any(r['source'].startswith('interface_thunk_witness_2_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(interface_thunk_witness_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed interface thunk witness 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield interface_thunk_witness_2_20261204, adapter
        return
    linker_alignment_fill_typed_8_20261204 = 'linker-alignment-fill-typed-8-20261204'
    if any(r.get('alignment_fill_typed8_proof') == 'linker-alignment-fill-typed-8-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_8_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_8_20261204, adapter
        return
    linker_alignment_fill_30_20261204 = 'linker-alignment-fill-30-20261204'
    if any(r.get('alignment_fill30_proof') == 'linker-alignment-fill-30-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_30_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_30_20261204, adapter
        return
    enum_subrange_typeinfo_20261204 = 'enum-subrange-typeinfo-20261204'
    if any(r['source'].startswith('enum_subrange_typeinfo_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(enum_subrange_typeinfo_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed subrange tail chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield enum_subrange_typeinfo_20261204, adapter
        return
    method_typeinfo_tails_2_20261204 = 'method-typeinfo-tails-2-20261204'
    if any(r['source'].startswith('method_typeinfo_tails_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(method_typeinfo_tails_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed method tail v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield method_typeinfo_tails_2_20261204, adapter
        return
    interface_thunk_witness_20261204 = 'interface-thunk-witness-20261204'
    if any(r['source'].startswith('interface_thunk_witness_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(interface_thunk_witness_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed interface thunk witness chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield interface_thunk_witness_20261204, adapter
        return
    vmt_header_pointers_2_20261204 = 'vmt-header-pointers-2-20261204'
    if any(r['source'].startswith('vmt_header_pointers_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_header_pointers_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed vmt-header-pointers-2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_header_pointers_2_20261204, adapter
        return
    alignment_fill_declared_emitted_20261204 = 'linker-alignment-fill-declared-emitted-20261204'
    if any(r['source'].startswith('alignment_fill_declared_emitted_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment_fill_declared_emitted_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed declared emitted alignment fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment_fill_declared_emitted_20261204, adapter
        return
    typed_constant_literal_tail_20261204 = 'typed-constant-literal-tail-20261204'
    if any(r['source'].startswith('typed_constant_literal_tail_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(typed_constant_literal_tail_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed-constant literal tail chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_constant_literal_tail_20261204, adapter
        return
    alignment_fill_typed_emitted_20261204 = 'linker-alignment-fill-typed-emitted-20261204'
    if any(r['source'].startswith('alignment_fill_typed_emitted_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment_fill_typed_emitted_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed emitted alignment fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment_fill_typed_emitted_20261204, adapter
        return
    typed_constant_literal_fill_20261204 = 'typed-constant-literal-fill-20261204'
    if any(r['source'].startswith('typed_constant_literal_fill_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(typed_constant_literal_fill_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed-constant literal fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_constant_literal_fill_20261204, adapter
        return
    class_witness_14_20261204 = 'class-metadata-witness-14-20261204'
    if any(r['source'].startswith('class_metadata_witness_31k/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_14_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_14_20261204, adapter
        return
    class_typeinfo_counts_3_20261204 = 'class-typeinfo-counts-3-20261204'
    if any(r['source'].startswith('class_typeinfo_counts_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_typeinfo_counts_3_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed TypeInfo count v3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_typeinfo_counts_3_20261204, adapter
        return
    linked_resource_descriptors_2_20261204 = 'linked-resource-descriptors-2-20261204'
    if any(r['source'].startswith('resource_string_records_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(linked_resource_descriptors_2_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed resource descriptor v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linked_resource_descriptors_2_20261204, adapter
        return
    class_propdata_witness_20261204 = 'class-propdata-witness-20261204'
    if any(r['source'].startswith('class_propdata_witness_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_propdata_witness_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class PropData witness chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_propdata_witness_20261204, adapter
        return
    vmt_method_slots_14_20261204 = 'vmt-method-slots-14-20261204'
    if any(r['source'].startswith('vmt_method_slots_31c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_14_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed vmt-method-slots-14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_14_20261204, adapter
        return
    literal_pool_zero_fill_6_20261204 = 'literal-pool-zero-fill-6-20261204'
    if any(r['source'].startswith('literal_pool_fill_6_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_6_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool fill 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_6_20261204, adapter
        return
    linker_alignment_fill_typed_7_20261204 = 'linker-alignment-fill-typed-7-20261204'
    if any(r.get('alignment_fill_typed7_proof') == 'linker-alignment-fill-typed-7-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_7_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_7_20261204, adapter
        return
    relocation_block_layout_5_20261204 = 'relocation-block-layout-5-20261204'
    if any(r['source'].startswith('relocation_block_layout_32d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_5_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_5_20261204, adapter
        return
    class_witness_13_20261204 = 'class-metadata-witness-13-20261204'
    if any(r['source'].startswith('class_metadata_witness_31j/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_13_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 13 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_13_20261204, adapter
        return
    owned_field_relocations_12_20261204 = 'owned-field-relocations-12-20261204'
    if any(r['source'].startswith('owned_field_relocations_01m/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_12_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 12 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_12_20261204, adapter
        return
    linker_alignment_fill_29_20261204 = 'linker-alignment-fill-29-20261204'
    if any(r.get('alignment_fill29_proof') == 'linker-alignment-fill-29-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_29_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_29_20261204, adapter
        return
    compiled_typeinfo_tails_46_20261204 = 'compiled-typeinfo-tails-46-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_46_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_46_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 46 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_46_20261204, adapter
        return
    owned_field_relocations_11_20261204 = 'owned-field-relocations-11-20261204'
    if any(r['source'].startswith('owned_field_relocations_01l/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_11_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_11_20261204, adapter
        return
    compiled_literal_pools_5_20261204 = 'compiled-literal-pools-5-20261204'
    if any(r['source'].startswith('compiled_literal_pools_5_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_5_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_5_20261204, adapter
        return
    literal_pool_zero_fill_5_20261204 = 'literal-pool-zero-fill-5-20261204'
    if any(r['source'].startswith('literal_pool_fill_5_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_5_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool fill 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_5_20261204, adapter
        return
    linker_alignment_fill_typed_6_20261204 = 'linker-alignment-fill-typed-6-20261204'
    if any(r.get('alignment_fill_typed6_proof') == 'linker-alignment-fill-typed-6-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_6_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_6_20261204, adapter
        return
    linker_alignment_fill_28_20261204 = 'linker-alignment-fill-28-20261204'
    if any(r.get('alignment_fill28_proof') == 'linker-alignment-fill-28-20261204' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_28_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_28_20261204, adapter
        return
    compiled_typeinfo_tails_45_20261204 = 'compiled-typeinfo-tails-45-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_45_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_45_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 45 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_45_20261204, adapter
        return
    compiled_typeinfo_tails_44_20261204 = 'compiled-typeinfo-tails-44-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_44_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_44_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 44 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_44_20261204, adapter
        return
    compiled_typeinfo_tails_42_20261204 = 'compiled-typeinfo-tails-42-20261204'
    if any(r['source'].startswith('compiled_typeinfo_tails_42_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_42_20261204, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 42 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_42_20261204, adapter
        return
    initialized_globals_11_20261203 = 'initialized-globals-11-20261203'
    if any(r['source'].startswith('initialized_globals_11_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_11_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_11_20261203, adapter
        return
    compiled_wide_literal_pools_20261203 = 'compiled-wide-literal-pools-20261203'
    if any(r['source'].startswith('compiled_wide_literal_pools_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_wide_literal_pools_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled WideString literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_wide_literal_pools_20261203, adapter
        return
    literal_pool_zero_fill_4_20261203 = 'literal-pool-zero-fill-4-20261203'
    if any(r['source'].startswith('literal_pool_fill_4_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_4_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool fill 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_4_20261203, adapter
        return
    class_witness_12_20261203 = 'class-metadata-witness-12-20261203'
    if any(r['source'].startswith('class_metadata_witness_31i/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_12_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 12 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_12_20261203, adapter
        return
    compiled_typeinfo_tails_41_20261203 = 'compiled-typeinfo-tails-41-20261203'
    if any(r['source'].startswith('compiled_typeinfo_tails_41_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_41_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 41 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_41_20261203, adapter
        return
    class_witness_11_20261203 = 'class-metadata-witness-11-20261203'
    if any(r['source'].startswith('class_metadata_witness_31h/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_11_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_11_20261203, adapter
        return
    linker_alignment_fill_typed_5_20261203 = 'linker-alignment-fill-typed-5-20261203'
    if any(r.get('alignment_fill_typed5_proof') == 'linker-alignment-fill-typed-5-20261203' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_5_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_5_20261203, adapter
        return
    linker_alignment_fill_27_20261203 = 'linker-alignment-fill-27-20261203'
    if any(r.get('alignment_fill27_proof') == 'linker-alignment-fill-27-20261203' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_27_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_27_20261203, adapter
        return
    relocation_block_layout_4_20261203 = 'relocation-block-layout-4-20261203'
    if any(r['source'].startswith('relocation_block_layout_32c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_4_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_4_20261203, adapter
        return
    owned_field_relocations_10_20261203 = 'owned-field-relocations-10-20261203'
    if any(r['source'].startswith('owned_field_relocations_01k/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_10_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 10 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_10_20261203, adapter
        return
    compiled_typeinfo_tails_25_20261203 = 'compiled-typeinfo-tails-25-20261203'
    if any(r['source'].startswith('compiled_typeinfo_tails_25_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_25_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 25 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_25_20261203, adapter
        return
    compiled_typeinfo_tails_22_20261203 = 'compiled-typeinfo-tails-22-20261203'
    if any(r['source'].startswith('compiled_typeinfo_tails_22_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_22_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 22 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_22_20261203, adapter
        return
    class_witness_10_20261203 = 'class-metadata-witness-10-20261203'
    if any(r['source'].startswith('class_metadata_witness_31g/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_10_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 10 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_10_20261203, adapter
        return
    compiled_typeinfo_tails_21_20261203 = 'compiled-typeinfo-tails-21-20261203'
    if any(r['source'].startswith('compiled_typeinfo_tails_21_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_21_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 21 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_21_20261203, adapter
        return
    dvclal_resource_20261203 = 'dvclal-resource-20261203'
    if any(r['source'].startswith('dvclal_resource_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(dvclal_resource_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed DVCLAL chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield dvclal_resource_20261203, adapter
        return
    initialized_globals_9_20261203 = 'initialized-globals-9-20261203'
    if any(r['source'].startswith('initialized_globals_9_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_9_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_9_20261203, adapter
        return
    compiled_literal_pools_4_20261203 = 'compiled-literal-pools-4-20261203'
    if any(r['source'].startswith('compiled_literal_pools_4_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_4_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_4_20261203, adapter
        return
    initialized_globals_10_20261203 = 'initialized-globals-10-20261203'
    if any(r['source'].startswith('initialized_globals_10_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_10_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-10 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_10_20261203, adapter
        return
    owned_field_relocations_9_20261203 = 'owned-field-relocations-9-20261203'
    if any(r['source'].startswith('owned_field_relocations_01j/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_9_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_9_20261203, adapter
        return
    class_witness_9_20261203 = 'class-metadata-witness-9-20261203'
    if any(r['source'].startswith('class_metadata_witness_31f/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_9_20261203, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_9_20261203, adapter
        return
    linker_alignment_fill_typed_3_20261202 = 'linker-alignment-fill-typed-3-20261202'
    if any(r.get('alignment_fill_typed3_proof') == 'linker-alignment-fill-typed-3-20261202' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_3_20261202, adapter
        return
    linker_alignment_fill_25_20261202 = 'linker-alignment-fill-25-20261202'
    if any(r.get('alignment_fill25_proof') == 'linker-alignment-fill-25-20261202' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_25_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_25_20261202, adapter
        return
    owned_field_relocations_8_20261202 = 'owned-field-relocations-8-20261202'
    if any(r['source'].startswith('owned_field_relocations_01i/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_8_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_8_20261202, adapter
        return
    literal_pool_zero_fill_3_20261202 = 'literal-pool-zero-fill-3-20261202'
    if any(r['source'].startswith('literal_pool_fill_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool fill 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_3_20261202, adapter
        return
    compiled_literal_operands_2_20261202 = 'compiled-literal-operands-2-20261202'
    if any(r['source'].startswith('compiled_literal_operands_2_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_operands_2_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-operand 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_operands_2_20261202, adapter
        return
    compiled_body_heads_2_20261202 = 'compiled-body-heads-2-20261202'
    if any(r['source'].startswith('compiled_body_heads_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_heads_2_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body head 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_heads_2_20261202, adapter
        return
    compiled_system_literal_pools_20261202 = 'compiled-system-literal-pools-20261202'
    if any(r['source'].startswith('compiled_system_literal_pools_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_system_literal_pools_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled System literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_system_literal_pools_20261202, adapter
        return
    initialized_globals_7_20261202 = 'initialized-globals-7-20261202'
    if any(r['source'].startswith('initialized_globals_7_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_7_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_7_20261202, adapter
        return
    compiled_body_trailers_3_20261202 = 'compiled-body-trailers-3-20261202'
    if any(r['source'].startswith('compiled_body_trailers_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body trailer 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_3_20261202, adapter
        return
    compiled_legacy_body_trailers_20261202 = 'compiled-legacy-body-trailers-20261202'
    if any(r['source'].startswith('compiled_legacy_body_trailers_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_legacy_body_trailers_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled legacy body trailer chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_legacy_body_trailers_20261202, adapter
        return
    initialized_globals_8_20261202 = 'initialized-globals-8-20261202'
    if any(r['source'].startswith('initialized_globals_8_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_8_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_8_20261202, adapter
        return
    vmt_method_slots_13_20261202 = 'vmt-method-slots-13-20261202'
    if any(r['source'].startswith('vmt_method_slots_31b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_13_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_13_20261202, adapter
        return
    class_witness_8_20261202 = 'class-metadata-witness-8-20261202'
    if any(r['source'].startswith('class_metadata_witness_31e/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_8_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_8_20261202, adapter
        return
    relocation_block_layout_3_20261202 = 'relocation-block-layout-3-20261202'
    if any(r['source'].startswith('relocation_block_layout_32b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_3_20261202, adapter
        return
    compiled_typeinfo_tails_20_20261202 = 'compiled-typeinfo-tails-20-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_20_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_20_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 20 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_20_20261202, adapter
        return
    compiled_typeinfo_tails_15_20261202 = 'compiled-typeinfo-tails-15-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_15_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_15_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 15 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_15_20261202, adapter
        return
    compiled_typeinfo_tails_17_20261202 = 'compiled-typeinfo-tails-17-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_17_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_17_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 17 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_17_20261202, adapter
        return
    compiled_typeinfo_tails_18_20261202 = 'compiled-typeinfo-tails-18-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_18_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_18_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 18 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_18_20261202, adapter
        return
    owned_field_relocations_7_20261202 = 'owned-field-relocations-7-20261202'
    if any(r['source'].startswith('owned_field_relocations_01h/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_7_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_7_20261202, adapter
        return
    compiled_typeinfo_tails_14_20261202 = 'compiled-typeinfo-tails-14-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_14_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_14_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 14 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_14_20261202, adapter
        return
    compiled_typeinfo_tails_13_20261202 = 'compiled-typeinfo-tails-13-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_13_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_13_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 13 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_13_20261202, adapter
        return
    compiled_typeinfo_tails_12_20261202 = 'compiled-typeinfo-tails-12-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_12_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_12_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 12 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_12_20261202, adapter
        return
    compiled_typeinfo_tails_11_20261202 = 'compiled-typeinfo-tails-11-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_11_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_11_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 11 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_11_20261202, adapter
        return
    compiled_typeinfo_tails_10_20261202 = 'compiled-typeinfo-tails-10-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_10_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_10_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 10 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_10_20261202, adapter
        return
    compiled_typeinfo_tails_9_20261202 = 'compiled-typeinfo-tails-9-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_9_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_9_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 9 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_9_20261202, adapter
        return
    linker_alignment_fill_typed_2_20261202 = 'linker-alignment-fill-typed-2-20261202'
    if any(r.get('alignment_fill_typed2_proof') == 'linker-alignment-fill-typed-2-20261202' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_2_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_2_20261202, adapter
        return
    compiled_literal_pools_3_20261202 = 'compiled-literal-pools-3-20261202'
    if any(r['source'].startswith('compiled_literal_pools_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_3_20261202, adapter
        return
    relocation_block_layout_2_20261202 = 'relocation-block-layout-2-20261202'
    if any(r['source'].startswith('relocation_block_layout_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_2_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_2_20261202, adapter
        return
    linker_alignment_fill_24_20261202 ='linker-alignment-fill-24-20261202'
    if any(r.get('alignment_fill24_proof') == 'linker-alignment-fill-24-20261202' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_24_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_24_20261202, adapter
        return
    owned_field_relocations_6_20261202 = 'owned-field-relocations-6-20261202'
    if any(r['source'].startswith('owned_field_relocations_01g/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_6_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_6_20261202, adapter
        return
    initialized_globals_6_20261202 = 'initialized-globals-6-20261202'
    if any(r['source'].startswith('initialized_globals_6_01/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_6_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_6_20261202, adapter
        return
    initialized_globals_5_20261202 = 'initialized-globals-5-20261202'
    if any(r['source'].startswith('initialized_globals_5_01/') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_5_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_5_20261202, adapter
        return
    class_witness_7_20261202 = 'class-metadata-witness-7-20261202'
    if any(r['source'].startswith('class_metadata_witness_31d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_7_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_7_20261202, adapter
        return
    compiled_typeinfo_tails_8_20261202 = 'compiled-typeinfo-tails-8-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_8_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_8_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 8 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_8_20261202, adapter
        return
    compiled_typeinfo_tails_7_20261202 = 'compiled-typeinfo-tails-7-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_7_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_7_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 7 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_7_20261202, adapter
        return
    compiled_typeinfo_tails_6_20261202 = 'compiled-typeinfo-tails-6-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_6_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_6_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_6_20261202, adapter
        return
    compiled_typeinfo_tails_5_20261202 = 'compiled-typeinfo-tails-5-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_5_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_5_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_5_20261202, adapter
        return
    compiled_typeinfo_tails_4_20261202 = 'compiled-typeinfo-tails-4-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_4_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_4_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_4_20261202, adapter
        return
    compiled_typeinfo_tails_3_20261202 = 'compiled-typeinfo-tails-3-20261202'
    if any(r['source'].startswith('compiled_typeinfo_tails_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_3_20261202, adapter
        return
    compiled_pool_pointers_20261202 = 'compiled-pool-pointers-20261202'
    if any(r['source'].startswith('compiled_pool_pointers_32/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_pool_pointers_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled pool-pointer chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_pool_pointers_20261202, adapter
        return
    class_witness_6_20261202 = 'class-metadata-witness-6-20261202'
    if any(r['source'].startswith('class_metadata_witness_31c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_6_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 6 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_6_20261202, adapter
        return
    owned_field_relocations_5_20261202 = 'owned-field-relocations-5-20261202'
    if any(r['source'].startswith('owned_field_relocations_01f/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_5_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_5_20261202, adapter
        return
    linker_alignment_fill_23_20261202 ='linker-alignment-fill-23-20261202'
    if any(r.get('alignment_fill23_proof') == 'linker-alignment-fill-23-20261202' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_23_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_23_20261202, adapter
        return
    initialized_globals_4_20261201 = 'initialized-globals-4-20261201'
    if any(r['source'].startswith('initialized_globals_4_01/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_4_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_4_20261201, adapter
        return
    class_witness_4_20261201 = 'class-metadata-witness-4-20261201'
    if any(r['source'].startswith('class_metadata_witness_31a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_4_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_4_20261201, adapter
        return
    system_builtin_typeinfo_20261201 = 'system-builtin-typeinfo-20261201'
    if any(r['source'].startswith('system_builtin_typeinfo_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(system_builtin_typeinfo_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed System TypeInfo chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield system_builtin_typeinfo_20261201, adapter
        return
    compiled_typeinfo_library_elements_20261201 = 'compiled-typeinfo-library-elements-20261201'
    if any(r['source'].startswith('compiled_typeinfo_tails_31b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_library_elements_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed library TypeInfo chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_library_elements_20261201, adapter
        return
    owned_field_relocations_4_20261201 = 'owned-field-relocations-4-20261201'
    if any(r['source'].startswith('owned_field_relocations_01e/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_4_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 4 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_4_20261201, adapter
        return
    compiled_body_trailers_2_20261201 ='compiled-body-trailers-2-20261201'
    if any(r['source'].startswith('compiled_body_trailers_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_2_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body-trailer chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_2_20261201, adapter
        return
    compiled_literal_pools_2_20261201 ='compiled-literal-pools-2-20261201'
    if any(r['source'].startswith('compiled_literal_pools_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_2_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_2_20261201, adapter
        return
    linker_alignment_fill_22_20261201 ='linker-alignment-fill-22-20261201'
    if any(r.get('alignment_fill22_proof') == 'linker-alignment-fill-22-20261201' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_22_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_22_20261201, adapter
        return
    compiled_typeinfo_tails_2_20261201 ='compiled-typeinfo-tails-2-20261201'
    if any(r['source'].startswith('compiled_typeinfo_tails_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_2_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_2_20261201, adapter
        return
    class_metadata_witness_5_20261201 = 'class-metadata-witness-5-20261201'
    if any(r['source'].startswith('class_metadata_witness_31b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_metadata_witness_5_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 5 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_metadata_witness_5_20261201, adapter
        return
    owned_field_relocations_3_20261201 = 'owned-field-relocations-3-20261201'
    if any(r['source'].startswith('owned_field_relocations_01d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_3_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_3_20261201, adapter
        return
    anonymous_dynarray_typeinfo_2_20261130 = 'anonymous-dynarray-typeinfo-2-20261130'
    if any(r['source'].startswith('anonymous_dynarray_typeinfo_2_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(anonymous_dynarray_typeinfo_2_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed anonymous TypeInfo v2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield anonymous_dynarray_typeinfo_2_20261130, adapter
        return
    initialized_globals_3_20261201 = 'initialized-globals-3-20261201'
    if any(r['source'].startswith('initialized_globals_3_01/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_3_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_3_20261201, adapter
        return
    compiled_interface_declarations_20261130 = 'compiled-interface-declarations-20261130'
    if any(r['source'].startswith('compiled_interface_declarations_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_interface_declarations_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled interface chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_interface_declarations_20261130, adapter
        return
    anonymous_dynarray_typeinfo_3_20261201 = 'anonymous-dynarray-typeinfo-3-20261201'
    if any(r['source'].startswith('anonymous_dynarray_typeinfo_31a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(anonymous_dynarray_typeinfo_3_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed anonymous dynamic-array 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield anonymous_dynarray_typeinfo_3_20261201, adapter
        return
    class_metadata_witness_3_20261130 = 'class-metadata-witness-3-20261130'
    if any(r['source'].startswith('class_metadata_witness_30c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_metadata_witness_3_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_metadata_witness_3_20261130, adapter
        return
    compiled_thunk_targets_20261130 = 'compiled-thunk-targets-20261130'
    if any(r['source'].startswith('compiled_thunk_targets_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_thunk_targets_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled thunk target chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_thunk_targets_20261130, adapter
        return
    compiled_subtable_placement_20261130 = 'compiled-subtable-placement-20261130'
    if any(r['source'].startswith('compiled_subtable_placement_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_subtable_placement_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled sub-table chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_subtable_placement_20261130, adapter
        return
    vmt_method_slots_12_20261201 = 'vmt-method-slots-12-20261201'
    if any(r['source'].startswith('vmt_method_slots_31a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_12_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_12_20261201, adapter
        return
    compiled_body_heads_20261201 = 'compiled-body-heads-20261201'
    if any(r['source'].startswith('compiled_body_heads_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_heads_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed body-head chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_heads_20261201, adapter
        return
    compiled_body_trailers_20261201 = 'compiled-body-trailers-20261201'
    if any(r['source'].startswith('compiled_body_trailers_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed body-trailer chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_20261201, adapter
        return
    literal_pool_zero_fill_2_20261201 = 'literal-pool-zero-fill-2-20261201'
    if any(r['source'].startswith('literal_pool_fill_2_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_2_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_2_20261201, adapter
        return
    linker_alignment_fill_emitted_20261201 = 'linker-alignment-fill-emitted-20261201'
    if any(r['source'].startswith('alignment_fill_emitted_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_emitted_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed code-fill chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_emitted_20261201, adapter
        return
    compiled_literal_pools_20261201 = 'compiled-literal-pools-20261201'
    if any(r['source'].startswith('compiled_literal_pools_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_pools_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_pools_20261201, adapter
        return
    linker_alignment_fill_21_20261201 = 'linker-alignment-fill-21-20261201'
    if any(r.get('alignment_fill21_proof') == 'linker-alignment-fill-21-20261201' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_21_20261201, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_21_20261201, adapter
        return
    relocation_block_layout_20261130 = 'relocation-block-layout-20261130'
    if any(r['source'].startswith('relocation_block_layout_30c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(relocation_block_layout_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation block chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocation_block_layout_20261130, adapter
        return
    owned_field_relocations_2_20261130 = 'owned-field-relocations-2-20261130'
    if any(r['source'].startswith('owned_field_relocations_30b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(owned_field_relocations_2_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield owned_field_relocations_2_20261130, adapter
        return
    compiled_string_literals_20261130 = 'compiled-string-literals-20261130'
    if any(r['source'].startswith('compiled_string_literals_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_string_literals_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_string_literals_20261130, adapter
        return
    initialized_globals_2_20261130 = 'initialized-globals-2-20261130'
    if any(r['source'].startswith('initialized_globals_2_30/globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_2_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_2_20261130, adapter
        return
    compiled_literal_operands_20261130 = 'compiled-literal-operands-20261130'
    if any(r['source'].startswith('compiled_literal_operands_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_operands_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_operands_20261130, adapter
        return
    compiled_data_values_20261130 = 'compiled-data-values-20261130'
    if any(r['source'].startswith('compiled_data_values_30/') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_data_values_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled DATA value chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_data_values_20261130, adapter
        return
    compiled_typeinfo_tails_20261130 = 'compiled-typeinfo-tails-20261130'
    if any(r['source'].startswith('compiled_typeinfo_tails_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_typeinfo_tails_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_typeinfo_tails_20261130, adapter
        return
    anonymous_dynarray_typeinfo_20261130 = 'anonymous-dynarray-typeinfo-20261130'
    if any(r['source'].startswith('anonymous_dynarray_typeinfo_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(anonymous_dynarray_typeinfo_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed anonymous TypeInfo chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield anonymous_dynarray_typeinfo_20261130, adapter
        return
    method_typeinfo_tails_20261130 = 'method-typeinfo-tails-20261130'
    if any(r['source'].startswith('method_typeinfo_tails_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(method_typeinfo_tails_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed method tail chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield method_typeinfo_tails_20261130, adapter
        return
    class_typeinfo_counts_20261130 = 'class-typeinfo-counts-20261130'
    if any(r['source'].startswith('class_typeinfo_counts_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_typeinfo_counts_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed TypeInfo count chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_typeinfo_counts_20261130, adapter
        return
    linker_alignment_fill_typed_20261130 = 'linker-alignment-fill-typed-20261130'
    if any(r.get('alignment_fill_typed_proof') == 'linker-alignment-fill-typed-20261130' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_typed_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_typed_20261130, adapter
        return
    literal_pool_zero_fill_20261130 = 'literal-pool-zero-fill-20261130'
    if any(r['source'].startswith('literal_pool_fill_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(literal_pool_zero_fill_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed literal-pool chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literal_pool_zero_fill_20261130, adapter
        return
    class_metadata_witness_2_20261130 = 'class-metadata-witness-2-20261130'
    if any(r['source'].startswith('class_metadata_witness_30b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_metadata_witness_2_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_metadata_witness_2_20261130, adapter
        return
    data_alignment_zero_fill_2_20261130 = 'data-alignment-zero-fill-2-20261130'
    if any(r['source'].startswith('data_alignment_zero_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(data_alignment_zero_fill_2_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield data_alignment_zero_fill_2_20261130, adapter
        return
    linker_alignment_fill_20_20261130 = 'linker-alignment-fill-20-20261130'
    if any(r.get('alignment_fill20_proof') == 'linker-alignment-fill-20-20261130' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_20_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_20_20261130, adapter
        return
    linker_alignment_fill_19_20261130 = 'linker-alignment-fill-19-20261130'
    if any(r.get('alignment_fill19_proof') == 'linker-alignment-fill-19-20261130' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_19_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_19_20261130, adapter
        return
    installed_ansi_literals_14_20261130 = 'installed-ansi-literals-14-20261130'
    if any(r.get('compiled_pascal_string_storage_30a') == 'installed-ansi-literals-14-20261130' for r in manifest['chunks']):
        adapter = load_storage_adapter(installed_ansi_literals_14_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield installed_ansi_literals_14_20261130, adapter
        return
    vmt_method_slots_11_20261130 = 'vmt-method-slots-11-20261130'
    if any(r['source'].startswith('vmt_method_slots_30a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_11_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_11_20261130, adapter
        return
    pascal_operand_relocations_18_20261130 = 'pascal-operand-relocations-18-20261130'
    if any(r['source'].startswith('pascal_operand_relocations_30a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(pascal_operand_relocations_18_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pascal_operand_relocations_18_20261130, adapter
        return
    initialized_globals_20261130 = 'initialized-globals-20261130'
    if any(r['source'].startswith('asm/initialized_globals_') for r in manifest['chunks']):
        adapter = load_storage_adapter(initialized_globals_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield initialized_globals_20261130, adapter
        return
    class_witness_20261130 = 'class-metadata-witness-20261130'
    if any(r['source'].startswith('class_metadata_witness_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_witness_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed class witness chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield class_witness_20261130, adapter
        return
    dynamic_method_pointers_20261130 = 'dynamic-method-pointers-20261130'
    if any(r['source'].startswith('dynamic_methods_30b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(dynamic_method_pointers_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield dynamic_method_pointers_20261130, adapter
        return
    property_accessor_pointers_20261130 = 'property-accessor-pointers-20261130'
    if any(r['source'].startswith('property_accessors_30a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(property_accessor_pointers_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield property_accessor_pointers_20261130, adapter
        return
    pe_linker_structures_20261130 = 'pe-linker-structures-20261130'
    if any(r.get('pe_linker_proof') == pe_linker_structures_20261130 for r in manifest['chunks']):
        adapter = load_storage_adapter(pe_linker_structures_20261130, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pe_linker_structures_20261130, adapter
        return
    vmt_method_slots_10_20261129 = 'vmt-method-slots-10-20261129'
    if any(r['source'].startswith('vmt_method_slots_29b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_10_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_10_20261129, adapter
        return
    pascal_operand_relocations_17_20261129 = 'pascal-operand-relocations-17-20261129'
    if any(r['source'].startswith('pascal_operand_relocations_29c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(pascal_operand_relocations_17_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pascal_operand_relocations_17_20261129, adapter
        return
    linker_alignment_fill_18_20261129 = 'linker-alignment-fill-18-20261129'
    if any(r.get('alignment_fill18_proof') == 'linker-alignment-fill-18-20261129' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_18_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_18_20261129, adapter
        return
    vmt_method_slots_9_20261129 = 'vmt-method-slots-9-20261129'
    if any(r['source'].startswith('vmt_method_slots_29a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(vmt_method_slots_9_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield vmt_method_slots_9_20261129, adapter
        return
    pascal_operand_relocations_16_20261129 = 'pascal-operand-relocations-16-20261129'
    if any(r['source'].startswith('pascal_operand_relocations_29b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(pascal_operand_relocations_16_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pascal_operand_relocations_16_20261129, adapter
        return
    linker_alignment_fill_17_20261129 = 'linker-alignment-fill-17-20261129'
    if any(r.get('alignment_fill17_proof') == 'linker-alignment-fill-17-20261129' for r in manifest['chunks']):
        adapter = load_storage_adapter(linker_alignment_fill_17_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield linker_alignment_fill_17_20261129, adapter
        return
    pascal_literal_constants_5_20261129 = 'pascal-literal-constants-5-20261129'
    if any(r.get('attested_literals5_proof') == 'pascal-literal-constants-5-20261129' for r in manifest['chunks']):
        adapter = load_storage_adapter(pascal_literal_constants_5_20261129, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pascal_literal_constants_5_20261129, adapter
        return
    lit4 = 'pascal-literal-constants-4-20261129'
    if any(r.get('attested_literals4_proof') == lit4 for r in manifest['chunks']):
        adapter = load_storage_adapter(lit4, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different attested literal chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield lit4, adapter
        return
    ansi13 = 'installed-ansi-literals-13-20261129'
    if any(r.get('compiled_pascal_string_storage_29a') == ansi13 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi13, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi13, adapter
        return
    reloc15 = 'pascal-operand-relocations-15-20261129'
    if any(r['source'].startswith('pascal_operand_relocations_29a/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc15, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc15, adapter
        return
    align16 = 'linker-alignment-fill-16-20261129'
    if any(r.get('alignment_fill16_proof') == align16 for r in manifest['chunks']):
        adapter = load_storage_adapter(align16, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align16, adapter
        return
    lit3 = 'pascal-literal-constants-3-20261129'
    if any(r.get('attested_literals3_proof') == lit3 for r in manifest['chunks']):
        adapter = load_storage_adapter(lit3, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different attested literal chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield lit3, adapter
        return
    align15 = 'linker-alignment-fill-15-20261128'
    if any(r.get('alignment_fill15_proof') == align15 for r in manifest['chunks']):
        adapter = load_storage_adapter(align15, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align15, adapter
        return
    slots28f = 'vmt-method-slots-8-20261128'
    if any(r['source'].startswith('vmt_method_slots_28f/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28f, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28f, adapter
        return
    reloc14 = 'pascal-operand-relocations-14-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28f/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc14, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc14, adapter
        return
    ansi12 = 'installed-ansi-literals-12-20261128'
    if any(r.get('compiled_pascal_string_storage_28f') == ansi12 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi12, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi12, adapter
        return
    align14 = 'linker-alignment-fill-14-20261128'
    if any(r.get('alignment_fill14_proof') == align14 for r in manifest['chunks']):
        adapter = load_storage_adapter(align14, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align14, adapter
        return
    slots28e = 'vmt-method-slots-7-20261128'
    if any(r['source'].startswith('vmt_method_slots_28e/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28e, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28e, adapter
        return
    reloc13 = 'pascal-operand-relocations-13-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28e/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc13, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc13, adapter
        return
    ansi11 = 'installed-ansi-literals-11-20261128'
    if any(r.get('compiled_pascal_string_storage_28e') == ansi11 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi11, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi11, adapter
        return
    align13 = 'linker-alignment-fill-13-20261128'
    if any(r.get('alignment_fill13_proof') == align13 for r in manifest['chunks']):
        adapter = load_storage_adapter(align13, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align13, adapter
        return
    slots28d = 'vmt-method-slots-6-20261128'
    if any(r['source'].startswith('vmt_method_slots_28d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28d, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28d, adapter
        return
    reloc12 = 'pascal-operand-relocations-12-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28d/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc12, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc12, adapter
        return
    ansi10 = 'installed-ansi-literals-10-20261128'
    if any(r.get('compiled_pascal_string_storage_28d') == ansi10 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi10, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi10, adapter
        return
    derived = 'editor-typeinfo-signatures-20261128'
    if any(row['source'].startswith('editor_typeinfo_signatures_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed editor-typeinfo-signatures-20261128 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    records28 = 'linked-resource-descriptors-20261128'
    if any(row['source'].startswith('resource_string_records_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(records28, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different resource string descriptor chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield records28, adapter
        return
    typed_ansi = 'editor-typed-ansistrings-20261128'
    if any(row['source'].startswith('editor_typed_ansistrings_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(typed_ansi, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed editor AnsiString chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield typed_ansi, adapter
        return
    detached_types = 'detached-class-type-headers-20261128'
    if any(row['source'].startswith('detached_type_headers_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(detached_types, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed detached RTTI chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield detached_types, adapter
        return
    accessors28 = 'property-accessor-relocations-20261128'
    if any(row['source'].startswith('direct_accessor_fixups_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(accessors28, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different direct property accessor relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield accessors28, adapter
        return
    imports28 = 'declared-import-names-20261128'
    if any(row['source'].startswith('external_import_names_28/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(imports28, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different import name chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield imports28, adapter
        return
    align12 = 'linker-alignment-fill-12-20261128'
    if any(r.get('alignment_fill12_proof') == align12 for r in manifest['chunks']):
        adapter = load_storage_adapter(align12, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align12, adapter
        return
    slots28c = 'vmt-method-slots-5-20261128'
    if any(r['source'].startswith('vmt_method_slots_28c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28c, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28c, adapter
        return
    reloc11 = 'pascal-operand-relocations-11-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc11, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc11, adapter
        return
    ansi9 = 'installed-ansi-literals-9-20261128'
    if any(r.get('compiled_pascal_string_storage_28c') == ansi9 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi9, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi9, adapter
        return
    align11 = 'linker-alignment-fill-11-20261128'
    if any(r.get('alignment_fill11_proof') == align11 for r in manifest['chunks']):
        adapter = load_storage_adapter(align11, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align11, adapter
        return
    slots28b = 'vmt-method-slots-4-20261128'
    if any(r['source'].startswith('vmt_method_slots_28b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28b, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28b, adapter
        return
    reloc10 = 'pascal-operand-relocations-10-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc10, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc10, adapter
        return
    ansi8 = 'installed-ansi-literals-8-20261128'
    if any(r.get('compiled_pascal_string_storage_28b') == ansi8 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi8, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi8, adapter
        return
    align10 = 'linker-alignment-fill-10-20261128'
    if any(r.get('alignment_fill10_proof') == align10 for r in manifest['chunks']):
        adapter = load_storage_adapter(align10, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align10, adapter
        return
    slots28 = 'vmt-method-slots-3-20261128'
    if any(r['source'].startswith('vmt_method_slots_28/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots28, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots28, adapter
        return
    reloc9 = 'pascal-operand-relocations-9-20261128'
    if any(r['source'].startswith('pascal_operand_relocations_28/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc9, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc9, adapter
        return
    ansi7 = 'installed-ansi-literals-7-20261128'
    if any(r.get('compiled_pascal_string_storage_28') == ansi7 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi7, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi7, adapter
        return
    ownedrel = 'owned-field-relocations-20261128'
    if any(r['source'].startswith('owned_field_relocations_28/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(ownedrel, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different owned-field relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ownedrel, adapter
        return
    hdr28 = 'vmt-header-pointers-20261128'
    if any(r['source'].startswith('vmt_header_pointers_28/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(hdr28, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT header pointer source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield hdr28, adapter
        return
    alignzero = 'data-alignment-zero-fill-20261127'
    if any(r['source'].startswith('data_alignment_zero_27/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(alignzero, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different zero alignment source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignzero, adapter
        return
    align9 = 'linker-alignment-fill-9-20261127'
    if any(r.get('alignment_fill9_proof') == align9 for r in manifest['chunks']):
        adapter = load_storage_adapter(align9, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align9, adapter
        return
    slots27b = 'vmt-method-slots-2-20261127'
    if any(r['source'].startswith('vmt_method_slots_27b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots27b, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots27b, adapter
        return
    reloc8 = 'pascal-operand-relocations-8-20261127'
    if any(r['source'].startswith('pascal_operand_relocations_27c/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(reloc8, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield reloc8, adapter
        return
    ansi6 = 'installed-ansi-literals-6-20261127'
    if any(r.get('compiled_pascal_string_storage_27c') == ansi6 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi6, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi6, adapter
        return
    slots27 = 'vmt-method-slots-20261127'
    if any(r['source'].startswith('vmt_method_slots_27/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(slots27, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different VMT method slot source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield slots27, adapter
        return
    lit2 = 'pascal-literal-constants-2-20261127'
    if any(r.get('literal_constants2_proof') == lit2 for r in manifest['chunks']):
        adapter = load_storage_adapter(lit2, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield lit2, adapter
        return
    declared27 = 'declared-method-pointers-20261127'
    if any(r['source'].startswith('declared_slots_27/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(declared27, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different declared VMT source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield declared27, adapter
        return
    derived27b = 'inherited-method-pointers-2-20261127'
    if any(r['source'].startswith('inherited_slots_27b/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(derived27b, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different inherited VMT source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived27b, adapter
        return
    align8 = 'linker-alignment-fill-8-20261127'
    if any(r.get('alignment_fill8_proof') == align8 for r in manifest['chunks']):
        adapter = load_storage_adapter(align8, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align8, adapter
        return
    derived = 'pascal-operand-relocations-7-20261127'
    if any(row['source'].startswith('pascal_operand_relocations_27b/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed pascal-operand-relocations-7-20261127 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    ansi5 = 'installed-ansi-literals-5-20261127'
    if any(r.get('compiled_pascal_string_storage_27b') == ansi5 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi5, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi5, adapter
        return
    align7 = 'linker-alignment-fill-7-20261127'
    if any(r.get('alignment_fill7_proof') == align7 for r in manifest['chunks']):
        adapter = load_storage_adapter(align7, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align7, adapter
        return
    derived = 'detached-class-property-schema-20261127'
    if any(row['source'].startswith('detached_property_schema_27/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed detached-class-property-schema-20261127 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    align6 = 'linker-alignment-fill-6-20261127'
    if any(r.get('alignment_fill6_proof') == align6 for r in manifest['chunks']):
        adapter = load_storage_adapter(align6, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield align6, adapter
        return
    derived = 'inherited-method-pointers-20261127'
    if any(row['source'].startswith('inherited_slots_27/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different inherited VMT source chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    ansi4 = 'installed-ansi-literals-4-20261127'
    if any(r.get('compiled_pascal_string_storage_27') == ansi4 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi4, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi4, adapter
        return
    derived = 'pascal-operand-relocations-6-20261127'
    if any(row['source'].startswith('pascal_operand_relocations_27/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed pascal-operand-relocations-6-20261127 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    ansi3 = 'installed-ansi-literals-3-20261126'
    if any(r.get('installed_ansi_literal3_proof') == ansi3 for r in manifest['chunks']):
        adapter = load_storage_adapter(ansi3, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield ansi3, adapter
        return
    derived = 'declared-rtti-relocations-20261126'
    if any(row['source'].startswith('declared_rtti_relocations/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed declared-rtti-relocations-20261126 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    derived = 'typed-static-string-layout-20261126'
    if any(row['source'].startswith('static_strings/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed typed-static-string-layout-20261126 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    derived = 'winsock-export-pchars-20261126'
    if any(row['source'].startswith('winsock_export_names/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed winsock-export-pchars-20261126 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    derived = 'ds-diagnostic-storage-20261126'
    if any(row['source'].startswith('ds_diagnostic_storage/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed ds-diagnostic-storage-20261126 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    derived = 'audio-export-pchars-20261126'
    if any(row['source'].startswith('audio_export_names/chunk_') for row in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed audio-export-pchars-20261126 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    pages = 'delphi-unit-startup-table-20261126'
    if any(r['source'].startswith('delphi_startup_units/') for r in manifest['chunks']):
        adapter = load_storage_adapter(pages, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different startup unit source")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pages, adapter
        return
    derived = 'editor-type-declarations-20261126'
    if any(r['source'].startswith('type_declarations/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed type declaration chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    pages = 'declared-linker-page-headers-20261126'
    if any(r['source'].startswith('delphi_linker_pages/') for r in manifest['chunks']):
        adapter = load_storage_adapter(pages, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different PE page header source")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield pages, adapter
        return
    derived = 'editor-published-schema-20261126'
    if any(r['source'].startswith('published_schema/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed published property chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    fixups = 'editor-operand-relocations-20261126'
    if any(r['source'].startswith('editor_witness_relocations/') for r in manifest['chunks']):
        adapter = load_storage_adapter(fixups, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different editor-witnessed relocation chunk")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield fixups, adapter
        return
    derived = 'reachable-operand-relocations-20261126'
    if any(r['source'].startswith('reachable_fixups/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed reachable operand relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    derived = 'installed-inherited-slots-20261126'
    if any(r['source'].startswith('inherited_slots/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(derived, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed inherited slot chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield derived, adapter
        return
    strings = 'compiled-pascal-string-storage-20261126'
    if any(r.get('compiled_pascal_string_storage_26') == strings for r in manifest['chunks']):
        adapter = load_storage_adapter(strings, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed Pascal string chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield strings, adapter
        return
    alignment5 = 'linker-alignment-fill-5-20261126'
    if any(r.get('alignment_fill5_proof') == alignment5 for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment5, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment5, adapter
        return
    relocations5 = 'pascal-operand-relocations-5-20261126'
    if any(r.get('relocations5_proof') == relocations5 for r in manifest['chunks']):
        adapter = load_storage_adapter(relocations5, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocations5, adapter
        return
    layout = 'asset-property-keys-20261125'
    if any(r.get('asset_property_keys_proof') == layout for r in manifest['chunks']):
        adapter = load_storage_adapter(layout, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed asset key chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield layout, adapter
        return
    alignment4 = 'linker-alignment-fill-4-20261126'
    if any(r.get('alignment_fill4_proof') == alignment4 for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment4, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment4, adapter
        return
    relocations4 = 'pascal-operand-relocations-4-20261126'
    if any(r.get('relocations4_proof') == relocations4 for r in manifest['chunks']):
        adapter = load_storage_adapter(relocations4, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocations4, adapter
        return
    alignment3 = 'linker-alignment-fill-3-20261125'
    if any(r.get('alignment_fill3_proof') == alignment3 for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment3, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed alignment chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment3, adapter
        return
    relocations3 = 'pascal-operand-relocations-3-20261125'
    if any(r.get('relocations3_proof') == relocations3 for r in manifest['chunks']):
        adapter = load_storage_adapter(relocations3, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed relocation chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocations3, adapter
        return
    layout = 'tx64-registry-storage-20261125'
    if any(r['source'].startswith('tx64_registry/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(layout, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed TX64 registry chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield layout, adapter
        return
    layout = 'published-property-bindings-20261125'
    if any(r['source'].startswith('property_bindings/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(layout, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed property chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield layout, adapter
        return
    layout = 'compiler-layout-residual-20261125'
    if any(r['source'].startswith('compiler_layout/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(layout, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiler layout chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield layout, adapter
        return
    branch_fields = 'niotid-chunk-fields-20261124'
    if any(r.get('niotid_fields_proof') == branch_fields for r in manifest['chunks']):
        adapter = load_storage_adapter(branch_fields, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield branch_fields, adapter
        return
    literals = 'pascal-literal-constants-20261125'
    if any(r.get('literal_constants_proof') == literals for r in manifest['chunks']):
        adapter = load_storage_adapter(literals, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield literals, adapter
        return
    enums = 'enum-typeinfo-20261125'
    if any(r.get('enum_typeinfo_proof') == enums for r in manifest['chunks']):
        adapter = load_storage_adapter(enums, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield enums, adapter
        return
    alignment2 = 'linker-alignment-fill-2-20261125'
    if any(r.get('alignment_fill2_proof') == alignment2 for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment2, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment2, adapter
        return
    alignment = 'linker-alignment-fill-20261125'
    if any(r.get('alignment_fill_proof') == alignment for r in manifest['chunks']):
        adapter = load_storage_adapter(alignment, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, adapter.historic_reader(read)):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(adapter.historic_reader(reader), dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield alignment, adapter
        return
    relocations2 = 'pascal-operand-relocations-2-20261125'
    if any(r.get('relocations2_proof') == relocations2 for r in manifest['chunks']):
        adapter = load_storage_adapter(relocations2, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield relocations2, adapter
        return
    extension = None
    if any(row["source"].startswith("asm/class_reflection_") for row in manifest["chunks"]) and (
            b"from zlib104_source_install import mixed_main" in read("decomp/decomp.py")):
        path = "decomp/experiments/delphi-wave2-checkpoint-20261124/mixed_extension.py"
        read(path)
        spec = importlib.util.spec_from_file_location("_source_storage_zlib_transition", ROOT / path)
        extension = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(extension)

    for name, adapter in _storage_adapters(manifest, read):
        if extension is not None and name in extension.AFFECTED:
            def historic(reader, current, blob, original=adapter.owners):
                return original(extension.historic_reader(reader), current, blob)
            yield name, SimpleNamespace(owners=historic)
        else:
            yield name, adapter


def _storage_adapters(manifest, read):
    class_reflection = 'composed-class-reflection-20261124'
    if any(r['source'].startswith('asm/class_reflection_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_reflection, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in _storage_adapters(prior, read):
            def inherited(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=inherited)
        yield class_reflection, adapter
        return
    inherited_slots = 'composed-inherited-slots-20261124'
    if any(r['source'].startswith('asm/inherited_slots_') for r in manifest['chunks']):
        adapter = load_storage_adapter(inherited_slots, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in _storage_adapters(prior, read):
            def inherited(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=inherited)
        yield inherited_slots, adapter
        return
    rtti = 'composed-delphi-rtti-20261124'
    if any(r['source'].startswith('asm/rtti_fields_') for r in manifest['chunks']):
        adapter = load_storage_adapter(rtti, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in _storage_adapters(prior, read):
            def inherited(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed storage chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=inherited)
        yield rtti, adapter
        return
    class_storage = 'composed-vmt-storage-20261124'
    if any(r['source'].startswith('asm/class_storage_') for r in manifest['chunks']):
        adapter = load_storage_adapter(class_storage, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in _storage_adapters(prior, read):
            def inherited(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different class storage manifest")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=inherited)
        yield class_storage, adapter
        return
    ansi_name = 'installed-ansi-literals-20261124'
    if any(row.get('installed_ansi_literal_proof') == ansi_name for row in manifest['chunks']):
        ansi = load_storage_adapter(ansi_name, read)
        previous = ansi.prior_manifest(read, manifest)
        for name, adapter in _storage_adapters(previous, read):
            def existing(reader, current, blob, original=adapter.owners):
                return original(reader, ansi.prior_manifest(reader, current), blob)
            yield name, SimpleNamespace(owners=existing)
        yield ansi_name, ansi
        return
    steam_name = 'steamwrap-export-storage-20261124'
    steam = None
    if any(row['source'].endswith('_steam_exports.asm') for row in manifest['chunks']):
        steam = load_storage_adapter(steam_name, read)
    gl_name = 'opengl-loader-export-storage-20261124'
    gl = None
    if any(row['source'].endswith('_gl_exports.asm') for row in manifest['chunks']):
        gl = load_storage_adapter(gl_name, read)
    extensions = {name: load_storage_adapter(name, read)
                  for name in ('synedit-command-name-storage-20261122', 'library-ansi-storage-20261122',
                               'regex-error-literals-20261122')
                  if any(row.get('source_string_proof') == name for row in manifest['chunks'])}
    for suffix, experiment in (('_hdr_glsl.asm', 'hdr-glsl-storage-20261121'),
                               ('_script_decls.asm', 'script-declaration-storage-20261121'),
                               ('_pascal_strings.asm', 'pascal-constant-storage-20261121'),
                               ('asm/owned_opaque_audit_', 'opaque-source-audit-20261122'),
                               ('asm/composed_relocation_records.asm', 'composed-relocations-20261124'),
                               ('asm/vmt_relocation_records.asm', 'vmt-relocation-records-20261124'),
                               ('asm/resource_fields_', 'resource-section-20261122'),
                               ('asm/initialized_data_', 'data-section-20261122'),
                               ('asm/delphi_extctrls_color_table_', 'delphi-extctrls-color-storage-20261122'),
                               ('asm/delphi_resource_array_', 'delphi-resource-array-initial-storage-20261124'),
                               ('asm/delphi_rtl_initial_array_', 'delphi-sysutils-and-buttons-initial-arrays-20261124'),
                               ('asm/delphi_sysutils_numeric_', 'delphi-sysutils-calendar-file-constants-20261124'),
                               ('asm/delphi_sysutils_state_', 'delphi-sysutils-pe-initial-state-20261124'),
                               ('asm/delphi_vcl_initial_', 'delphi-vcl-initial-window-storage-20261124'),
                               ('asm/delphi_ui_ord_', 'delphi-vcl-ordinal-and-initial-state-20261124'),
                               ('asm/delphi_managed_string_storage_', 'delphi-managed-string-storage-20261122'),
                               ('asm/delphi_dialogs_panel_data_', 'delphi-dialogs-panel-data-20261122'),
                               ('asm/delphi_vcl_ordinal_options_', 'delphi-vcl-ordinal-options-20261122'),
                               ('asm/rsrc_', 'editor-resource-sources-20261121'),
                               ('asm/form_part_', 'editor-form-layout-20261121')):
        if not any((row['source'].startswith(suffix) if suffix.startswith('asm/') else row['source'].endswith(suffix))
                   for row in manifest['chunks']):
            continue
        adapter = load_storage_adapter(experiment, read)
        if steam is not None and experiment == 'script-declaration-storage-20261121':
            def declaration_owners(reader, current, blob, previous=adapter.owners):
                return previous(reader, steam.prior_manifest(reader, current), blob)
            adapter = SimpleNamespace(owners=declaration_owners)
        if gl is not None and experiment == 'pascal-constant-storage-20261121':
            def constant_owners(reader, current, blob, previous=adapter.owners):
                return previous(reader, gl.prior_manifest(reader, current), blob)
            adapter = SimpleNamespace(owners=constant_owners)
        if extensions and experiment == 'opaque-source-audit-20261122':
            def previous_owners(reader, current, blob, previous=adapter.owners):
                for extension in extensions.values():
                    current = extension.prior_manifest(reader, current)
                return previous(reader, current, blob)
            adapter = SimpleNamespace(owners=previous_owners)
        yield experiment, adapter
    yield from extensions.items()
    if steam is not None:
        yield steam_name, steam
    if gl is not None:
        yield gl_name, gl
    operand_names = 'pascal-string-operand-storage-20261122'
    if any(row.get('source_operand_proof') == operand_names for row in manifest['chunks']):
        yield operand_names, load_storage_adapter(operand_names, read)
    typed = 'regex-typed-data-20261122'
    if any(row.get('source_typed_proof') == typed for row in manifest['chunks']):
        yield typed, load_storage_adapter(typed, read)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=HERE / 'report')
    args = parser.parse_args()
    inputs = {}

    def read(path):
        data = (ROOT / path).read_bytes()
        inputs[path] = sha(data)
        return data

    ledger = json.loads(read('recovery/accepted.json'))
    manifest = json.loads(read('decomp/recovered/project.json'))
    index = json.loads(read('decomp/reference/native_ranges.json'))
    blob = read('decomp/game/cossacks.exe')
    require(sha(blob) == ledger['binary_sha256'] == manifest['original_sha256'],
            'Wrong reference binary')
    size = len(blob)
    require(size == manifest['original_size'], 'Wrong image size')
    old_path = ROOT / 'decomp/experiments/exe-inventory-20261116/inventory.py'
    spec = importlib.util.spec_from_file_location('_prior_inventory', old_path)
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)

    # The previous report is historical evidence; generate a current temporary
    # classifier result instead of overwriting it or trusting stale counters.
    with tempfile.TemporaryDirectory(prefix='c3-full-inventory-') as temporary:
        temporary = Path(temporary)
        previous_argv = sys.argv
        try:
            sys.argv = [str(old_path), '--output', str(temporary), '--ranges']
            with contextlib.redirect_stdout(io.StringIO()):
                prior.main()
        finally:
            sys.argv = previous_argv
        base = json.loads((temporary / 'summary.json').read_bytes())
        inputs.update(base['input_sha256'])
        kind, system, confidence = bytearray(size), bytearray(size), bytearray(size)
        cursor = 0
        with (temporary / 'physical-ranges.csv').open(encoding='utf-8', newline='') as stream:
            for row in csv.DictReader(stream):
                lo, hi = int(row['file_start'], 16), int(row['file_end'], 16)
                require(lo == cursor < hi <= size, 'Prior classifier gap/overlap')
                kind[lo:hi] = bytes([prior.KINDS.index(row['kind'])]) * (hi - lo)
                system[lo:hi] = bytes([prior.SYSTEMS.index(row['system'])]) * (hi - lo)
                confidence[lo:hi] = bytes([int(row['attribution_tier'])]) * (hi - lo)
                cursor = hi
        require(cursor == size, 'Prior classifier incomplete')

    sections = base['sections']
    section_ids = bytearray(size)
    for number, section in enumerate(sections, 1):
        lo, hi = section['raw_offset'], section['raw_offset'] + section['raw_size']
        section_ids[lo:hi] = bytes([number]) * (hi - lo)

    def offsets(lo, hi):
        require(lo < hi, 'Empty ownership interval')
        for section in sections:
            if section['va'] <= lo < hi <= section['va'] + section['raw_size']:
                return (section['raw_offset'] + lo - section['va'],
                        section['raw_offset'] + hi - section['va'])
        headers = manifest['image_base'], manifest['image_base'] + min(s['raw_offset'] for s in sections if s['raw_size'])
        if headers[0] <= lo < hi <= headers[1]:  # PE headers, mapped at the image base (pe-linker-structures-20261130)
            return lo - headers[0], hi - headers[0]
        raise ValueError(f'Ownership outside file-backed sections: {lo:08X}:{hi:08X}')

    origin, available = bytearray(size), bytearray(size)
    owner_ids = array('I', [0]) * size
    owners = [dict(kind='retained_original_or_unassigned')]
    for row in index['ranges'].values():
        for part in row['chunks']:
            lo, hi = offsets(part['start'], part['end'])
            require(not any(origin[lo:hi]), 'Overlapping historical index')
            origin[lo:hi] = bytes([1]) * (hi - lo)
    for chunk in manifest['chunks']:
        for fallback in chunk['fallbacks']:
            lo, hi = offsets(fallback['va'], fallback['va'] + fallback['size'])
            require(all(value == 1 for value in origin[lo:hi]), 'Fallback outside indexed ASM')
            origin[lo:hi] = bytes([2]) * (hi - lo)

    accepted = {row['va']: row for row in ledger['functions']}
    installed = {}
    for layer_number, layer in enumerate([manifest['pascal'], *manifest['pascal_layers']]):
        for row in layer['functions']:
            va, length = row['va'], row['size']
            lo, hi = offsets(va, va + length)
            require(not any(owner_ids[lo:hi]), 'Overlapping installed function ownership')
            require(sha(blob[lo:hi]) == row['baseline_sha256'], 'Installed native hash mismatch')
            is_source = va in accepted
            if is_source:
                owned = accepted[va]['ranges']
                require(sum(b-a for a,b in owned) == length and owned[0][0] == va
                        and owned[-1][1] == va + length, 'Installed/accepted extent disagreement')
            installed[va] = row
            owners.append(dict(kind='installed_pascal' if is_source else 'stock_dcu',
                               va=va, size=length, module=layer.get('module', f'legacy-layer-{layer_number}'),
                               name=row['name'], source_directory=layer.get('source_directory'),
                               proof_sources=accepted[va]['proof_sources'] if is_source else [],
                               baseline_sha256=row['baseline_sha256']))
            owner_ids[lo:hi] = array('I', [len(owners)-1]) * length
            origin[lo:hi] = bytes([4 if is_source else 3]) * length
            if is_source:
                available[lo:hi] = bytes([1]) * length
    for va, row in accepted.items():
        if va in installed:
            continue
        owners.append(dict(kind='proved_pascal_not_installed', va=va,
                           ranges=row['ranges'], proof_sources=row['proof_sources']))
        for start, end in row['ranges']:
            lo, hi = offsets(start, end)
            require(not any(owner_ids[lo:hi]), 'Experimental source overlaps installed source')
            owner_ids[lo:hi] = array('I', [len(owners)-1]) * (hi-lo)
            available[lo:hi] = bytes([2]) * (hi-lo)

    # Four bytes have an independently tested source-owned DATA route. They
    # remain opaque in the legacy mixed command, which is reported separately.
    data = json.loads(read('decomp/recovered/source-data.json'))
    evidence = json.loads(read('decomp/experiments/source-data-79/proof.json'))
    emitted = evidence['emitted']
    source = f"decomp/recovered/{data['source_directory']}/{data['unit']}.pas"
    require(sha(read(source)) == emitted['source_sha256'], 'Source-data proof source changed')
    require(data['va'] == emitted['va'] and data['size'] == emitted['size'] == 4,
            'Source-data proof extent changed')
    lo, hi = offsets(data['va'], data['va'] + data['size'])
    require(lo == data['file_offset'] and blob[lo:hi].hex() == emitted['emitted_bytes'],
            'Source DATA does not match image')
    require(not any(owner_ids[lo:hi]) and not any(origin[lo:hi]), 'Source-data overlap')
    owners.append(dict(kind='source_owned_data', va=data['va'], size=4,
                       symbol=emitted['symbol'], source=source,
                       route='tools/recovery_data.py',
                       evidence='decomp/experiments/source-data-79/proof.json'))
    owner_ids[lo:hi] = array('I', [len(owners)-1]) * 4
    origin[lo:hi], available[lo:hi] = bytes([5])*4, bytes([3])*4

    source_storage = {}
    for experiment, adapter in storage_adapters(manifest, read):
        emitted = 0
        for item in adapter.owners(read, manifest, blob):
            lo, hi = offsets(item['va'], item['va'] + item['size'])
            require(lo == item['file_offset'] and not any(owner_ids[lo:hi])
                    and not any(origin[lo:hi]), 'Overlapping source-owned storage')
            owners.append(item)
            owner_ids[lo:hi] = array('I', [len(owners)-1]) * (hi-lo)
            origin[lo:hi], available[lo:hi] = bytes([5])*(hi-lo), bytes([3])*(hi-lo)
            emitted += hi-lo
        source_storage[experiment] = emitted
    mixed_data_bytes = sum(source_storage.values())

    origins, availability = Counter(origin), Counter(available)
    require(sum(origins.values()) == sum(availability.values()) == size, 'Whole-image accounting mismatch')
    proved = availability[1] + availability[2]
    require(proved == ledger['source']['full_proved_bytes'], 'Full source union mismatch')
    require(sum(owner['kind'] == 'installed_pascal' for owner in owners) == len(set(installed) & set(accepted)),
            'Installed body count mismatch')
    args.output.mkdir(parents=True, exist_ok=True)
    cross = Counter()
    count, cursor = 0, 0
    with (args.output / 'physical-ranges.csv').open('w', encoding='utf-8', newline='') as stream:
        writer = csv.writer(stream)
        writer.writerow(['file_start', 'file_end', 'bytes', 'va_start', 'section',
                         'physical_kind', 'build_origin', 'source_availability',
                         'system_hint', 'attribution_tier', 'owner_id'])
        for end in range(1, size + 1):
            if end < size and (kind[end], system[end], confidence[end], origin[end], available[end],
                              owner_ids[end], section_ids[end]) == (kind[cursor], system[cursor], confidence[cursor],
                              origin[cursor], available[cursor], owner_ids[cursor], section_ids[cursor]):
                continue
            length = end-cursor
            section = sections[section_ids[cursor]-1] if section_ids[cursor] else None
            va = section['va'] + cursor-section['raw_offset'] if section else None
            writer.writerow([hex(cursor), hex(end), length, hex(va) if va is not None else '',
                             section['name'] if section else 'headers_or_unmapped',
                             prior.KINDS[kind[cursor]], ORIGINS[origin[cursor]], AVAILABILITY[available[cursor]],
                             prior.SYSTEMS[system[cursor]], confidence[cursor], owner_ids[cursor]])
            cross[(prior.KINDS[kind[cursor]], ORIGINS[origin[cursor]], AVAILABILITY[available[cursor]])] += length
            cursor = end
            count += 1
    require(cursor == size and sum(cross.values()) == size, 'Output partition incomplete')
    inputs[Path(__file__).relative_to(ROOT).as_posix()] = sha(Path(__file__).read_bytes())
    report = dict(schema=1, actor='Niotid', binary_sha256=sha(blob), file_bytes=size,
                  status='complete_physical_accounting_partial_semantic_identification',
                  input_sha256=inputs, physical_ranges=count, sections=sections,
                  memory_only_bytes=base['memory_only_bytes'],
                  source_data_route=dict(command='tools/recovery_data.py', historical_proof_reused=True,
                                         fresh_build_executed=False, bytes=4+mixed_data_bytes, installed_routes=source_storage),
                  primary_metric=dict(name='file_bytes_generated_from_installed_pascal_and_source_data',
                                      numerator=availability[1]+availability[3], denominator=size,
                                      percentage=(availability[1]+availability[3])/size*100,
                                      meaning='File ownership coverage, not gameplay/subsystem readiness'),
                  legacy_mixed_source_bytes=availability[1]+mixed_data_bytes,
                  source_availability={AVAILABILITY[k]:v for k,v in sorted(availability.items())},
                  build_origin={ORIGINS[k]:v for k,v in sorted(origins.items())},
                  physical_classes={prior.KINDS[k]:v for k,v in sorted(Counter(kind).items())},
                  cross=[dict(physical_kind=k[0],build_origin=k[1],source_availability=k[2],bytes=v)
                         for k,v in sorted(cross.items())],
                  caveats=['Accounting every byte does not identify its semantics.',
                           'Retained ASM, DCU, heuristic strings and raw blobs earn no recovered Pascal credit.',
                           'The historical index is an evidence input, not the primary progress denominator.',
                           'Subsystem neighbourhood hints remain hypotheses, not proven ownership.',
                           'Four DATA bytes require the documented source-data route; legacy mixed retains them.'])
    dump(args.output / 'summary.json', report)
    dump(args.output / 'owners.json', owners)
    print(json.dumps(dict(passed=True, file_bytes=size, physical_ranges=count,
                         primary_metric=report['primary_metric'], source_availability=report['source_availability'])))


if __name__ == '__main__':
    main()
