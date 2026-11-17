"""Replay exported observation reports and comparisons without private snapshots.

Checks internal receipt consistency, not reviewer correctness or native proofs.
Raw command logs and remote snapshots were hash-checked at export and remain local.
"""
import json
from pathlib import Path
import tempfile

import study
from review import metrics


def main():
    data = study.load(study.relative(study.EXP / 'results.json'))
    plan_raw = (study.EXP / 'plan.json').read_bytes()
    reports = []
    with tempfile.TemporaryDirectory(prefix='investigation-audit-') as directory:
        root = Path(directory)
        for recorded in data['reports']:
            name = recorded['case'] + '-' + recorded['variant']
            rows = data['journal_receipts'][name]
            journal = root / (name + '.jsonl')
            journal.write_text(''.join(json.dumps(r) + '\n' for r in rows), encoding='utf-8')
            for event, key, raw in (
                ('start', 'plan', plan_raw),
                ('finish', 'decision', study.observe.encoded(recorded['decision'])),
                ('review', 'assessment', study.observe.encoded(recorded['assessment'])),
            ):
                ref = next(r for r in rows if r['event'] == event)[key]
                assert study.sha(raw) == ref['sha256'], (name, key)
                assert Path(ref['file']).name == ref['file']
                (root / ref['file']).write_bytes(raw)
            rebuilt = study.observe.report(journal, study.observe.read(journal))
            assert rebuilt == recorded, name
            assert rebuilt['inputs'] == data['input_hashes']
            assert rebuilt['source_credit'] == 0
            assert rebuilt['failed_commands'] == 0 and not rebuilt['pending_commands']
            assert rebuilt['assessment_counts'] == {'correct': 3}
            for row in rows:
                if row['event'] == 'tool-end':
                    path = '.local/investigation-study-20261117/' + row['output_file']
                    assert recorded['decision']['evidence_sha256'][path] == row['output_sha256']
            reports.append(rebuilt)
    assert len(reports) == 12
    assert [(r['case'], r['variant']) for r in reports if not r['clock_consistent']] == [('jpeg-03', 'old')]
    valid = [r for r in reports if r['case'] != 'jpeg-03']
    sensitivity = [r for r in valid if r['case'] not in ('jpeg-01', 'jpeg-06')]
    assert study.observe.compare(valid) == data['comparisons']['valid_pairs']
    assert study.observe.compare(sensitivity) == data['comparisons']['sensitivity']
    for label, rows in (
        ('all_output_and_calls', reports), ('valid_pairs', valid),
        ('sensitivity', sensitivity),
        ('without_overbroad_read', [r for r in reports if r['case'] != 'jpeg-01']),
    ):
        assert metrics(rows) == data['metrics'][label]
    try:
        study.observe.compare(reports)
    except ValueError:
        pass
    else:
        raise AssertionError('Clock-inconsistent full timing pool was accepted')
    print('12 report replays, input identities, output receipts, aggregates and clock exclusion verified.')


if __name__ == '__main__':
    main()
