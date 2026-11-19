"""Ablate all added family-specific providers. Test the same constructor rule in another unit."""
from replay import HERE, carrier, proof_digest, roster, save, trial
from recovery_family_evidence import FamilyEvidence, lazy_storage
from recovery_prebind import digest, require


def transfer():
    fs = roster()
    c = carrier()
    names = FamilyEvidence(c).code
    evidence = []
    for rank in (2,13,14):
        for b in fs[rank]:
            if rank==2 and b["symbol"]!="Controls.RegisterDockSite":
                continue
            base,older,_ = c.plan([b])
            before = base | {a:v for a,(v,_) in older.items()}
            _,error = trial(c,b,before)
            require(error and error.startswith("unresolved_address_identity"),"Missing original refusal")
            rows = lazy_storage(c,b,names)
            require(len(rows)==3,"Constructor proof missing")
            additions = {a:v for a,v,_ in rows}
            require(all(before.get(a,v)==v for a,v in additions.items()),"Conflict with original proof")
            proof,failure = trial(c,b,before | additions)
            require(proof is not None,str(failure))
            a,v,_ = rows[0]
            _,wrong = trial(c,b,before | additions | {a:v+4})
            require(wrong and wrong.lower().startswith(f"unresolved_address_identity: {a:08x} -> {v:08x}"),
                    "Neighboring slot accepted")
            evidence.append(dict(symbol=b["symbol"],phase="development" if rank==2 else "transfer",
                old_refusal=error,proof=proof_digest(proof),wrong_address_refusal=wrong,bytes=b["size"]))
    return dict(rule_file_sha256=digest(HERE.parents[2]/"tools/recovery_family_evidence.py"),cases=evidence)


if __name__=="__main__":
    save(HERE/"transfer-results.json",transfer())
