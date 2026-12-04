"""Link-proof profiles that the whole-image installer already replays.

The canonical builder (recovery-iteration-126 -> zlib104_source_install -> ... -> fixed-map-bindings-127) dispatches
each Pascal row on its `link_proof.cfg_profile`; a profile outside that chain stops the full EXE build late
(`nested_profile_version_changed`, round 102). A profile is installable here when an installed manifest layer
already carries it: the last exact whole-image build replayed it. A new profile needs a new installer first.

    python tools/d7_lifter/installed_profiles.py [--base REV]   (lists the profiles; --base reads them at REV)
"""
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
LAYERS = 'decomp/recovered/project-manifest/layers'
# Profiles replayed by a later canonical builder iteration (its chain head), not by any installed layer yet. A route whose
# layers carry one must build the whole image through that iteration's build entry (route_precheck checks the runner).
EXTENSIONS = {
    'd7-guarded-dense-case-record-copy-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                             'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-guarded-dense-case-copy-cmc-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                          'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-near-finally-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                           'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-import-thunk-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                           'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-guarded-two-level-case-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                     'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-guarded-two-level-case-v2': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                     'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-guarded-case-finally-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                   'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-procvar-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                             'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-dead-tail-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                               'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # rules wave 2026-11-30: link profiles replayed by the same head (d7_case_record_copy_install._RULES_WAVE)
    'd7-basm-inline-data-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                              'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-inline-data-loop-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                   'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-indirect-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                           'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-indirect-condjump-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                    'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-threadvar-tls-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                           'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-threadvar-tls-except-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                  'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-threadvar-tls-inline-data-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                       'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-align-pad-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                            'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-combo-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                          'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-combo-jmp-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                              'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-opcodes-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                            'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-guarded-case-opcodes-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                  'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # rules wave 2 (RULES2): link profiles replayed by the same head (d7_case_record_copy_install._RULES_WAVE)
    'd7-basm-indirect-call-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-indirect-dead-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-indirect-ladder-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                   'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-except-opcodes-v2': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                             'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # rules wave 3 (RULES3): link profiles replayed by the same head (d7_case_record_copy_install._RULES_WAVE)
    'd7-except-dead-unlink-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-dead-statement-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                             'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-label-entry-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                               'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # rules wave 4 (RULES4): link profiles replayed by the same head (d7_case_record_copy_install._RULES_WAVE)
    'd7-basm-dead-end-ret-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-basm-indirect-dead-end-ret-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                         'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # wave 10 (TOOLS): the RTL's BASM exception dispatchers (d7_case_record_copy_install._RULES_WAVE)
    # wave 10 (PROG): the program block of a program carrier (d7_program_block.replay)
    'd7-program-block-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                            'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    'd7-rtl-except-handler-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # wave 13 (owner decision Q-EXECC-2): v2 on the pinned v1 (d7_case_record_copy_install._RULES_WAVE)
    'd7-rtl-except-handler-v2': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                 'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # wave 10 (TOOLS2): early finally transitions with the dead DoneExcept completion (the same head's _RULES_WAVE)
    'd7-except-compiler-tail-dead-done-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                                             'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
    # wave 13 (SYNPROF): early finally transitions with the pop-form try leave (the same head's _RULES_WAVE)
    'd7-except-pop-leave-v1': ('decomp/toolchain/c3/d7_case_record_copy_install.py',
                               'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py'),
}
# Bounds-only profiles of the rules wave (and d7-data-refs-v1, a binder): their rows carry ordinary link proofs (no
# cfg_profile) that the unchanged chain replays; probe/pack report them as the row's bounds profile.
# The binders of rules wave 2 (d7-vmt-anyreg-v1, d7-array-low-bound-v1, d7-initwidestrings-v1, d7-dep-span-extent-v1,
# d7-except-spans-v1) are not row profiles at all: probe reports them per row as rules2_bindings.
BOUNDS_ONLY = ('d7-basm-condjump-bounds-v1', 'd7-basm-seh-bounds-v1', 'd7-plain-imm-bounds-v1', 'd7-plain-imm-frames-bounds-v1',
               'd7-plain-imm-basm-bounds-v1', 'd7-basm-opcodes-v1', 'd7-frames-opcodes-v1',
               'd7-frames-cmc-v1')  # the last: rules wave 2 (RULES2)


def _profiles(layers):
    found = set()
    for data in layers:
        for setting in (data if isinstance(data, list) else [data]):
            for row in (setting.get('functions') or []) if isinstance(setting, dict) else []:
                profile = (row.get('link_proof') or {}).get('cfg_profile')
                if profile:
                    found.add(profile)
    return found


def installed(base=None):
    """cfg_profiles of the layers in the working tree, or at git revision `base`."""
    if base is None:
        return _profiles(json.loads(p.read_bytes()) for p in sorted((ROOT / LAYERS).glob('*.json')))
    names = subprocess.run(['git', 'ls-tree', '--name-only', base, LAYERS + '/'], cwd=ROOT, capture_output=True,
                           text=True, check=True).stdout.split()
    return _profiles(json.loads(subprocess.run(['git', 'show', f'{base}:{n}'], cwd=ROOT, capture_output=True,
                                               check=True).stdout) for n in names if n.endswith('.json'))


def extensions():
    """Extension profiles whose installer head and build entry exist in the working tree."""
    return {k: v for k, v in EXTENSIONS.items() if all((ROOT / f).is_file() for f in v)}


def new_profiles(base):
    """{profile: [layer files]} for profiles in the working tree's layers that no layer at `base` carries."""
    known, out = installed(base) | set(extensions()), {}
    for p in sorted((ROOT / LAYERS).glob('*.json')):
        for profile in _profiles([json.loads(p.read_bytes())]) - known:
            out.setdefault(profile, []).append(p.name)
    return out


if __name__ == '__main__':
    base = sys.argv[sys.argv.index('--base') + 1] if '--base' in sys.argv else None
    print('\n'.join(sorted(installed(base))))
