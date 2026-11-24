"""Disjoint HIGHLOW entry intervals attributed to Delphi VMT fields."""
from hashlib import sha256
import json

EXPERIMENT = "decomp/experiments/vmt-relocation-records-20261124/"
ASM = "asm/vmt_relocation_records.asm"


def owners(read, manifest, blob):
    report = json.loads(read(EXPERIMENT + "proof.json"))
    read(EXPERIMENT + "verify.py")
    placements = read(EXPERIMENT + "placement.json")
    digest = lambda data: sha256(data).hexdigest()
    if (digest(blob) != report["native_sha256"] or digest(placements) != report["placement_sha256"] or
        digest(read("decomp/reference/delphi_metadata.json")) != report["metadata_sha256"]):
        raise ValueError("Changed image, Delphi metadata, or relocation placements")
    chunk, = [c for c in manifest["chunks"] if c["source"] == ASM]
    if chunk != report["chunk"] or digest(read("decomp/recovered/" + ASM)) != chunk["source_sha256"]:
        raise ValueError("Changed relocation producer")
    previous = chunk["file_offset"]
    end = previous + chunk["size"]
    size = 0
    for offset, vmt, slot, count in json.loads(placements):
        stop = offset + 2 * count
        if not previous <= offset < stop <= end:
            raise ValueError("Invalid relocation ownership")
        expected = b"".join((0x3000 | ((vmt + 4 * index) & 0xfff)).to_bytes(2, "little")
                            for index in range(slot, slot + count))
        if blob[offset:stop] != expected:
            raise ValueError("Baseline differs from typed VMT relocation")
        yield dict(kind="source_owned_data", file_offset=offset, size=stop-offset,
                   va=chunk["va"] + offset - chunk["file_offset"], symbol=f"VMT {vmt:#x} slot {slot} relocations",
                   source="decomp/recovered/" + ASM, evidence=EXPERIMENT + "proof.json", route="mixed build")
        size += stop - offset
        previous = stop
    if size != report["physical_bytes"]:
        raise ValueError("Different physical contribution")
