"""Compile ordered class declarations and compare both original action proofs."""
import copy
import importlib.util
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory
from time import perf_counter


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'tools'))
from recovery_declaration import emit


def run():
    if not __debug__:
        raise RuntimeError('Action proof checks require assertions')
    original = HERE.parent/'action-dispatch-20261117'
    loader = importlib.util.spec_from_file_location('archive_action_proof', original/'verify.py')
    v = importlib.util.module_from_spec(loader)
    loader.loader.exec_module(v)
    pins = v.read(original/'validation-inputs.json')
    def verify_pins():
        assert all(v.sha((ROOT/p).read_bytes()) == h for p,h in pins.items())
    verify_pins()
    frozen = v.read(original/'proof.json')
    declaration = v.read(HERE/'declarations.json')['TBasicAction']
    compiler = v.b.base.carrier_compile
    ordinary = compiler.compile_carrier
    results = {}
    for mode in ('original', 'ordered', 'explicit_padding', 'swapped_events'):
        shape = copy.deepcopy(declaration)
        members = shape['members']
        if mode == 'explicit_padding':
            members.insert(members.index('FOnChange: TNotifyEvent;'), dict(padding='Alignment34',bytes=4))
        if mode == 'swapped_events':
            a,b = (members.index(n+': TNotifyEvent;') for n in ('FOnExecute','FOnUpdate'))
            members[a],members[b] = members[b],members[a]
        observation = {}
        def compile_copy(project, settings):
            path = project/v.SHARED/'Classes.pas'
            raw = path.read_bytes()
            assert v.sha(raw) == frozen['sources'][v.SHARED+'/Classes.pas']
            if mode != 'original':
                pattern = rb'(?ms)^  TBasicAction = class\(TComponent\)\r?\n.*?^  end;'
                replacement = emit(shape).replace('\n', '\r\n').encode('ascii')
                raw,count = re.subn(pattern,lambda _:replacement,raw)
                assert count == 1
                path.write_bytes(raw)
            observation['actual_classes_pas_sha256'] = v.sha(raw)
            built = ordinary(project,settings)
            observation['compiled'] = True
            return built
        with TemporaryDirectory(dir=ROOT/'.local') as tmp:
            v.LOCAL = Path(tmp)
            start = perf_counter()
            compiler.compile_carrier = compile_copy
            try:
                report,native,manifest = v.produce()
                assert mode != 'swapped_events', 'Wrong event order passed'
                assert report['functions'] == frozen['functions'] and report['layout'] == frozen['layout']
                v.install(report,native,manifest,False)
                observation.update(proofs=len(report['functions']),bytes=report['full_native_bytes'],
                                   layout_sha256=v.sha(v.b.ENC(report['layout'])))
            except AssertionError as exc:
                tb = exc.__traceback__
                while tb.tb_next:
                    tb = tb.tb_next
                if mode != 'swapped_events' or tb.tb_frame.f_code.co_name != 'layout':
                    raise
                observation['refused_by'] = 'native and compiled layout comparison'
            finally:
                compiler.compile_carrier = ordinary
            observation['seconds'] = perf_counter()-start
        results[mode] = observation
    verify_pins()
    return results


if __name__ == '__main__':
    (HERE/'action-results.json').write_text(json.dumps(run(),indent=2)+'\n')
