"""Check emitted direct flow plus Delphi register-convention memory and Variant callback sites."""
from address_link import address_fields, closed_cfg, decode, image_bytes
from capstone import CS_GRP_CALL
from capstone.x86_const import X86_OP_IMM

CALLBACKS = {
    'system.@freemem': (32, 5),
    'system.@varclr': (24, 9),
    'system.@varcopy': (24, 9),
}


def bounded(image, start, upper, label):
    size, offset = CALLBACKS[label]
    if not start + size <= upper <= start + size + 16:
        raise ValueError('Different callback body MAP extent')
    code = image_bytes(image, start, size)
    instructions = decode(code, start)
    fields = address_fields(instructions, start, image)
    dynamic = [i for i in instructions if i.group(CS_GRP_CALL)
               and (len(i.operands) != 1 or i.operands[0].type != X86_OP_IMM)]
    if ([(q.address-start, bytes(q.bytes[:2]), q.size) for q in dynamic] != [(offset, b'\xff\x15', 6)]
            or [(q.offset, q.width, q.kind, q.read_width) for q in fields if q.offset == offset + 2]
            != [(offset + 2, 4, 'image_memory', 4)]):
        raise ValueError('Different relocated Delphi callback call')
    closed_cfg(instructions, start, fields)
    graph = dict(entry=start, end=start + size, upper_bound=upper, fields=[vars(f) for f in fields],
                 callback_offset=offset)
    return code, graph, instructions, fields
