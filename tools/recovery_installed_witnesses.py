"""Find and replay accepted VCL operand witnesses within one pinned Git revision."""

from collections import defaultdict
from contextlib import ExitStack
import json
from pathlib import PurePosixPath
import re
import subprocess

import project_manifest as manifest
from recovery_supplemental_idr import GitMapReader


class InstalledWitnesses:
    def __init__(self, root, revision, binary_sha256, compiler_config, source_pins):
        self.root = root
        self.revision = subprocess.check_output(
            ['git', 'rev-parse', '--verify', '--end-of-options', revision+'^{commit}'], cwd=root, text=True).strip()
        self.binary = binary_sha256
        self.compiler_config = compiler_config
        self.source_pins = source_pins
        self.blobs = {}
        self.layers = None
        self.stats = dict(blob_reads=0, parsed_blobs=0, requested_pairs=0, indexed_pairs=0, donor_replays=0)

    def read(self, reader, path, expected=None):
        if path not in self.blobs:
            rel = PurePosixPath(path)
            manifest.require(rel.as_posix() == path and not rel.is_absolute() and '..' not in rel.parts,
                             'Unsafe Git witness path')
            raw = reader(self.root/path)
            self.blobs[path] = manifest.sha(raw), json.loads(raw)
            self.stats['blob_reads'] += 1
            self.stats['parsed_blobs'] += 1
        digest, value = self.blobs[path]
        manifest.require(expected is None or digest == expected, 'Witness blob hash differs: '+path)
        return value

    def load(self):
        prefix = 'decomp/recovered/'
        with ExitStack() as resources:
            reader = GitMapReader(self.root, resources, self.revision)
            ledger = self.read(reader, 'recovery/accepted.json')
            manifest.require(ledger['binary_sha256'] == self.binary, 'Witness ledger targets another image')
            index = self.read(reader, prefix+manifest.INDEX)
            manifest.require(index['format'] == manifest.FORMAT, 'Unsupported witness manifest')
            layers = []
            for ordinal, ref in enumerate(index['pascal_layers'], 1):
                name = ref['path']
                if not re.fullmatch(r'project-manifest/layers/[a-zA-Z0-9_.-]+-pascal-vcl-142\.json', name):
                    continue
                layers.append((prefix+name, ordinal, self.read(reader, prefix+name, ref['sha256'])))
            seeds = [layer for _, _, layer in layers if layer['module'] == 'official-vcl-142']
            manifest.require(len(seeds) == 1, 'Missing unique VCL witness carrier recipe')
            seed = seeds[0]
            for key in ('compiler', 'library_directory', 'compiler_sha256', *manifest.SHARED):
                value = seed[key]
                if key in manifest.SHARED:
                    name = value['path']
                    manifest.require(re.fullmatch(r'project-manifest/shared/[a-zA-Z0-9_.-]+\.json', name),
                                     'Unsafe shared witness input')
                    value = self.read(reader, prefix+name, value['sha256'])
                manifest.require(value == self.compiler_config[key], 'Witness compiler recipe differs: '+key)
            sources = {row['path']: row['sha256'] for row in seed['sources']}
            manifest.require(sources == self.source_pins, 'Witness sources differ from carrier receipts')
        self.owners = {row['va']: row for row in ledger['functions']}

        def recipe(layer):
            return {k: v for k, v in layer.items() if k not in ('module', 'claim', 'functions')}

        identity = recipe(seed)
        self.layers = [(path, f'recovered/project.json:set{ordinal}', layer['functions'])
                       for path, ordinal, layer in layers if recipe(layer) == identity]

    def find(self, images, mapped, wanted, exclude=()):
        from address_link import image_bytes, replay_link, sha

        wanted = set(wanted)
        if not wanted:
            return []
        if self.layers is None:
            self.load()
        self.stats['requested_pairs'] += len(wanted)
        excluded = set(exclude)
        index = defaultdict(list)
        donors = {}
        for path, receipt, functions in self.layers:
            for i, row in enumerate(functions):
                owner = self.owners.get(row['va'])
                if not owner or receipt not in owner['proof_sources'] or row['va'] in excluded:
                    continue
                for j, patch in enumerate(row.get('link_proof', {}).get('patches', ())):
                    pair = patch['compiled_target'], patch['native_target']
                    if pair in wanted and patch['evidence'] == 'pinned_symbol_binding':
                        key = path, i
                        donors[key] = row
                        index[pair].append((key, j))
        self.stats['indexed_pairs'] += len(index)
        checked = {}
        output = []
        compiled, native = images
        for pair in sorted(index):
            for (path, i), j in index[pair]:
                if (path, i) not in checked:
                    row = donors[path, i]
                    proof = row['link_proof']
                    at, va, size = proof['compiled_va'], row['va'], row['size']
                    owner = self.owners[va]
                    manifest.require(owner['ranges'] == [[va, va+size]] and proof['native_va'] == va
                                     and proof['size'] == size, 'Witness ownership differs')
                    valid = False
                    if mapped.get((1, row['map_symbol'].casefold())) == {at}:
                        left = image_bytes(compiled, at, size)
                        if sha(left) == proof['compiled_sha256']:
                            right = image_bytes(native, va, size)
                            manifest.require(sha(right) == row['baseline_sha256'] == proof['native_sha256'],
                                             'Witness native bytes differ')
                            self.stats['donor_replays'] += 1
                            valid = replay_link(left, at, compiled, va, proof) == right
                            manifest.require(valid, 'Installed witness replay differs')
                    checked[path, i] = valid
                if checked[path, i]:
                    output.append((*pair, f'{self.revision}:{path}#/functions/{i}/link_proof/patches/{j}'))
                    break
        return output
