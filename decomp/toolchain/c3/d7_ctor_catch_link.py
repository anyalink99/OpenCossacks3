"""Complete Delphi 7 constructor CFG with an explicit catch and class epilogue."""
from types import FunctionType

import d7_except_cfg_v2 as catch_graph
import d7_except_link_v2 as linker
from address_link import decode, image_bytes


PROFILE = 'd7-except-class-constructor-catch-v1'
SIZE = 149
FS_UNLINK = b'\x64\x8f\x05\x00\x00\x00\x00'


class _TypedConstructorPop:
    """Present the already verified outer allocation-frame operation to the catch walk."""

    def __init__(self, instruction):
        self._instruction = instruction
        operand, = instruction.operands
        # The nested catch checker handles explicit Delphi try/except frame
        # operations. This outer one has already been validated separately.
        memory = type(operand).from_buffer_copy(bytes(operand))
        memory.mem.segment = 0
        self.operands = [memory]

    def __getattr__(self, attribute):
        return getattr(self._instruction, attribute)


class _ConstructorDecoder:
    def __init__(self, decoder, unlink):
        self._decoder = decoder
        self._unlink = unlink

    @property
    def detail(self):
        return self._decoder.detail

    @detail.setter
    def detail(self, value):
        self._decoder.detail = value

    def disasm(self, data, address, count=0):
        for instruction in self._decoder.disasm(data, address, count):
            if instruction.address == self._unlink and bytes(instruction.bytes) == FS_UNLINK:
                yield _TypedConstructorPop(instruction)
            else:
                yield instruction


class _ConstructorCapstone:
    def __init__(self, unlink):
        self._unlink = unlink

    def Cs(self, arch, mode):
        return _ConstructorDecoder(catch_graph.cs.Cs(arch, mode), self._unlink)

    def __getattr__(self, attribute):
        return getattr(catch_graph.cs, attribute)


def bounded(image, start, upper, runtimes):
    require = catch_graph.require
    require(upper - start in (SIZE, SIZE+3), 'constructor_catch_map_extent')
    if upper != start+SIZE:
        require(image_bytes(image,start+SIZE,3) == b'\x8d\x40\x00', 'constructor_catch_map_alignment')
    raw = image_bytes(image, start, SIZE)
    ins = decode(raw, start)
    by = {i.address-start:i for i in ins}
    require(raw[:16] == bytes.fromhex('558bec83c4f853565784d2740883c4f0')
            and raw[21:37] == bytes.fromhex('8bd98855fb8945fc8b45fc885849b201')
            and raw[115:124] == bytes.fromhex('8b45fc807dfb00740f')
            and raw[129:] == FS_UNLINK + bytes.fromhex('83c40c8b45fc5f5e5b59595dc3'),
            'constructor_catch_outer_register_and_stack_ABI')
    require(by[11].operands[0].imm == start+21 and by[122].operands[0].imm == start+139
            and by[16].mnemonic == by[124].mnemonic == 'call'
            and by[16].operands[0].imm == runtimes['class_create']
            and by[124].operands[0].imm == runtimes['after_construction'],
            'constructor_catch_outer_runtime_and_guards')
    graph = FunctionType(catch_graph.bounded.__code__, {
        **catch_graph.bounded.__globals__,
        'cs': _ConstructorCapstone(start+129),
    })
    code, shape, _, fields = graph(image, start, upper, runtimes)
    require(code == raw and shape['frames'] == [
        dict(role='any', registration=53, handler=89, unlink=79, resume=115, entries=[94])
    ] and shape['completions'] == [[105,'raise'],[110,'done']],
            'constructor_catch_inner_frame_and_runtime_completion')
    edges = {(a,b,kind) for a,b,kind in shape['edges']}
    restrict = {
        13:{(11,'fallthrough')}, 16:{(13,'fallthrough')},
        21:{(11,'direct'),(16,'fallthrough')}, 115:{(87,'direct'),(110,'fallthrough')},
        124:{(122,'fallthrough')}, 129:{(124,'fallthrough')}, 136:{(129,'fallthrough')},
        139:{(122,'direct'),(136,'fallthrough')},
    }
    require(all({(a,kind) for a,b,kind in edges if b==dest} == sources
                for dest,sources in restrict.items()), 'constructor_catch_no_outer_guard_bypass')
    shape['class_allocation_frame'] = dict(create=16, register_guard=9, flag_local=-5,
             after=124, after_guard=118, unlink=129, restore=136, return_at=148)
    return code, shape, ins, fields


_globals = {**linker.prove.__globals__, 'bounded':bounded, 'PROFILE':PROFILE}
prove = FunctionType(linker.prove.__code__, _globals)
replay = FunctionType(linker.replay.__code__, _globals, argdefs=linker.replay.__defaults__)
