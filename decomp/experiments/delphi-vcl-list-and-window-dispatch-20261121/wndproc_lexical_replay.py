"""Recheck WndProc lexical calls and the typed Pascal string/indirect-call ABI."""
from address_link import address_fields, image_bytes, prove_body, relocation_types, replay_link
from runtime_slots import call, slot


def recover(v, helper, c, n, mapped, idr, batch, source, refs, candidate, accepted, installed):
    require = helper.require
    ca, va = candidate['compiled_va'], candidate['va']
    instructions = batch.source_index(source)
    native = 0x47B9F8
    require(native in idr['forms.default'] and installed[native]['size'] == 58 and
            accepted[native]['ranges'] == [[native, native + 58]],
            'Different accepted WndProc nested default procedure')
    options = []
    for start in mapped[1, 'forms.default']:
        try:
            typed = batch.source_owner(instructions, refs, 'forms.default', start, 58)
        except batch.Refused:
            continue
        if typed['parent'] == candidate['source']['declaration']:
            options.append((start, typed))
    (nested, decl), = options
    original = image_bytes(n, native, 58)
    require(v.sha(original) == installed[native]['baseline_sha256'], 'Different retained nested procedure bytes')
    emitted = image_bytes(c, nested, 58)
    native_import, compiled_import = call(n, native + 42), call(c, nested + 42)
    symbol = b'user32.dll', b'DefWindowProcA'
    require(helper.import_thunks(c)(compiled_import) == helper.import_thunks(n)(native_import) == symbol,
            'Different nested native DefWindowProcA')
    patches = prove_body(emitted,nested,c,original,native,n,{compiled_import:native_import})
    link = dict(schema=1, compiled_va=nested, native_va=native, size=58,
                compiled_sha256=v.sha(emitted), native_sha256=v.sha(original),
                instruction_sizes=[q.size for q in v.decode(emitted,nested)], patches=patches,
                compiled_finally_handlers=[])
    require(replay_link(emitted,nested,c,native,link) == original, 'Different entire lexical default replay')
    offsets = (511,575,596,648,660,809,821,1640,1659,1703)
    text = source.read_text(encoding='latin1')
    expected = b'RegisterAutomation\0'
    roots = ca, va
    literal = []
    for image, start, local in zip((c,n), roots, (nested,native)):
        require(all(call(image,start + off) == local for off in offsets),
                'Different exact WndProc lexical default call sites')
        addr = slot(image,start + 1024)
        sec = image.get_section_by_rva(addr - image.OPTIONAL_HEADER.ImageBase)
        require(sec and not sec.Characteristics & 0x80000000 and
                image_bytes(image,addr,len(expected)) == expected and
                not any(addr <= at < addr + len(expected) for at in relocation_types(image)),
                'Different procedure-name PChar operand')
        require(helper.import_thunks(image)(call(image,start + 1038)) == (b'kernel32.dll', b'GetProcAddress'),
                'Different Pascal Win32 procedure lookup ABI')
        require(image_bytes(image,start + 1073,3) == b'\xff\x55\xf4',
                'Different stdcall pointer slot')
        literal.append(addr)
    require("GetProcAddress(FTestLib, 'RegisterAutomation')" in text and
            'TInitTestLibrary = function(Size: DWord; PAutoClassInfo: Pointer): Boolean; stdcall;' in text,
            'Different typed stdcall and PChar source declaration')
    return {
        (nested,native): dict(kind='exact_accepted_lexical_Default',declaration=decl,native_sha256=v.sha(original),
                              call_sites=offsets,pin=link),
        tuple(literal): dict(kind='paired_exact_PChar_procedure_name',size=len(expected),operand=1024,
                             payload=expected.hex(),stdcall_arguments=['DWORD','Pointer']),
    }
