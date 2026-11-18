"""Three isolated Delphi builds of the accepted dispatch pair; retain the reports under .local."""
import importlib.util
import json
from pathlib import Path
import shutil
import sys
from uuid import uuid4

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest
import recovery_knowledge as knowledge


def main():
    verifier_path = ROOT / 'decomp/experiments/action-dispatch-20261117/verify.py'
    spec = importlib.util.spec_from_file_location('dispatch_fixture', verifier_path)
    dispatch = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(dispatch)
    project = ROOT / 'decomp/recovered'
    proof = dispatch.read(verifier_path.with_name('proof.json'))
    source = project / dispatch.SHARED / 'Classes.pas'
    original = source.read_bytes()
    assert dispatch.sha(original) == proof['sources'][dispatch.SHARED + '/Classes.pas']
    native_bytes = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    assert dispatch.sha(native_bytes) == proof['pins']['binary_sha256']
    compiler = dispatch.b.base.carrier_compile
    native = compiler.load_pe(native_bytes)
    cfg = dispatch.b.settings(project_manifest.load(project))
    cfg.update(source_directory=dispatch.UNIT, entry_point='ActionDispatch.dpr', output_image='ActionDispatch.dll')
    start = original.index(b'function TBasicAction.Execute: Boolean;')
    end = original.index(b'function TBasicAction.Update: Boolean;', start)
    body = original[start:end]
    assert body.count(b'FOnExecute') == 2
    variants = {'original': body, 'parentheses': body.replace(b'Assigned(FOnExecute)', b'(Assigned(FOnExecute))'),
                'wrong_event': body.replace(b'FOnExecute', b'FOnUpdate')}
    assert len(set(variants.values())) == 3
    output = ROOT / '.local/recovery-knowledge' / uuid4().hex
    reports = []
    for label, replacement in variants.items():
        out = output / label
        for unit in (dispatch.UNIT, dispatch.SHARED):
            shutil.copytree(project / unit, out / unit, ignore=shutil.ignore_patterns('build', '__pycache__'))
        changed = out / dispatch.SHARED / source.name
        changed.write_bytes(original[:start] + replacement + original[end:])
        carrier = compiler.compile_carrier(out, cfg)
        mapping = (out / dispatch.UNIT / 'build/ActionDispatch.map').read_text()
        symbols = dispatch.code_symbols(mapping, carrier, 'Classes', allow_methods=True)
        names = {r['symbol']: r['address'] for r in dispatch.b.base.b.b.b.map_entries(mapping, carrier)}
        dispatch.layout(carrier, native, names)
        result = dict(functions=[], deferred=[], pins=proof['pins'],
                      compiler_context=dict(profile=cfg['compiler_profile'], compiler_sha256=cfg['compiler_sha256']),
                      sources={p: dispatch.sha((out / p).read_bytes()) for p in proof['sources']})
        for old in proof['functions']:
            va, symbol = old['va'], old['symbol']
            at = names[symbol]
            code, graph = dispatch.b.prior.managed.bounded(carrier, at, symbols[at]['upper_bound'], names['System.@HandleFinally'])
            expected = dispatch.image_bytes(native, va, old['size'])
            assert dispatch.sha(expected) == old['native_sha256']
            row = dict(va=va, compiled_va=at, symbol=symbol, graph=graph, native_graph=old['native_graph'],
                       code=code.hex(), native=expected.hex())
            try:
                row['patches'] = dispatch.prove_body(code, at, carrier, expected, va, native, {})
            except ValueError as exc:
                row['error'] = str(exc)
                result['deferred'].append(row)
            else:
                result['functions'].append(row)
        failed = [r['symbol'] for r in result['deferred']]
        assert failed == (['Classes.TBasicAction.Execute'] if label == 'wrong_event' else []), failed
        report = out / 'report.json'
        report.write_text(json.dumps(result), encoding='utf-8')
        reports.append(report.relative_to(ROOT).as_posix())
    bank = knowledge.Knowledge(ROOT, reports)
    execute = dispatch.TARGETS[0][0]
    equivalent = next(group for group in bank.equivalents() if group['va'] == execute and
                      all(any(r['record'].startswith(p + '#') for r in group['records']) for p in reports[:2]))
    diag = knowledge.diagnose(ROOT, reports[-1], execute, bank.bank)
    assert diag['original']['error'] == 'non_address_bytes_differ'
    assert any('displacements' in lesson['inspect'] for lesson in diag['lessons']), diag.get('first_difference')
    portable = knowledge.pack_draft(ROOT, reports[-1], execute, str(Path(reports[-1]).parent.as_posix()),
                                    verifier_path.relative_to(ROOT).as_posix(), 'Inspect the callback Code/Data offsets',
                                    (output / 'portable').relative_to(ROOT).as_posix(), bank.target, ['dispatch.callback-layout'])
    restored = knowledge.Knowledge(ROOT, drafts=[portable])
    assert restored.facts['dispatch.callback-layout'] == {execute}
    assert len(restored.drafts[execute][0]['inputs']) == len(proof['sources']) + 1
    assert source.read_bytes() == original
    print(json.dumps(dict(compilations=3, checked_bodies=6, expected_refusals=1, reports=reports, portable=portable,
                          equivalent_execute=equivalent['fingerprint'], first_difference=diag['first_difference']['kind'],
                          lesson=diag['lessons'][0], source_credit=0), indent=2))


if __name__ == '__main__':
    main()
