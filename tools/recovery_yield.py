"""Decision-time family scores for archive replay, including the cost of open witnesses."""


def estimates(bodies, known, seconds_per_unit):
    """Estimate work from open witnesses, scaled by measured seconds per work unit."""
    if seconds_per_unit <= 0:
        raise ValueError("seconds_per_unit must be positive")
    gaps = {}
    ready = 0
    one_away = {}
    consumers = []
    for b in bodies:
        if b["blocked"]:
            continue
        missing = set()
        for d in b["bindings"]:
            pair = d["compiled"],d["native"]
            if pair in known:
                continue
            # Source/IDR names and decoded accesses are leads, never binding evidence.
            effort = 1 if d["names"] else 2 if d["storage_sites"] else 4
            gaps[pair] = max(effort,gaps.get(pair,0))
            missing.add(pair)
        if not missing:
            ready += b["size"]
        elif len(missing)==1:
            pair, = missing
            one_away[pair] = one_away.get(pair,0)+b["size"]
        consumers.append((b["size"],missing))
    expected = sum(size/(1+sum(gaps[p] for p in missing)) for size,missing in consumers)
    # Count shared witness work once; the strict checker still runs once per body.
    units = 1 + len(bodies) + sum(gaps.values())
    return dict(size=sum(b["size"] for b in bodies), ready=ready, last=max(one_away.values(),default=0),
                expected_bytes=expected,work_units=units,estimated_seconds=seconds_per_unit*units,
                bytes_min=60*expected/(seconds_per_unit*units))


def ordered(families, strategy):
    def key(f):
        s = f["score"]
        if strategy=="size":
            return (-s["size"],f["rank"])
        if strategy=="ready":
            return (-s["ready"],-s["last"],f["rank"])
        if strategy=="rate":
            return (-s["bytes_min"],f["rank"])
        raise ValueError("Unknown ranking: "+strategy)
    return sorted(families,key=key)


class LastDependency:
    """Track arrivals on one verified carrier. Release each body on its last missing pair."""
    def __init__(self, needs):
        self.waiting = {name:set(pairs) for name,pairs in needs.items()}
        self.dependents = {}
        for name,pairs in self.waiting.items():
            for p in pairs:
                self.dependents.setdefault(p,[]).append(name)

    def arrive(self, pair):
        affected = self.dependents.pop(pair,[])
        for name in affected:
            self.waiting[name].remove(pair)
        return affected,[name for name in affected if not self.waiting[name]]
