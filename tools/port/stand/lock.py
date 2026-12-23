"""standlock.py take NAME MINUTES | free NAME | status: one match at a time on this computer.
take waits up to 9 minutes, first come first served. Who gives up and calls again within 60 s keeps the place in the queue.
A holder that calls take again only gets more time when nobody waits; otherwise: finish the match, free, take again."""
import glob, json, os, sys, time
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', '.local', 'port', 'net'); os.makedirs(D, exist_ok=True); P = os.path.join(D, 'stand.lock')
def load(p):
    try: return json.load(open(p))
    except (OSError, ValueError): return None
def cur():
    d = load(P); return d if d and d['until'] > time.time() else None
def queue():
    q = [(d['since'], d['name']) for d in map(load, glob.glob(os.path.join(D, 'stand.wait.*'))) if d and d['seen'] > time.time() - 60]
    return [n for _, n in sorted(q)]
def drop(p):
    try: os.remove(p)
    except OSError: pass
a = sys.argv[1:]
c = cur()
if a[0] == 'status': print('free' if not c else '%s, %d min left at most' % (c['name'], (c['until'] - time.time()) / 60), '| waiting:', queue())
elif a[0] == 'free':
    if c and c['name'] == a[1]: drop(P); print('freed; waiting:', queue())
    else: print('not yours:', c)
else:
    me, mins = a[1], float(a[2]); T = os.path.join(D, 'stand.wait.' + me)
    if c and c['name'] == me:
        o = [n for n in queue() if n != me]
        if o: print('NOT RENEWED, %d min left, waiting: %s. Finish this match, free, take again.' % ((c['until'] - time.time()) / 60, o)); sys.exit(1)
        c['until'] = time.time() + 60 * mins; json.dump(c, open(P, 'w')); print('renewed'); sys.exit(0)
    old = load(T); since = old['since'] if old and old['seen'] > time.time() - 60 else time.time(); end = time.time() + 540
    while True:
        json.dump({'name': me, 'since': since, 'seen': time.time()}, open(T, 'w')); q = queue()
        if not cur() and q and q[0] == me:
            drop(P)
            try:
                fd = os.open(P, os.O_CREAT | os.O_EXCL | os.O_WRONLY); os.write(fd, json.dumps({'name': me, 'until': time.time() + 60 * mins}).encode()); os.close(fd); drop(T); print('taken'); break
            except FileExistsError: pass
        if time.time() > end: print('BUSY:', cur(), q); sys.exit(1)
        time.sleep(3)
