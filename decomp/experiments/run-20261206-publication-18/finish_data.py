"""Close this route's four source-data claims after verifying their owners in remote main."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ROUTE = HERE.relative_to(ROOT).as_posix()
sys.path.insert(0, str(ROOT / 'tools'))
from project_manifest import load_git
from recovery_batch_targets import merge_ranges
from recovery_coordination import Repository, Refusal, now


def finish(repo, identities):
    def apply(state, base, accepted):
        def read(path):
            return subprocess.check_output(['git', 'cat-file', 'blob', base + ':' + path], cwd=repo.root)

        pins = json.loads(read(ROUTE + '/inputs-sha256.json'))
        for path, digest in pins.items():
            if hashlib.sha256(read(path)).hexdigest() != digest or hashlib.sha256((ROOT / path).read_bytes()).hexdigest() != digest:
                raise Refusal('proof_pin_mismatch', path)
        manifest = load_git(repo.root, base)
        native = read('decomp/recovered/build/cossacks.exe')
        if hashlib.sha256(native).hexdigest() != accepted['binary_sha256']:
            raise Refusal('wrong_native_image', base)
        proofs = {}
        for name in reversed(json.loads(read(ROUTE + '/batch.json'))['data_overlays']):
            package = 'decomp/experiments/' + name
            path = package + '/physical.py'
            if path not in pins:
                raise Refusal('proof_missing', path)
            spec = importlib.util.spec_from_file_location('_finish_' + name, ROOT / path)
            adapter = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(adapter)
            owners = list(adapter.owners(read, manifest, native))
            spans = merge_ranges((r['va'], r['va'] + r['size']) for r in owners)
            if sum(b - a for a, b in spans) != json.loads(read(package + '/proof.json'))['physical_bytes']:
                raise Refusal('proof_missing', package)
            proofs[package + '/proof.json'] = spans
            manifest = adapter.prior_manifest(read, manifest)
        matched = set()
        for identity in identities:
            row, = [r for r in state['claims'] if r['id'] == identity]
            repo.owner(row, identity)
            if row['status'] != 'active' or row.get('scan_batches'):
                raise Refusal('inactive_or_running_claim', identity)
            claimed = merge_ranges(s for t in row['targets'] for s in t['ranges'])
            candidates = [p for p, spans in proofs.items() if spans == claimed and p not in matched]
            if len(candidates) != 1 or not claimed:
                raise Refusal('proof_missing', identity)
            proof, = candidates
            matched.add(proof)
            row.update(status='completed', renewed_at=now(), finished_at=now(),
                       accepted_main=base, data_proof=proof, reason='Verified physical data intervals accepted in main')
        if matched != set(proofs):
            raise Refusal('incomplete_package_set', 'Expected all four published data packages')
        return dict(claims=identities, accepted_main=base)

    return repo.mutate(apply, 'Finish verified route 18 data claims')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--claim', required=True, action='append')
    print(json.dumps(finish(Repository(ROOT), parser.parse_args().claim)))
