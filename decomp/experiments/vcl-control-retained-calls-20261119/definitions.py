"""Verify the reader class and two retained VCL call boundaries."""
import re

from trial import require, v


def control_boundaries(compiled, native, mapped, idr, map_text):
    sources = v.D / 'recovered' / v.UNIT
    columns = (sources / 'ComCtrls.pas').read_text(encoding='latin1')
    require(re.search(r'procedure ReadCols;\s+var\s+Reader: TReader;', columns)
            and 'Reader := TReader.Create(FColStream, 1024);' in columns, 'Column reader type differs')
    cv, nv = v.s.class_identity(compiled, native, 'TReader')
    reader = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(reader and reader['compiled_class']['name'] == reader['native_class']['name'] == 'TReader'
            and reader['compiled_class']['instance_size'] == reader['native_class']['instance_size'] == 124,
            'Column reader class metadata differs')
    yield cv - 76, nv - 76, reader

    forms = (sources / 'Forms.pas').read_text(encoding='latin1')
    wrapper, = re.findall(r'procedure FreeObjectInstance\(ObjectInstance: Pointer\);\s*begin(.*?)\nend;', forms, re.S)
    windows = r'\{\$IFDEF MSWINDOWS\}\s*Classes\.FreeObjectInstance\(ObjectInstance\);\s*\{\$ENDIF\}'
    require(re.search(windows, wrapper), 'Forms Windows object instance wrapper differs')
    c_wrap, = mapped[1, 'forms.freeobjectinstance']
    n_wrap, = idr['forms.sub_00473734']
    c_target, = mapped[1, 'classes.freeobjectinstance']
    n_target, = idr['classes.freeobjectinstance']
    graphs = []
    for pe, start, target in ((compiled, c_wrap, c_target), (native, n_wrap, n_target)):
        raw, graph = v.s.managed.bounded(pe, start, start + 6, 0)
        require(len(raw) == 6 and raw[0] == 0xE8 and raw[-1] == 0xC3
                and start + 5 + int.from_bytes(raw[1:5], 'little', signed=True) == target,
                'Retained Forms.FreeObjectInstance does not forward to Classes')
        graphs.append(graph)
    yield c_wrap, n_wrap, dict(kind='Complete Forms forwarding wrapper to named Classes ABI',
                              wrapper=[c_wrap, n_wrap], target=[c_target, n_target], graphs=graphs, credit=0)

    help_source = (sources / 'WinHelpViewer.pas').read_text(encoding='latin1')
    require(re.search(r'function TWinHelpViewer\.IsBusyWindow\([^)]*\): Boolean;\s*begin\s*Result := False;',
                      help_source), 'WinHelp busy-result source differs')
    c_stub, = mapped[1, 'winhelpviewer.twinhelpviewer.isbusywindow']
    n_stub, = idr['winhelpviewer.sub_0046ee58']
    c_upper = v.code_symbols(map_text, compiled, 'WinHelpViewer', allow_methods=True)[c_stub]['upper_bound']
    n_upper, = idr['winhelpviewer.twinhelpviewer.couldbeunstablewindow']
    for image, at, upper in ((compiled, c_stub, c_upper), (native, n_stub, n_upper)):
        require(upper - at == 4 and v.image_bytes(image, at, 4) == bytes.fromhex('33c0c390'),
                'Retained WinHelp false return ABI differs')
    yield c_stub, n_stub, dict(kind='Retained three-byte Delphi Boolean false return',
                               entry=[c_stub, n_stub], following_entry=[c_upper, n_upper], credit=0)
