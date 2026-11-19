"""Identify the JPEG decoder's retained stream class and error manager template."""
import re

from address_link import address_fields, relocation_types, resource_string_identity
from trial import read, require, v


RESOURCE_LOADER = v.D / 'experiments/imagelist-construction-20261118/verify.py'
CALLBACKS = ('JpegError', 'EmitMessage', 'OutputMessage', 'FormatMessage', 'ResetErrorMgr')


def bindings(compiled, native, mapped, idr, map_text, consumers):
    source = (v.D / 'recovered/pascal-fast-script-98aa/jpeg.pas').read_text(encoding='latin1')
    require('FImage.FData := TMemoryStream.Create;' in source, 'JPEG stream owner changed')
    left_vmt, right_vmt = v.s.class_identity(compiled, native, 'TMemoryStream')
    c_stream, n_stream = left_vmt - 76, right_vmt - 76
    stream = v.scene.class_cell(compiled, c_stream, native, n_stream)
    require(stream and stream['compiled_class']['name'] == stream['native_class']['name'] == 'TMemoryStream'
            and stream['compiled_class']['instance_size'] == stream['native_class']['instance_size'] == 20,
            'Memory stream class or size changed')
    yield c_stream, n_stream, stream

    template, = re.findall(r'jpeg_std_error:\s*jpeg_error_mgr\s*=\s*\((.*?)\);', source, re.S)
    require(tuple(re.findall(r':\s*(\w+)', template)) == CALLBACKS, 'Unexpected JPEG error template source')
    ca, code, va, raw = consumers['jpeg.TJPEGImage.ReadStream']
    c_table, = mapped[2, 'jpeg.jpeg_std_error']
    n_table = 0x8F4E2C
    for image, start, body, table, streamer in ((compiled, ca, code, c_table, c_stream),
                                               (native, va, raw, n_table, n_stream)):
        fields = {field.offset: field for field in address_fields(v.decode(body, start), start, image)}
        require(fields[0x38].target == streamer and fields[0x38].kind == 'image_memory', 'JPEG stream class use changed')
        require(fields[0x6B].target == table and fields[0x6B].kind == 'image_immediate' and
                body[0x6F:0x7C] == bytes.fromhex('8dbd74ffffffb921000000f3a5'), 'JPEG no longer copies the entire 132-byte record')

    callbacks = []
    for image, table in ((compiled, c_table), (native, n_table)):
        offsets = range(0, 20, 4)
        relocations = relocation_types(image)
        require(all(relocations.get(table + offset) == 3 for offset in offsets)
                and v.image_bytes(image, table + 20, 112) == bytes(112)
                and not any(table + 20 <= field < table + 132 for field in relocations),
                'JPEG default callback and state layout changed')
        slots = [v.s.ptr(image, table + offset) for offset in offsets]
        require(slots[1:] == [slots[1] + offset for offset in (0, 4, 8, 12)]
                and all(v.image_bytes(image, address, 4) == bytes.fromhex('c38d4000') for address in slots[1:4])
                and v.image_bytes(image, slots[4], 13) == bytes.fromhex('8b1033c9894a6c33c0894214c3'),
                'JPEG callback return or reset grammar changed')
        callbacks.append(slots)
    require(all(mapped[1, 'jpeg.' + name.casefold()] == {at} for at, name in zip(callbacks[0], CALLBACKS))
            and idr['jpeg.reseterrormgr'] == {callbacks[1][-1]}, 'Callback symbols differ')

    c_handler, = mapped[1, 'system.@handlefinally']
    n_handler, = idr['system.@handlefinally']
    c_error, n_error = (slots[0] for slots in callbacks)
    error_code, c_graph = v.s.managed.bounded(compiled, c_error, callbacks[0][1], c_handler)
    error_raw, n_graph = v.s.managed.bounded(native, n_error, callbacks[1][1], n_handler)
    require(len(error_code) == len(error_raw) == 113 and len(c_graph['frames']) == len(n_graph['frames']) == 1,
            'JPEG error callback extent changed')
    left, right = ({field.offset: field.target for field in address_fields(v.decode(blob, at), at, image)}
                   for blob, at, image in ((error_code, c_error, compiled), (error_raw, n_error, native)))
    c_desc, n_desc = v.s.ptr(compiled, left[0x32]), v.s.ptr(native, right[0x32])
    require(relocation_types(compiled).get(left[0x32]) == relocation_types(native).get(right[0x32]) == 3,
            'JPEG resource descriptor indirection changed')
    texts = []
    for image, descriptor in ((compiled, c_desc), (native, n_desc)):
        _, localized = resource_string_identity(image, descriptor)
        require('JPEG error #%d' in localized.values(), 'JPEG error resource differs')
        texts.append(localized)
    require(re.search(r'\bEJPEG\s*=\s*class\(EInvalidGraphic\)', source), 'JPEG exception declaration differs')
    metadata = read(v.D / 'reference/delphi_metadata.json')
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native metadata checksum differs')
    vmts = v.s.class_identity(compiled, native, 'EJPEG')
    parents = v.s.class_identity(compiled, native, 'EInvalidGraphic')
    record, = [row for row in metadata['classes'] if row['name'] == 'EJPEG' and row['vmt'] == vmts[1]]
    require(record['size'] == 12 and record['parent'] == parents[1], 'Recorded exception layout differs')
    for image, cell, vmt, parent in zip((compiled, native), (left[0x41], right[0x41]), vmts, parents):
        relocations = relocation_types(image)
        require(relocations.get(cell) == relocations.get(vmt - 36) == 3
                and v.s.ptr(image, cell) == vmt and v.s.ptr(image, vmt - 40) == 12
                and v.s.ptr(image, v.s.ptr(image, vmt - 36)) == parent, 'JPEG exception VMT or parent differs')
    exception = dict(name='EJPEG', bases=parents, vmts=vmts, cell=[left[0x41], right[0x41]], size=12)
    by_name = lambda name: next(iter(mapped[1, name.casefold()]))
    loader = v.load('_jpeg_retained_resource_loader', RESOURCE_LOADER)
    c_load, load_proof = loader.runtime_boundary(native, compiled, map_text, by_name, right[0x37],
                                                   'System.LoadResString', idr)
    require(c_load == left[0x37], 'JPEG resource loader operand differs')
    terms = {c_handler: n_handler, c_load: right[0x37], left[0x32]: right[0x32], left[0x41]: right[0x41]}
    for offset, symbol in ((0x46, 'sysutils.exception.createfmt'), (0x4B, 'system.@raiseexcept'), (0x60, 'system.@lstrclr')):
        require(mapped[1, symbol] == {left[offset]} and idr[symbol] == {right[offset]}, 'Changed JPEG error call: ' + symbol)
        terms[left[offset]] = right[offset]
    patches = v.prove_body(error_code, c_error, compiled, error_raw, n_error, native, terms,
                           finally_handlers=(n_handler,))
    yield c_table, n_table, dict(kind='Complete 132-byte JPEG error manager template', width=132,
        callbacks=callbacks, declarations=CALLBACKS, exception=exception, resource_descriptors=[c_desc, n_desc],
        resource_texts=texts, loader=load_proof, error_handler=dict(compiled_graph=c_graph, native_graph=n_graph,
        compiled_sha256=v.sha(error_code), native_sha256=v.sha(error_raw), patches=patches))
