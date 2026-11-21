"""Bind runtime-error data and standard input through Delphi source and native use."""
from address_link import image_bytes, relocation_types
from runtime_slots import call


def bind(v, helper, c, n, mapped, idr, installed, accepted, source):
    require = helper.require
    source = source['system.pas']
    images = (c, n)
    relocations = tuple(relocation_types(image) for image in images)
    pairs = {}

    def entries(compiled, native, address):
        left, = mapped[1, 'system.' + compiled]
        require(idr['system.' + native] == {address}, 'Different native System routine identity')
        return left, address

    def pointers(owners, offsets, prefixes):
        targets = []
        for image, reloc, owner, offset, prefix in zip(images, relocations, owners, offsets, prefixes):
            start = owner + offset
            require(reloc.get(start) == 3
                    and image_bytes(image, start - len(prefix), len(prefix)) == prefix,
                    'Different relocated System data operand')
            targets.append(int.from_bytes(image_bytes(image, start, 4), 'little'))
        return tuple(targets)

    def record(name, pair, owners, offsets, extent, evidence):
        require((mapped[2, 'system.' + name] | mapped[3, 'system.' + name]) == {pair[0]},
                'Different declared System data symbol')
        for image, address in zip(images, pair):
            rva = address - image.OPTIONAL_HEADER.ImageBase
            section = image.get_section_by_rva(rva)
            require(section is not None and not section.Characteristics & 0x20000000
                    and rva + extent <= section.VirtualAddress + section.Misc_VirtualSize,
                    'Different Delphi data section or object extent')
        pairs[pair] = dict(kind='paired_Delphi_System_data', symbol=name, owner=owners,
                           offsets=offsets, extent=extent, evidence=evidence)

    halt = entries('@halt0', '@halt0', 0x405264)
    make_message = entries('makeerrormessage', 'makeerrormessage', 0x40514C)
    write_message = entries('writeerrormessage', 'writeerrormessage', 0x4051D8)
    error = pointers(halt, (49, 45), (b'\x83\x3d',) * 2)
    require('ErrorAddr: Pointer = nil;' in source and 'ErrorAddr := nil;' in source
            and error == pointers(halt, (69, 65), (b'\x33\xc0\xa3',) * 2),
            'Different tested and cleared runtime error pointer')
    for image, at, off, make, write in zip(images, halt, (49, 45), make_message, write_message):
        require(image_bytes(image, at + off + 4, 3) == b'\x00\x74\x11'
                and call(image, at + off + 7) == make and call(image, at + off + 12) == write,
                'Different runtime-error report sequence')
    record('erroraddr', error, halt, (49, 45), 4, 'Halt0 tests and clears the same report pointer')

    exit_dll = entries('exitdll', 'exitdll', 0x4051A8)
    exit_code = pointers(exit_dll, (4, 4), (b'\x31\xc0\x87\x05',) * 2)
    require('ExitCode: Integer = 0;' in source
            and all(image_bytes(image, at + 8, 5) == b'\xf7\xd8\x19\xc0\x40'
                    for image, at in zip(images, exit_dll)), 'Different ExitDll return code exchange')
    record('exitcode', exit_code, exit_dll, (4, 4), 4, 'ExitDll exchanges the same program result')

    finalization = entries('finalization', 'finalization', 0x407BAC)
    close = entries('@close', '@close', 0x403848)
    text_input = pointers(finalization, (26, 26), (b'\xb8',) * 2)
    require('Input: Text;' in source and 'Close(Input);' in source
            and 'Close(Output);' in source and 'Close(ErrOutput);' in source,
            'Different source standard stream close order')
    for image, at, close_text in zip(images, finalization, close):
        for offset in (26, 36, 46):
            require(image_bytes(image, at + offset - 1, 1) == b'\xb8'
                    and call(image, at + offset + 4) == close_text,
                    'Different ordered standard stream teardown')
    (input_owner,) = idr['system.tryopenforinput']
    require(relocations[1].get(input_owner + 5) == 3
            and image_bytes(n, input_owner + 3, 6) == b'\x81\xfb' + text_input[1].to_bytes(4, 'little'),
            'Different native standard input check')
    record('input', text_input, finalization, (26, 26), 332, 'First TextRec in finalization and input-open check')

    message = pointers(write_message, (51, 51), (b'\x68',) * 2)
    require(message == pointers(write_message, (114, 114), (b'\x68',) * 2)
            and "runErrMsg: array[0..29] of Char = 'Runtime error     at 00000000'#0;" in source,
            'Different runtime error message declaration or consumers')
    for image, target, at in zip(images, message, write_message):
        imports = helper.import_thunks(image)
        require(image_bytes(image, target, 30) == b'Runtime error     at 00000000\0'
                and imports(call(image, at + 63)) == (b'kernel32.dll', b'WriteFile')
                and imports(call(image, at + 120)) == (b'user32.dll', b'MessageBoxA'),
                'Different runtime error message data or consumers')
    record('runerrmsg', message, write_message, (51, 51), 30, 'Fixed message passed to WriteFile and MessageBoxA')

    digits = pointers(make_message, (67, 67), (b'\x83\xe2\x0f\x8a\x92',) * 2)
    require("dig : array [0..15] of Char = '0123456789ABCDEF';" in source
            and 'dig[Addr and $F]' in source
            and all(image_bytes(image, at, 16) == b'0123456789ABCDEF'
                    for image, at in zip(images, digits)), 'Different bounded hexadecimal digit table')
    record('dig', digits, make_message, (67, 67), 16, 'Source array indexed by the four-bit runtime error digit')
    return pairs
