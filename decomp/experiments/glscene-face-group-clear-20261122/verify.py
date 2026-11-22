"""Verify GLScene face-group clearing through its admitted inherited method."""
import argparse
import importlib.util
from pathlib import Path


ROOT = Path.cwd()
SOURCE = Path(__file__).resolve()
EXPERIMENT = 'glscene-face-group-clear-20261122'
COMPONENTS = ROOT / 'decomp/experiments/glscene-silhouette-components-20261122/verify.py'
CLEAR_REPORT = 'experiments/glscene-scene-batch-20261025/pass08/report.json'


def configure():
    spec = importlib.util.spec_from_file_location('installed_components_verifier', COMPONENTS)
    components = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(components)
    base = components.configure()
    previous_inputs = base.inputs

    def input_hashes(selection, verifier):
        result = previous_inputs(selection)
        result[CLEAR_REPORT] = base.sha((base.D / CLEAR_REPORT).read_bytes())
        result[verifier.relative_to(base.D).as_posix()] = base.sha(verifier.read_bytes())
        return result

    class Boundaries(base.Boundaries):
        def mesh_connectivity(self, spec, manifest, ledger, *mesh):
            super().mesh_connectivity(spec, manifest, ledger, *mesh)
            compiled, native = self.images
            address = 0x4C5DF4
            target, = (row for row in ledger['functions'] if row['va'] == address)
            prior, = (row for row in base.read(base.D / CLEAR_REPORT)['functions'] if row['va'] == address)
            size = prior['size']
            assert target['ranges'] == [[address, address + size]]
            assert 'decomp/' + CLEAR_REPORT in target['proof_sources']
            assert prior['status'] == 'address_resolved_exact'
            raw = base.image_bytes(native, address, size)
            assert base.sha(raw) == prior['baseline_sha256']
            start, = self.named[prior['symbol'].lower()]
            bounds = base.code_symbols(self.map_text, compiled, 'GLSilhouette', allow_methods=True)
            code, compiled_graph = base.old.prior.managed.bounded(
                compiled, start, bounds[start]['upper_bound'], self.finally_at)
            _, native_graph = base.old.prior.managed.bounded(
                native, address, address + size, base.FINALLY)
            assert len(code) == size
            clear, = self.named['vectorlists.tbaselist.clear']
            count_target = 0x4A96C4
            assert self.storage[clear, count_target]['kind'] == 'admitted_vector_list_clear_with_native_capacity_policy'
            patches = base.prove_body(code, start, compiled, raw, address, native, {clear: count_target})
            keys = ('offset', 'width', 'kind', 'native_target', 'evidence')
            assert [tuple(row[key] for key in keys) for row in patches] == [
                tuple(row[key] for key in keys) for row in prior['patches']]
            link = dict(schema=1, native_va=address, compiled_va=start, size=size,
                        compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
                        instruction_sizes=[op.size for op in base.decode(code, start)],
                        patches=patches, compiled_finally_handlers=[])
            assert base.replay_link(code, start, compiled, address, link) == raw
            self.storage[start, address] = dict(kind='complete_replay_of_admitted_connectivity_clear',
                report=CLEAR_REPORT, link=link, native_graph=native_graph, compiled_graph=compiled_graph)

    base.Boundaries = Boundaries
    base.VERIFIER = SOURCE.read_bytes()
    base.inputs = lambda selection: input_hashes(selection, SOURCE)
    base.inputs_after_install = lambda verifier, selection: input_hashes(selection, verifier)
    return base


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--plan')
    parser.add_argument('--claims')
    parser.add_argument('--events')
    parser.add_argument('--resume-archive')
    parser.add_argument('--proof-only')
    args = parser.parse_args()
    configure().run(EXPERIMENT, args)
