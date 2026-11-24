"""Group compiled-but-unproved units by their first difference from the native code.

    python tools/d7_lifter/mismatch.py PROVED.json [PROVED.json ...] [--top 30] [--examples 2]

probe.py records `diff` for every unit that compiled and did not prove: instruction counts, the
difference in callee-saved pushes at entry and the first differing instruction pair (addresses
masked). The classes are what the lifter must produce next; the byte totals say what each is worth.
"""
import argparse, collections, json, re


def klass(d):
    if d['dpush']:
        return 'saved registers %+d' % d['dpush']
    c, n = d['c'].split(' ')[0], d['n'].split(' ')[0]
    if c == n:
        # same mnemonic, different operands: registers or memory forms
        ca, na = d['c'][len(c):].strip(), d['n'][len(n):].strip()
        reg = lambda x: re.sub(r'\b(e?[a-d][xlh]|e?[sd]i|e?bp|e?sp)\b', 'R', x)
        return f'{c}: ' + ('register choice' if reg(ca) == reg(na) else f'{reg(ca)} / {reg(na)}')
    return f'{c or "<end>"} / {n or "<end>"}'


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('files', nargs='+'); ap.add_argument('--top', type=int, default=30)
    ap.add_argument('--examples', type=int, default=2); a = ap.parse_args()
    rows = {}
    for f in a.files:
        for r in json.load(open(f, 'rb'))['results']:
            if not r['ok'] and r.get('diff'):
                rows[r['key']] = r
    cnt, size, ex = collections.Counter(), collections.Counter(), collections.defaultdict(list)
    for r in rows.values():
        k = klass(r['diff']); cnt[k] += 1; size[k] += r.get('size') or 0; ex[k].append(r)
    print(len(rows), 'compiled, unproved')
    for k, v in cnt.most_common(a.top):
        print(f'{v:5} {k[:90]}')
        for r in ex[k][:a.examples]:
            d = r['diff']; print(f'        {r["key"]} at {d["at"]}/{d["nlen"]}: C {d["c"][:50]} | N {d["n"][:50]}')


if __name__ == '__main__':
    main()
