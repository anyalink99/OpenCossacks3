"""Source-derived compiler diagnostics, fixed-address storage and predecessor receipts."""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = "decomp/recovered/"
EXP = "decomp/experiments/" + HERE.name + "/"
UNIT = REC + "ds-diagnostics/DsDiagnostics.pas"
DPR = REC + "ds-diagnostics/DsDiagnosticProbe.dpr"
PREFIX = "ds_diagnostic_storage/chunk_"
BASELINE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
EDITOR_HASH = "1ff4020ccbd77db59eba20fb349f82083d4f658733ead904c267d09afc7887e1"
spec = importlib.util.spec_from_file_location(
    "_ds_diagnostic_composer", HERE.parent / "published-property-bindings-20261125/producer.py")
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
require = previous.require
digest = previous.digest


def read(path):
    return (ROOT / path).read_bytes()


def declarations(reader):
    source = reader(UNIT).decode("ascii")
    prefixes = dict(re.findall(r"^  (\w+Prefix) = '([^']*)';$", source, re.M))
    values = {}
    for symbol, prefix, suffix in re.findall(
            r"^    (\w+): MessageText := (\w+Prefix) \+ '((?:[^']|'')*)';$", source, re.M):
        value = (prefixes[prefix] + suffix.replace("''", "'")).encode("ascii")
        require(symbol not in values and b'"' not in value, "Duplicate or unsupported format")
        values[symbol] = value
    require(set(prefixes) == {"SyntaxPrefix", "InternalPrefix"} and len(values) == 39,
            "Incomplete compiler diagnostic declarations")
    return values


def record(text):
    return struct.pack("<iI", -1, len(text)) + text + b"\0"


def fields(reader):
    values = declarations(reader)
    entries = []
    for row in json.loads(reader(EXP + "sites.json")):
        text = values[row["symbol"]]
        data = record(text)
        symbol = f'DS_{row["symbol"]}_{row["game_payload"]:08X}'
        asm = f'dd -1, {len(text)}\n    db "{text.decode("ascii")}", 0'
        entries.append((row["file_offset"], symbol, "diagnostic", data, asm))
    return entries


def pins(reader):
    for path, expected in json.loads(reader(EXP + "inputs-sha256.json")).items():
        require(sha256(reader(path)).hexdigest() == expected, "Changed diagnostic input: " + path)


def compose(prior, items, reader):
    changes = []
    for old, base, pair, source in previous.compose(prior, items, reader):
        new = dict(base, source=PREFIX + f'{old["va"]:08x}.asm')
        receipt = dict(pair, new_source=new["source"], new_row=previous.row_hash(new))
        changes.append((old, new, receipt, source))
    return changes


def prior_manifest(reader, current):
    receipts = {r["new_source"]: r for r in json.loads(reader(EXP + "proof.json"))["chunks"]}
    rows, seen = [], set()
    for chunk in current["chunks"]:
        if chunk["source"] in receipts:
            r = receipts[chunk["source"]]
            require(previous.row_hash(chunk) == r["new_row"] and
                    digest(reader(REC + chunk["source"])) == chunk["source_sha256"], "Changed diagnostic chunk")
            seen.add(chunk["source"])
            chunk = dict(chunk, source=r["old_source"], source_sha256=r["old_sha256"])
            require(previous.row_hash(chunk) == r["old_row"] and
                    digest(reader(REC + chunk["source"])) == r["old_sha256"], "Changed diagnostic predecessor")
        rows.append(chunk)
    require(seen == receipts.keys(), "Missing installed diagnostic chunk")
    return dict(current, chunks=rows)
