"""A bad line: a small TCP relay on 127.0.0.1 between one copy of the game and the lan server.

  relay.py <listen port> <target host:port> <log file> [key=value ...]

  delay=MS      each way
  jitter=MS     up to so much more, anew for each piece (the order is kept, as TCP keeps it)
  rate=KB       limited speed, kB/s, each way
  stall=S:E     nothing passes for S seconds, the first time after E seconds, then every E seconds
  hush=S:T,S:T  nothing passes for S seconds, once, T seconds after 'arm'; also at once when a file <log file>.hush with
                the number of seconds appears
  cut=T         the connection is closed T seconds after 'arm'
  seed=N        the same jitter again
  tell=1        the news of a player who has joined the room (package 102 of the host, meant for all in the room) reaches the
                other guests, whatever the server does with it: the relays of a match hand it to each other as files in the
                folder of their logs. Every copy needs a relay with tell=1
The line is good until the file <log file>.arm appears (the start of a game loads for a long time), then the values
count. Once a second a line of the log: time, bytes up, bytes down, bytes that wait up, down, and the longest time that a
piece spent here before it left in this second, in ms, up, down."""
import collections
import json
import os
import random
import select
import socket
import struct
import sys
import threading
import time


class Packages:
    """cuts a stream into the packages of the game: size, kind, from, to, then the content"""
    HEAD = struct.Struct('<IHII')

    def __init__(self):
        self.rest = b''

    def feed(self, data):
        self.rest += data
        out = []
        while len(self.rest) >= self.HEAD.size:
            size, kind, a, b = self.HEAD.unpack_from(self.rest)
            if len(self.rest) < self.HEAD.size + size:
                break
            out.append((kind, a, b, self.rest[:self.HEAD.size + size]))
            self.rest = self.rest[self.HEAD.size + size:]
        return out


class Teller:
    """news of joined players between the relays of a match; a guest is in a room from the host's answer (201) until it is
    told of a new host (446) or that the room is closed"""
    JOINED, ANSWER, AGAIN = 102, 201, 0x1be

    def __init__(self, folder, name):
        self.folder, self.name, self.room, self.n = folder, name, False, 0
        self.seen = {}

    def up(self, kind, a, b, data):
        if kind == self.JOINED and b == 0:
            self.n += 1
            tmp = os.path.join(self.folder, 'told-%s-%d.tmp' % (self.name, self.n))
            with open(tmp, 'wb') as f:
                f.write(data)
            os.replace(tmp, tmp[:-4] + '.pkg')

    def down(self, kind):
        if kind == self.ANSWER:
            self.room = True
        elif kind == self.AGAIN:                              # what was told before is about the old room
            self.room = True
            self.news()
            self.room = False

    def news(self):
        out = []
        if not self.room:
            return out
        for x in sorted(os.listdir(self.folder)):
            if x.startswith('told-') and x.endswith('.pkg') and x not in self.seen:
                self.seen[x] = 1
                if not x.startswith('told-%s-' % self.name):
                    with open(os.path.join(self.folder, x), 'rb') as f:
                        out.append(f.read())
        return out


def own(port):
    """the port for this relay alone. On Windows SO_REUSEADDR lets two programs listen on one port, and the connections go to the
    older one: a relay left over from another match, that nobody arms, gave three matches a clean line (2026-12-24)"""
    s = socket.socket()
    s.setsockopt(socket.SOL_SOCKET, getattr(socket, 'SO_EXCLUSIVEADDRUSE', socket.SO_REUSEADDR), 1)
    s.bind(('127.0.0.1', port))
    return s


def moved(log):
    """the bytes that went through the relay with this log, both ways together"""
    try:
        with open(log) as f:
            rows = f.read().splitlines()
    except OSError:
        return 0
    for x in reversed(rows):                                   # the last one may be half written
        try:
            return sum(json.loads(x)[1:3])
        except (ValueError, TypeError):
            pass
    return 0


def main():
    port, target, log = int(sys.argv[1]), sys.argv[2].split(':'), sys.argv[3]
    o = dict(a.split('=', 1) for a in sys.argv[4:])
    delay, jitter = float(o.get('delay', 0)) / 1000, float(o.get('jitter', 0)) / 1000
    rate = float(o.get('rate', 0)) * 1000
    stall, every = (float(x) for x in o.get('stall', '0:0').split(':'))
    cut = float(o.get('cut', 0))
    hush = [[float(y) for y in x.split(':')] for x in o.get('hush', '').split(',') if x]
    quiet = [0.0]                                              # until then nothing passes
    armed = [0.0]
    total, wait, late = [0, 0], [0, 0], [0, 0]
    socks = []
    teller = Teller(os.path.dirname(os.path.abspath(log)), str(port)) if float(o.get('tell', 0)) else None

    def pump(a, b, way):
        """two threads: one reads and stamps, one sends when the time has come"""
        cutter = Packages() if teller else None
        q, cond, rnd = collections.deque(), threading.Condition(), random.Random(int(o.get('seed', 1)) * 2 + way)

        def reader():
            due = 0.0
            while True:
                try:
                    # look for news also when nothing comes
                    d = a.recv(16384) if not cutter or select.select([a], [], [], .1)[0] else None
                except (OSError, ValueError):
                    d = b''
                if cutter and d != b'':                       # whole packages only, with the news between them
                    got = cutter.feed(d or b'')
                    for k, x, y, data in got:
                        teller.down(k) if way else teller.up(k, x, y, data)
                    d = b''.join(x[3] for x in got) + (b''.join(teller.news()) if way else b'')
                    if not d:
                        continue
                now = time.time()
                if armed[0]:
                    due = max(due, now + delay + rnd.random() * jitter)
                else:
                    due = max(due, now)
                with cond:
                    q.append((due, d, now))
                    wait[way] += len(d)
                    cond.notify()
                if not d:
                    return
                while wait[way] > 1 << 20:                    # the buffers of a line are not endless
                    time.sleep(0.01)

        threading.Thread(target=reader, daemon=True).start()
        while True:
            with cond:
                while not q:
                    cond.wait()
                due, d, came = q[0]
            t = time.time()
            if t < quiet[0]:
                time.sleep(min(quiet[0] - t, .05))
                continue
            if armed[0] and stall and every:
                k = (t - armed[0]) % every
                if t - armed[0] >= every and k < stall:
                    time.sleep(stall - k)
                    continue
            if due > t:
                time.sleep(due - t)
            if d and armed[0] and rate:
                time.sleep(len(d) / rate)
            with cond:
                q.popleft()
                wait[way] -= len(d)
            try:
                if not d:
                    b.shutdown(socket.SHUT_WR)
                    return
                b.sendall(d)
            except OSError:
                return
            total[way] += len(d)
            late[way] = max(late[way], time.time() - came)

    srv = own(port)
    srv.listen(8)

    def accept():
        while True:
            c, _ = srv.accept()
            s = socket.create_connection((target[0], int(target[1])))
            for x in (c, s):
                x.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            socks.extend((c, s))
            threading.Thread(target=pump, args=(c, s, 0), daemon=True).start()
            threading.Thread(target=pump, args=(s, c, 1), daemon=True).start()

    def silence():
        while True:
            time.sleep(.02)
            t = time.time()
            for x in hush:
                if armed[0] and t - armed[0] >= x[1]:
                    quiet[0] = t + x[0]
                    hush.remove(x)
                    break
            if os.path.exists(log + '.hush'):
                try:
                    with open(log + '.hush') as f:
                        quiet[0] = t + float(f.read())
                    os.remove(log + '.hush')
                except (OSError, ValueError):                 # still being written
                    pass

    threading.Thread(target=accept, daemon=True).start()
    threading.Thread(target=silence, daemon=True).start()
    with open(log, 'w') as f:
        while not os.path.exists(log + '.stop'):
            time.sleep(1)
            if not armed[0] and os.path.exists(log + '.arm'):
                armed[0] = time.time()
            f.write(json.dumps([round(time.time(), 2), *total, *wait, *(round(1000 * x) for x in late)]) + '\n')
            late[:] = 0, 0
            f.flush()
            if cut and armed[0] and time.time() - armed[0] > cut:
                for s in socks:
                    s.close()
                cut = 0


if __name__ == '__main__':
    main()
