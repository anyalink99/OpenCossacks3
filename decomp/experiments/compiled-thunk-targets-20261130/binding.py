"""Binding rule v1: interface adjustor thunk jumps to methods installed in another layer, bound by MAP symbol.

compiled-typeinfo-tails-20261130 owns the head and padding of every adjustor thunk of a paired class, but its rel32
`jmp` operand only when the jump target is an installed body of the same layer (a pinned patch or the body's
link_proof compiled_va). Many thunks jump to a method that another layer installs (System/Classes `_AddRef`,
`_Release`, `QueryInterface`, SynEdit plugin methods, ...). This rule binds such a target:

  1. T  = the compiled jump target in the paired layer L (fresh compile of L);
  2. s  = the detailed-MAP public symbol at exactly T in that compile of L (e.g. `TComponent._AddRef`); the
          symbol must be the only public at T and must occur at no other address of that MAP (no overloads);
  3. F  = the unique installed function (any recovered_pascal layer L2 of the manifest view) whose native entry
          `va` is the native thunk's jump target and whose link_proof has a compiled_va C;
  4. the fresh compile of L2 must carry the same symbol s at exactly C, also unique in its MAP.
  The rel32 is then encoded from F's native entry (placement key `addr@<va>`, provenance ['symbol', L2, F, s]) and
  the thunk's own native position, as for the accepted family.

Soundness. Step 3 uses the native jump target only to *propose* one installed function; the binding holds only when
two independent fresh compiles agree that the paired declaration's thunk (L) and the installed body F (L2) are the
same Pascal routine: a routine name that is unique in both MAPs names one routine of the program, F is proven byte-exact at its
native address by its own layer, and the class itself is paired by the accepted rule (same name, same layout of the
thunk). A wrong proposal yields another symbol in L2 and is refused; a target without a MAP symbol (anonymous code)
is refused. The verifier repeats all compiles afresh, with no cache.
"""
from hashlib import sha256
import re
import shutil
import tempfile
from pathlib import Path

import describe as dsc

MAPS = {}       # sha256(image) -> {code va: public symbol}
CONTEXT = {}    # 'place': current plan.Placements, 'installed': plan.layers() of the manifest view
_images = {}    # layer key -> image (one fresh compile per layer and process)
PUBLIC = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', re.M)


def parse_map(text, image):
    """{va: symbol} of the CODE segment publics of a Delphi detailed MAP."""
    img = dsc.Image(image)
    start = img.sections[0][0]
    out = {}
    publics = text.find('Publics by Value')
    if publics < 0:
        return out
    end = text.find('Line numbers', publics)
    for off, name in PUBLIC.findall(text[publics:end if end > 0 else None]):
        va = start + int(off, 16)
        out.setdefault(va, set()).add(name)
    count = {}
    for names in out.values():
        for name in names:
            count[name] = count.get(name, 0) + 1
    # one name per address and one address per name (overloads and duplicates are not bindable)
    return {va: next(iter(names)) for va, names in out.items() if len(names) == 1 and count[next(iter(names))] == 1}


def install(dsc_module, plan):
    """Replace plan.compile_layer (keeps the MAP), record Placements and layers, replace describe.model."""
    original_model = dsc_module.model

    def compile_layer(settings, scratch):
        rc = plan.carriers()
        home = Path(tempfile.mkdtemp(prefix='t', dir=scratch))
        try:
            work = home / 'w'
            _, map_path = rc.compile_workspace(work, settings)
            image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
            MAPS[sha256(image).hexdigest()] = parse_map(Path(map_path).read_text(encoding='latin1'), image)
        finally:
            shutil.rmtree(home, ignore_errors=True)
        return image
    plan.compile_layer = compile_layer

    init = plan.Placements.__init__

    def placements_init(self, *args):
        init(self, *args)
        CONTEXT['place'] = self
    plan.Placements.__init__ = placements_init

    layers = plan.layers

    def all_layers(manifest):
        out = layers(manifest)
        CONTEXT['installed'] = out
        CONTEXT['plan'] = plan
        return out
    plan.layers = all_layers

    def model(compiled, ccell, native, ncell, resolve, self_key, resolve_address=lambda value: None):
        kind, name, rows, refused = original_model(compiled, ccell, native, ncell, resolve, self_key, resolve_address)
        unbound = [role for role, why in refused if why == 'unbound branch target']
        if not self_key.startswith('VMT:') or not unbound:
            return kind, name, [], []
        return (kind, name) + bind(compiled, ccell, native, ncell, self_key, unbound)
    dsc_module.model = model


def layer_image(key):
    if key not in _images:
        settings = CONTEXT['installed'][key][0]
        scratch = Path('C:/Temp') if Path('C:/Temp').is_dir() else Path(tempfile.gettempdir())
        _images[key] = CONTEXT['plan'].compile_layer(settings, scratch)
    return _images[key]


def functions_at(va):
    out = []
    for key, (settings, functions) in CONTEXT['installed'].items():
        for f in functions:
            if f.get('va') == va and (f.get('link_proof') or {}).get('compiled_va') is not None:
                out.append((key, f))
    return out


def bind(compiled, ccell, native, ncell, self_key, roles):
    _, _, left = dsc.vmt_layout(compiled, ccell)
    _, _, right = dsc.vmt_layout(native, ncell)
    left = {r[0]: r for r in left}
    right = {r[0]: r for r in right}
    cmap = MAPS.get(sha256(compiled.data).hexdigest())
    rows, refused = [], []
    for role in roles:
        _, rel, _, target, width = left[role]
        _, nrel, _, ntarget, nwidth = right[role]
        if (rel, width) != (nrel, nwidth) or cmap is None:
            refused.append((role, 'layout or MAP'))
            continue
        symbol = cmap.get(target)
        if symbol is None:
            refused.append((role, 'no MAP symbol at the compiled target'))
            continue
        found = functions_at(ntarget)
        if len(found) != 1:
            refused.append((role, 'no unique installed function at the native target'))
            continue
        key, f = found[0]
        image = layer_image(key)
        other = MAPS.get(sha256(image).hexdigest(), {})
        if other.get(f['link_proof']['compiled_va']) != symbol:
            refused.append((role, 'symbol differs in the installing layer'))
            continue
        place = CONTEXT['place'].add('addr@%08x' % ntarget, ntarget, ['symbol', key, f['name'], symbol])
        rows.append((role, ncell + rel, width, ['branch', place, self_key, rel + 4]))
    return rows, refused
