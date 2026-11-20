"""Build the nine C modules and compare their OMF payloads with Indy 9."""

import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import zipfile

from capstone import CS_ARCH_X86, CS_MODE_32, Cs

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, adapt, extract_tools
from compare_borland_objects import INDY_COMMIT, INDY_ZIP_SHA, OBJECTS, records
from compare_c_source import prepare_archive
from compare_core import ARCHIVE_SHA
from compare_init2_omf import externals, fixups
from compare_init_omf import index, publics
from verify import EXP, read, sha, write


FLAGS = ("-3", "-a1", "-pr", "-O", "-r-", "-k-", "-d", "-OS")


def names_in(data):
    cursor = 0
    while cursor < len(data):
        end = cursor + 1 + data[cursor]
        assert end <= len(data)
        yield data[cursor + 1:end].decode("ascii")
        cursor = end


@dataclass
class Segment:
    name: str
    kind: str
    attributes: int
    size: int
    data: dict
    fixups: dict


def segment_def(tag, data, names):
    attrs = data[0]
    assert attrs >> 5 != 0
    width = 4 if tag == 0x99 else 2
    size = int.from_bytes(data[1:1 + width], "little")
    name, cursor = index(data, 1 + width)
    kind, cursor = index(data, cursor)
    _, end = index(data, cursor)
    assert end == len(data)
    return Segment(names[name], names[kind], attrs, size, {}, {})


def iterated_data(data, width, limit):
    def block(cursor):
        count = int.from_bytes(data[cursor:cursor + width], "little")
        children = int.from_bytes(data[cursor + width:cursor + width + 2], "little")
        cursor += width + 2
        if children:
            result = bytearray()
            for _ in range(children):
                item, cursor = block(cursor)
                result.extend(item)
                assert len(result) <= limit
        else:
            end = cursor + 1 + data[cursor]
            assert end <= len(data)
            result, cursor = data[cursor + 1:end], end
        assert count * len(result) <= limit
        return result * count, cursor

    result = bytearray()
    cursor = 0
    while cursor < len(data):
        item, cursor = block(cursor)
        result.extend(item)
        assert len(result) <= limit
    return result


class Object:
    def __init__(self, content):
        obj = list(records(content))
        self.record_payloads = defaultdict(list)
        for tag, data in obj:
            self.record_payloads[f"{tag:02x}"].append(data)
        self.symbols = publics(obj)
        self.external = externals(obj)
        self.segments = [None]
        self.groups = [None]
        names = [None]
        enumerated = False
        for tag, data in obj:
            if tag == 0x96:
                names.extend(names_in(data))
            elif tag in (0x98, 0x99):
                self.segments.append(segment_def(tag, data, names))
            elif tag == 0x9a:
                group, cursor = index(data, 0)
                members = []
                while cursor < len(data):
                    assert data[cursor] == 0xff
                    member, cursor = index(data, cursor + 1)
                    members.append(self.segments[member].name)
                self.groups.append((names[group], tuple(members)))
            elif tag in (0xa0, 0xa1, 0xa2, 0xa3):
                number, cursor = index(data, 0)
                width = 4 if tag & 1 else 2
                offset = int.from_bytes(data[cursor:cursor + width], "little")
                chunk = data[cursor + width:]
                segment = self.segments[number]
                enumerated = tag in (0xa0, 0xa1)
                if not enumerated:
                    chunk = iterated_data(chunk, width, segment.size - offset)
                assert offset + len(chunk) <= segment.size
                assert not any(i in segment.data for i in range(offset, offset + len(chunk)))
                segment.data.update(enumerate(chunk, offset))
            elif tag in (0xc2, 0xc3):
                raise ValueError(f"Unsupported data record {tag:#x}")
            elif tag in (0x9c, 0x9d):
                assert enumerated, "FIXUPP on iterated data requires its own location mapping"
                for fix in fixups(tag, data):
                    pos = fix.pop("offset")
                    field = offset + pos
                    assert fix["location"] == 9 and pos + 4 <= len(chunk) and field not in segment.fixups
                    fix["addend"] = int.from_bytes(chunk[pos:pos + 4], "little", signed=True)
                    segment.fixups[field] = fix
        assert len({s.name for s in self.segments[1:]}) == len(self.segments) - 1

    def spans(self, number):
        names = defaultdict(list)
        for name, (seg, offset) in self.symbols.items():
            if seg == number:
                names[offset].append(name)
        if 0 not in names:
            names[0].append("<section start>")
        starts = sorted(names)
        segment = self.segments[number]
        return {" / ".join(sorted(names[start])): (start, end) for start, end in
                zip(starts, starts[1:] + [segment.size])}

    def target(self, fix):
        method = fix["target"]
        target = fix["target_index"]
        addend = fix["addend"] + fix["displacement"]
        if method == 2:
            return ("external", self.external[target], addend)
        if method == 1:
            return ("group", self.groups[target], addend)
        segment = self.segments[target]
        symbols = sorted(name for name, address in self.symbols.items() if address == (target, addend))
        if symbols:
            return ("public", tuple(symbols))
        if segment.kind != "CODE" and addend in segment.data:
            literal = bytearray()
            for pos in range(addend, addend + 96):
                byte = segment.data.get(pos)
                if byte is None or byte != 0 and not 32 <= byte < 127:
                    break
                if byte == 0:
                    if literal:
                        value = bytes(literal) + b"\0"
                        if sum(all(segment.data.get(start + i) == b for i, b in enumerate(value))
                               for start, byte in segment.data.items() if byte == value[0]) == 1:
                            return ("literal", segment.name, literal.decode("ascii"))
                    break
                literal.append(byte)
        return ("section offset", segment.name, addend)

    def frame(self, fix):
        method = fix["frame"]
        target = fix["frame_index"]
        if method < 3:
            if method == 0:
                return (method, self.segments[target].name)
            return (method, (self.groups, self.external)[method - 1][target])
        return (method,)

    def fields(self, number):
        segment = self.segments[number]
        fields = {pos: ("fixup", fix["segment_relative"], self.frame(fix), self.target(fix))
                  for pos, fix in segment.fixups.items()}
        if segment.kind == "CODE":
            named_entries = defaultdict(list)
            for name, (seg, offset) in self.symbols.items():
                if seg == number:
                    named_entries[offset].append(name)
            decoder = Cs(CS_ARCH_X86, CS_MODE_32)
            for start, end in self.spans(number).values():
                raw = bytes(segment.data[i] for i in range(start, end))
                # Switch tables can interrupt linear decoding. An unrecognized call
                # remains an ordinary byte difference rather than an inferred match.
                for address, size, mnemonic, _ in decoder.disasm_lite(raw, start):
                    if mnemonic != "call" or size != 5 or segment.data[address] != 0xe8 or address + 1 in fields:
                        continue
                    target = address + size + int.from_bytes(raw[address - start + 1:address - start + 5],
                                                            "little", signed=True)
                    if target in named_entries:
                        fields[address + 1] = ("call", tuple(sorted(named_entries[target])))
        return fields


def trailing_padding(segment, start, end):
    if segment.kind != "CODE" or end % 4 or start == end:
        return 0
    raw = bytes(segment.data[i] for i in range(start, end))
    padding = len(raw) - len(raw.rstrip(b"\x90"))
    if not 0 < padding <= 3 or not (raw[:-padding].endswith(b"\xc3") or raw[-padding - 3:-padding - 2] == b"\xc2"):
        return 0
    decoder = Cs(CS_ARCH_X86, CS_MODE_32)
    decoder.skipdata = True
    instructions = list(decoder.disasm_lite(raw, start))
    if len(instructions) > padding and instructions[-padding - 1][2] == "ret" and all(
        insn[2] == "nop" for insn in instructions[-padding:]
    ) and not any(pos + 4 > end - padding for pos in segment.fixups if start <= pos < end):
        return padding
    return 0


def relative_fields(fields, section, start, end):
    selected = {}
    for pos, value in fields.items():
        if not start <= pos < end:
            continue
        if value[0] == "fixup" and value[-1][:2] == ("section offset", section):
            target = value[-1][2]
            if start <= target < end:
                value = (*value[:-1], ("within span", target - start))
        selected[pos - start] = value
    return selected


def section_comparison(reference, actual, left_number, right_number):
    left, right = reference.segments[left_number], actual.segments[right_number]
    left_fields, right_fields = reference.fields(left_number), actual.fields(right_number)
    left_spans, right_spans = reference.spans(left_number), actual.spans(right_number)
    spans = {}
    for name in sorted(left_spans.keys() | right_spans.keys()):
        if name not in left_spans or name not in right_spans:
            spans[name] = dict(indy=left_spans.get(name), built=right_spans.get(name), result="one-sided span")
            continue
        ls, le = left_spans[name]
        rs, re = right_spans[name]
        # Only remove asymmetric tails where the RET and NOPs were decoded. Keep
        # the original extent and record the removed tail in the comparison.
        lpad = trailing_padding(left, ls, le) if le - ls > re - rs else 0
        rpad = trailing_padding(right, rs, re) if re - rs > le - ls else 0
        ldata = {pos - ls: byte for pos, byte in left.data.items() if ls <= pos < le - lpad}
        rdata = {pos - rs: byte for pos, byte in right.data.items() if rs <= pos < re - rpad}
        lfix = relative_fields(left_fields, left.name, ls, le - lpad)
        rfix = relative_fields(right_fields, right.name, rs, re - rpad)
        same = {pos for pos in lfix.keys() & rfix.keys() if lfix[pos] == rfix[pos]}
        address_bytes = {i for pos in same for i in range(pos, pos + 4)}
        changed = {pos for pos in ldata.keys() | rdata.keys() if ldata.get(pos) != rdata.get(pos)}
        changed_fields = sorted(pos for pos in lfix.keys() | rfix.keys() if lfix.get(pos) != rfix.get(pos))
        payload_changes = changed - address_bytes
        result = "different"
        if le - ls - lpad == re - rs - rpad and not changed_fields and not payload_changes:
            if lpad or rpad:
                result = "address fields and padding only" if changed else "padding only"
            else:
                result = "address fields only" if changed else "identical span"
        spans[name] = dict(indy=[ls, le], built=[rs, re], result=result,
                           indy_trailing_nops=lpad, built_trailing_nops=rpad,
                           delta_bytes_after_padding=len(changed), other_delta_bytes=len(payload_changes),
                           common_fixup_sites_delta_bytes=sum(pos in changed for field in lfix.keys() & rfix.keys()
                                                              if lfix[field][0] == rfix[field][0] == "fixup"
                                                              for pos in range(field, field + 4)),
                           delta_fields=[[pos, lfix.get(pos), rfix.get(pos)] for pos in changed_fields],
                           first_other_deltas=sorted(payload_changes)[:12])
    return dict(indy_size=left.size, built_size=right.size, indy_class=left.kind, built_class=right.kind,
                indy_attributes=left.attributes, built_attributes=right.attributes,
                indy_fixups=len(left.fixups), built_fixups=len(right.fixups), spans=spans)


def compare(reference, actual):
    left = {s.name: i for i, s in enumerate(reference.segments[1:], 1)}
    right = {s.name: i for i, s in enumerate(actual.segments[1:], 1)}
    changed_records = sorted(tag for tag in reference.record_payloads.keys() | actual.record_payloads.keys()
                             if reference.record_payloads.get(tag) != actual.record_payloads.get(tag))
    return dict(indy_records={tag: len(items) for tag, items in reference.record_payloads.items()},
                built_records={tag: len(items) for tag, items in actual.record_payloads.items()},
                changed_record_tags=changed_records,
                indy_unaligned_code_publics=unaligned_publics(reference),
                built_unaligned_code_publics=unaligned_publics(actual),
                indy_externals=sorted(set(reference.external[1:]) - set(actual.external[1:])),
                built_externals=sorted(set(actual.external[1:]) - set(reference.external[1:])),
                indy_segments=sorted(left.keys() - right.keys()), built_segments=sorted(right.keys() - left.keys()),
                segments={name: section_comparison(reference, actual, left[name], right[name])
                          for name in sorted(left.keys() & right.keys())})


def unaligned_publics(obj):
    return sorted(name for name, (number, offset) in obj.symbols.items()
                  if number and obj.segments[number].kind == "CODE" and offset % 4)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--objects-dir", type=Path, help="Save freshly built objects to this directory")
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    assert sha(args.zlib_archive.read_bytes()) == ARCHIVE_SHA
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA

    with zipfile.ZipFile(args.indy_archive) as bundle:
        assert bundle.comment.decode("ascii") == INDY_COMMIT
        reference = {}
        for name in OBJECTS:
            (entry,) = (p for p in bundle.namelist() if p.endswith("/Indy 9/" + name.upper() + ".OBJ"))
            reference[name] = bundle.read(entry)

    modules = {}
    with tempfile.TemporaryDirectory(prefix="c3-zlib-core-omf-") as temp:
        root = Path(temp)
        compiler = root / "bc50"
        extract_tools(args.bc50_archive, compiler)
        prepare_archive(args.zlib_archive, root)
        changed = adapt(root)
        command = [str(compiler / "Bin/bcc32.exe"), *FLAGS, "-I" + str(compiler / "Include"), "-c",
                   *(name + ".c" for name in OBJECTS)]
        subprocess.run(command, cwd=root, check=True, timeout=60)
        for name in OBJECTS:
            actual = (root / (name + ".obj")).read_bytes()
            indy = reference[name]
            modules[name] = compare(Object(indy), Object(actual))
            modules[name].update(indy_sha256=sha(indy), raw_object_match=actual == indy,
                                 non_comment_records_match=[r for r in records(indy) if r[0] != 0x88]
                                 == [r for r in records(actual) if r[0] != 0x88])
        if args.objects_dir:
            args.objects_dir.mkdir(parents=True, exist_ok=True)
            for name in OBJECTS:
                shutil.copyfile(root / (name + ".obj"), args.objects_dir / (name + ".obj"))

    report = dict(flags=list(FLAGS), edited_source_sha256=changed, zlib_archive_sha256=ARCHIVE_SHA,
                  bc50_archive_sha256=BC50_ARCHIVE_SHA, indy_archive_sha256=INDY_ZIP_SHA,
                  compiler_sha256=COMPILER_SHA, modules=modules)
    # JSON represents tuple-valued fixup identities as lists.
    report = json.loads(json.dumps(report))
    path = EXP / "core-omf-comparison.json"
    if args.record:
        write(path, report)
    assert read(path) == report
    for name, module in modules.items():
        print(name, dict(Counter(span["result"] for section in module["segments"].values()
                                 for span in section["spans"].values())))


if __name__ == "__main__":
    main()
