"""Family-specific witnesses for the shared VCL142 carrier."""
import importlib.util
import json
from pathlib import Path

EXPERIMENTS = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location('shared_graphics', EXPERIMENTS/'graphics-dpi-20261118/verify.py')
graphics = importlib.util.module_from_spec(spec)
spec.loader.exec_module(graphics)
forms = graphics.forms
v = forms.v


def forms_evidence(ctx):
    source = (ctx.folder/'Forms.pas').read_text(encoding='latin1')
    for witness in ('HintHook: HHOOK;', 'HintThread: THandle;', 'HintDoneEvent: THandle;',
                    'HintThreadID: DWORD;', 'HintHook := SetWindowsHookEx(', 'HintThread := CreateThread(',
                    'HintDoneEvent := CreateEvent(', 'HintThreadID := GetCurrentThreadID;'):
        assert witness in source, witness
    funcs = forms.named_functions(ctx.entries)
    apis = forms.call_boundaries(ctx.built, ctx.native, ctx.entries, ctx.boundaries)
    # These three named routines witness shared BSS identities. The strict per-body
    # checks still independently bound and prove the code selected for acceptance.
    bodies = {}
    for name in forms.TARGETS:
        at, va = funcs[name]
        [chunk] = ctx.index['ranges'][str(va)]['chunks']
        size = chunk['end'] - va
        assert chunk['start'] == va and size <= ctx.bounds['Forms'][at]['upper_bound'] - at
        bodies[name] = ((v.image_bytes(ctx.built, at, size),), (v.image_bytes(ctx.native, va, size),))
    cells, witnesses = forms.storage_bindings(ctx.built, ctx.native, ctx.entries, funcs, apis, bodies, ctx.boundaries)
    pairs = [*funcs.values(), *apis.values(), *cells.values()]
    assert len(dict(pairs)) == len(pairs)
    query = forms.x.query(ctx.native, ctx.index, cells['HintHook'][1], 1, 4)
    evidence = dict(named_entries=funcs, import_thunks=apis, retained_cells=cells,
                    assignment_witnesses=witnesses, hint_hook_query=query)
    return dict(pairs), [], evidence


def graphics_evidence(ctx):
    source = (ctx.folder/'Graphics.pas').read_text(encoding='latin1')
    bindings, spans, witnesses, writes = graphics.gather(
        ctx.built, ctx.native, ctx.entries, source, ctx.boundaries, ctx.index)
    [family] = forms.read(graphics.forecast)['families']
    assert family['api_stores'][0]['store_va'] == writes['Graphics.ScreenLogPixels']
    return bindings, spans, dict(binding_evidence=witnesses)


def resolve(ctx, unit, oracle):
    adapter = {'Forms': forms_evidence, 'Graphics': graphics_evidence}[unit]
    bindings, spans, evidence = adapter(ctx)
    for key, value in evidence.items():
        assert json.loads(json.dumps(value)) == oracle[key], 'Changed binding witness: ' + key
    return bindings, spans
