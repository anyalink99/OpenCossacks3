"""Replay the installed physical ownership on the preceding published chunk rows."""
import json
from pathlib import Path
import subprocess

import physical
import producer

BASE = "03d27f6a2d462d07d898a4411bd4411d79b94b7d"
BASE_CHUNKS = "decomp/recovered/project-manifest/base.json"


def check():
    p = producer
    manifest = json.loads(p.read(p.REC + "project.json"))
    previous = physical.prior_manifest(p.read, manifest)
    published = json.loads(subprocess.check_output(["git", "show", BASE + ":" + BASE_CHUNKS], cwd=p.ROOT))
    by_offset = {r["file_offset"]: r for r in published["chunks"]}
    changed = [a for a, b in zip(previous["chunks"], manifest["chunks"], strict=True) if a != b]
    p.require(changed and all(by_offset[row["file_offset"]] == row for row in changed),
              "A peeled row differs from the published predecessor")
    native = p.read("decomp/game/cossacks.exe")
    expected = {n for target in json.loads(p.read(p.E + p.HERE.name + "/selection.json"))["targets"]
                for start, end in target["ranges"] for n in range(start, end)}
    actual = set()
    for row in physical.owners(p.read, manifest, native):
        addresses = set(range(row["va"], row["va"] + row["size"]))
        p.require(actual.isdisjoint(addresses), "Duplicate physical ownership")
        actual.update(addresses)
    p.require(actual == expected, "The physical inventory differs from the selected intervals")
    print(json.dumps({"predecessor": BASE, "chunks": len(changed), "physical_bytes": len(actual)}))


if __name__ == "__main__":
    check()
