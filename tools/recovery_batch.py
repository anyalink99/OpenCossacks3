"""Common strict VCL142 batch pass. Persist each refusal with the live carrier diagnosis."""
import re
from time import perf_counter

from recovery_storage import failure_diagnostic


def check_bodies(bodies, verify, storage, save_result, previous=None):
    results={}
    attempted=[]
    for body in bodies:
        name=body['symbol']
        prior=(previous or {}).get(name)
        if prior and 'proof' in prior:
            results[name]=prior
            continue
        start=perf_counter()
        attempted.append(name)
        try:
            row=dict(proof=verify(body))
        except (AssertionError,ValueError,KeyError) as exc:
            error=str(exc) or type(exc).__name__
            row=dict(error=error)
            match=re.fullmatch(r'unresolved_address_identity: ([a-f0-9]+) -> ([a-f0-9]+) \(image_memory\)',error,re.I)
            if match:
                ca,va=(int(x,16) for x in match.groups())
                row['storage_diagnostic']=failure_diagnostic(storage(),name,ca,va)
        row['seconds']=perf_counter()-start
        results[name]=row
        save_result(name,row)
    return results,attempted
