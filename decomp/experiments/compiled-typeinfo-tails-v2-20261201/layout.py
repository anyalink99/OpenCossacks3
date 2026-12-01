"""Pinned-layout fresh compile of an installed layer (v2 of compiled-typeinfo-tails-20261130 plan.compile_layer).

DCC32 (Delphi 7.0) does not always emit the same code for the same pinned sources. Measured on the SynEdit
carrier pascal-synedit79 (SynLocaleProbe.dpr, 2026-12-01): in some compiles the `Exit` at SynEditHighlighter.pas
line 507 (nested function LoadNewStyle of TSynHighlighterAttributes.LoadFromBorlandRegistry, inside
try..finally / try..finally / try..except) leaves its try frame with
`pop dword ptr fs:[0]; add esp, 8` (10 bytes) instead of `xor eax, eax; pop edx; pop ecx; pop ecx;
mov fs:[eax], edx` (8 bytes). After 4-byte procedure alignment every later routine, literal and table of the
image moves by 4 bytes, so the installed link proofs (compiled_va, compiled_sha256) of all later bodies no longer
hold in that image. Sources, settings, compiler and library DCUs are identical in both outcomes, and no other
module segment changes size; this is the "two layouts" of fixed-map-bindings-127/mixed.py `synedit_artifact`.

compile_layer(plan, settings, functions, scratch) compiles with the v1 plan.compile_layer (SHA-pinned below) and
returns the first image of at most ATTEMPTS fresh compiles in which the pinned layout identity holds: every
installed body of the layer with a link_proof `compiled_va` and `compiled_sha256` hashes, over its `size` bytes at
`compiled_va`, to `compiled_sha256` (the identity the accepted proofs of these bodies already pinned). A layer
whose identity never holds raises. The family checks that consume the image are unchanged; the identity only
selects which of the compiler's outputs they read, as synedit_artifact does for the whole-EXE build.
"""
from hashlib import sha256
from pathlib import Path
import sys

PLAN = Path(__file__).resolve().parent.parent / 'compiled-typeinfo-tails-20261130' / 'plan.py'
PLAN_SHA256 = '010308c5ff224ff0a5632ec33c3864e9764c800ceaa4bcddccb42916df7c890e'
ATTEMPTS = 5


def identity_rows(functions):
    """[(name, compiled_va, size, compiled_sha256)] of the installed bodies with a pinned compiled identity."""
    out = []
    for f in functions:
        lp = f.get('link_proof') or {}
        if lp.get('compiled_va') is not None and lp.get('compiled_sha256'):
            out.append((f['name'], lp['compiled_va'], f['size'], lp['compiled_sha256']))
    return out


def mismatches(dsc, image, rows):
    """Names of the identity rows that the image does not reproduce."""
    img = dsc.Image(image)
    bad = []
    for name, va, size, expected in rows:
        try:
            got = sha256(img.bytes(va, size)).hexdigest()
        except ValueError:
            got = None
        if got != expected:
            bad.append('%s@%08x' % (name, va))
    return bad


def compile_layer(plan, settings, functions, scratch, attempts=ATTEMPTS):
    """Fresh compile of one layer (v1 plan.compile_layer) in the pinned layout; returns the image bytes."""
    if sha256(Path(plan.__file__).read_bytes()).hexdigest() != PLAN_SHA256 or Path(plan.__file__).resolve() != PLAN:
        raise ValueError('Not the pinned compiled-typeinfo-tails-20261130 plan.py: ' + str(plan.__file__))
    rows = identity_rows(functions)
    seen = []
    for attempt in range(attempts):
        image = plan.compile_layer(settings, scratch)
        bad = mismatches(plan.dsc, image, rows)
        if not bad:
            return image
        seen.append(len(bad))
        print('layout: %s compile %d/%d differs from the pinned layout in %d bodies (first %s)'
              % (plan.layer_key(settings), attempt + 1, attempts, len(bad), bad[0]), file=sys.stderr, flush=True)
    raise ValueError('Fresh Delphi output failed the pinned layout identity in %d compiles: %s %s'
                     % (attempts, plan.layer_key(settings), seen))
