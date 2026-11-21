"""Exact Delphi scopes for a lexical toolbar helper, constructor, and typed calls."""
from address_link import address_fields, closed_cfg, decode, image_bytes, relocation_types
from runtime_slots import call, slot


def closed(require, pe, start, upper, size, padding, finalizers=()):
    require(upper == start + size + len(padding)
            and (not padding or image_bytes(pe, start + size, len(padding)) == padding),
            'Different independently mapped Delphi extent')
    body = image_bytes(pe, start, size)
    ins = decode(body, start)
    fields = address_fields(ins, start, pe)
    closed_cfg(ins, start, fields, finalizers)
    return body, ins, fields


def socket_body(require, pe, start, upper, finally_at, cleanup_at):
    body, ins, fields = closed(require, pe, start, upper, 108, b'', (finally_at,))
    require(body[:10] == bytes.fromhex('558bec6a005333db5568')
            and slot(pe, start + 10) == start + 95 and body[14:20] == bytes.fromhex('64ff33648923'),
            'Different EBX managed-string frame registration')
    require(body[20:35] == bytes.fromhex('51b90200000087ca8b18ff53608bd8')
            and body[73:82] == bytes.fromhex('33c05a595964891068')
            and slot(pe, start + 82) == start + 102,
            'Different stack socket argument roles or normal exception frame leave')
    require(body[86:89] == bytes.fromhex('8d45fc') and call(pe, start + 89) == cleanup_at
            and body[94:96] == b'\xc3\xe9'
            and start + 100 + int.from_bytes(body[96:100], 'little', signed=True) == finally_at
            and body[100:] == bytes.fromhex('ebf08bc35b595dc3'),
            'Different exact dispatched AnsiString cleanup or register return ABI')
    require({i.address - start for i in ins if 'fs:' in i.op_str} == {14, 17, 78}
            and {i.address - start for i in ins if i.mnemonic == 'call' and len(i.operands) == 1
                 and '[' in i.op_str} == {30}, 'Different complete frame and indirect call sites')
    return body, dict(role='managed_AnsiString_EBX', registration=8, handler=95,
                      cleanup=86, normal_resume=102, vmt_call=30, vmt_offset=96,
                      instruction_sizes=[i.size for i in ins]), ins, fields


def controls_body(require, pe, start, upper):
    body, ins, fields = closed(require, pe, start, upper, 49, b'\x8d\x40\x00')
    require(body[:5] == bytes.fromhex('538bd8833d') and body[10:13] == b'\x75\x05\xe8'
            and body[17:19] == b'\x83\x3d' and body[24:29] == bytes.fromhex('740b53ff15')
            and body[33:] == bytes.fromhex('85c0750433c0eb02b001f6d81bc05bc3')
            and {i.address - start for i in ins if i.mnemonic == 'call' and '[' in i.op_str} == {27},
            'Different guarded stdcall, register argument or LongBool return')
    return body, dict(role='typed_Win32_common_control_procedure_cell', guard=17, call=27,
                      argument='PInitCommonControlsEx', return_width=4,
                      instruction_sizes=[i.size for i in ins]), ins, fields


def toolbar(v, helper, c, n, mapped, idr, accepted, installed, row, source, paired_fields):
    require = helper.require
    parent, nc = 0x45D0C8, 0x45CADC
    cc, = mapped[1, 'comctrls.calcsize']
    cp, = mapped[1, 'comctrls.ttoolbar.wrapbuttons']
    require(row['source']['parent'] == 'function TToolBar.WrapButtons(var NewWidth, NewHeight: Integer): Boolean;'
            and 'function WrapHorz(CX: Integer): Integer;' in source
            and 'function WrapSizeVert(var CX, CY: Integer): Integer;' in source
            and idr['comctrls.calcsize'] == {nc} and idr['comctrls.wrapsizehorz'] == {row['va']},
            'Different lexical toolbar signatures')
    rec = installed[parent]
    size = rec['size']
    require(accepted[parent]['ranges'] == [[parent, parent + size]]
            and v.sha(image_bytes(n, parent, size)) == rec['baseline_sha256'],
            'Different retained WrapButtons native owner or size')
    pairs = paired_fields(v, c, n, cp, parent, size)
    old = {p['offset']: p for p in rec['link_proof']['patches']}
    ch, nh = row['compiled_va'], row['va']
    cv, nv = next(iter(mapped[1, 'comctrls.wrapsizevert'])), 0x45CF0C
    for offset, left, right in ((297, cv, nv), (312, ch, nh), (325, cc, nc)):
        a, b = pairs[offset]
        require(a.kind == b.kind == 'relative_branch' and (a.target, b.target) == (left, right)
                and (call(c, cp + offset - 1), call(n, parent + offset - 1)) == (left, right)
                and old[offset]['native_target'] == right and old[offset]['evidence'] == 'pinned_symbol_binding',
                'Different independently retained WrapButtons call site')
    callee_c, = mapped[1, 'comctrls.wraphorz']
    callee_n = 0x45CCE4
    require(idr['comctrls.sub_0045cce4'] == {callee_n} and idr['comctrls.wrapsizevert'] == {nv},
            'Different independent native lexical symbols')
    for d7, base, first, second, calc, entry in (
        (c, cv, 44, 75, cc, callee_c), (n, nv, 49, 80, nc, callee_n)):
        require(call(d7, base + first) == entry and call(d7, base + second) == entry
                and call(d7, base + first + 16) == calc and call(d7, base + second + 16) == calc
                and image_bytes(d7, base + first - 6, 6) == bytes.fromhex('8b45085033c0')
                and image_bytes(d7, base + second - 6, 6) == bytes.fromhex('50b8ffffff7f'),
                'Different sibling wrap calls with zero and MaxInt width and parent static link')
    for pe, base, callee in ((c, ch, callee_c), (n, nh, callee_n)):
        for offset in (24, 39, 76, 107, 144):
            require(call(pe, base + offset) == callee and image_bytes(pe, base + offset + 5, 1) == b'\x59',
                    'Different parent link stack cleanup after WrapHorz')
    owner = dict(kind='exact_retained_lexical_toolbar_call', parent=parent, operand=312,
                 parent_sha256=rec['baseline_sha256'], parent_declaration=row['source']['parent'])
    return owner, {(callee_c, callee_n): dict(kind='paired_sibling_WrapHorz_calls',
                    parent=parent, sibling=nv, sibling_compiled=cv, initial_widths=[0, 0x7fffffff],
                    declaration='function WrapHorz(CX: Integer): Integer;'),
                   (cc,nc): dict(kind='retained_CalcSize_call', parent=parent, operand=325,
                                 declaration='procedure CalcSize(var CX, CY: Integer);')}
