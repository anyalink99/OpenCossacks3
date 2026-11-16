"""Check this audit's evidence and physical partition; never build the game."""
from pathlib import Path
from collections import Counter
import argparse
import csv
import hashlib
import json
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = 'b61c80faf730cb66ab979465e9a32f7aeb0764af'
PREFIX = HERE.relative_to(ROOT).as_posix() + '/'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def load(path):
    return json.loads(path.read_bytes())


def sha(data):
    return hashlib.sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--reference-exe', type=Path, default=ROOT/'decomp/game/cossacks.exe')
    args = parser.parse_args()
    blob = args.reference_exe.read_bytes()
    physical = load(HERE/'physical/report/summary.json')
    owners = load(HERE/'physical/report/owners.json')
    source = load(HERE/'sources/summary.json')
    entries = load(HERE/'entries/summary.json')
    bounds = load(HERE/'boundaries/report.json')
    proposal = load(HERE/'boundaries/index-extension-proposal.json')
    ledger = load(ROOT/'recovery/accepted.json')
    require(sha(blob) == physical['binary_sha256'] == ledger['binary_sha256'], 'Reference EXE changed')
    require(len(blob) == physical['file_bytes'] == 5768048, 'File size changed')

    # This audit may add only its own files and update narrative documentation.
    # All previous sources, checkers, proofs, manifests and the index stay exact.
    changes = subprocess.check_output(['git', 'diff', '--name-only', BASE, 'HEAD'], cwd=ROOT).decode().splitlines()
    docs = {'AGENTS.md', 'README.md', 'PROGRESS.md', 'DEVELOPMENT_DIRECTION.md', 'docs/RECOVERY_HISTORY.md'}
    require(all(p.startswith(PREFIX) or p in docs for p in changes), 'Build or historical evidence changed')

    def pinned(paths):
        for path, expected in paths.items():
            actual = blob if path == 'decomp/game/cossacks.exe' else (ROOT/path).read_bytes()
            require(sha(actual) == expected, 'Stale input: ' + path)

    pinned(physical['input_sha256'])
    pinned(source['input_sha256'])
    names = dict(idr='derived/cossacks_idr.map', index='decomp/reference/native_ranges.json',
                 ledger='recovery/accepted.json', metadata='decomp/reference/delphi_metadata.json',
                 links='decomp/reference/metadata_links.json', pe='decomp/reference/pe_inventory.json',
                 claims=PREFIX+'entries/active-claims.json', exe='decomp/game/cossacks.exe',
                 graph='decomp/toolchain/c3/graph_link.py', address='decomp/toolchain/c3/address_link.py',
                 seh='decomp/toolchain/c3/recovery_seh.py', script=PREFIX+'boundaries/audit.py',
                 survey=PREFIX+'boundaries/network-survey.json')
    pinned({names[k]: v for k, v in entries['inputs_sha256'].items()})
    pinned({names[k]: v for k, v in bounds['input_sha256'].items()})
    require(proposal['input_sha256'] == bounds['input_sha256'], 'Stale boundary proposal')
    for name, expected in bounds['accepted_proof_source_sha256'].items():
        path = ROOT/name.split(':', 1)[0]
        if not path.is_file():
            path = ROOT/'decomp'/name.split(':', 1)[0]
        require(sha(path.read_bytes()) == expected, 'Accepted proof changed: ' + name)

    origins, available, kinds, cross, owner_sizes = (Counter() for _ in range(5))
    cursor = rows = 0
    with (HERE/'physical/report/physical-ranges.csv').open(encoding='utf-8', newline='') as stream:
        for row in csv.DictReader(stream):
            lo, hi, length = int(row['file_start'], 16), int(row['file_end'], 16), int(row['bytes'])
            require(lo == cursor < hi <= len(blob) and hi-lo == length, 'Physical gap/overlap')
            require(0 <= int(row['owner_id']) < len(owners), 'Invalid owner ID')
            origins[row['build_origin']] += length
            available[row['source_availability']] += length
            kinds[row['physical_kind']] += length
            cross[(row['physical_kind'], row['build_origin'], row['source_availability'])] += length
            owner_sizes[int(row['owner_id'])] += length
            cursor, rows = hi, rows+1
    require(cursor == len(blob) and rows == physical['physical_ranges'], 'Incomplete partition')
    require(dict(origins) == physical['build_origin'], 'Build-origin totals differ')
    require(dict(available) == physical['source_availability'], 'Source-availability totals differ')
    require(dict(kinds) == physical['physical_classes'], 'Semantic totals differ')
    require(cross == Counter({(r['physical_kind'], r['build_origin'], r['source_availability']): r['bytes']
                             for r in physical['cross']}), 'Cross-table differs')

    def native(lo, hi):
        for sec in physical['sections']:
            if sec['va'] <= lo < hi <= sec['va'] + sec['raw_size']:
                start = sec['raw_offset'] + lo-sec['va']
                return blob[start:start+hi-lo]
        raise ValueError('Native interval is not file-backed')

    for i, owner in enumerate(owners[1:], 1):
        length = owner.get('size') or sum(b-a for a, b in owner['ranges'])
        require(owner_sizes[i] == length, 'Owner partition differs')
        if 'baseline_sha256' in owner:
            require(sha(native(owner['va'], owner['va']+length)) == owner['baseline_sha256'], 'Owner bytes differ')
    metric = physical['primary_metric']
    require(metric['numerator'] == available['installed_pascal'] + available['source_owned_data'] == 1076974,
            'Wrong primary metric')
    require(metric['denominator'] == len(blob), 'Wrong denominator')
    require(abs(metric['percentage'] - metric['numerator']/len(blob)*100) < 1e-12, 'Wrong percentage')
    require(available['installed_pascal'] + available['proved_pascal_not_installed'] == ledger['source']['full_proved_bytes'],
            'Accepted source union differs')
    require(source['installed_accepted_bodies'] == sum(o['kind'] == 'installed_pascal' for o in owners), 'Body counts differ')
    require(source['source_ledger'] == ledger['source'], 'Source ledger snapshot differs')

    entry_report = load(HERE/'entries/entries.json')
    require(entry_report['summary'] == entries, 'Entry summaries differ')
    observed = entry_report['records']
    require(len(observed) == entries['records'], 'Entry record count differs')
    require(Counter(r['classification'] for r in observed) == entries['classifications'], 'Entry class count differs')
    statuses = Counter(r['status'] for r in bounds['candidates'])
    require(statuses == bounds['candidate_status_counts'], 'Boundary counts differ')
    require(sum(r['outside_bytes'] for r in bounds['accepted_outside']['entries']) == ledger['source']['outside_index_bytes'],
            'Accepted outside intervals differ')
    candidates = {r['root_va']: r for r in bounds['candidates']}
    for row in proposal['new_native_candidates']:
        original = candidates[row['root_va']]
        cfg = original['candidate_cfg']
        require(row['range'] == cfg['range'] and row['status'] == original['status'], 'Proposal differs')
        code = native(*cfg['range'])
        require(code.hex() == cfg['code_hex'] and sha(code) == cfg['sha256'], 'Candidate bytes differ')
        require(not original.get('candidate_extent_conflicts'), 'Conflicting candidate promoted')

    checkpoint = load(HERE/'checkpoint/source-baseline.json')
    receipt = load(HERE/'checkpoint/source-validation-receipt.json')
    require(receipt['head'] == BASE and all(c['exit_code'] == 0 for c in receipt['commands']), 'Wrong reused checkpoint')
    require(checkpoint['whole_file_byte_exact'] and checkpoint['sha256'] == sha(blob)
            and checkpoint['size'] == len(blob), 'Wrong baseline evidence')
    print(json.dumps(dict(passed=True, file_bytes=len(blob), physical_ranges=rows,
                          source_bytes=metric['numerator'], candidate_status_counts=statuses,
                          unchanged_build_inputs_since=BASE, fresh_game_build=False)))


if __name__ == '__main__':
    main()
