"""Rank eligible storage families by the bytes behind one remaining address binding."""
import argparse
from collections import defaultdict
import json
import re

from dependencies import Evidence
from snapshot import Snapshot, datasets, decision, selector


def storage_sites(pe, candidate, dependencies, *, instruction_text=False):
    """Scope the existing xref decoder to archived operand sites in this body."""
    va = candidate['va']
    try:
        insns = selector.x.old.decode(selector.x.old.image_bytes(pe, va, candidate['size']), va)
    except ValueError:
        return {}
    relocations = selector.x.old.relocation_types(pe)
    fields = {i.address + offset: i for i in insns for offset in (i.disp_offset, i.imm_offset) if offset}
    result = defaultdict(list)
    for dep in dependencies:
        if dep['kind'] not in ('image_memory', 'image_immediate'):
            continue
        target = dep['native_target']
        for site in dep['sites']:
            field = va + site['offset']
            if field not in fields or relocations.get(field) != 3:
                continue
            access = selector.x.old.describe_field(fields[field], field, target)
            if access:
                if instruction_text:
                    ins = fields[field]
                    access.update(instruction_va=ins.address, instruction=ins.mnemonic+' '+ins.op_str,
                                  machine_bytes=bytes(ins.bytes).hex())
                result[dep['compiled_target'], target].append(dict(field_va=field, **access))
    return result


def inspect_body(pe, candidate, rows):
    # Multiple archived carrier observations are alternatives for one body.
    # A disagreement precludes a readiness prediction for the entire body.
    signatures = set()
    facts = {}
    unmatched = set()
    for row in rows:
        signature = []
        for gap in row['unmatched_sites']:
            unmatched.add(gap['offset'])
        accesses = storage_sites(pe, candidate, row['dependencies'])
        for dep in row['dependencies']:
            pair = dep['compiled_target'], dep['native_target']
            status = dep['status']
            signature.extend((s['offset'], s['width'], dep['kind'], *pair, status) for s in dep['sites'])
            item = facts.setdefault(pair, dict(statuses=set(), names=set(), sites={}))
            item['statuses'].add(status)
            item['names'].update(dep['names'])
            item['names'].update(h['name'] for h in dep['source_hints'])
            item['sites'].update({s['field_va']: s for s in accesses.get(pair, [])})
        signatures.add(tuple(sorted(signature)))
    bindings = []
    for (compiled, native), item in sorted(facts.items()):
        bindings.append(dict(compiled=compiled, native=native, statuses=sorted(item['statuses']),
                             names=sorted(item['names']), storage_sites=list(item['sites'].values())))
    open_pairs = [b for b in bindings if b['statuses'] != ['recorded_pair']]
    blocked = (not bindings or bool(unmatched) or len(signatures) != 1 or
               any('ambiguous' in b['statuses'] for b in bindings))
    return dict(va=candidate['va'], symbol=candidate['symbol'], size=candidate['size'], bindings=bindings,
                open_count=len(open_pairs), blocked=blocked, unmatched_offsets=sorted(unmatched),
                differing_observations=len(signatures) > 1)


def mark_conflicts(bodies):
    targets = defaultdict(set)
    for body in bodies:
        for b in body['bindings']:
            targets[b['compiled']].add(b['native'])
    for body in bodies:
        body['conflicting_compiled_targets'] = sorted({b['compiled'] for b in body['bindings']
                                                      if len(targets[b['compiled']]) > 1})
        if body['conflicting_compiled_targets']:
            body['blocked'] = True


def has_lead(binding):
    return bool(binding['names'] or 'native_only' in binding['statuses'] or
                any(s['effect'] != 'unknown' for s in binding['storage_sites']))


def family_plan(bodies, previous_rank):
    ready_bytes = 0
    ready_bodies = 0
    one_away = defaultdict(list)
    known_paths = []
    for body in bodies:
        if body['blocked']:
            continue
        open_pairs = [b for b in body['bindings'] if b['statuses'] != ['recorded_pair']]
        # An identified native side or a decoded storage operand is an inspection
        # lead. Neither closes the binding or proves an indexed extent.
        known_paths.append((sum(not has_lead(b) for b in open_pairs), len(open_pairs)))
        if not open_pairs:
            ready_bytes += body['size']
            ready_bodies += 1
        elif len(open_pairs) == 1:
            b = open_pairs[0]
            one_away[b['compiled'], b['native']].append((body, has_lead(b)))
    opportunities = []
    for (compiled, native), consumers in sorted(one_away.items()):
        opportunities.append(dict(compiled=compiled, native=native, bodies=len(consumers),
            bytes=sum(b['size'] for b,_ in consumers), consumers=[b['va'] for b,_ in consumers],
            has_lead=any(lead for _,lead in consumers)))
    supported = [o for o in opportunities if o['has_lead']]
    best = max(supported, key=lambda o: (o['bytes'], o['bodies']), default=None)
    # Rank the least obstructed body as a fallback when no single binding suffices.
    nearest = min(known_paths) if known_paths else None
    return dict(ready_bytes=ready_bytes, ready_bodies=ready_bodies, one_binding=opportunities,
                one_away_bodies=sum(o['bodies'] for o in opportunities),
                one_away_bytes=sum(o['bytes'] for o in opportunities),
                best_binding=best, review_bytes=ready_bytes + (best['bytes'] if best else 0),
                nearest_path=list(nearest) if nearest is not None else None, previous_rank=previous_rank)


def order_key(plan):
    path = plan['nearest_path']
    return (-plan['review_bytes'], path is None, *(path or [0, 0]), plan['previous_rank'])


def source_route(implementation):
    """Classify an already hash-checked VCL source fragment for the ordinary verifier."""
    if not implementation:
        return 'source_review'
    tokens = re.sub(r"'(?:(?:'')|[^'\n])*'|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*", ' ', implementation, flags=re.S)
    if re.search(r'\b(?:asm|assembler)\b', tokens, re.I):
        return 'inline_asm'
    if re.match(r'\s*constructor\b', tokens, re.I):
        return 'constructor_profile'
    return 'ordinary'


def rank_dependencies(snapshot, families, *, source_preflight=False):
    if not families:
        return [], {}
    evidence = Evidence(snapshot)
    plans = []
    for family in families:
        rows = defaultdict(list)
        for row in evidence.describe(family)['bodies']:
            rows[row['va']].append(row)
        bodies = [inspect_body(evidence.pe, c, rows[c['va']]) for c in family['candidates']]
        if source_preflight:
            for body in bodies:
                _, implementation, path = evidence.source(body['symbol'])
                route = source_route(implementation)
                body['source_preflight'] = dict(route=route, path=path)
                body['blocked'] |= route != 'ordinary'
        mark_conflicts(bodies)
        plan = family_plan(bodies, family['rank'])
        plans.append(dict(storage_va=family['storage_va'], plan=plan, bodies=bodies))
    plans.sort(key=lambda p: order_key(p['plan']))
    for rank, row in enumerate(plans, 1):
        row['rank'] = rank
    return plans, evidence.inputs


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--snapshot', choices=['current', *[d['label'] for d in datasets()]], default='current')
    ap.add_argument('--storage', type=lambda value: int(value, 0))
    ap.add_argument('--limit', type=int, default=3)
    ap.add_argument('--order', choices=('dependencies','selector','carrier'), default='dependencies',
                    help='Show both ranks and the binding analysis in the requested order')
    ap.add_argument('--json', action='store_true', help='Include each body, target pair and decoded storage access')
    ap.add_argument('--run-id', help='Saved carrier directory name for carrier order')
    ap.add_argument('--receipt', help='Expected SHA256 of that producer receipt')
    args = ap.parse_args()
    if args.limit < 1:
        ap.error('limit must be positive')
    if bool(args.run_id)!=bool(args.receipt) or (args.run_id and
            (args.order!='carrier' or not re.fullmatch(r'[a-f0-9]{32}',args.run_id))):
        ap.error('Use --order carrier with a run ID and its receipt SHA256')
    snap = Snapshot(decision(args.snapshot))
    plans, inputs = rank_dependencies(snap, snap.ranking(), source_preflight=args.snapshot == 'current')
    if args.order == 'carrier':
        from refusal_review import review, carrier_priority
        from vcl_trial_replay import RUN, RECEIPT
        names = [b['symbol'] for p in plans for b in p['bodies']
                 if b.get('source_preflight', {}).get('route', 'ordinary') == 'ordinary']
        run=RUN.parent/args.run_id if args.run_id else RUN
        diagnostic = review(names,args.snapshot,run,args.receipt or RECEIPT,snap=snap,diagnose_storage=True) if names else {'cases': []}
        by_symbol = {r['symbol']:r for r in diagnostic['cases']}
        for p in plans:
            rows = [by_symbol[b['symbol']] for b in p['bodies'] if b['symbol'] in by_symbol
                    and by_symbol[b['symbol']]['va']==b['va']]
            p['carrier'] = carrier_priority(rows)
            p['carrier']['checks'] = [dict(symbol=r['symbol'],action=r['action'],next_check=r['next_check'],
                                           last_recorded_obstacle=r['last_recorded_obstacle'],witness=r['witness'],
                                           storage_diagnostic=r.get('storage_diagnostic')) for r in rows]
            p['dependency_rank'] = p['rank']
        plans.sort(key=lambda p:(-p['plan']['review_bytes'],-p['carrier']['witnessed'],-p['carrier']['named'],
                                 -p['carrier']['named_bytes'],p['dependency_rank']))
        for rank,p in enumerate(plans,1):
            p['rank'] = rank
    if args.order == 'selector':
        plans.sort(key=lambda p: p['plan']['previous_rank'])
    selected = [p for p in plans if args.storage in (None, p['storage_va'])][:args.limit]
    eligible = sum(any(not body['blocked'] for body in p['bodies']) for p in plans)
    if args.json:
        result = dict(selection=snap.selection, order=args.order, eligible=len(plans),
                      input_sha256=inputs, families=selected)
        if args.snapshot == 'current':
            result['ordinary_trial_families'] = eligible
        print(json.dumps(result, indent=2))
        return
    if args.snapshot == 'current':
        print(f'{args.snapshot} | {len(plans)} candidate families | {eligible} eligible for ordinary trials')
    else:
        print(f'{args.snapshot} | {len(plans)} eligible families')
    for p in selected:
        plan = p['plan']
        print(f"#{p['rank']} (previous #{plan['previous_rank']}) 0x{p['storage_va']:08X} | "
              f"{plan['ready_bytes']} body bytes with all pairs recorded | "
              f"{plan['review_bytes']} body bytes after at most one binding with a lead")
        if 'carrier' in p:
            print(f"  saved carrier: {p['carrier']['named']} named consumers, {p['carrier']['witnessed']} independently witnessed")
        for o in plan['one_binding']:
            print(f"  0x{o['compiled']:08X} -> 0x{o['native']:08X}: {o['bodies']} bodies / {o['bytes']} bytes, lead={o['has_lead']}")
        for b in p['bodies']:
            print(f"  {b['symbol']} ({b['size']} bytes) | {b['open_count']} open pairs | incomplete/conflicting={b['blocked']}")
            route = b.get('source_preflight', {}).get('route')
            if route and route != 'ordinary':
                print('    source preflight: ' + route)
            if args.storage is not None:
                for binding in b['bindings']:
                    print(f"    0x{binding['compiled']:08X} -> 0x{binding['native']:08X} "
                          f"{'/'.join(binding['statuses'])} {', '.join(binding['names'])}")


if __name__ == '__main__':
    main()
