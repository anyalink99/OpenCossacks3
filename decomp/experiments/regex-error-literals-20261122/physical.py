"""Physical accounting for the source-bound RegExpr AnsiString objects."""
from hashlib import sha256
import json
import struct


MODULE = "regex-error-literals-20261122"
PROOF = f"decomp/experiments/{MODULE}/proof.json"


def sha(value):
    return sha256(value).hexdigest()


def installed_chunk(manifest, proof):
    chunk, = [entry for entry in manifest["chunks"] if entry.get("source_string_proof") == MODULE]
    fields = sorted(proof["previous_source_fields"] + proof["source_fields"], key=lambda row: row["offset"])
    if (chunk["source"] != proof["producer"] or chunk["source_strings"] != fields
            or any(a["offset"] + a["size"] > b["offset"] for a, b in zip(fields, fields[1:]))):
        raise ValueError("Different installed RegExpr producer")
    return chunk


def prior_manifest(read, manifest):
    """Present the exact historical overlay to its immutable ownership adapter."""
    proof = json.loads(read(PROOF))
    producer = installed_chunk(manifest, proof)
    chunks = [dict(chunk, source_strings=proof["previous_source_fields"]) if chunk is producer else chunk
              for chunk in manifest["chunks"]]
    return dict(manifest, chunks=chunks)


def owners(read, manifest, blob):
    proof = json.loads(read(PROOF))
    if proof["module"] != MODULE or sha(blob) != proof["image_sha256"]:
        raise ValueError("Wrong RegExpr data proof")
    for path, digest in proof["inputs"].items():
        if sha(read(path)) != digest:
            raise ValueError("Changed RegExpr ownership input: " + path)
    chunk = installed_chunk(manifest, proof)
    result = []
    for row, field in zip(proof["objects"], proof["source_fields"], strict=True):
        offset, size = row["offset"], row["size"]
        text = field["text"].encode("ascii")
        generated = struct.pack("<iI", -1, len(text)) + text + b"\0"
        if (row["va"] != chunk["va"] + field["offset"]
                or offset != chunk["file_offset"] + field["offset"]
                or field["type"] != "AnsiString" or field["size"] != len(generated) or size != len(generated)
                or blob[offset:offset + size] != generated or sha(generated) != row["sha256"]):
            raise ValueError("Invalid installed AnsiString slot")
        result.append(dict(kind="source_owned_data", va=row["va"], file_offset=offset, size=size,
                           symbol=proof["consumer"], source=proof["source"], route="mixed build", evidence=PROOF))
    if sum(item["size"] for item in result) != proof["physical_bytes"]:
        raise ValueError("Different RegExpr data union")
    return result
