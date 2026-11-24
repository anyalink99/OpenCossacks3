"""Complete the data owner's claim after the exact verified data intervals reach remote main."""
import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from recovery_coordination import Repository, Refusal, now
from recovery_batch_targets import merge_ranges


def complete(repo, identity, package_name):
    package = "decomp/experiments/" + package_name
    def apply(state, base, accepted):
        row = next((c for c in state["claims"] if c["id"] == identity), None)
        if row is None:
            raise Refusal("unknown_claim", identity)
        repo.owner(row, identity)
        if row["status"] != "active" or row.get("scan_batches"):
            raise Refusal("inactive_or_running_claim", identity)
        receipt = repo.json_at(base, package + "/proof.json")
        if receipt["native_sha256"] != accepted["binary_sha256"]:
            raise Refusal("wrong_native_image", identity)
        sources = repo.json_at(base, package + "/inputs-sha256.json")
        # Use only the upstream proof family known to this implementation.
        artifact = package + "/physical.py"
        if artifact not in sources or package + "/verify.py" not in sources:
            raise Refusal("proof_missing", package)
        chunk = receipt["chunk"]
        manifest = repo.json_at(base, "decomp/recovered/project.json")
        if chunk not in manifest["chunks"] or "decomp/recovered/" + chunk["source"] not in sources:
            raise Refusal("proof_missing", "Data producer absent from upstream manifest")
        placements = repo.json_at(base, package + "/placement.json")
        spans = merge_ranges([chunk["va"] + pos - chunk["file_offset"],
                              chunk["va"] + pos - chunk["file_offset"] + 2*count] for pos, _, _, count in placements)
        owned = merge_ranges(s for target in row["targets"] for s in target["ranges"])
        if not owned or owned != spans or sum(hi-lo for lo,hi in spans) != receipt["physical_bytes"]:
            raise Refusal("proof_missing", "Upstream data does not cover this exact claim")
        import hashlib
        for name, expected in sources.items():
            import subprocess
            obj = subprocess.check_output(["git", "cat-file", "blob", base + ":" + name], cwd=repo.root)
            if hashlib.sha256(obj).hexdigest() != expected:
                raise Refusal("proof_pin_mismatch", name)
        row.update(status="completed", finished_at=now(), renewed_at=now(), reason="Data accepted in remote main",
                   data_proof=package + "/proof.json", accepted_main=base)
        return row
    return repo.mutate(apply, "Finish verified data claim " + identity)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--claim", required=True)
    args = parser.parse_args()
    result = complete(Repository(ROOT), args.claim, "vmt-relocation-records-20261124")
    print(json.dumps({k:result[k] for k in ("status", "id", "accepted_main", "data_proof")}, indent=2))
