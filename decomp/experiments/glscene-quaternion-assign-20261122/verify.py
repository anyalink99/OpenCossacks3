"""Verify and install GLScene's quaternion-list assignment override."""
import argparse
import importlib.util
from pathlib import Path


ROOT = Path.cwd()
SOURCE = Path(__file__).resolve()
EXPERIMENT = 'glscene-quaternion-assign-20261122'
PRIOR = ROOT / 'decomp/experiments/library-glscene-silhouette-clear-20261121/verify.py'
ASSIGN = 'experiments/geometry-math-56/proof.json'
CLEAR = 'experiments/fast-library-100/proof.json'
CAPACITY = 'experiments/glscene-scene-batch-20261025/pass08/report.json'


def prepare():
    spec = importlib.util.spec_from_file_location('quaternion_assignment', PRIOR)
    base = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(base)
    original_inputs = base.inputs

    def inputs(selection, verifier):
        pins = original_inputs(selection)
        for report in (ASSIGN, CLEAR, CAPACITY):
            pins[report] = base.sha((base.D / report).read_bytes())
        pins[verifier.relative_to(base.D).as_posix()] = base.sha(verifier.read_bytes())
        return pins

    class Boundaries(base.Boundaries):
        def retarget_donors(self, paths, needed, ledger):
            super().retarget_donors(paths, needed, ledger)
            compiled, native = self.images
            owners = {row['va']: row for row in ledger['functions']}

            def frozen(report, address, digest_key):
                row, = [row for row in base.read(base.D / report)['functions'] if row['va'] == address]
                assert owners[address]['ranges'] == [[address, address + row['size']]]
                assert 'decomp/' + report in owners[address]['proof_sources']
                raw = base.image_bytes(native, address, row['size'])
                assert base.sha(raw) == row[digest_key]
                return row, raw

            def slot(pe, table, offset):
                assert base.relocation_types(pe).get(table + offset) == 3
                return base.old.prior.ptr(pe, table + offset)

            def body_at(image, address, size):
                instructions = base.decode(base.image_bytes(image, address, size), address)
                fields = base.address_fields(instructions, address, image)
                base.closed_cfg(instructions, address, fields)
                return instructions, fields

            owner_address = 0x4A94CC
            assign, raw = frozen(ASSIGN, owner_address, 'native_sha256')
            compiled_assign, = self.named['vectorlists.tbaselist.assign']
            assert (compiled_assign, owner_address) in needed
            (cv,), (nv,) = (base.old.prior.base.meta.vmts(pe, 'TBaseList') for pe in self.images)
            assert slot(compiled, cv, -76) == cv and slot(native, nv, -76) == nv
            assert base.old.prior.ptr(compiled, cv - 40) == base.old.prior.ptr(native, nv - 40) == 36
            assert slot(compiled, cv, 8) == compiled_assign and slot(native, nv, 8) == owner_address
            native_capacity = slot(native, nv, 0x40)
            compiled_capacity, = self.named['vectorlists.tbaselist.setcapacity']
            assert slot(compiled, cv, 0x1C) == compiled_capacity
            capacity, _ = frozen(CAPACITY, native_capacity, 'baseline_sha256')
            assert capacity['symbol'].casefold() == 'vectorlists.tbaselist.setcapacity'
            code = base.image_bytes(compiled, compiled_assign, len(raw))
            assert code[33:36] == bytes.fromhex('ff511c') and raw[33:36] == bytes.fromhex('ff5140')
            ci, cf = body_at(compiled, compiled_assign, len(raw))
            ni, nf = body_at(native, owner_address, len(raw))
            assert [ins.size for ins in ci] == [ins.size for ins in ni] == assign['instruction_sizes']
            fields = lambda ops: [(op.offset, op.width, op.kind) for op in ops]
            assert fields(cf) == fields(nf)
            native_fields = [(op.offset, op.width, op.kind, op.target) for op in nf]
            assert native_fields == [(op['offset'], op['width'], op['kind'], op['native_target'])
                                     for op in assign['patches']]
            assert cf[0].target == cv - 76 and nf[0].target == nv - 76
            assert self.named['system.@isclass'] == {cf[1].target}
            assert self.native['system.@isclass'] == {nf[1].target} == {0x40470C}
            assert cf[-1].target in self.named['persistentclasses.tpersistentobject.assign']
            assert self.native['oswpersistentclasses.tpersistentobject.assign'] == {nf[-1].target}
            for pe, table, parent_call in zip(self.images, (cv, nv), (cf[-1], nf[-1])):
                parent_cell = slot(pe, table, -36)
                parent = slot(pe, parent_cell, 0)
                assert slot(pe, parent, 8) == parent_call.target
            for left, right in zip(cf[2:4], nf[2:4]):
                assert left.target - compiled_assign == right.target - owner_address
            normalized = [bytearray(code), bytearray(raw)]
            for data, slot_byte in zip(normalized, (0x1C, 0x40)):
                assert data[35] == slot_byte
                data[35] = 0
                for operand in cf:
                    data[operand.offset:operand.offset + operand.width] = bytes(operand.width)
            assert normalized[0] == normalized[1]
            self.storage[compiled_assign, owner_address] = dict(
                kind='admitted_ancestor_assign_with_paired_capacity_slot',
                assign_report=ASSIGN, capacity_report=CAPACITY, compiled_vmt=cv, native_vmt=nv,
                compiled_capacity=compiled_capacity, native_capacity=native_capacity,
                compiled_slot=0x1C, native_slot=0x40, compiled_sha256=base.sha(code),
                native_sha256=base.sha(raw))

            clear_va = 0x4A96C4
            clear, native_clear = frozen(CLEAR, clear_va, 'native_sha256')
            compiled_clear, = self.named['vectorlists.tbaselist.clear']
            assert (compiled_clear, clear_va) in needed
            local_clear = base.image_bytes(compiled, compiled_clear, 27)
            assert local_clear[:11] == bytes.fromhex('538bd885db741233d28bc3')
            assert native_clear[:11] == bytes.fromhex('538bd885db741833d28bc3')
            assert local_clear[16:] == bytes.fromhex('33d28bc38b08ff511c5bc3')
            assert native_clear[16:] == bytes.fromhex('807b1900740933d28bc38b08ff51405bc3')
            for pe, raw_clear, entry, count in zip(self.images, (local_clear, native_clear),
                    (compiled_clear, clear_va), (next(iter(self.named['vectorlists.tbaselist.setcount'])), 0x4A95B4)):
                branch, = base.decode(raw_clear[11:16], entry+11)
                assert branch.mnemonic == 'call' and branch.operands[0].imm == count
                body_at(pe, entry, len(raw_clear))
            assert owners[0x4A95B4]['ranges'] == [[0x4A95B4, 0x4A95FC]]
            assert any(row['native_target'] == 0x4A95B4 and row['evidence'] == 'pinned_symbol_binding'
                       for row in clear['patches'])
            self.storage[compiled_clear, clear_va] = dict(kind='admitted_list_clear_with_native_capacity_policy',
                clear_report=CLEAR, count_target=0x4A95B4, native_sha256=base.sha(native_clear))

    base.Boundaries = Boundaries
    base.VERIFIER = SOURCE.read_bytes()
    base.inputs = lambda selection: inputs(selection, SOURCE)
    base.inputs_after_install = lambda verifier, selection: inputs(selection, verifier)
    return base


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--plan')
    parser.add_argument('--events')
    parser.add_argument('--resume-archive')
    parser.add_argument('--proof-only')
    args = parser.parse_args()
    args.claims = None
    prepare().run(EXPERIMENT, args)
