"""Native-only evidence for linked Delphi finally frames and simple catch-all frames."""
import re
import struct


INSTALL = re.compile(
    rb'\x33(?P<reg>[\xc0\xc9\xd2])\x55\x68....\x64\xff[\x30-\x32]\x64\x89[\x20-\x22]',
    re.DOTALL,
)
INSTALL_MORE = re.compile(
    rb'\x33[\xc0\xc9\xd2\xdb]\x55\x68....\x64\xff[\x30-\x33]\x64\x89[\x20-\x23]',
    re.DOTALL,
)
UNLINK = bytes.fromhex('33c05a5959648910')


def recognized_frames(image, raw, start, finally_runtimes, catch_runtime=None, *,
                      expanded=False, early_finally_exit=None):
    frames = []
    for match in (INSTALL_MORE if expanded else INSTALL).finditer(raw):
        i = match.start()
        register = {0xc0: 0, 0xc9: 1, 0xd2: 2, 0xdb: 3}[raw[i + 1]]
        if raw[i + 10] != 0x30 + register or raw[i + 13] != 0x20 + register:
            continue
        registration = start + i
        handler = struct.unpack_from('<I', raw, i + 4)[0]
        h = handler - start
        if image.relocations.get(registration + 4) != handler or not i + 14 <= h < len(raw) - 6:
            continue
        if raw[h] != 0xE9:
            continue
        runtime = handler + 5 + struct.unpack_from('<i', raw, h + 1)[0]
        extra_unlinks = []
        destinations, inline_data = [], []
        if runtime in finally_runtimes:
            branch = raw[h + 5]
            if raw[h - 1] != 0xC3 or (branch != 0xEB and not (expanded and branch == 0xE9)):
                continue
            width = 1 if branch == 0xEB else 4
            if h + 6 + width > len(raw):
                continue
            adjacent = handler + 6 + width
            cleanup = adjacent + int.from_bytes(raw[h + 6:h + 6 + width], 'little', signed=True)
            unlink = cleanup - 13
            continuation = image.relocations.get(cleanup - 4)
            if not continuation or not adjacent <= continuation < start + len(raw):
                continue
            expected = UNLINK + b'\x68' + struct.pack('<I', continuation)
            if (registration + 14 > unlink or cleanup >= handler
                    or raw[unlink - start:cleanup - start] != expected):
                continue
            slots = [registration + 4, cleanup - 4]
            resume = handler + 5
            frame_end = adjacent
        elif catch_runtime and runtime in (catch_runtime[0], *catch_runtime[2:]):
            # Exact catch-all shape already used in save-replay-38.
            # Handler+5 is the runtime resume address, then an optional XOR EBX
            # and the verified DoneExcept call.
            unlink = handler - 10
            if registration + 14 > unlink or raw[h - 10:h - 1] != UNLINK + b'\xeb':
                continue
            skip = handler + struct.unpack_from('<b', raw, h - 1)[0]
            if not handler + 5 < skip < start + len(raw):
                continue
            slots = [registration + 4]
            resume_at = handler + 5
            if runtime == catch_runtime[0]:
                done = h + 5
                if expanded:
                    done = skip - start - 5
                elif raw[done:done + 2] == b'\x33\xdb':
                    done += 2
                if done + 5 > len(raw) or raw[done] != 0xE8:
                    continue
                target = start + done + 5 + struct.unpack_from('<i', raw, done + 1)[0]
                if target != catch_runtime[1] or skip != start + done + 5:
                    continue
            else:
                table = exception_table(image, raw, start, resume_at, skip)
                if not table:
                    continue
                resume_at, destinations, refs = table
                inline_data = [(handler + 5, resume_at)]
                slots.extend(refs)
            continuation = skip
            cleanup = resume_at
            resume = cleanup
            frame_end = continuation
            if expanded:
                for match_unlink in re.finditer(re.escape(UNLINK) + rb'\xeb.', raw[i + 14:unlink - start], re.DOTALL):
                    at = i + 14 + match_unlink.start()
                    delta = struct.unpack_from('<b', raw, at + 9)[0]
                    if start + at + 10 + delta == continuation:
                        extra_unlinks.append(start + at + 5)
            if early_finally_exit:
                # An early return from a typed handler's protected block
                # may unwind an outer finally before branching to its exit.
                exits = {f['continuation'] for f in frames
                         if f['runtime'] in finally_runtimes and f['registration'] < registration < f['unlink']}
                block = raw[i + 14:unlink - start]
                pattern = re.escape(UNLINK) + rb'\xe8....(?:\xeb.|\xe9....)'
                for edge in re.finditer(pattern, block, re.DOTALL):
                    at = i + 14 + edge.start()
                    call = start + at + 13 + struct.unpack_from('<i', raw, at + 9)[0]
                    width = 1 if raw[at + 13] == 0xeb else 4
                    destination = start + at + 14 + width + int.from_bytes(
                        raw[at + 14:at + 14 + width], 'little', signed=True)
                    if call == early_finally_exit and destination in exits:
                        extra_unlinks.append(start + at + 5)
        else:
            continue
        frame = dict(registration=registration, handler=handler, runtime=runtime,
                           cleanup=cleanup, continuation=continuation, unlink=unlink, resume=resume,
                           frame_end=frame_end,
                           fs_instructions=[registration + 8, registration + 11, unlink + 5, *extra_unlinks],
                           relocation_slots=slots)
        if expanded:
            frame.update(destinations=destinations, tables=inline_data)
        frames.append(frame)
    for i, outer in enumerate(frames):
        for inner in frames[i + 1:]:
            if not (outer['frame_end'] <= inner['registration']
                    or inner['frame_end'] <= outer['unlink']):
                return []
    if len({f['handler'] for f in frames}) != len(frames):
        return []
    return frames


def exception_table(image, raw, start, table, continuation):
    pos = table - start
    if pos + 4 > len(raw):
        return
    count = struct.unpack_from('<I', raw, pos)[0]
    end = table + 4 + count * 8
    if not 1 <= count <= 64 or not end < continuation:
        return
    destinations, relocations = [], []
    for slot in range(table + 4, end, 8):
        type_cell = image.dword(slot)
        if type_cell:
            vmt = image.relocations.get(type_cell)
            if image.relocations.get(slot) != type_cell or not vmt or vmt - 76 != type_cell:
                return
            relocations.append(slot)
        target = image.relocations.get(slot + 4)
        if not target or not end <= target < continuation:
            return
        destinations.append(target)
        relocations.append(slot + 4)
    if end not in destinations:
        # Delphi can emit a short jump to the first handler before the
        # default clause. It belongs to the dispatch only when it lands in it.
        at = end - start
        if raw[at] != 0xeb or end + 2 + struct.unpack_from('<b', raw, at + 1)[0] not in destinations:
            return
    return end, destinations, relocations


def constructor_unwinds(raw, start, runtime):
    """Verify the D7 constructor path and its matching conditional FS unlink."""
    class_create, after_construction = runtime
    setup = re.compile(rb'\x84\xd2\x74\x08\x83\xc4\xf0\xe8....', re.DOTALL)
    registration = [m.start() for m in setup.finditer(raw[:90])
                    if start + m.end() + struct.unpack_from('<i', raw, m.start() + 8)[0] == class_create]
    if len(registration) != 1:
        return {}
    teardown = re.compile(
        rb'(?P<guard>\x84[\xc0\xc9\xd2\xdb\xe4\xed\xf6\xff]|\x80\x7d(?P<stack>[\x80-\xff])\x00)'
        rb'\x74\x0f\xe8....\x64\x8f\x05\x00\x00\x00\x00\x83\xc4\x0c', re.DOTALL)
    after = registration[0] + 12
    result = {}
    for m in teardown.finditer(raw, after):
        stack = m.group('stack')
        if stack and b'\x88\x55' + stack not in raw[after:after + 24]:
            continue
        unlink = m.end('guard') + 7
        target = start + unlink + struct.unpack_from('<i', raw, unlink - 4)[0]
        if target == after_construction:
            result[start + unlink] = (start + registration[0], start + m.start())
    return result
