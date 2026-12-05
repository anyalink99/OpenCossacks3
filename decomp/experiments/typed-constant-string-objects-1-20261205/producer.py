"""AnsiString literal objects of owned typed constants, generated from their Pascal declarations (batch 1).

Rule (COORDINATOR extension Q-DATA14-4): a typed constant `Ident: string = 'text';` whose DATA cell an accepted proof
already owns (value = native address of the literal's first character) owns its literal object at cell value - 8:
refcount -1, length, text, #0, generated from the declaration text (never from the image). verify.py re-runs the cell
owner's evidence (fresh compile: compiled cell -> compiled literal == native literal) and requires the recorded cell
value - 8 to be this field's address. Emission goes through the same composer/split helper as chunk-split-fields-1
(the literal lies inside one chunk row, so it is one piece). Former header of the copied producer:
Source-generated fields that cross an assembly chunk boundary, emitted in per-chunk pieces (batch 1).

Each selected field's payload is generated from its source declaration only:
* `graphics_ident_name`: a Delphi AnsiString literal (refcount -1, length, text, #0) whose text is the `Name` of a
  `TIdentMapEntry` record in the stock `Graphics.pas` table (delphi-graphics-identifier-names-20261124 rule; that batch
  left `clBlue` native with reason `existing_assembly_chunk_boundary`);
* `published_default`: the PropInfo `Default` word of a published property, emitted by the editor-published-schema
  model (`model.emit`, role `default`) from the declaration recorded in selection.json (verify.py re-derives it).
`chunk_split_fields` (toolchain/c3, version 1) cuts each payload at the chunk-row boundaries of the preceding manifest;
the shared overlay composer (reachable-operand-relocations-20261126) writes every piece into the `opaque` read of its
own chunk. The pieces of a field always restore the whole generated payload (`join`).
"""
from pathlib import Path
import importlib.util
import json
import re
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + "/"
REC = "decomp/recovered/"
PREFIX = "typed_constant_strings_01/chunk_"
STOCK = "decomp/reference/delphi7/Source/Vcl/Graphics.pas"
SYSUTILS = "decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas"
SCHEMA = HERE.parent / "editor-published-schema-20261126"


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load(HERE.parent / "reachable-operand-relocations-20261126/producer.py", "_tcstr01_common")
common.PREFIX = PREFIX
common.EXP = EXP
common.ROOT = ROOT
require, read, digest = common.require, common.read, common.digest
compose, prior_manifest, pins = common.compose, common.prior_manifest, common.pins
split = load(ROOT / "decomp/toolchain/c3/chunk_split_fields.py", "_tcstr01_helper")
model = load(SCHEMA / "model.py", "_tcstr01_schema_model")
require(split.VERSION == 1, "Unexpected chunk split helper version")


def selection(reader):
    return json.loads(reader(EXP + "selection.json"))["fields"]


def ident_names(text, table):
    size, rows = re.findall(r"\b" + table + r":\s*array\[0\.\.(\d+)\]\s*of\s*TIdentMapEntry\s*=\s*\((.*?)\);",
                            text, flags=re.S)[0]
    labels = re.findall(r"\(Value:\s*[^;]+;\s*Name:\s*'([^']+)'\)", rows)
    require(len(labels) == int(size) + 1 and len(set(labels)) == len(labels), "Unexpected TIdentMapEntry table")
    return labels


def payload(reader, field):
    """(bytes, whole-field assembly) generated from the field's source declaration."""
    if field["kind"] == "graphics_ident_name":
        names = ident_names(reader(STOCK).decode("latin1"), field["table"])
        name = field["name"]
        require(name in names and field["symbol"] == f"Graphics.{field['table']}.{name}", "Name not declared in table")
        text = name.encode("ascii")
        return struct.pack("<iI", -1, len(text)) + text + b"\0", f"dd -1, {len(text)} / db '{name}', 0"
    if field["kind"] == "typed_string_constant":
        require(field["source"] == SYSUTILS, "Unpinned declaring source")
        found = re.findall(r"^\s*" + field["identifier"] + r":\s*string\s*=\s*'([^']*)';", reader(SYSUTILS).decode("latin1"), re.M)
        require(len(found) == 1 and field["symbol"] == "SysUtils." + field["identifier"] + ".literal", "Declaration not unique")
        text = found[0].encode("ascii")
        return struct.pack("<iI", -1, len(text)) + text + b"\0", f"dd -1, {len(text)} / db '{found[0]}', 0"
    if field["kind"] == "published_default":
        data, asm = model.emit(field["property"], "default", {"default": field["declaration"]}, {})
        require(field["symbol"] == f"{field['class']}.{field['property']}.default", "Unexpected default label")
        return data, asm
    raise ValueError("Unsupported split field kind")


def fields(reader, manifest):
    """Compose entries (file order) for every selected field, cut at the manifest's chunk rows."""
    entries = []
    for field in selection(reader):
        data, whole = payload(reader, field)
        role = field["kind"]
        cut = split.pieces(field["file_offset"], data, field["symbol"], role, manifest["chunks"], whole)
        require(split.join(cut, field["file_offset"], data) >= 1, "Field pieces do not restore the payload")
        entries.extend(cut)
    return sorted(entries)
