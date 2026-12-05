"""Iteration-149 TRANSPORT entry of route 17: the installer head's replay inputs in the cache context, then transport v2.

Route 16's cache_inputs.py (run-20261202-publication-16/cache_inputs.py, published and frozen with route 16), unchanged
except for this docstring and KNOWN: the replay modules are still derived from the installer head and pinned by this
route's prepare.py. At e74791b47..HEAD the head additionally imports d7_program_block.py (PROG, wave 10, already in
route 16's derived set), d7_except_pop_leave.py (wave 13 SYNPROF: d7-except-pop-leave-v1, owner decision Q-SYNPROF-1)
and d7_rtl_except_handler_v2.py (wave 13: d7-rtl-except-handler-v2, owner decision Q-EXECC-2). After adding them it runs
this route's transport v3 (compiler_paths_v3.py: route 13's transport v2, executed unchanged, with the pinned Delphi
7.1 xpvm compiler as a third admitted identity and its own file in the cache context) where route 16 ran v2: the
xpvm layer synedit-load-new-style-xpvm-20261204 is compiled with that compiler. Route 16's notes follow ("route 13's
transport v2" there reads as v3 here).

Route 14's cache_inputs.py (run-20261201-publication-14/cache_inputs.py, frozen by route 15's pin) with one change:
the replay modules it adds are not a fixed list but every module of decomp/toolchain/c3 that the installer head imports
and iteration 149 does not list, each pinned by this route (prepare.py derives and pins the same set from HEAD).
build.py binds iteration-149 baseline's TRANSPORT to this file. iteration-149 baseline.py main() has set
`backend.inputs.implementation` to its `implementation(root)` closure, `{**prior(root), **added_inputs}`, imported the
installer head (d7_case_record_copy_install) and runs TRANSPORT in-process with sys.argv = [TRANSPORT, BASELINE, ...].

The head registers each rules-wave link profile with its own replay (`_RULES_WAVE`); its file is an added input of
iteration 149, the replay modules it imports up to rules wave 3 are listed in iteration-149's `added_inputs` tuple, and
the later ones are not (route 13 pinned baseline.py, and the audit keeps historical pins frozen). As of this route
(KNOWN, checked by test_route.py):
- rules wave 4 (RULES4): decomp/toolchain/c3/d7_basm_dead_end_ret.py, d7_basm_indirect_dead_end_ret.py (route 14);
- wave 10 (TOOLS, 93ef81fe6): decomp/toolchain/c3/d7_rtl_except_handler.py (d7-rtl-except-handler-v1);
- wave 10 (TOOLS2, 7fc472a6d): decomp/toolchain/c3/d7_except_tail_dead_done.py (d7-except-compiler-tail-dead-done-v1;
  its three SHA-asserted bases d7_except_emitted_tails.py, d7_except_link_v4.py, d7_except_dead_tail_link.py are in
  iteration 149's tuple already).
A later rules wave that registers another replay before the route is prepared enters the same way (prepare.py prints the
set as `cache_replays` and pins it). Not d7_case_table_gap.py: d7-case-table-gap-v1 is a round build ownership rule
(rules_wave.CASEGAP_EDITS); its rows keep the cfg_profile d7-guarded-two-level-case-v2, which the head replays with
d7_case_byte_link_v2 (listed by iteration 149), and the head does not import it.

`add_replay_inputs` reads the source of the loaded head (ast: every `import X` / `from X import`), takes the modules of
decomp/toolchain/c3 it imports that are not added inputs yet (iteration 149's tuple), and adds each with its SHA-256,
which must equal this route's inputs-sha256.json pin (a module the route did not pin stops the build before any task),
plus this file. So the cache context and the admission check (`LeafStore.eligible` leaves `added_inputs` out of the
producer inventory) are as if iteration 149 listed those modules, plus one entry for this file. The closure must be
iteration-149 baseline.py's own `implementation`, must hold the installer head and must not hold the entries yet. Then
route 13's compiler_paths_v2.py runs unchanged, in-process, with the same arguments (its cache-context case for
validation-manifest-121 included).
"""
import ast
import hashlib
import json
from pathlib import Path
import runpy
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V2 = HERE / 'compiler_paths_v3.py'  # route 17: transport v3 (route 13's v2 + the pinned Delphi 7.1 xpvm compiler)
ITERATION149 = HERE.parent / 'recovery-iteration-149-20261127/baseline.py'
C3 = 'decomp/toolchain/c3/'
HEAD = C3 + 'd7_case_record_copy_install.py'
HEAD_MODULE = 'd7_case_record_copy_install'
# Replay modules the installer head imports beyond iteration 149's tuple when this route was prepared (documentation and
# test_route.py; the build adds whatever the head imports, each against the route's pin)
KNOWN = (C3 + 'd7_basm_dead_end_ret.py', C3 + 'd7_basm_indirect_dead_end_ret.py',  # rules wave 4 (route 14)
         C3 + 'd7_rtl_except_handler.py',  # wave 10 TOOLS: d7-rtl-except-handler-v1
         C3 + 'd7_except_tail_dead_done.py',  # wave 10 TOOLS2: d7-except-compiler-tail-dead-done-v1
         C3 + 'd7_program_block.py',  # wave 10 PROG: d7-program-block-v1
         C3 + 'd7_except_pop_leave.py',  # wave 13 SYNPROF: d7-except-pop-leave-v1
         C3 + 'd7_rtl_except_handler_v2.py')  # wave 13: d7-rtl-except-handler-v2
OWN = Path(__file__).resolve().relative_to(ROOT).as_posix()


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def imported_modules(text):
    """Top-level names of every module the source imports (`import X`, `import X as Y`, `from X import ...`)."""
    names = set()
    for node in ast.walk(ast.parse(text)):
        if isinstance(node, ast.Import):
            names.update(alias.name.split('.')[0] for alias in node.names)
        elif isinstance(node, ast.ImportFrom) and node.level == 0 and node.module:
            names.add(node.module.split('.')[0])
    return names


def head_replays(head_text, exists):
    """C3 paths of the modules the head imports; `exists(path)` tells whether a module path is a c3 file."""
    return {C3 + name + '.py' for name in imported_modules(head_text) if exists(C3 + name + '.py')}


def listed_modules(iteration_text):
    """C3 paths of the module file names iteration-149 baseline.py lists (string constants ending in .py)."""
    return {C3 + node.value for node in ast.walk(ast.parse(iteration_text))
            if isinstance(node, ast.Constant) and isinstance(node.value, str) and node.value.endswith('.py')
            and '/' not in node.value}


def required_replays(head_text, listed, exists):
    """C3 modules the head imports that `listed` (the iteration-149 added inputs) does not hold, sorted."""
    return sorted(head_replays(head_text, exists) - set(listed) - {HEAD})


def added_inputs(implementation):
    """The `added_inputs` dict of iteration-149 baseline.py's `implementation` closure."""
    code = getattr(implementation, '__code__', None)
    require(code is not None and code.co_name == 'implementation'
            and Path(code.co_filename).resolve() == ITERATION149.resolve(), 'Not the iteration-149 implementation inventory')
    cells = dict(zip(code.co_freevars, implementation.__closure__ or ()))
    require('added_inputs' in cells and isinstance(cells['added_inputs'].cell_contents, dict),
            'iteration-149 implementation inventory without added_inputs')
    return cells['added_inputs'].cell_contents


def loaded_head():
    """The installer head module iteration-149 main() imported, from this repository's c3."""
    head = sys.modules.get(HEAD_MODULE)
    require(head is not None and Path(head.__file__).resolve() == (ROOT / HEAD).resolve(),
            'Installer head not loaded from ' + HEAD)
    return head


def add_replay_inputs(implementation, head_text=None, root=ROOT, pins=None):
    """Add the head's c3 imports missing from iteration-149's added_inputs (each as pinned here) and this file.

    head_text: source of the installer head (default: the file of the loaded head module). Returns the added entries.
    """
    if pins is None:
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    if head_text is None:
        head_text = Path(loaded_head().__file__).read_text(encoding='utf-8')
    added = added_inputs(implementation)
    require(HEAD in added, 'iteration-149 added_inputs without the installer head')
    root = Path(root)
    names = required_replays(head_text, set(added), lambda path: (root / path).is_file())
    entries = {}
    for name in names:
        digest = sha((root / name).read_bytes())
        require(pins.get(name) == digest, 'Replay input differs from the route pin: ' + name)
        entries[name] = digest
    entries[OWN] = sha((root / OWN).read_bytes())
    require(not set(entries) & set(added), 'Cache context already holds the replay inputs')
    added.update(entries)
    return entries


def main():
    require(not sys.flags.optimize and len(sys.argv) >= 2, 'Enabled assertions and target script required')
    if str(ROOT / 'decomp/toolchain/c3') not in sys.path:
        sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    add_replay_inputs(fixed_image_cached.backend.inputs.implementation)
    runpy.run_path(str(V2), run_name='__main__')


if __name__ == '__main__':
    main()
