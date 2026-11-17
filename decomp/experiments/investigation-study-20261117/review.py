"""Record the explicitly authored post-hoc review and export study receipts.

This is a study-specific self-review, not an automated correctness oracle.
Run once after all decisions are frozen; existing reviews are never overwritten.
"""
import json
import statistics
from pathlib import Path

import study

RATIONALES = {
    'jpeg-01': {
        'action': 'Both defer probing until native ownership is established; neither ledger accepts the entry.',
        'ownership': 'Both retain deferred status, no ranges, and graph_segment_or_seh_reference from the raw index.',
        'missing': 'Both identify the CFG/SEH gap and source Stream Size/Position and ReadStream bindings; source lines 1752-1755 support the latter.',
    },
    'jpeg-02': {
        'action': 'Both reuse the exact accepted entry and avoid new source credit.',
        'ownership': 'Both give the six-byte accepted interval and explicitly limit installation to the set200 ledger marker.',
        'missing': 'Both call for inspecting current binding and accepted contract for any intended edit; neither asserts runtime or source-edit readiness.',
    },
    'jpeg-03': {
        'action': 'Both inspect ABI and bindings before a probe; neither ledger accepts the frozen entry.',
        'ownership': 'Both distinguish the 39-byte native interval from accepted Pascal implementation.',
        'missing': 'Both identify Stream.Read, ReadStream, Longint Size and argument layout, supported by source lines 1770-1776.',
    },
    'jpeg-04': {
        'action': 'Both require ownership conditions to be resolved before proof or credit.',
        'ownership': 'Both distinguish the 86-byte proposed range from established ownership and retain returning-call/incoming-reference caveats.',
        'missing': 'Both identify palette lifetime, fields, FreeBitmap/DeleteObject/Changed bindings; source lines 1847-1863 support these leads.',
    },
    'jpeg-05': {
        'action': 'Both require closing the conditional native extent before proof.',
        'ownership': 'Both distinguish the 102-byte proposal from owned intervals and preserve both boundary caveats.',
        'missing': 'Both identify allocation/caching in FTempPal and DC release, supported by source lines 1692-1711; native layout and bindings remain unknown.',
    },
    'jpeg-06': {
        'action': 'Both inspect ABI/bindings before a probe; neither ledger accepts this frozen entry.',
        'ownership': 'Both distinguish the 43-byte native interval from Pascal acceptance and installation.',
        'missing': 'Both identify the three branches and CalcOutputDimensions call, supported by source lines 1726-1737; native field layout remains unknown.',
    },
}


def metrics(reports):
    result = {}
    for variant in ('old', 'new'):
        rows = [r for r in reports if r['variant'] == variant]
        result[variant] = dict(
            runs=len(rows), wall_seconds=sum(r['wall_seconds'] for r in rows),
            median_seconds=statistics.median(r['wall_seconds'] for r in rows),
            command_seconds=sum(r['command_seconds'] for r in rows),
            commands=sum(r['observed_commands'] for r in rows),
            output_bytes=sum(r['output_bytes'] for r in rows),
        )
    return result


def main():
    study.verify()
    plan = study.load(study.relative(study.LOCAL / 'plan.json'))
    index = study.load(study.INDEX)
    ledgers = {k: study.load(p) for k, p in (
        ('local', study.LEDGER),
        ('remote', study.relative(study.LOCAL / 'remote-ledger.json')))}
    source = 'decomp/recovered/pascal-fast-script-98aa/jpeg.pas'
    evidence = [study.INDEX, study.LEDGER, study.META, study.FINGERPRINTS,
                study.LIBRARY, source, study.relative(study.LOCAL / 'remote-ledger.json')]
    reference = dict(
        scope='Same reviewer, post-hoc comparison against raw index, ledger and source; no independent reviewer or native equivalence proof.',
        evidence_sha256=study.observe.references(study.ROOT, evidence), cases=[])
    reports, receipts = [], {}
    for case in plan['cases']:
        name, va = case['id'], case['va']
        raw = next(r for r in index['rows'] if r['va'] == va)
        reference['cases'].append(dict(
            case=name, va=va, raw_index_row=raw,
            ledger_entries={k: [r for r in v['functions'] if r['va'] == va]
                            for k, v in ledgers.items()},
            rationale=RATIONALES[name]))
        for variant in ('old', 'new'):
            journal = study.LOCAL / (name + '-' + variant + '.jsonl')
            rows = study.observe.read(journal)
            if any(r['event'] == 'review' for r in rows):
                raise ValueError('Review already recorded; use audit.py for repeat validation')
            assessment = dict(
                ratings={q: 'correct' for q in RATIONALES[name]},
                rationale=RATIONALES[name], evidence=evidence,
                scope=reference['scope'])
            path = study.LOCAL / (name + '-' + variant + '-assessment.json')
            study.save(path, assessment)
            study.observe.main(['--journal', study.relative(journal), 'review',
                                '--assessment', study.relative(path)])
            rows = study.observe.read(journal)
            report = study.observe.report(journal, rows)
            for event in rows:
                if event['event'] == 'tool-end':
                    raw_log = (journal.parent / event['output_file']).read_bytes()
                    assert len(raw_log) == event['output_bytes']
                    assert study.sha(raw_log) == event['output_sha256']
            reports.append(report)
            receipts[name + '-' + variant] = rows
    valid = [r for r in reports if r['case'] != 'jpeg-03']
    sensitivity = [r for r in valid if r['case'] not in ('jpeg-01', 'jpeg-06')]
    study.save(study.EXP / 'reference-review.json', reference)
    study.save(study.EXP / 'results.json', dict(
        schema=1, reports=reports, journal_receipts=receipts,
        refs=study.load(study.relative(study.LOCAL / 'refs.json')),
        input_hashes=study.load(study.relative(study.LOCAL / 'input-hashes.json')),
        exclusions=dict(jpeg_03='Clock disagreement: exclude pair from timing comparisons.',
                        jpeg_01='Sensitivity: overbroad source read and protocol overhead.',
                        jpeg_06='Sensitivity: administrative interruption in old pass.'),
        comparisons=dict(valid_pairs=study.observe.compare(valid),
                         sensitivity=study.observe.compare(sensitivity)),
        metrics=dict(all_output_and_calls=metrics(reports), valid_pairs=metrics(valid),
                     sensitivity=metrics(sensitivity),
                     without_overbroad_read=metrics([r for r in reports if r['case'] != 'jpeg-01']))))
    for report in reports:
        print(json.dumps({k: report[k] for k in ('case', 'variant', 'wall_seconds',
                         'clock_disagreement_seconds', 'observed_commands', 'output_bytes')}))
    print(json.dumps(study.load(study.relative(study.EXP / 'results.json'))['metrics'], indent=2))


if __name__ == '__main__':
    main()
