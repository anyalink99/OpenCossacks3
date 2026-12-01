"""Canonical-cache95 with versioned inputs for native artifact production only (iteration 149: iteration 126 with the
record-copy case installer as the chain head; every other step unchanged)."""
import argparse
from functools import partial
import hashlib
import json
import os
from pathlib import Path
import re
import runpy
import subprocess
import sys
import threading
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TRANSPORT = ROOT / 'decomp/experiments/validation-catalog-122/compiler_paths.py'
BASELINE = ROOT / 'decomp/experiments/validation-manifest-121/baseline.py'
CATALOG = 'native_index_v2.json'
TRANSPORT_NAMES = {
    'CODEX_SESSION_ID', 'CODEX_THREAD_ID', 'CODEX_TOOL_CALL_ID',
    'CODEX_APP_TOOLS_PIPE_PATH', 'CODEX_TASK_WORKSPACE_VERIFYING_IDENTITY',
    'BROWSER_USE_ACCESS_EXECUTOR_ID', 'BROWSER_USE_ACCESS_PIPE_PATH',
    'BROWSER_USE_ACCESS_VERIFYING_IDENTITY', 'GIT_CONFIG_COUNT', 'LESS',
}
COMMAND_CONFIG = re.compile(r'GIT_CONFIG_(?:KEY|VALUE)_\d+')
SOURCE_SUFFIXES = {'.asm', '.inc', '.dpr', '.pas', '.rc'}
SHA = lambda data: hashlib.sha256(data).hexdigest()


def tool_environment(env, tool):
    # The admitted jobs invoke the pinned tool directly. Host PATH entries and
    # transport variables remain available to Python, Git and junction setup.
    result = {k: v for k, v in env.items()
              if k.upper() not in TRANSPORT_NAMES | {'PATH'} and not COMMAND_CONFIG.fullmatch(k.upper())}
    system = next((v for k, v in env.items() if k.upper() == 'SYSTEMROOT'), r'C:\Windows')
    result['PATH'] = os.pathsep.join(map(str, (Path(tool).parent, Path(system) / 'System32', system)))
    return result


def task_identity(job, project, encode):
    # Admission is portable; the actual authenticated key retains the absolute paths.
    return SHA(encode(job).replace(encode(str(project))[1:-1], b'<canonical-project>'))


def leaf_key(inputs, task, env, native_env, encode):
    """Keep native/compiler/checker/runtime inputs. Preserve explicit catalog dependencies."""
    context = inputs['context']
    environment = context['environment']
    full = {k: v for k, v in env.items() if k not in environment['excluded_transport_metadata']}
    if SHA(encode(full)) != environment['environment']:
        raise ValueError('Build environment changed during artifact lookup')
    refs = dict(context['reference_inputs'])
    del refs[CATALOG]
    effective = {**environment, 'environment': SHA(encode(native_env))}
    return {'policy': 'canonical-offline-tools-126-v2', task: inputs[task],
            'context': {**context, 'reference_inputs': refs, 'environment': effective}}


def main():
    if sys.flags.optimize:
        raise ValueError('Enabled assertions required')
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    backend = fixed_image_cached.backend
    cached_compile = backend.compile_pascal
    inventory_dir = HERE.parent / 'compiler-inventory-20261120'
    sys.path.insert(0, str(inventory_dir))
    import compiler_inventory
    original_compiler = backend.inputs.compiler
    binder = ROOT / 'decomp/experiments/fixed-map-bindings-127'
    sys.path.insert(0, str(binder))
    from carrier_sources import compile_layer as compile_scoped_carrier
    from install import build_function, compile_pascal as compile_fresh
    from mixed import baseline_compilers, proof_compiler
    pe_cache_script = HERE.parent / 'canonical-pe-cache-20261120' / 'pe_cache.py'
    sys.path.insert(0, str(pe_cache_script.parent))
    from pe_cache import compiler_for_build
    sys.path.insert(0, str(ROOT/'tools'))
    from recovery_pe_index import load_indexed_pe
    input_reads_script = HERE.parent/'canonical-input-audit-20261120'/'input_reads.py'
    sys.path.insert(0,str(input_reads_script.parent))
    from input_reads import SourceReads, scoped_builder
    native_inputs_script = HERE.parent / 'checkpoint-performance-20261120' / 'native_inputs.py'
    sys.path.insert(0, str(native_inputs_script.parent))
    from native_inputs import AssemblyReads
    original_source_reads = backend.inputs.source_inventory
    original_assembly_reads = backend.inputs.assembly
    original_build = fixed_image_cached.build_project
    original_functions = backend.functions
    store_type = backend.Store
    from _c3_validation54.store import ENC
    original_run = subprocess.run
    local = threading.local()
    observations = []
    mutex = threading.Lock()
    policy_id = SHA(Path(__file__).read_bytes())
    admission_file = HERE / 'admitted-tasks.json'
    admission_bytes = admission_file.read_bytes()
    admission = json.loads(admission_bytes)
    extension_file = native_inputs_script.with_name('admitted-compiler-recipes.json')
    extension_bytes = extension_file.read_bytes()
    extension = json.loads(extension_bytes)
    extra = set(extension['compiled'])
    if (extension['schema'] != 1 or extension['base_admission_sha256'] != SHA(admission_bytes)
            or extension['producer_inventory'] != admission['producer_inventory']
            or extension['baseline_sha256'] != SHA((ROOT / 'decomp/game/cossacks.exe').read_bytes())
            or extra.intersection(admission['compile'])):
        raise ValueError('Additional compiler admission differs from the pinned cohort')
    admission['compile'] = set(admission['compile']) | extra
    admission['assembly'] = set(admission['assembly'])

    class LeafStore(store_type):
        def eligible(self, kind, job, implementation):
            project = self.root / 'workspaces/edit/recovered'
            if task_identity(job, project, ENC) not in admission[kind]:
                return False
            historical = {p: digest for p, digest in implementation.items() if p not in added_inputs}
            if SHA(ENC(historical)) != admission['producer_inventory']:
                return False
            tools = project / 'tools'
            if kind == 'compile':
                if (job['project'] != str(project) or job['settings'].get('compiler_profile')
                        not in (None, 'd7-save-closure-no-carrier-assert-literals-v1')):
                    return False
                compiler = (project / job['settings']['compiler']).resolve()
                library = (project / job['settings']['library_directory']).resolve()
                if not compiler.is_relative_to(tools) or not library.is_relative_to(tools):
                    return False
                files = [(project / p, digest) for p, digest in job['sources'].items()]
            else:
                if Path(job['nasm']) != tools / 'nasm.exe':
                    return False
                files = [(Path(p), digest) for p, digest in job['inputs'].items()]
            for path, digest in files:
                if not path.is_relative_to(project) or path.resolve() != path:
                    return False
                if path.suffix.lower() not in SOURCE_SUFFIXES:
                    continue
                # Reject explicit discovery/transport consumers. Original source_inventory
                # independently resolves compiler includes/resources; unsupported jobs stay fresh.
                raw = path.read_bytes()
                if SHA(raw) != digest:
                    raise ValueError('Native tool input changed: ' + str(path))
                text = raw.lower().replace(b'\x00', b'')
                if any(token in text for token in (b'native_index', b'codex_', b'%!',
                                                   b'%pathsearch', b'%depend', b'%use ')):
                    return False
            return True

        def get(self, kind, inputs, producer):
            task = {'compile': 'compiler', 'assembly': 'assembly'}.get(kind)
            if not task:
                return super().get(kind, inputs, producer)
            job = inputs[task]
            name = Path(job['directory'] if kind == 'compile' else job['source']).name
            started = time.perf_counter()
            scoped = self.eligible(kind, job, inputs['context']['implementation'])
            native_env = None
            if scoped:
                tool = job['nasm'] if kind == 'assembly' else Path(job['project']) / job['settings']['compiler']
                native_env = tool_environment(os.environ, tool)
            key = leaf_key(inputs, task, os.environ, native_env, ENC) if scoped else inputs

            def produce():
                local.native_env = native_env
                try:
                    return producer()
                finally:
                    local.native_env = None

            hit = None
            try:
                result, files, hit = super().get(kind, key, produce)
                return result, files, hit
            finally:
                with mutex:
                    observations.append(dict(task=kind, name=name, scoped=scoped, hit=hit,
                        key=self.key(kind, key), start_seconds=started-origin,
                        passed=hit is not None, seconds=time.perf_counter()-started))

    def launch(args, *positional, **kwargs):
        if (getattr(local, 'native_env', None) is not None and isinstance(args, (tuple, list))
                and Path(str(args[0])).name.lower() in ('dcc32.exe', 'nasm.exe')):
            kwargs['env'] = local.native_env
        return original_run(args, *positional, **kwargs)

    prior = backend.inputs.implementation
    added_inputs = {'decomp/experiments/recovery-iteration-149-20261127/baseline.py': policy_id,
                'decomp/experiments/recovery-iteration-149-20261127/admitted-tasks.json': SHA(admission_bytes),
                'decomp/experiments/validation-manifest-121/baseline.py': SHA(BASELINE.read_bytes()),
                'decomp/experiments/validation-baseline-95/baseline.py':
                    SHA((ROOT/'decomp/experiments/validation-baseline-95/baseline.py').read_bytes())}
    def implementation(root):
        return {**prior(root), **added_inputs}

    for name in ('install.py', 'map_binding.py', 'map_entries_indexed.py',
                 'carrier_sources.py', 'mixed.py', 'mixed_data_image.py', 'setdown_data.py'):
        path = binder / name
        added_inputs[path.relative_to(ROOT).as_posix()] = SHA(path.read_bytes())
    inventory_script = inventory_dir / 'compiler_inventory.py'
    added_inputs[inventory_script.relative_to(ROOT).as_posix()] = SHA(inventory_script.read_bytes())
    added_inputs[pe_cache_script.relative_to(ROOT).as_posix()] = SHA(pe_cache_script.read_bytes())
    index_script = ROOT/'tools/recovery_pe_index.py'
    added_inputs[index_script.relative_to(ROOT).as_posix()] = SHA(index_script.read_bytes())
    added_inputs[input_reads_script.relative_to(ROOT).as_posix()] = SHA(input_reads_script.read_bytes())
    added_inputs[native_inputs_script.relative_to(ROOT).as_posix()] = SHA(native_inputs_script.read_bytes())
    added_inputs[extension_file.relative_to(ROOT).as_posix()] = SHA(extension_bytes)

    # iteration 149: the chain head adds the dedicated record-copy case layer installer over zlib104_source_install
    from d7_case_record_copy_install import extend_builder

    for name in ('d7_switch_install.py', 'd7_switch_link.py',
                 'd7_except_install.py', 'd7_except_link.py', 'd7_except_cfg.py',
                 'd7_except_install_v2.py', 'd7_except_link_v2.py', 'd7_except_cfg_v2.py',
                 'd7_except_install_v3.py', 'd7_except_link_v3.py', 'd7_except_cfg_v3.py',
                 'd7_except_install_v4.py', 'd7_except_link_v4.py', 'd7_except_emitted_tails.py',
                 'd7_unit_lifecycle.py', 'd7_unit_lifecycle_install.py',
                 'd7_except_near_finally.py', 'd7_except_near_install.py',
                 'd7_ctor_catch_link.py', 'd7_ctor_catch_install.py',
                 'd7_system_compile.py', 'd7_system_install.py',
                 'operand_storage_fields.py', 'operand_storage_install.py',
                 'd7_regexpr_switch.py', 'd7_regexpr_switch_install.py',
                 'd7_regexpr_first_set.py', 'd7_regexpr_first_set_install.py',
                 'd7_regexpr_raise.py', 'd7_regexpr_raise_install.py',
                 'typed_opaque_fields.py', 'typed_opaque_install.py', 'combined_source_install.py', 'zlib104_source_install.py',
                 'd7_case_link.py', 'd7_case_record_copy.py', 'd7_case_cmc.py', 'd7_near_finally_link.py', 'd7_import_thunk_link.py', 'd7_case_byte_link.py', 'd7_case_byte_link_v2.py', 'd7_case_finally_link.py', 'd7_except_procvar_link.py', 'd7_except_dead_tail_link.py', 'd7_except_cfg_v2.py', 'd7_except_link_v2.py', 'seh_supplement.py', 'recovery_seh.py', 'd7_cmc_bounds.py', 'd7_large_bounds.py', 'd7_case_record_copy_install.py',
                 'd7_except_sparse_cfg.py', 'd7_except_sparse_link.py', 'd7_except_sparse_install.py',
                 # rules wave 2026-11-30: the head's new replays and the SHA-pinned walks they load
                 'd7_basm_bounds.py', 'd7_btr_bounds.py', 'd7_frames_bounds_v2.py', 'd7_frames_bounds_v3.py',
                 'd7_basm_condjump_bounds.py', 'd7_basm_condjump_data.py', 'd7_basm_inline_data_loop.py',
                 'd7_basm_indirect_link.py', 'd7_basm_indirect_condjump.py', 'd7_basm_seh_bounds.py',
                 'd7_tls_link.py', 'd7_tls_inline_data.py', 'd7_plain_imm_bounds.py', 'd7_plain_imm_align_pad.py',
                 'd7_data_refs.py', 'd7_except_combo.py', 'd7_except_combo_jmp.py', 'd7_opcodes.py',
                 'd7_opcodes_bounds.py', 'd7_opcodes_frames.py', 'd7_opcodes_except.py', 'd7_opcodes_case.py',
                 # rules wave 2 (RULES2): the head's new replays and the modules they load
                 'd7_basm_indirect_call.py', 'd7_basm_indirect_dead.py', 'd7_basm_indirect_ladder.py',
                 'd7_except_opcodes_v2.py',
                 # rules wave 3 (RULES3): the head's new replays and the pinned sources they load
                 'd7_except_dead_unlink.py', 'd7_dead_statement.py', 'd7_basm_label_entry.py',
                 # rules wave 4 (RULES4): the head's new replays
                 'd7_basm_dead_end_ret.py', 'd7_basm_indirect_dead_end_ret.py'):
        path = ROOT/'decomp/toolchain/c3'/name
        added_inputs[path.relative_to(ROOT).as_posix()] = SHA(path.read_bytes())

    def functions(ctx=None):
        compiler = compiler_for_build(backend, load_indexed_pe, cached_compile)
        # Manifest121 installs its JPEG cleanup adapter before calling baseline95.
        # The adapter needs its own globals and delegates to the scoped cache.
        compile_cached = partial(backend.compile_pascal, compile_fn=compiler)
        # The frozen SynEdit proof uses an isolated source and resource tree.
        # Apply the same scope here without editing the pinned carrier helper.
        compile_synedit = backend.clone(compile_scoped_carrier, {
            **compile_scoped_carrier.__globals__,
            'SCOPED_CARRIERS': {('pascal-synedit79', 'SynLocaleProbe.dpr')},
        })

        def compile_layer(project, settings):
            if settings.get('module') == 'synedit79-restored-20261120':
                return compile_synedit(project, settings, compile_cached, compile_fresh)
            return compile_cached(project, settings)

        compiler_with_proof_scope = proof_compiler(compile_layer)
        builder = build_function(compiler_with_proof_scope, lambda n, s, t: backend.assemble(n, s, t, ctx))
        return extend_builder(builder, compiler_with_proof_scope), None

    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument('--nonce', default='')
    options, _ = parser.parse_known_args()
    origin = time.perf_counter()
    backend.Store = LeafStore
    backend.functions = functions
    fixed_image_cached.build_project = scoped_builder(backend,original_build)
    backend.inputs.source_inventory = SourceReads(backend.inputs)
    backend.inputs.assembly = AssemblyReads(backend.inputs)
    backend.inputs.implementation = implementation
    backend.inputs.compiler = lambda project, settings, tool_scan=None: compiler_inventory.compiler(
        backend.inputs, project, settings, tool_scan)
    subprocess.run = launch
    sys.argv = [str(TRANSPORT), str(BASELINE), *sys.argv[1:]]
    try:
        with baseline_compilers():
            runpy.run_path(str(TRANSPORT), run_name='__main__')
    finally:
        backend.Store = store_type
        backend.functions = original_functions
        fixed_image_cached.build_project = original_build
        backend.inputs.source_inventory = original_source_reads
        backend.inputs.assembly = original_assembly_reads
        backend.inputs.implementation = prior
        backend.inputs.compiler = original_compiler
        subprocess.run = original_run
        folder = ROOT / '.local/baseline95'
        folder.mkdir(parents=True, exist_ok=True)
        report = dict(schema=1, nonce=options.nonce, wall_seconds=time.perf_counter()-origin,
                      artifact_calls=len(observations), events=observations)
        (folder / 'artifact-timings.json').write_text(json.dumps(report, indent=2), encoding='utf-8')


if __name__ == '__main__':
    main()
