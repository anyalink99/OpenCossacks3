"""Check emitted direct flow plus two Delphi register-convention callback sites."""
from address_link import address_fields, closed_cfg, decode, image_bytes, relocation_types
from capstone import CS_GRP_CALL
from capstone.x86_const import X86_OP_IMM
from runtime_slots import call

CALLBACKS = {
    'system.errorat': (74, 22),
    'system.writeerrormessage': (127, 35),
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


def bind(v, helper, c, n, mapped, idr, source):
    require = helper.require
    source = source['system.pas']
    images = (c, n)
    relocs = tuple(relocation_types(image) for image in images)
    pairs = {}

    def entries(name, address):
        left, = mapped[1, 'system.' + name]
        require(idr['system.' + name] == {address}, 'Different native System routine identity')
        return left, address

    def operand(image, reloc, address):
        require(reloc.get(address) == 3, 'Missing Delphi callback related relocation')
        return int.from_bytes(image_bytes(image, address, 4), 'little')

    def paired(owners, offset):
        return tuple(operand(image, reloc, at + offset) for image, reloc, at in zip(images, relocs, owners))

    def data(pair, extent, writable):
        for image, address in zip(images, pair):
            rva = address - image.OPTIONAL_HEADER.ImageBase
            sec = image.get_section_by_rva(rva)
            require(sec is not None and not sec.Characteristics & 0x20000000
                    and (not writable or sec.Characteristics & 0x80000000)
                    and rva + extent <= sec.VirtualAddress + sec.Misc_VirtualSize,
                    'Different typed System storage range')

    def put(pair, kind, owners, offset, extent, name=None, writable=True):
        if name:
            require((mapped[2, 'system.' + name] | mapped[3, 'system.' + name]) == {pair[0]},
                    'Different named Delphi storage')
        data(pair, extent, writable)
        pairs[pair] = dict(kind=kind, owner=owners, offset=offset, extent=extent, symbol=name)

    err = entries('errorat', 0x403018)
    callback = paired(err, 24)
    require('ErrorProc: procedure (ErrorCode: Byte; ErrorAddr: Pointer);' in source
            and 'if Assigned(ErrorProc) then\n    ErrorProc(errorCode, ErrorAddr);' in source
            and paired(err, 11) == callback, 'Different runtime error callback contract')
    for image, at in zip(images, err):
        require(image_bytes(image, at, 11) == bytes.fromhex('53568bf28bd880e37f833d')
                and image_bytes(image, at + 15, 9) == bytes.fromhex('00740a8bd68bc3ff15'),
                'Different callback non-null guard or EAX/EDX parameter setup')
    put(callback, 'guarded_Delphi_Byte_Pointer_callback_register_ABI', err, 24, 4, 'errorproc')

    runtime_errors = bytes((0,203,204,200,201,215,207,200,205,206,219,216,218,217,202,220,221,
                            222,223,224,225,227,0,228,229))
    remap = paired(err, 56)
    require('reMap: array [TRunTimeError] of Byte' in source and 'reMap[TRunTimeError(errorCode)]' in source
            and 'errorCode <= Byte(High(TRuntimeError))' in source, 'Different bounded error map')
    for image, at, table in zip(images, err, remap):
        require(image_bytes(image, at + 45, 11) == bytes.fromhex('80fb18770a33c08ac38a98')
                and image_bytes(image, table, len(runtime_errors)) == runtime_errors,
                'Different bounded native runtime error table')
    put(remap, 'indexed_runtime_error_byte_table', err, 56, len(runtime_errors), 'remap')

    write = entries('writeerrormessage', 0x4051D8)
    end = entries('finalization', 0x407BAC)
    close = entries('@close', 0x403848)
    stream = paired(end, 36)
    require(stream == paired(write, 31), 'Different output actually passed to callback')
    mode, pos, flush = (paired(write, offset) for offset in (13, 23, 37))
    require('TTextRec = packed record (* must match the size the compiler generates: 460 bytes *)' in source
            and 'TTextIOFunc = function (var F: TTextRec): Integer;' in source
            and 'TTextIOFunc(InOutFunc)(TTextRec(Output));' in source
            and 'fmOutput = $D7B2;' in source, 'Different Delphi TextRec or callback ABI')
    for image, reloc, at, fini, cl, base in zip(images, relocs, write, end, close, stream):
        input_va = operand(image, reloc, fini + 26)
        errout = operand(image, reloc, fini + 46)
        require(input_va + 460 == base and base + 460 == errout
                and all(image_bytes(image, fini + off - 1, 1) == b'\xb8' and call(image, fini + off + 4) == cl
                        for off in (26, 36, 46)), 'Different independently closed Delphi standard streams')
        require(image_bytes(image, at + 10, 3) == b'\x66\x81\x3d'
                and image_bytes(image, at + 17, 6) == bytes.fromhex('b2d77514833d')
                and image_bytes(image, at + 27, 4) == b'\x00\x76\x0b\xb8'
                and image_bytes(image, at + 35, 2) == b'\xff\x15',
                'Different Output mode/buffer guard or TextRec argument')
    put(stream, 'standard_Output_TextRec_460', end, 36, 460, 'output')
    for pair, off, member, width in (
        (mode, 4, 'Mode', 2), (pos, 12, 'BufPos', 4), (flush, 28, 'InOutFunc', 4),
    ):
        require(pair == tuple(a + off for a in stream), 'Different packed TextRec member offset')
        put(pair, 'Output_TextRec_' + member, write, off, width)

    is_console, no_error = (paired(write, offset) for offset in (3, 99))
    require('IsConsole: Boolean;' in source and 'NoErrMsg: Boolean platform = False;' in source
            and 'if IsConsole then\n  begin\n    with TTextRec(Output)' in source
            and 'else if not NoErrMsg then\n    MessageBox(0, runErrMsg, errCaption, 0);' in source,
            'Different source report selection')
    for image, at, no in zip(images, write, no_error):
        require(image_bytes(image, at + 1, 2) == b'\x80\x3d'
                and image_bytes(image, at + 7, 3) == b'\x00\x74\x57'
                and image_bytes(image, at + 97, 2) == b'\x80\x3d'
                and image_bytes(image, at + 103, 3) == b'\x00\x75\x13'
                and image_bytes(image, no, 1) == b'\x00', 'Different report selection flags')
    put(is_console, 'console_report_selection_flag', write, 3, 1, 'isconsole')
    put(no_error, 'message_box_suppression_flag', write, 99, 1, 'noerrmsg')

    caption, newline = (paired(write, off) for off in (109, 78))
    require("errCaption: array[0..5] of Char = 'Error'#0;" in source
            and 'sLineBreak = {$IFDEF LINUX} #10 {$ENDIF} {$IFDEF MSWINDOWS} #13#10 {$ENDIF}' in source,
            'Different source diagnostic literals')
    for image, at, text, crlf in zip(images, write, caption, newline):
        imports = helper.import_thunks(image)
        require(image_bytes(image, text, 6) == b'Error\0' and image_bytes(image, crlf, 4) == b'\r\n\0\0'
                and at + 127 < crlf < at + 140
                and image_bytes(image, at + 75, 3) == b'\x6a\x02\x68'
                and imports(call(image, at + 90)) == (b'kernel32.dll', b'WriteFile'),
                'Different fixed diagnostic literal extent or WriteFile argument')
    put(caption, 'source_error_caption', write, 109, 6, 'errcaption')
    pairs[newline] = dict(kind='body_trailing_explicit_CRLF_literal', owner=write, offset=78, extent=2)
    return pairs
