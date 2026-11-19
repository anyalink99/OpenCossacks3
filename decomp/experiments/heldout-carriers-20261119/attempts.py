"""Paired, fresh-process replay with the old initial probe and a targeted retry."""
import json
import subprocess
import sys
from statistics import median
from time import perf_counter

from holdout import HERE, carrier, save
from recovery_prebind import boundary_evidence


def sample(arm, families):
    start = perf_counter()
    c = carrier()
    successes = {}
    attempts = 0
    for f in families:
        bodies = f["bodies"]
        def probe(row, pairs):
            nonlocal attempts
            attempts += 1
            try:
                p = c.prove(row, pairs)
            except (ValueError, AssertionError, KeyError):
                return
            successes[row["symbol"]] = dict(seconds=perf_counter()-start, digest=p["native_sha256"])
        if arm == "retry":
            ordinary, _ = boundary_evidence(f, c.images, c.entries, c.mapped, c.idr, c.frozen)
            for b in bodies:
                probe(b, ordinary)
        base, new, plan = c.plan(bodies)
        bindings = base | {ca:va for ca, (va, _) in new.items()}
        for b in bodies:
            # The old arm gets the same planner for its second, targeted attempt.
            if arm == "first" or (b["symbol"] in plan["ready"]["symbols"] and b["symbol"] not in successes):
                probe(b, bindings)
    return dict(arm=arm, seconds=perf_counter()-start, attempts=attempts, successes=successes)


if __name__ == "__main__":
    if len(sys.argv) == 2:
        families = json.loads((HERE/"prediction.json").read_bytes())["families"]
        print(json.dumps(sample(sys.argv[1], families)))
    else:
        samples = []
        for order in (("retry","first"), ("first","retry"), ("retry","first")):
            for arm in order:
                samples.append(json.loads(subprocess.check_output([sys.executable,__file__,arm])))
        outcomes = [{k:v["digest"] for k,v in s["successes"].items()} for s in samples]
        if not all(o == outcomes[0] for o in outcomes):
            raise ValueError("Acceptance outcomes differ")
        summary = {}
        for arm in ("retry","first"):
            group = [s for s in samples if s["arm"] == arm]
            summary[arm] = dict(attempts=group[0]["attempts"], seconds=median(s["seconds"] for s in group),
                last_success=median(max(v["seconds"] for v in s["successes"].values()) for s in group))
        save(HERE/"attempt-results.json", dict(samples=samples, summary=summary))
