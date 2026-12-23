"""A bad line: a small TCP relay on 127.0.0.1 between one copy of the game and the lan server.

  relay.py <listen port> <target host:port> <log file> [key=value ...]

  delay=MS      each way
  jitter=MS     up to so much more, anew for each piece (the order is kept, as TCP keeps it)
  rate=KB       limited speed, kB/s, each way
  stall=S:E     nothing passes for S seconds, the first time after E seconds, then every E seconds
  cut=T         the connection is closed T seconds after 'arm'
  seed=N        the same jitter again
The line is good until the file <log file>.arm appears (the start of a game loads for a long time), then the values
count. Once a second a line of the log: time, bytes up, bytes down, bytes that wait up, down."""
import collections
import json
import os
import random
import socket
import sys
import threading
import time


def main():
    port, target, log = int(sys.argv[1]), sys.argv[2].split(':'), sys.argv[3]
    o = dict(a.split('=', 1) for a in sys.argv[4:])
    delay, jitter = float(o.get('delay', 0)) / 1000, float(o.get('jitter', 0)) / 1000
    rate = float(o.get('rate', 0)) * 1000
    stall, every = (float(x) for x in o.get('stall', '0:0').split(':'))
    cut = float(o.get('cut', 0))
    armed = [0.0]
    total, wait = [0, 0], [0, 0]
    socks = []

    def pump(a, b, way):
        """two threads: one reads and stamps, one sends when the time has come"""
        q, cond, rnd = collections.deque(), threading.Condition(), random.Random(int(o.get('seed', 1)) * 2 + way)

        def reader():
            due = 0.0
            while True:
                try:
                    d = a.recv(16384)
                except OSError:
                    d = b''
                now = time.time()
                if armed[0]:
                    due = max(due, now + delay + rnd.random() * jitter)
                else:
                    due = max(due, now)
                with cond:
                    q.append((due, d))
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
                due, d = q[0]
            t = time.time()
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

    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(('127.0.0.1', port))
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

    threading.Thread(target=accept, daemon=True).start()
    with open(log, 'w') as f:
        while not os.path.exists(log + '.stop'):
            time.sleep(1)
            if not armed[0] and os.path.exists(log + '.arm'):
                armed[0] = time.time()
            f.write(json.dumps([round(time.time(), 2), total[0], total[1], wait[0], wait[1]]) + '\n')
            f.flush()
            if cut and armed[0] and time.time() - armed[0] > cut:
                for s in socks:
                    s.close()
                cut = 0


if __name__ == '__main__':
    main()
