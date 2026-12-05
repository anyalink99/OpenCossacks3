"""Route 17: generated route files, their rules on routes 14-16, the build entry and its cache context, revisions,
absorptions, the data check's views.

    python decomp/experiments/run-20261205-publication-17/test_route.py

RouteFilesTests fail when HEAD moved after prepare.py wrote the route files: rerun prepare.py (and commit) then.
"""
from copy import deepcopy
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import types
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ROUTE13 = HERE.parent / 'run-20261130-publication-13'
ROUTE14 = HERE.parent / 'run-20261201-publication-14'
ROUTE15 = HERE.parent / 'run-20261201-publication-15'
ROUTE16 = HERE.parent / 'run-20261202-publication-16'
PUBLICATION13 = 'bd75a9cf9f74dae1e683ec103ff5e5aed9bc63aa'  # route 14's BASE
PUBLICATION14 = '2f6a2c770d19b5d54c837480b8cc9899083ccac5'  # route 15's BASE
PUBLICATION15 = '60005bf87837fa890474f530c565671d2f37607b'  # route 16's BASE
PUBLICATION16 = '01cf06bab446f8b87491bc2cec25d51ec88ffd3c'  # route 16 as published (its prepare.py ran on this tree)
ORIGIN = 'e74791b47cda63e9525368b58d03da4f0f3a72fd'  # this route's BASE: publication 16 + a README refresh
C3 = ROOT / 'decomp/toolchain/c3'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


prepare = load('_route17_prepare', HERE / 'prepare.py')
route = load('_route17_runner', HERE / 'runner.py')
build = load('_route17_build', HERE / 'build.py')
check = load('_route17_check_data', HERE / 'check_data.py')
cache_inputs = load('_route17_cache_inputs_test', HERE / 'cache_inputs.py')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def batch_of(directory):
    return json.loads((directory / 'batch.json').read_bytes())


class PublishedTransitionRuleTests(unittest.TestCase):
    """prepare.py's rules regenerate the files of routes 14, 15 and 16 from their own transitions."""

    @classmethod
    def setUpClass(cls):
        cls.trees = {ref: prepare.tree(ref) for ref in (PUBLICATION13, PUBLICATION14, PUBLICATION15, PUBLICATION16)}

    def check_route(self, directory, previous, base):
        batch = batch_of(directory)
        before, after = self.trees[previous], self.trees[base]
        rows = prepare.review_rows(before, after, own=directory.relative_to(ROOT).as_posix() + '/')
        self.assertEqual(rows, json.loads((directory / 'reviewed-inputs.json').read_bytes())['files'])
        self.assertEqual(prepare.data_overlays(previous, base), batch['data_overlays'])
        for name in batch['data_overlays']:
            files = prepare.family_files(after, name)
            data = prepare.blobs(files[f] for f in ('verify.py', 'replay.py', 'compile_literals.py') if f in files)
            text = {f: data[files[f]].decode('utf-8') for f in files if files[f] in data}
            self.assertEqual(prepare.layer_checks(text), batch['layer_checks'][name], name)
        ledgers = [json.loads(prepare.show(ref, prepare.LEDGER)) for ref in (previous, base)]
        self.assertEqual(prepare.rounds(*ledgers), (batch['rounds'], batch['fresh_verifiers']))
        revisions, retirements, absorptions = prepare.layer_declarations(prepare.new_layers(previous, base))
        self.assertEqual(revisions, batch['source_revisions'])
        self.assertEqual(retirements, batch['dcu_retirements'])
        self.assertEqual(absorptions, batch.get('source_absorptions', []))
        for name in batch['ledger_at_freeze']:
            self.assertIn(b'readers_in_ledger', prepare.show(base, f'decomp/experiments/{name}/proof.json'))

    def test_route14(self):
        self.check_route(ROUTE14, PUBLICATION13, PUBLICATION14)

    def test_route15(self):
        self.check_route(ROUTE15, PUBLICATION14, PUBLICATION15)

    def test_route16(self):
        self.check_route(ROUTE16, PUBLICATION15, PUBLICATION16)

    def test_origin_changed_only_narrative_files_after_route16(self):
        # e74791b47 (this route's BASE) = the published route 16 + a README/coverage-map refresh by anyalink99
        published, origin = self.trees[PUBLICATION16], prepare.tree(ORIGIN)
        changed = {name for name in set(published) | set(origin) if published.get(name) != origin.get(name)}
        self.assertTrue(changed <= prepare.GENERATED, sorted(changed))

    def test_cache_replays_of_route14(self):
        # at route 14's published tree the derivation gives route 14's two pinned RULES4 replays
        replays = prepare.cache_replays(PUBLICATION14, self.trees[PUBLICATION14])
        self.assertEqual(replays, sorted(cache_inputs.KNOWN[:2]))
        pins14 = json.loads((ROUTE14 / 'inputs-sha256.json').read_bytes())
        self.assertTrue(set(replays) <= set(pins14))


class RuleTests(unittest.TestCase):
    def test_source_extension_layer_is_refused(self):
        with self.assertRaises(ValueError):
            prepare.layer_declarations([dict(module='r', source_extension=dict(schema=1, extends=[]))])
        old = dict(pascal_layers=[dict(module='a')], chunks=[])
        new = dict(old, pascal_layers=[dict(module='a'), dict(module='b', source_extension={})])
        with self.assertRaises(ValueError):
            route.metadata(old, new, {}, {})

    def test_registration_form(self):
        text = ("def storage_adapters(manifest, read):\n"
                "    c_x ='c-x-20261202'\n    adapter = load_storage_adapter(c_x, read)\n"
                "    b_x = 'b-x-20261201'\n    adapter = load_storage_adapter(b_x, read)\n"
                "    a_x = 'a-x-20261201'\n    adapter = load_storage_adapter(a_x, read)\n"
                "    extensions = {name: load_storage_adapter(name, read) for name in ('d-x-20261122',)}\n")
        self.assertEqual(prepare.registered(text), ['c-x-20261202', 'b-x-20261201', 'a-x-20261201'])
        # a literal outside the assignment form is not registered (data_overlays() refuses it as a new name)
        stray = text + "    other = load_storage_adapter('e-x-20261202', read)\n"
        self.assertNotIn('e-x-20261202', prepare.registered(stray))

    def test_layer_check_rule(self):
        positional = {'verify.py': 'main(sys.argv[1])', 'replay.py': ''}
        self.assertEqual(prepare.layer_checks(positional), [['replay.py'], ['verify.py', '{inventory}']])
        optional = {'verify.py': "parser.add_argument('--inventory')"}
        self.assertEqual(prepare.layer_checks(optional), [['verify.py'], ['verify.py', '--inventory', '{inventory}']])
        install_only = {'verify.py': "ap.add_argument('--inventory', type=Path, help='needed for --install')"}
        self.assertEqual(prepare.layer_checks(install_only), [['verify.py']])

    def test_removed_file_is_refused(self):
        with self.assertRaises(ValueError):
            prepare.review_rows({'tools/x.py': 'a'}, {})


class RouteFilesTests(unittest.TestCase):
    """The committed route files are prepare.py's output for HEAD, and the audit's tree part passes on them."""

    @classmethod
    def setUpClass(cls):
        cls.head = prepare.git('rev-parse', 'HEAD').decode().strip()
        cls.batch = json.loads((HERE / 'batch.json').read_bytes())
        cls.generated = prepare.generate(cls.head, cls.batch['source_bytes'])

    def test_files_are_prepare_output_for_head(self):
        batch, reviewed, pins, _ = self.generated
        for name, value in (('batch.json', batch), ('reviewed-inputs.json', reviewed), ('inputs-sha256.json', pins)):
            self.assertEqual((HERE / name).read_bytes(), prepare.encode(value), name + ': rerun prepare.py')

    def test_audit_tree_part(self):
        before, after = self.generated[3]
        prepare.audit_trees(HERE / 'runner.py', HERE / 'reviewed-inputs.json', HERE / 'inputs-sha256.json',
                            before, after)

    def test_runner_names_the_build_entry_route_precheck_requires(self):
        # route_precheck: layers with an EXTENSIONS profile need the runner to name that build entry's directory
        self.assertIn('checkpoint-speed-3-20261127', (HERE / 'runner.py').read_text(encoding='utf-8'))

    def test_cache_replays_are_pinned(self):
        _, _, pins, (_, after) = self.generated
        replays = prepare.cache_replays(self.head, after)
        self.assertTrue(set(cache_inputs.KNOWN) <= set(replays))
        for name in replays:
            self.assertEqual(pins[name], sha((ROOT / name).read_bytes()), name)

    def test_published_route_pins_hold_at_head(self):
        """Every file routes 13-16 pinned is its pinned bytes at HEAD (the audit freezes them)."""
        _, _, _, (_, after) = self.generated
        for directory in (ROUTE13, ROUTE14, ROUTE15, ROUTE16):
            pins = json.loads(prepare.show(ORIGIN, directory.relative_to(ROOT).as_posix() + '/inputs-sha256.json'))
            data = prepare.blobs(after[name] for name in pins if name in after)
            for name, digest in pins.items():
                self.assertIn(name, after, name)
                self.assertEqual(sha(data[after[name]]), digest, name)


class CacheInputsTests(unittest.TestCase):
    """cache_inputs.py adds the installer head's c3 imports that iteration 149 does not list to its added_inputs."""

    @staticmethod
    def closure(added, filename=None, name='implementation'):
        # the shape of iteration-149 baseline.py main(): implementation(root) over prior and added_inputs
        source = ('def main(prior, added_inputs):' + chr(10)
                  + f'    def {name}(root):' + chr(10)
                  + '        return {**prior(root), **added_inputs}' + chr(10)
                  + f'    return {name}' + chr(10))
        namespace = {}
        exec(compile(source, str(filename or cache_inputs.ITERATION149), 'exec'), namespace)
        return namespace['main'](lambda root: {'a.py': '1'}, added)

    @classmethod
    def setUpClass(cls):
        cls.head_text = (ROOT / cls.head_path()).read_text(encoding='utf-8')
        cls.listed = cache_inputs.listed_modules(cache_inputs.ITERATION149.read_text(encoding='utf-8'))
        cls.pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())

    @staticmethod
    def head_path():
        return cache_inputs.HEAD

    def iteration149_inputs(self):
        return {name: 'x' for name in self.listed}

    def test_head_replays_enter_added_inputs(self):
        added = self.iteration149_inputs()
        implementation = self.closure(added)
        entries = cache_inputs.add_replay_inputs(implementation, head_text=self.head_text, pins=self.pins)
        expected = cache_inputs.required_replays(self.head_text, self.listed, lambda p: (ROOT / p).is_file())
        self.assertEqual(set(entries), {*expected, cache_inputs.OWN})
        self.assertTrue(set(cache_inputs.KNOWN) <= set(entries))
        for name in expected:
            self.assertEqual(entries[name], sha((ROOT / name).read_bytes()))
        self.assertEqual(implementation(ROOT), {'a.py': '1', **self.iteration149_inputs(), **entries})

    def test_only_imported_replays_are_added(self):
        text = self.head_text.replace('import d7_rtl_except_handler\n', '')
        entries = cache_inputs.add_replay_inputs(self.closure(self.iteration149_inputs()), head_text=text,
                                                 pins=self.pins)
        self.assertNotIn(cache_inputs.KNOWN[2], entries)
        self.assertTrue(set(cache_inputs.KNOWN) - {cache_inputs.KNOWN[2]} <= set(entries))

    def test_unpinned_head_import_is_refused(self):
        # a c3 module the head imports but the route did not pin (prepare.py would have pinned it from HEAD)
        added = self.iteration149_inputs()
        text = self.head_text + '\nimport d7_case_table_gap\n'
        self.assertIn(cache_inputs.C3 + 'd7_case_table_gap.py',
                      cache_inputs.required_replays(text, self.listed, lambda p: (ROOT / p).is_file()))
        with self.assertRaises(ValueError):
            cache_inputs.add_replay_inputs(self.closure(added), head_text=text, pins=self.pins)
        self.assertEqual(added, self.iteration149_inputs())

    def test_non_c3_and_listed_imports_are_not_added(self):
        text = 'import json\nimport capstone\nimport d7_tls_link\nfrom d7_regexpr_switch import specialize\n'
        self.assertEqual(cache_inputs.required_replays(text, self.listed, lambda p: (ROOT / p).is_file()), [])

    def test_foreign_inventory_is_refused(self):
        added = self.iteration149_inputs()
        for implementation in (self.closure(added, filename=ROOT / 'other.py'), self.closure(added, name='inventory'),
                               lambda root: {}):
            with self.assertRaises(ValueError):
                cache_inputs.add_replay_inputs(implementation, head_text=self.head_text, pins=self.pins)

    def test_inventory_without_head_is_refused(self):
        added = {name: 'x' for name in self.listed if name != cache_inputs.HEAD}
        with self.assertRaises(ValueError):
            cache_inputs.add_replay_inputs(self.closure(added), head_text=self.head_text, pins=self.pins)

    def test_existing_entry_is_refused(self):
        added = dict(self.iteration149_inputs(), **{cache_inputs.OWN: 'x'})
        with self.assertRaises(ValueError):
            cache_inputs.add_replay_inputs(self.closure(added), head_text=self.head_text, pins=self.pins)

    def test_unpinned_replay_is_refused(self):
        pins = dict(self.pins, **{cache_inputs.KNOWN[1]: '0' * 64})
        with self.assertRaises(ValueError):
            cache_inputs.add_replay_inputs(self.closure(self.iteration149_inputs()), head_text=self.head_text,
                                           pins=pins)

    def test_loaded_head_modules_are_covered(self):
        """The head as Python loads it: each c3 module object it binds is listed by iteration 149 or added here."""
        if str(C3) not in sys.path:
            sys.path.insert(0, str(C3))
        import d7_case_record_copy_install as head
        self.assertIs(cache_inputs.loaded_head(), head)
        covered = set(self.listed) | set(cache_inputs.required_replays(self.head_text, self.listed,
                                                                       lambda p: (ROOT / p).is_file()))
        for value in vars(head).values():
            if isinstance(value, types.ModuleType) and getattr(value, '__file__', None):
                path = Path(value.__file__).resolve()
                if path.parent == C3.resolve():
                    self.assertIn(path.relative_to(ROOT).as_posix(), covered)
        for profile, replay in head._RULES_WAVE:
            path = Path(replay.__code__.co_filename.split(' [')[0]).resolve()
            if path.parent == C3.resolve() and path.suffix == '.py':
                self.assertIn(path.relative_to(ROOT).as_posix(), covered | {cache_inputs.HEAD}, profile)

    def test_iteration149_has_no_replay_edit(self):
        # the later waves' replays come from cache_inputs.py, not from an edit of the route-13-pinned tuple
        text = cache_inputs.ITERATION149.read_text(encoding='utf-8')
        for name in cache_inputs.KNOWN:
            self.assertNotIn(Path(name).name, text)
        pins13 = json.loads((ROUTE13 / 'inputs-sha256.json').read_bytes())
        key = cache_inputs.ITERATION149.relative_to(ROOT).as_posix()
        self.assertEqual(pins13[key], sha(cache_inputs.ITERATION149.read_bytes()))
        self.assertIn(cache_inputs.HEAD, self.listed)

    def test_tools2_bases_are_listed(self):
        # d7_except_tail_dead_done.py reads and SHA-asserts three bases at import: all in iteration 149's tuple
        for name in ('d7_except_emitted_tails.py', 'd7_except_link_v4.py', 'd7_except_dead_tail_link.py'):
            self.assertIn(cache_inputs.C3 + name, self.listed)
        text = (ROOT / cache_inputs.KNOWN[3]).read_text(encoding='utf-8')
        self.assertEqual(cache_inputs.required_replays(text, self.listed, lambda p: (ROOT / p).is_file()), [])

    def test_case_table_gap_rule_is_not_a_replay(self):
        # d7-case-table-gap-v1 is a round build rule; its rows are replayed by d7_case_byte_link_v2 (listed)
        self.assertNotIn('d7_case_table_gap', cache_inputs.imported_modules(self.head_text))
        self.assertIn('decomp/toolchain/c3/d7_case_byte_link_v2.py', self.listed)

    def test_build_binds_iteration149_transport_to_cache_inputs(self):
        self.assertEqual(Path(build.build13.TRANSPORT), HERE / 'cache_inputs.py')
        self.assertEqual(Path(cache_inputs.V2), HERE / 'compiler_paths_v3.py')
        names = tuple(path.relative_to(ROOT).as_posix() for path in build.CHAIN)
        self.assertEqual(prepare.CHAIN, names)


def row(va, size, unit='GB_OLD'):
    return dict(va=va, size=size, indexed_bytes=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit,
                link_proof=dict(native_va=va, size=size, native_sha256=f'{va:064x}', compiled_va=va + 0x10000))


def entry(va, size, labels):
    return dict(va=va, ranges=[[va, va + size]], indexed_ranges=[[va, va + size]], proof_sources=sorted(labels))


class RevisionTransitionTests(unittest.TestCase):
    """Route 13's revise() tests, on this route's copy."""

    def setUp(self):
        self.lever, self.keep = row(0x500000, 40), row(0x500100, 20)
        old = dict(origin='recovered_pascal', module='round-1', functions=[self.lever, self.keep])
        self.old = dict(pascal={'functions': []}, pascal_layers=[old], chunks=[])
        revised = dict(self.lever, unit='GB_NEW', map_symbol='GB_NEW.F500000',
                       link_proof=dict(self.lever['link_proof'], compiled_va=0x520000))
        layer = dict(origin='recovered_pascal', module='revision-1', functions=[revised],
                     source_revision=dict(schema=1, retires=[dict(module='round-1', va=0x500000)]))
        self.new = dict(self.old, pascal_layers=[dict(old, functions=[self.keep]), layer])
        set1, set2 = 'recovered/project.json:set1', 'recovered/project.json:set2'
        self.old_ledger = dict(functions=[entry(0x500000, 40, [set1]), entry(0x500100, 20, [set1])],
                               experiments=[], experiment_verifiers={})
        self.ledger = dict(functions=[entry(0x500000, 40, [set2]), entry(0x500100, 20, [set1])],
                           experiments=[], experiment_verifiers={})

    def test_declared_revision_is_compared_as_its_accepted_entry(self):
        old, ledger = route.revise(self.old, self.new, self.old_ledger, self.ledger)
        self.assertEqual(old['pascal_layers'][0], self.new['pascal_layers'][0])
        self.assertEqual(ledger['functions'], self.old_ledger['functions'])

    def test_no_revision_leaves_both_alone(self):
        old, ledger = route.revise(self.old, self.old, self.old_ledger, self.old_ledger)
        self.assertIs(old, self.old)
        self.assertIs(ledger, self.old_ledger)

    def test_changed_ranges_of_a_revised_entry_are_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'][0]['ranges'] = [[0x500000, 0x500020]]
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_undeclared_retirement_is_refused(self):
        new = deepcopy(self.new)
        new['pascal_layers'][1]['source_revision']['retires'] = [dict(module='round-1', va=0x500100)]
        new['pascal_layers'][1]['functions'].append(dict(self.keep))
        with self.assertRaises(ValueError):
            route.revise(self.old, new, self.old_ledger, self.ledger)


class AbsorptionTransitionTests(unittest.TestCase):
    """revise() with a source absorption (tools/recovery_source_absorption.py), checked as the preflight checks it."""

    def setUp(self):
        self.piece, self.keep = row(0x500010, 6), row(0x500100, 20)
        self.piece['indexed_bytes'] = 0
        old = dict(origin='recovered_pascal', module='round-1', functions=[self.piece, self.keep])
        self.old = dict(pascal={'functions': []}, pascal_layers=[old], chunks=[])
        whole = row(0x500000, 40, unit='GB_WHOLE')
        whole['indexed_bytes'] = 0
        whole['baseline_sha256'] = 'b' * 64
        whole['link_proof'] = dict(whole['link_proof'], native_sha256='b' * 64)
        self.piece['link_proof'] = dict(self.piece['link_proof'], native_sha256=self.piece['baseline_sha256'])
        layer = dict(origin='recovered_pascal', module='round-2', functions=[whole],
                     source_absorption=dict(schema=1, absorbs=[dict(module='round-1', va=0x500010, position=0,
                                                                    row=deepcopy(self.piece))]))
        self.new = dict(self.old, pascal_layers=[dict(old, functions=[self.keep]), layer])
        set1, set2 = 'recovered/project.json:set1', 'recovered/project.json:set2'
        piece = dict(va=0x500010, ranges=[[0x500010, 0x500016]], indexed_ranges=[], proof_sources=[set1])
        keep = entry(0x500100, 20, [set1])
        self.old_ledger = dict(functions=[piece, keep], experiments=[], experiment_verifiers={})
        host = dict(va=0x500000, ranges=[[0x500000, 0x500028]], indexed_ranges=[], proof_sources=[set2])
        self.ledger = dict(functions=[host, keep], experiments=[], experiment_verifiers={})

    def test_absorbed_entry_is_compared_as_its_accepted_entry(self):
        old, ledger = route.revise(self.old, self.new, self.old_ledger, self.ledger)
        self.assertEqual(old['pascal_layers'][0], self.new['pascal_layers'][0])
        self.assertEqual([f['va'] for f in ledger['functions']], [0x500000, 0x500010, 0x500100])
        self.assertEqual({f['va']: f for f in ledger['functions']}[0x500010], self.old_ledger['functions'][0])
        # the epoch62 contract (every accepted entry unchanged, append-only) then holds for the historical chain
        accepted = {f['va']: f for f in ledger['functions']}
        self.assertTrue(all(accepted[f['va']] == f for f in self.old_ledger['functions']))

    def test_absorbed_entry_left_in_the_ledger_is_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'].insert(1, deepcopy(self.old_ledger['functions'][0]))
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_absorbing_entry_without_the_layer_label_is_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'][0]['proof_sources'] = ['recovered/project.json:set1']
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_absorbing_entry_with_other_range_is_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'][0]['ranges'] = [[0x500000, 0x500020]]
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_undeclared_drop_is_refused(self):
        new = deepcopy(self.new)
        new['pascal_layers'][0]['functions'] = []  # the kept row vanished too
        with self.assertRaises(ValueError):
            route.metadata(self.old, new, self.old_ledger, self.ledger)

    def test_wrong_position_is_refused(self):
        new = deepcopy(self.new)
        new['pascal_layers'][1]['source_absorption']['absorbs'][0]['position'] = 1
        with self.assertRaises(ValueError):
            route.revise(self.old, new, self.old_ledger, self.ledger)

    def test_head_absorptions(self):
        """At HEAD: rounds 353-355 absorb six fragments of rounds 151, 168 and 179; revise() admits them."""
        read = lambda path: (ROOT / path).read_bytes()
        current = json.loads(read('decomp/recovered/project.json'))
        old = route.project_manifest.load_git(ROOT, route.BASE)
        absorbed = route.absorption.retirements(old, current)
        self.assertEqual(sorted(absorbed), [0x404DC7, 0x50675B, 0x51843F, 0x51844B, 0x518457, 0x518463])
        ledger, prior = json.loads(read('recovery/accepted.json')), json.loads(prepare.show(ORIGIN, prepare.LEDGER))
        normalized, view = route.revise(old, current, prior, ledger)
        accepted = {f['va']: f for f in view['functions']}
        self.assertTrue(all(accepted.get(f['va']) == f for f in prior['functions']))


class ChainedVerifierViewTests(unittest.TestCase):
    """A fresh verifier of an appended revision layer a later revision chains on runs on its pre-revision view."""

    def setUp(self):
        a, x, keep = row(0x500000, 40), row(0x500100, 20), row(0x500200, 8)
        self.old = dict(pascal={'functions': []}, pascal_layers=[
            dict(origin='recovered_pascal', module='round-1', functions=[a, x, keep])], chunks=[])
        first = dict(origin='recovered_pascal', module='revision-1', functions=[dict(x, unit='GB_X')],
                     source_revision=dict(schema=1, retires=[dict(module='round-1', va=0x500000),
                                                             dict(module='round-1', va=0x500100)]))
        second = dict(origin='recovered_pascal', module='revision-2', functions=[dict(a, unit='GB_A')],
                      source_revision=dict(schema=1, retires=[dict(module='revision-1', va=0x500000)]))
        self.new = dict(self.old, pascal_layers=[dict(self.old['pascal_layers'][0], functions=[keep]), first, second])
        self.record = dict(revisions=[
            dict(layer='revision-1', retired=[dict(module='round-1', va=0x500000), dict(module='round-1', va=0x500100)]),
            dict(layer='revision-2', retired=[dict(module='revision-1', va=0x500000)])])
        self.fresh = ['decomp/experiments/revision-1/verify.py', 'decomp/experiments/revision-2/verify.py']

    def test_chained_layer_verifier_gets_its_cut(self):
        self.assertEqual(route.chained_views(self.old, self.new, self.record, self.fresh),
                         {'decomp/experiments/revision-1/verify.py': 1})

    def test_no_chain_no_view(self):
        new = dict(self.new, pascal_layers=self.new['pascal_layers'][:2])
        new['pascal_layers'][1] = dict(new['pascal_layers'][1], functions=[row(0x500000, 40), row(0x500100, 20)])
        self.assertEqual(route.chained_views(self.old, new, self.record, self.fresh), {})

    def test_chained_layer_without_fresh_verifier_is_refused(self):
        with self.assertRaises(ValueError):
            route.chained_views(self.old, self.new, self.record, self.fresh[1:])

    def test_unrecorded_link_is_refused(self):
        record = dict(revisions=self.record['revisions'][:1])
        with self.assertRaises(ValueError):
            route.chained_views(self.old, self.new, record, self.fresh)

    def test_view_is_restored_byte_for_byte(self):
        from unittest import mock
        import tempfile
        with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='route17-test-') as work:
            project = Path(work) / 'project.json'
            project.write_bytes(b'{"original": 1}\n')
            with mock.patch.object(route, 'PROJECT', project), \
                    mock.patch.object(route.history, 'pre_revision_manifest', lambda current, record, first: {'cut': first}):
                with route.revision_view({}, {}, 7):
                    self.assertEqual(json.loads(project.read_bytes()), {'cut': 7})
                with self.assertRaises(RuntimeError):
                    with route.revision_view({}, {}, 3):
                        raise RuntimeError('verifier failed')
            self.assertEqual(project.read_bytes(), b'{"original": 1}\n')

    def test_head_chain(self):
        read = lambda path: (ROOT / path).read_bytes()
        current = json.loads(read('decomp/recovered/project.json'))
        record = route.history.load_record(read)
        ledger, prior = json.loads(read('recovery/accepted.json')), json.loads(prepare.show(ORIGIN, prepare.LEDGER))
        verifiers = ledger['experiment_verifiers']
        fresh = sorted({verifiers[n] for n in set(verifiers) - set(prior['experiment_verifiers'])})
        views = route.chained_views(route.project_manifest.load_git(ROOT, route.BASE), current, record, fresh)
        # every chained layer of this transition gets the view without its later revisions, and only those layers
        for name, first in views.items():
            self.assertIn(name, fresh)
            self.assertTrue(0 <= first < len(record['revisions']))
        print('chained revision layers of the transition:', json.dumps(views), file=sys.stderr)


class EntryTests(unittest.TestCase):
    def test_build_entry(self):
        self.assertEqual(build.build13.HERE, HERE)
        self.assertEqual(Path(build.build13.__file__), ROUTE13 / 'build.py')
        self.assertEqual(Path(build.TRANSPORT), HERE / 'cache_inputs.py')
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        pins13 = json.loads((ROUTE13 / 'inputs-sha256.json').read_bytes())
        for name in prepare.CHAIN:
            self.assertEqual(pins13[name], pins[name], name)
        self.assertEqual(route.TRANSPORT, (HERE / 'compiler_paths_v3.py').relative_to(ROOT).as_posix())
        self.assertEqual(route.BUILD, (HERE / 'build.py').relative_to(ROOT).as_posix())
        build.check_pins()
        module = build.build13.load('_route17_iteration149_probe', build.build13.BASELINE)
        self.assertTrue(build.build13.same(module.TRANSPORT, build.build13.V1))
        self.assertTrue(build.build13.same(module.BASELINE, build.build13.TARGET))

    def test_owned_temp_moves_only_the_temp_directory_into_the_checkout(self):
        import tempfile
        saved = {name: os.environ.get(name) for name in ('TMP', 'TEMP', 'TMPDIR')}
        with route.owned_temp() as temp:
            self.assertEqual(temp, ROOT / '.local/route17-tmp')
            for name in ('TMP', 'TEMP', 'TMPDIR'):
                self.assertEqual(os.environ[name], str(temp))
            with tempfile.TemporaryDirectory() as work:
                Path(work).resolve().relative_to(ROOT.resolve())  # inside the owned checkout (transport aliases)
        self.assertEqual({name: os.environ.get(name) for name in saved}, saved)

    def test_earlier_route_entries_are_not_run_or_pinned(self):
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        for directory in (ROUTE14, ROUTE16):
            for name in ('build.py', 'cache_inputs.py'):
                self.assertNotIn((directory / name).relative_to(ROOT).as_posix(), pins)
        code = (HERE / 'build.py').read_text(encoding='utf-8').split('"""')[2]
        self.assertNotIn('publication-14', code)
        self.assertNotIn('publication-16', code)

    def test_reused_route13_modules_are_pinned(self):
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        for name in ('build.py', 'compiler_paths_v2.py', 'history_inventory.py', 'mixed_runner.py'):
            path = (ROUTE13 / name).relative_to(ROOT).as_posix()
            self.assertEqual(pins[path], sha((ROOT / path).read_bytes()), path)

    def test_route13_transport_still_admits_both_compilers(self):
        transport = load('_route17_transport_probe', ROUTE13 / 'compiler_paths_v2.py')
        self.assertEqual(sorted(transport.identities(ROOT).values()), ['delphi7', 'delphi71'])
        v3 = load('_route17_transport_v3_probe', HERE / 'compiler_paths_v3.py')
        self.assertEqual(sorted(v3.identities(ROOT).values()), ['delphi7', 'delphi71', 'delphi71-xpvm'])
        xpvm = json.loads((ROOT / v3.XPVM).read_bytes())
        row, = [r for r in xpvm['files'] if r['path'].lower() == 'bin/dcc32.exe']
        self.assertEqual(v3.identities(ROOT)[row['sha256']], 'delphi71-xpvm')
        self.assertEqual(sha((ROOT / 'decomp/recovered/tools/Delphi71-xpvm/bin/DCC32.EXE').read_bytes()), row['sha256'])
        # v3's cache-context entry adds its own file to v2's (v1 + v2)
        entries = v3.transport_inventory({}, ROOT)
        self.assertEqual(set(entries), {'decomp/experiments/validation-catalog-122/compiler_paths.py',
                                        (ROUTE13 / 'compiler_paths_v2.py').relative_to(ROOT).as_posix(),
                                        (HERE / 'compiler_paths_v3.py').relative_to(ROOT).as_posix()})
        with self.assertRaises(ValueError):
            v3.transport_inventory(entries, ROOT)
        self.assertEqual(sorted(transport.identities(ROOT).values()), ['delphi7', 'delphi71'])

    def test_data_check_constants(self):
        self.assertEqual(check.MIXED_RUNNER, ROUTE13 / 'mixed_runner.py')
        self.assertEqual(check.INVENTORY, route.OUTPUT / 'physical')
        self.assertEqual(prepare.PHYSICAL, route.OUTPUT / 'physical')
        self.assertEqual(route.OUTPUT, ROOT / '.local/coverage30p17')
        self.assertEqual(route.BASE, prepare.BASE)
        self.assertEqual(prepare.BASE, ORIGIN)
        self.assertEqual(check.INVENTORY_V7, prepare.VIEWS_INVENTORY)
        self.assertEqual(sha((ROOT / check.INVENTORY_V7).read_bytes()), check.INVENTORY_V7_SHA256)
        batch = json.loads((HERE / 'batch.json').read_bytes())
        self.assertEqual(batch['data_checks'], [(HERE / 'check_data.py').relative_to(ROOT).as_posix()])

    def test_ledger_reaches_only_the_named_experiment(self):
        calls = []
        original = subprocess.run
        subprocess.run = lambda args, *a, **k: calls.append((args, k.get('env')))
        try:
            check.run(ROOT / 'decomp/experiments/initialized-globals-20261130/verify.py', ledger='L.json')
            check.run(ROOT / 'decomp/experiments/initialized-globals-2-20261130/verify.py')
        finally:
            subprocess.run = original
        self.assertEqual(calls[0][1]['C3_LEDGER'], 'L.json')
        self.assertIsNone(calls[1][1])

    def test_inventory_v7_views(self):
        """The data check's views are the composed class inventory v7 instantiates (absorption views on inventory v4's
        Views) with record v7's check; v7 executes v6 (v5 record v3 + v5-absorption) on the pinned v4."""
        views = check.inventory_views()
        self.assertEqual(type(views).__name__, 'AbsorptionViews')
        self.assertIn('views', vars(views))
        self.assertTrue(callable(views.view) and callable(views.absorption_first) and callable(views.first))
        self.assertEqual(views.absorption_views['absorbing_layers'], 3)
        for directory in ('source-revision-record-v3-20261204', 'source-absorption-views-20261204',
                          'source-inventory-v6-20261204', 'source-inventory-v7-20261205', 'source-revision-views-20261201',
                          'index-split-views-20261201'):
            self.assertIn('decomp/experiments/' + directory + '/', prepare.PIN_DIRECTORIES)
        for tool in ('tools/recovery_source_revision_history_v7.py', 'tools/recovery_source_revision_v3.py',
                     'tools/recovery_source_absorption.py'):
            self.assertIn(tool, prepare.FIXED_PINS)

    def test_head_data_views(self):
        """At HEAD: a data layer frozen before round 355 gets the absorption view (the fragment rows back in round 151),
        a layer registered after every revision and absorption gets the current manifest."""
        read = lambda path: (ROOT / path).read_bytes()
        original = read(check.PROJECT_PATH)
        current = json.loads(original)
        reader = lambda path: original if path == check.PROJECT_PATH else read(path)
        views = check.inventory_views()
        early = 'class-metadata-witness-9-20261203'
        view, _ = views.view(early, reader, current)
        layer, = [q for q in view['pascal_layers'] if q.get('module') == 'game-template-bodies-151-20261123']
        self.assertIn(0x51844B, [q['va'] for q in layer['functions']])
        self.assertGreater(views.absorption_applied[early], 0)
        batch = json.loads((HERE / 'batch.json').read_bytes())
        latest = batch['data_overlays'][-1]
        view, _ = views.view(latest, reader, current)
        self.assertEqual(view['pascal_layers'], current['pascal_layers'])

    def test_continued_files_are_not_pinned(self):
        """Records/views (continued by every later revision) and the round tooling and installer head (edited by every
        rules wave) are not pinned: a published pin is frozen for every later audit. Their transitions stay reviewed
        inputs."""
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        for path in prepare.UNPINNED:
            self.assertNotIn(path, prepare.FIXED_PINS)
            self.assertNotIn(path, pins)
        for path in ('decomp/recovered/source-revisions-2.json', 'tools/d7_lifter/probe.py',
                     'tools/d7_lifter/rules_wave.py', 'decomp/experiments/source-revision-views-20261201/views.json',
                     'decomp/experiments/source-absorption-views-20261204/absorption-views.json',
                     'decomp/toolchain/c3/d7_case_record_copy_install.py', 'tools/d7_lifter/pack.py',
                     'tools/d7_lifter/installed_profiles.py'):
            self.assertIn(path, prepare.UNPINNED)
        for name in ('inventory.py', 'check_data.py', 'history_inventory.py'):
            path = 'decomp/experiments/source-revision-views-20261201/' + name
            self.assertEqual(pins[path], sha((ROOT / path).read_bytes()), path)
        # history inventory v5 is loaded by map.py only: not pinned, so a later fix need not version it again
        self.assertFalse(any(path.startswith('decomp/experiments/source-revision-views-20261202/') for path in pins))
        # no test or fixture of the wave-10 rules (they are reviewed inputs, not build inputs)
        self.assertFalse(any('/fixtures/d7_rtl_except_handler/' in p or '/fixtures/d7_case_table_gap/' in p
                             or p.endswith('d7_case_table_gap.py') or p.startswith('decomp/toolchain/c3/test_')
                             for p in pins))

    def test_catalog_generator_v3(self):
        self.assertEqual(route.CATALOG, 'decomp/experiments/native-index-integration-20261203/generate.py')
        self.assertIn('step("catalog", CATALOG, "--check")', (HERE / 'runner.py').read_text(encoding='utf-8'))
        self.assertIn(route.CATALOG, prepare.FIXED_PINS)
        generator = load('_route17_catalog_v3', ROOT / route.CATALOG)
        self.assertEqual(generator.V2, 'decomp/experiments/native-index-integration-20261122/generate.py')

    def test_no_map_step(self):
        # the coverage map stays a separate step (route 16 published without a map rebuild); this route has no map.py
        self.assertFalse((HERE / 'map.py').exists())
        self.assertIn('if with_map:', (HERE / 'runner.py').read_text(encoding='utf-8'))


if __name__ == '__main__':
    unittest.main()
