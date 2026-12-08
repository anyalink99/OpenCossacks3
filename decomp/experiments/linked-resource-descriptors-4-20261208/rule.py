"""Import cells of bound resourcestring descriptors read by one game reader (linked-resource-descriptors-4-20261208).

COORDINATOR 2026-12-08 (DATA14W blocked cells, extension of linked-resource-descriptors-20261128's import cells):
version 1 owned the DATA import cell of a descriptor only when the game and the editor both had one; a game reader is
enough evidence when it is the only reader in the build and reads the cell as a resourcestring record pointer.

import_cell(img, descriptor, manifest_functions, load_res_string) -> (cell, reader) or a refusal string. All must hold:
  * exactly one 4-aligned DATA cell C is relocated and holds the descriptor address (an unrelocated dword does not
    count; two cells are ambiguous);
  * exactly one relocated reference to C exists in the image, in CODE: the operand of `mov eax, [C]` (A1 C);
  * that instruction lies in an installed, accepted Pascal body whose link proof pins it (`pinned_symbol_binding`
    patch at the operand with native_target C, read, width 4);
  * the next instruction is `call LoadResString` (the entry of the installed System.LoadResString body), so EAX = C's
    value is passed as the PResStringRec argument; any other use is a reader of another type.
"""
import struct

CODE, DATA = 'CODE', 'DATA'


def import_cell(img, descriptor, functions, load_res_string):
    """img: .relocs (set), .secname(va), .u32(va), .read(va, n). functions: [(va, size, link_proof patches)]."""
    cells = [c for c in img.relocs if img.secname(c) == DATA and c % 4 == 0 and img.u32(c) == descriptor]
    if not cells:
        return 'no_import_cell'
    if len(cells) != 1:
        return 'several_import_cells'
    cell, = cells
    sites = [s for s in img.relocs if img.u32(s) == cell]
    if not sites:
        return 'no_reader'
    if len(sites) != 1:
        return 'several_references'
    site, = sites
    if img.secname(site) != CODE or img.read(site - 1, 1) != b'\xa1':
        return 'reader_not_mov_eax'
    body = [f for f in functions if f[0] <= site - 1 and site + 4 <= f[0] + f[1]]
    if len(body) != 1:
        return 'reader_not_in_one_installed_body'
    va, size, patches = body[0]
    pins = [p for p in patches if va + p['offset'] == site and p.get('native_target') == cell]
    if len(pins) != 1 or pins[0].get('evidence') != 'pinned_symbol_binding' or pins[0].get('width') != 4 \
            or pins[0].get('relative') or pins[0].get('kind') != 'image_memory':
        return 'reader_not_pinned'
    after = site + 4
    if img.read(after, 1) != b'\xe8':
        return 'reader_of_another_type'
    target = (after + 5 + struct.unpack('<i', img.read(after + 1, 4))[0]) & 0xffffffff
    if target != load_res_string:
        return 'reader_of_another_type'
    return cell, dict(body=va, instruction=site - 1, call=after, load_res_string=target)
