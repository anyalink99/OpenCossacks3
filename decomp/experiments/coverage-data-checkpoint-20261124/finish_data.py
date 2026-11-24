"""Finish a source-data shared claim only after its exact physical owners are present in remote main."""
import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import subprocess
import sys
from data_transition import HERE, ROOT, owners_by_package

sys.path.insert(0,str(ROOT/"tools"))
from recovery_coordination import Repository,Refusal,now
from recovery_batch_targets import merge_ranges


def finish(repo,identity,check_only=False):
    route=HERE.relative_to(ROOT).as_posix()
    def apply(state,base,accepted):
        row=next((r for r in state["claims"] if r["id"]==identity),None)
        if row is None:raise Refusal("unknown_claim",identity)
        repo.owner(row,identity)
        if row["status"]!="active" or row.get("scan_batches"):
            raise Refusal("inactive_or_running_claim",identity)
        def read(name):
            result=subprocess.run(["git","cat-file","blob",base+":"+name],cwd=repo.root,capture_output=True)
            if result.returncode:raise Refusal("proof_missing",name)
            return result.stdout
        inputs=json.loads(read(route+"/inputs-sha256.json"))
        # Authenticate the checkout executing the adapters as well as their source data in accepted main.
        for name,expected in inputs.items():
            upstream=read(name)
            local=(ROOT/name).read_bytes()
            same=upstream==local or (name=="derived/cossacks_idr.map" and upstream.replace(b"\r\n",b"\n")==local.replace(b"\r\n",b"\n"))
            if hashlib.sha256(upstream).hexdigest()!=expected or not same:
                raise Refusal("proof_pin_mismatch",name)
        manifest=repo.json_at(base,"decomp/recovered/project.json")
        native=read("decomp/recovered/build/cossacks.exe")
        if hashlib.sha256(native).hexdigest()!=accepted["binary_sha256"]:
            raise Refusal("wrong_native_image",identity)
        by_package=defaultdict(list)
        for name,obj in owners_by_package(read,manifest,native):
            by_package[name].append((obj["va"],obj["va"]+obj["size"]))
        wanted=merge_ranges(r for target in row["targets"] for r in target["ranges"])
        proofs=[name for name,spans in by_package.items() if merge_ranges(spans)==wanted]
        if len(proofs)!=1 or not wanted:
            raise Refusal("proof_missing","Claim must equal one complete independently verified upstream data package")
        row.update(renewed_at=now(),finished_at=now(),status="completed",accepted_main=base,
                   reason="Verified physical data intervals accepted in main",data_proof="decomp/experiments/"+proofs[0]+"/proof.json")
        return row
    if check_only:
        base,parent=repo.fetch()
        state=repo.json_at(parent,"claims.json")
        return apply(state,base,repo.accepted(base))
    return repo.mutate(apply,"Finish verified data claim "+identity)


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--claim",required=True)
    p.add_argument("--repo",type=Path,default=ROOT,help="Clone that owns this claim's token")
    p.add_argument("--check-only",action="store_true",help="Verify remote evidence without changing claim state")
    a=p.parse_args()
    row=finish(Repository(a.repo),a.claim,a.check_only)
    print(json.dumps({k:row[k] for k in ("id","status","accepted_main","data_proof")}))
