"""Check both exception class operands against actual linked Delphi VMTs."""
from address_link import address_fields, relocation_types
from trial import read, require, v


SYMBOL = 'Forms.TApplication.HandleException'
EXCEPTION_CLASSES = ('Exception', 'EAbort')


def exception_cells(compiled, native, consumers):
    source = (v.D / 'recovered/pascal-vcl-142/Forms.pas').read_text(encoding='latin1')
    require('if ExceptObject is Exception then' in source and 'if not (ExceptObject is EAbort) then' in source,
            'Application exception source tests differ')
    ca, code, va, raw = consumers[SYMBOL]
    artifacts = (compiled, ca, code), (native, va, raw)
    address_operands = [{field.offset: field for field in address_fields(v.decode(body, start), start, image)}
                        for image, start, body in artifacts]
    classes = read(v.D / 'reference/delphi_metadata.json')
    require(classes['input_sha256'] == v.sha(native.__data__), 'Native metadata checksum differs')
    for name in EXCEPTION_CLASSES:
        cv, nv = v.s.class_identity(compiled, native, name)
        offset, = [at for at, field in address_operands[0].items() if field.target == cv - 76]
        pair = [side[offset] for side in address_operands]
        native_class, = [row for row in classes['classes'] if row['name'] == name and row['vmt'] == nv]
        for field, (image, _, _), vmt in zip(pair, artifacts, (cv, nv)):
            cell = field.target
            require(field.kind == 'image_memory' and field.width == 4 and cell == vmt - 76
                    and relocation_types(image).get(cell) == 3 and v.s.ptr(image, cell) == vmt
                    and v.s.ptr(image, vmt - 40) == native_class['size'], 'Application comparison class differs: ' + name)
        yield pair[0].target, pair[1].target, dict(kind='Application exception comparison by relocated class',
            class_name=name, vmts=[cv, nv], size=native_class['size'], operand_offset=offset)
