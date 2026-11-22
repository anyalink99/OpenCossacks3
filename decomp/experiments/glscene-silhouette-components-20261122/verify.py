"""Verify fixed-slot GLScene connectivity bodies using admitted dependency proofs."""
import argparse
from pathlib import Path

ROOT = Path.cwd()
SOURCE = Path(__file__).resolve()
EXPERIMENT = 'glscene-silhouette-components-20261122'
PRIOR = ROOT / 'decomp/experiments/library-glscene-silhouette-clear-20261121'
LIFETIME = 'experiments/glscene-lifecycle-20261025/pass06/report.json'
VECTOR = 'experiments/fast-library-100/proof.json'
MESH = 'experiments/library-glscene-silhouette-clear-20261121/proof.json'


def configure():
    import importlib.util

    spec = importlib.util.spec_from_file_location('silhouette_components_verifier', PRIOR / 'verify.py')
    base = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(base)
    previous_inputs = base.inputs

    def input_hashes(selection, verifier):
        result = previous_inputs(selection)
        for path in (LIFETIME, VECTOR, MESH):
            result[path] = base.sha((base.D / path).read_bytes())
        result[verifier.relative_to(base.D).as_posix()] = base.sha(verifier.read_bytes())
        return result

    class Boundaries(base.Boundaries):
        def mesh_connectivity(self, spec, manifest, ledger, *mesh):
            super().mesh_connectivity(spec, manifest, ledger, *mesh)
            compiled, native = self.images
            admitted = {row['va']: row for row in ledger['functions']}

            def accepted_body(report, address, digest_key):
                proof = base.read(base.D / report)
                row, = (row for row in proof['functions'] if row['va'] == address)
                size = row['size']
                assert admitted[address]['ranges'] == [[address, address + size]]
                assert 'decomp/' + report in admitted[address]['proof_sources']
                raw = base.image_bytes(native, address, size)
                assert base.sha(raw) == row[digest_key]
                return row, raw

            target = 0x4F5720
            row, raw = accepted_body(MESH, target, 'native_sha256')
            start = self.mesh_owners[target]['compiled']
            code = base.image_bytes(compiled, start, row['size'])
            assert start == row['compiled_va'] and base.sha(code) == row['compiled_sha256']
            assert base.replay_link(code, start, compiled, target, row) == raw
            self.storage[start, target] = dict(kind='full_replay_of_admitted_mesh_getter',
                                               owner=self.mesh_owners[target], report=MESH)

            c_terms, n_terms = self.constructor()
            code_map = base.code_symbols(self.map_text, compiled, 'GLSilhouette', allow_methods=True)
            for address in (0x4C5CB4, 0x4C5CE8):
                row, native_bytes = accepted_body(LIFETIME, address, 'baseline_sha256')
                start, = self.named[row['symbol'].lower()]
                class_name = row['symbol'].split('.')[1]
                cv, = base.old.prior.base.meta.vmts(compiled, class_name)
                nv, = (item['vmt'] for item in self.classes['classes']
                       if item['name'] == class_name and
                       any(entry['offset'] == 12 and entry['address'] == address
                           for entry in item['virtual_methods']))
                for pe, table, entry, relocs in zip(self.images, (cv, nv), (start, address), self.relocs):
                    assert relocs.get(table - 76) == relocs.get(table + 12) == 3
                    assert base.old.prior.ptr(pe, table - 76) == table
                    assert base.old.prior.ptr(pe, table + 12) == entry
                assert base.old.prior.ptr(compiled, cv - 40) == base.old.prior.ptr(native, nv - 40)
                code, compiled_graph = base.old.ctor.constructor_body(
                    compiled, start, code_map[start]['upper_bound'], c_terms)
                raw, native_graph = base.old.ctor.constructor_body(
                    native, address, address + row['size'], n_terms)
                assert raw == native_bytes and len(code) == len(raw)
                layout = lambda field: (field.offset, field.width, field.kind)
                fields = tuple(base.address_fields(base.decode(data, at), at, pe)
                               for data, at, pe in zip((code, raw), (start, address), self.images))
                assert [layout(f) for f in fields[0]] == [layout(f) for f in fields[1]]
                assert len(fields[1]) == len(row['patches'])
                vector_names = {bound['native_va']: bound['symbol'].lower()
                                for bound in row['boundaries'] if bound['kind'] == 'native_callee'
                                and bound['symbol'].startswith('VectorLists.')}
                pairs = dict(zip(c_terms, n_terms))
                for left, right, frozen in zip(*fields, row['patches']):
                    assert layout(right) == (frozen['offset'], frozen['width'], frozen['kind'])
                    assert right.target == frozen['native_target']
                    if address <= right.target < address + len(raw):
                        continue
                    if left.target in pairs:
                        assert pairs[left.target] == right.target
                        continue
                    if right.target in vector_names:
                        label = vector_names[right.target]
                        assert self.named[label] == {left.target}
                        assert self.native['osw' + label] == {right.target}
                    else:
                        assert self.class_pair(left.target, right.target)
                    pairs[left.target] = right.target
                patches = base.prove_body(code, start, compiled, raw, address, native, pairs)
                link = dict(schema=1, native_va=address, compiled_va=start, size=len(raw),
                            compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
                            instruction_sizes=[op.size for op in base.decode(code, start)],
                            patches=patches, compiled_finally_handlers=[])
                assert base.replay_link(code, start, compiled, address, link) == raw
                self.storage[start, address] = dict(kind='full_replay_of_admitted_connectivity_constructor',
                    report=LIFETIME, link=link, compiled_graph=compiled_graph, native_graph=native_graph,
                    compiled_vmt=cv, native_vmt=nv)

            address = 0x4A96C4
            row, raw = accepted_body(VECTOR, address, 'native_sha256')
            start, = self.named['vectorlists.tbaselist.clear']
            set_count, = self.named['vectorlists.tbaselist.setcount']
            caller_bounds = base.code_symbols(self.map_text, compiled, 'VectorLists', allow_methods=True)
            code, _ = base.old.prior.managed.bounded(compiled, start, caller_bounds[start]['upper_bound'],
                                                    self.finally_at)
            assert raw[:11] == bytes.fromhex('538bd885db741833d28bc3')
            assert code[:11] == bytes.fromhex('538bd885db741233d28bc3')
            assert code[16:] == bytes.fromhex('33d28bc38b08ff511c5bc3')
            assert raw[16:] == bytes.fromhex('807b1900740933d28bc38b08ff51405bc3')
            compiled_call, = base.decode(code[11:16], start + 11)
            native_call, = base.decode(raw[11:16], address + 11)
            assert compiled_call.mnemonic == native_call.mnemonic == 'call'
            assert compiled_call.operands[0].imm == set_count
            assert native_call.operands[0].imm == 0x4A95B4
            assert admitted[0x4A95B4]['ranges'] == [[0x4A95B4, 0x4A95B4 + 72]]
            assert any(patch['native_target'] == 0x4A95B4 and patch['evidence'] == 'pinned_symbol_binding'
                       for patch in row['patches'])
            self.storage[start, address] = dict(kind='admitted_vector_list_clear_with_native_capacity_policy',
                                               report=VECTOR, count_target=0x4A95B4, compiled_size=len(code),
                                               native_size=len(raw), native_sha256=base.sha(raw))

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
