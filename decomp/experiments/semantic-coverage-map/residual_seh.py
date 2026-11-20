"""Native-only evidence for linked Delphi finally frames and simple catch-all frames."""
import re
import struct


INSTALL = re.compile(
    rb'\x33(?P<reg>[\xc0\xc9\xd2])\x55\x68....\x64\xff[\x30-\x32]\x64\x89[\x20-\x22]',
    re.DOTALL,
)
UNLINK = bytes.fromhex('33c05a5959648910')


def recognized_frames(image, raw, start, finally_runtimes, catch_runtime=None):
    frames = []
    for match in INSTALL.finditer(raw):
        i = match.start()
        register = {0xc0: 0, 0xc9: 1, 0xd2: 2}[raw[i + 1]]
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
        if runtime in finally_runtimes:
            if raw[h + 5] != 0xEB or raw[h - 1] != 0xC3:
                continue
            adjacent = handler + 7
            cleanup = adjacent + struct.unpack_from('<b', raw, h + 6)[0]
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
        elif catch_runtime and runtime == catch_runtime[0]:
            # Exact catch-all shape already used in save-replay-38.
            # Handler+5 is the runtime resume address, then an optional XOR EBX
            # and the verified DoneExcept call.
            unlink = handler - 10
            if registration + 14 > unlink or raw[h - 10:h - 1] != UNLINK + b'\xeb':
                continue
            done = h + 5
            if raw[done:done + 2] == b'\x33\xdb':
                done += 2
            if done + 5 > len(raw) or raw[done] != 0xE8:
                continue
            target = start + done + 5 + struct.unpack_from('<i', raw, done + 1)[0]
            continuation = start + done + 5
            skip = handler + struct.unpack_from('<b', raw, h - 1)[0]
            if target != catch_runtime[1] or skip != continuation:
                continue
            cleanup = handler + 5
            slots = [registration + 4]
            resume = cleanup
            frame_end = continuation
        else:
            continue
        frames.append(dict(registration=registration, handler=handler, runtime=runtime,
                           cleanup=cleanup, continuation=continuation, unlink=unlink, resume=resume,
                           frame_end=frame_end,
                           fs_instructions=[registration + 8, registration + 11, unlink + 5],
                           relocation_slots=slots))
    for i, outer in enumerate(frames):
        for inner in frames[i + 1:]:
            if not (outer['frame_end'] <= inner['registration']
                    or inner['frame_end'] <= outer['unlink']):
                return []
    if len({f['handler'] for f in frames}) != len(frames):
        return []
    return frames
