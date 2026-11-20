"""Pin data dependencies of scoped Delphi Forms window callbacks."""
from pathlib import Path

from address_link import image_bytes, relocation_types
from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
GLOBALS = BASE / 'fast-vcl-117/global_contracts.py'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
OLD_CONTROLS = v.D / 'recovered/pascal-vcl-107/Controls.pas'
FLATSB = v.D / 'reference/delphi7/Source/Rtl/Win/FlatSB.pas'
INPUTS = (HERE / 'window_callbacks.py', REG, GLOBALS, FORMS, OLD_CONTROLS, FLATSB)
prove_owner = v.load('_forms_callbacks_owners', REG).prove_owner
global_contracts = v.load('_forms_callbacks_globals', GLOBALS)


def code(image, start, size):
    body = image_bytes(image, start, size)
    relocs = relocation_types(image)
    thunks = import_thunks(image)

    def relocated(offset):
        require(relocs.get(start + offset) == 3, ('Missing absolute relocation', start, offset))
        return int.from_bytes(body[offset:offset + 4], 'little')

    def call(offset, module, name):
        require(body[offset] == 0xE8, ('Missing relative call', start, offset))
        target = start + offset + 5 + int.from_bytes(body[offset + 1:offset + 5], 'little', signed=True)
        require(thunks(target) == (module, name), ('Different imported function', start, offset))
        return target

    return body, relocated, call


def writable_slot(image, address):
    section = image.get_section_by_rva(address - image.OPTIONAL_HEADER.ImageBase)
    require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
            ('Invalid pointer storage', address))


def task_state(image, start, callback):
    body, relocated, call = code(image, start, 161)
    require(body[0x48:0x4B] == b'\x6a\x00\x68' and
            relocated(0x4B) == callback, 'Different task window callback')
    call(0x4F, b'kernel32.dll', b'GetCurrentThreadId')
    call(0x55, b'user32.dll', b'EnumThreadWindows')
    require(body[0x0E:0x10] == b'\x8b\x15' and body[0x17:0x19] == b'\x8b\x15' and
            body[0x20] == body[0x27] == body[0x95] == body[0x9D] == 0xA3 and
            body[0x25:0x27] == b'\x33\xc0', 'Changed task state save and restore')
    active = relocated(0x10)
    listing = relocated(0x19)
    require(active == relocated(0x21) == relocated(0x9E) and
            listing == relocated(0x28) == relocated(0x5B) == relocated(0x72) == relocated(0x96),
            'Changed task state data flow')
    writable_slot(image, active)
    writable_slot(image, listing)
    return (active, listing), dict(caller=start, callback=callback, producer_sha256=v.sha(body))


def hint_state(image, thread, hook):
    body, relocated, call = code(image, thread, 92)
    call(0x0C, b'kernel32.dll', b'GetCurrentThreadId')
    call(0x49, b'kernel32.dll', b'WaitForSingleObject')
    require(body[0x11] == 0xA3 and body[0x41:0x44] == b'\x6a\x64\xa1' and body[0x48] == 0x50,
            'Changed hint thread event flow')
    thread_id, event = relocated(0x12), relocated(0x44)
    producer, hook_relocated, hook_call = code(image, hook, 108)
    hook_call(0x43, b'kernel32.dll', b'CreateEventA')
    hook_call(0x67, b'kernel32.dll', b'CreateThread')
    require(producer[0x32:0x34] == b'\x83\x3d' and producer[0x48] == 0xA3 and
            producer[0x5B] == 0x68 and hook_relocated(0x5C) == thread and
            event == hook_relocated(0x34) == hook_relocated(0x49), 'Changed hint event creator')
    writable_slot(image, thread_id)
    writable_slot(image, event)
    return (thread_id, event), dict(caller=hook, callback=thread, producer_sha256=v.sha(producer))


def scroll_state(image, start):
    body, relocated, call = code(image, start, 353)
    call(7, b'kernel32.dll', b'GetModuleHandleA')
    call(0xBF, b'kernel32.dll', b'GetProcAddress')
    require(body[2] == 0x68 and image_bytes(image, relocated(3), 13).lower() == b'comctl32.dll\0',
            'Changed FlatSB module')
    literal = b'FlatSB_GetScrollInfo\0'
    require(body[0xB9] == 0x68 and image_bytes(image, relocated(0xBA), len(literal)) == literal and
            body[0xBE] == 0x53 and body[0xC4:0xC8] == b'\x8b\xf0\x89\x35' and
            body[0xCC:0xD1] == bytes.fromhex('85f6750ab8') and body[0xD5] == 0xA3 and
            import_thunks(image)(relocated(0xD1)) == (b'user32.dll', b'GetScrollInfo'),
            'Changed FlatSB scroll info lookup or fallback')
    slot = relocated(0xC8)
    require(relocated(0xD6) == slot, 'Changed FlatSB fallback destination')
    writable_slot(image, slot)
    aliases = []
    for at, kind in relocation_types(image).items():
        section = image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
        if kind == 3 and section and not section.Characteristics & 0x20000000 and v.s.ptr(image, at) == slot:
            aliases.append(at)
    alias, = aliases
    return (slot, alias), dict(initializer=start, api='FlatSB_GetScrollInfo', producer_sha256=v.sha(body))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    def anchors(name):
        compiled_start, = mapped[1, name.casefold()]
        native_start, = idr[name.casefold()]
        return compiled_start, native_start

    source = FORMS.read_text(encoding='latin1')
    for statement in ('EnumThreadWindows(GetCurrentThreadID, @DoDisableWindow, 0);',
                      'TaskWindowList := SaveWindowList;', 'TaskActiveWindow := SaveActiveWindow;',
                      'HintThreadID := GetCurrentThreadID;',
                      'HintDoneEvent := CreateEvent(nil, False, False, nil);',
                      'CreateThread(nil, 1000, @HintMouseThread, nil, 0, ThreadID);',
                      'WaitForSingleObject(HintDoneEvent, 100)',
                      'FlatSB_GetScrollInfo(FControl.Handle, Code, SI)'):
        require(statement in source, ('Missing Forms statement', statement))
    names = {row['symbol']: row['address'] for row in v.s.base.b.b.b.map_entries(map_text, compiled)
             if row['segment'] in (1, 2)}
    data, report = global_contracts.pin(compiled, native, names, index, v.s)
    for entry in report:
        if entry['symbol'] in ('Forms.Screen', 'Forms.Application'):
            ca, va = entry['compiled_va'], entry['native_va']
            require(data[ca] == va, 'Changed global allocation')
            yield ca, va, entry

    flat_source = FLATSB.read_text(encoding='latin1')
    for statement in ("@FlatSB_GetScrollInfo := GetProcAddress(ComCtl32DLL, 'FlatSB_GetScrollInfo');",
                      '@FlatSB_GetScrollInfo := @GetScrollInfo;'):
        require(statement in flat_source, 'Missing FlatSB resolver source')
    flat_starts = anchors('FlatSB.InitFlatSB')
    require(index['ranges'][str(flat_starts[1])]['chunks'] ==
            [dict(start=flat_starts[1], end=flat_starts[1] + 353)], 'Different FlatSB native extent')

    images = (compiled, native)
    groups = (
        (('TaskActiveWindow', 'TaskWindowList'), task_state,
         (anchors('Forms.DisableTaskWindows'), anchors('Forms.DoDisableWindow'))),
        (('HintThreadID', 'HintDoneEvent'), hint_state,
         (anchors('Forms.HintMouseThread'), anchors('Forms.HookHintHooks'))),
        (('FlatSB_GetScrollInfo', 'FlatSB_GetScrollInfo alias'), scroll_state, (flat_starts,)),
    )
    for symbols, inspect, arguments in groups:
        (left, left_evidence), (right, right_evidence) = (
            inspect(image, *(pair[i] for pair in arguments)) for i, image in enumerate(images)
        )
        for symbol, ca, va in zip(symbols, left, right):
            yield ca, va, dict(kind='typed producer or callback storage', symbol=symbol,
                               compiled=left_evidence, native=right_evidence)
