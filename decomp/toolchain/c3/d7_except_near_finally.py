"""Verify Delphi nested finally frames with a near jump to the cleanup entry."""
from types import FunctionType

import d7_except_emitted_tails as graph
import d7_except_link_v4 as linker


PROFILE = 'd7-except-near-finally-v5'
SCOPE = 'compiler_tail_profile_scope'


def _require_near_scope(condition, reason):
    # Everything except v4's profile selector remains an unconditional check.
    if reason == SCOPE:
        graph.require(not condition, 'near_finally_existing_profile')
    else:
        graph.require(condition, reason)


_rebuild_graph = FunctionType(graph.bounded.__code__, {
    **graph.bounded.__globals__,
    'require': _require_near_scope,
})


def bounded(image, start, upper, runtimes):
    code, cfg, instructions, fields = _rebuild_graph(image,start,upper,runtimes)
    by_offset = {i.address-start:i for i in instructions}
    frames = cfg['frames']
    graph.require(len(frames)>=2 and all(f['role']=='finally' for f in frames),
                  'near_finally_nested_frames')
    near = []
    for frame in frames:
        offset = frame['handler']+5
        bridge = by_offset[offset]
        graph.require(bridge.mnemonic=='jmp' and bridge.operands[0].imm==start+frame['cleanup'],
                      'near_finally_cleanup_branch')
        if bridge.size==5:
            near.append(offset)
    graph.require(near,'near_finally_rel32_bridge_required')
    cfg['near_finally_continuations'] = near
    return code,cfg,instructions,fields


_globals = {**linker.prove.__globals__,'bounded':bounded,'PROFILE':PROFILE}
prove = FunctionType(linker.prove.__code__, _globals)
replay = FunctionType(linker.replay.__code__, _globals, argdefs=linker.replay.__defaults__)
prove.__kwdefaults__ = linker.prove.__kwdefaults__
