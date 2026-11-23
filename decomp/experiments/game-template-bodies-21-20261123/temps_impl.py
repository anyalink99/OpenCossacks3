TEMPS = __import__('os').environ.get('TEMPS', '0') == '1'


def _cond_exprs(c):
    if c[0] == 'cmp':
        return [c[1], c[3]]
    return [c[1]]


def _exprs_of_stmt(st, calls):
    k = st[0]
    if k == 'call':
        c = calls[st[1]]
        return ([c['obj']] if c.get('obj') is not None else []) + list(c['args'])
    if k in ('store', 'store_local'):
        return [st[1], st[2]]
    if k == 'gstore':
        return [st[2]]
    if k == 'result':
        return [st[1]]
    if k == 'inherited':
        return list(st[1])
    if k == 'exit_if':
        return _cond_exprs(st[1])
    if k == 'if':
        return [e for c in st[1] for e in _cond_exprs(c)]
    return []


def _walk_e(e, calls, f, seen_calls):
    if not isinstance(e, E):
        return
    f(e)
    if e.k in ('field', 'addr'):
        _walk_e(e.a[0], calls, f, seen_calls)
    elif e.k == 'bin':
        _walk_e(e.a[1], calls, f, seen_calls); _walk_e(e.a[2], calls, f, seen_calls)
    elif e.k == 'un':
        _walk_e(e.a[1], calls, f, seen_calls)
    elif e.k == 'ret' and e.a[0] not in seen_calls:
        seen_calls.add(e.a[0])
        c = calls[e.a[0]]
        for a in ([c['obj']] if c.get('obj') is not None else []) + list(c['args']):
            _walk_e(a, calls, f, seen_calls)


def _children(st):
    if st[0] == 'if':
        return [st[2]] + ([st[3]] if st[3] is not None else [])
    if st[0] == 'try':
        return [st[1], st[2]]
    return []


def _occ_head(st, calls, target):
    n = [0]

    def f(e):
        if e is target:
            n[0] += 1
    for e in _exprs_of_stmt(st, calls):
        _walk_e(e, calls, f, set())
    return n[0]


def _occ(st, calls, target):
    n = _occ_head(st, calls, target)
    for ch in _children(st):
        for s2 in ch:
            n += _occ(s2, calls, target)
    return n


def introduce_temps(body, calls, pending):
    """A loaded value used more than once from a scratch register was a local variable in the source."""
    counts, objs = {}, {}

    def f(e):
        if e.k in ('field', 'ret', 'glob'):
            counts[id(e)] = counts.get(id(e), 0) + 1; objs[id(e)] = e

    seen_all = set()

    def walk(tree):
        for st in tree:
            if st[0] == 'call':
                if st[1] in seen_all:
                    continue
                seen_all.add(st[1])
            for e in _exprs_of_stmt(st, calls):
                _walk_e(e, calls, f, seen_all)
            for ch in _children(st):
                walk(ch)
    walk(body)
    multi = [objs[i] for i, c in counts.items() if c > 1]
    n = 0
    for e in multi:
        loc = E('local', f'T{n}'); n += 1
        loc.alias = e
        for a_ in ('string', 'byteparam', 'boolean', 'single', 'used_as_obj', 'setbits'):
            if getattr(e, a_, False):
                setattr(loc, a_, True)

        def place(tree):
            if e.k == 'ret':
                for i, st in enumerate(tree):
                    if st[0] == 'call' and st[1] == e.a[0]:
                        return tree, i
                for st in tree:
                    for ch in _children(st):
                        r = place(ch)
                        if r:
                            return r
                return None
            idx = [i for i, st in enumerate(tree) if _occ(st, calls, e)]
            if not idx:
                return None
            if len(idx) == 1 and not _occ_head(tree[idx[0]], calls, e):
                for ch in _children(tree[idx[0]]):
                    if any(_occ(s2, calls, e) for s2 in ch):
                        if sum(_occ(s2, calls, e) for s2 in ch) == _occ(tree[idx[0]], calls, e):
                            return place(ch)
                        break
            return tree, idx[0]
        r = place(body)
        if r is None:
            raise Fail('temp anchor')
        tree, i = r
        _replace(body, calls, e, loc)
        if e.k == 'ret':
            tree[i] = ('store_local', loc, e)
            if e.a[0] in pending:
                pending.remove(e.a[0])
        else:
            tree.insert(i, ('store_local', loc, e))
    return body, n


def _sub(e, old, new, calls, seen):
    if e is old:
        return new
    if not isinstance(e, E):
        return e
    if e.k in ('field', 'addr'):
        b = _sub(e.a[0], old, new, calls, seen)
        if b is not e.a[0]:
            e.a = (b,) + e.a[1:]
    elif e.k == 'bin':
        e.a = (e.a[0], _sub(e.a[1], old, new, calls, seen), _sub(e.a[2], old, new, calls, seen))
    elif e.k == 'un':
        e.a = (e.a[0], _sub(e.a[1], old, new, calls, seen))
    elif e.k == 'ret' and e.a[0] not in seen:
        seen.add(e.a[0]); _sub_call(calls[e.a[0]], old, new, calls, seen)
    return e


def _sub_call(c, old, new, calls, seen):
    if c.get('obj') is not None:
        c['obj'] = _sub(c['obj'], old, new, calls, seen)
    c['args'] = [_sub(a, old, new, calls, seen) for a in c['args']]


def _sub_cond(c, old, new, calls, seen):
    if c[0] == 'cmp':
        return (c[0], _sub(c[1], old, new, calls, seen), c[2], _sub(c[3], old, new, calls, seen), c[4])
    return (c[0], _sub(c[1], old, new, calls, seen)) + tuple(c[2:])


def _replace(tree, calls, old, new):
    seen = set()
    for c in calls:
        _sub_call(c, old, new, calls, seen)

    def rec(t):
        for i, st in enumerate(t):
            k = st[0]
            if k == 'store':
                t[i] = (k, _sub(st[1], old, new, calls, seen), _sub(st[2], old, new, calls, seen))
            elif k == 'store_local':
                t[i] = (k, st[1], _sub(st[2], old, new, calls, seen))
            elif k == 'gstore':
                t[i] = (k, st[1], _sub(st[2], old, new, calls, seen)) + tuple(st[3:])
            elif k == 'result':
                t[i] = (k, _sub(st[1], old, new, calls, seen))
            elif k == 'inherited':
                t[i] = (k, [_sub(a, old, new, calls, seen) for a in st[1]])
            elif k == 'exit_if':
                t[i] = (k, _sub_cond(st[1], old, new, calls, seen))
            elif k == 'if':
                t[i] = (k, [_sub_cond(c, old, new, calls, seen) for c in st[1]], st[2], st[3])
                rec(st[2]); rec(st[3] or [])
            elif k == 'try':
                rec(st[1]); rec(st[2])
    rec(tree)
