"""relay.py between a client and an echo server of this test: delay, order, speed, cut.   python test_relay.py"""
import json
import socket
import subprocess
import sys
import tempfile
import threading
import time
import unittest
from pathlib import Path

import relay


def echo():
    s = socket.socket()
    s.bind(('127.0.0.1', 0))
    s.listen(4)

    def serve(c):
        try:
            while d := c.recv(65536):
                c.sendall(d)
        except OSError:
            pass
        c.close()

    def loop():
        while True:
            try:
                threading.Thread(target=serve, args=(s.accept()[0],), daemon=True).start()
            except OSError:
                return
    threading.Thread(target=loop, daemon=True).start()
    return s


def free_port():
    with socket.socket() as s:
        s.bind(('127.0.0.1', 0))
        return s.getsockname()[1]


class Tell(unittest.TestCase):
    def test_packages(self):
        a, b = relay.Packages.HEAD.pack(3, 102, 7, 0) + b'abc', relay.Packages.HEAD.pack(0, 201, 1, 2)
        p = relay.Packages()
        self.assertEqual(p.feed(a[:9]), [])
        self.assertEqual(p.feed(a[9:] + b), [(102, 7, 0, a), (201, 1, 2, b)])

    def test_news(self):
        with tempfile.TemporaryDirectory() as d:
            host, guest, late = (relay.Teller(d, x) for x in ('1', '2', '3'))
            guest.down(201)
            host.up(102, 7, 0, b'new')
            host.up(102, 7, 5, b'not for all')
            self.assertEqual([guest.news(), late.news(), host.news(), guest.news()], [[b'new'], [], [], []])
            late.down(201)                                    # told before the answer reached it
            self.assertEqual(late.news(), [b'new'])
            guest.down(0x1be)
            host.up(102, 8, 0, b'next')
            self.assertEqual(guest.news(), [])
            guest.down(201)
            self.assertEqual(guest.news(), [b'next'])


class Test(unittest.TestCase):
    def test_line(self):
        srv = echo()
        with tempfile.TemporaryDirectory() as d:
            log, port = Path(d) / 'relay.jsonl', free_port()
            p = subprocess.Popen([sys.executable, str(Path(__file__).with_name('relay.py')), str(port),
                                  '127.0.0.1:%d' % srv.getsockname()[1], str(log), 'delay=100', 'jitter=50', 'rate=200', 'cut=4'])
            try:
                for _ in range(50):
                    try:
                        c = socket.create_connection(('127.0.0.1', port))
                        break
                    except OSError:
                        time.sleep(.1)
                c.settimeout(10)

                def trip(data):
                    t, got = time.time(), b''
                    c.sendall(data)
                    while len(got) < len(data):
                        got += c.recv(65536)
                    self.assertEqual(got, data)
                    return time.time() - t
                self.assertLess(trip(b'x' * 100), .1)                     # good until armed
                Path(str(log) + '.arm').write_text('')
                time.sleep(1.3)
                self.assertTrue(.2 <= trip(b'y' * 100) < .45)
                t = trip(bytes(range(256)) * 160)                         # 40 kB at 200 kB/s, there and back
                self.assertTrue(.35 <= t < 1.2, t)
                time.sleep(4)
                with self.assertRaises((OSError, AssertionError)):        # cut
                    c.sendall(b'z')
                    time.sleep(.3)
                    c.sendall(b'z')
                    assert c.recv(10)
                rows = [json.loads(x) for x in log.read_text().splitlines()]
                self.assertGreater(rows[-1][1], 40000)
            finally:
                Path(str(log) + '.stop').write_text('')
                p.wait(5)
        srv.close()

    def test_silence(self):
        """a file .hush: nothing passes for that long, then everything, in order"""
        srv = echo()
        with tempfile.TemporaryDirectory() as d:
            log, port = Path(d) / 'relay.jsonl', free_port()
            p = subprocess.Popen([sys.executable, str(Path(__file__).with_name('relay.py')), str(port),
                                  '127.0.0.1:%d' % srv.getsockname()[1], str(log), 'delay=0'])
            try:
                for _ in range(50):
                    try:
                        c = socket.create_connection(('127.0.0.1', port))
                        break
                    except OSError:
                        time.sleep(.1)
                c.settimeout(10)
                c.sendall(b'a')
                self.assertEqual(c.recv(9), b'a')
                Path(str(log) + '.hush').write_text('1.5')
                time.sleep(.3)
                t = time.time()
                c.sendall(b'b')
                self.assertEqual(c.recv(9), b'b')
                self.assertGreater(time.time() - t, 1.0)
                self.assertLess(time.time() - t, 1.9)
            finally:
                Path(str(log) + '.stop').write_text('')
                p.wait(5)


class Left(unittest.TestCase):
    """a relay left over from another match on the port of this one"""

    def start(self, port, target, log):
        return subprocess.Popen([sys.executable, relay.__file__, str(port), '127.0.0.1:%d' % target, str(log)], stderr=subprocess.PIPE)

    def test_second_fails(self):
        e, port = echo(), free_port()
        with tempfile.TemporaryDirectory() as d:
            a = self.start(port, e.getsockname()[1], Path(d) / 'a.jsonl')
            try:
                for _ in range(100):
                    try:
                        c = socket.create_connection(('127.0.0.1', port), 1)
                        break
                    except OSError:
                        time.sleep(.05)
                b = self.start(port, e.getsockname()[1], Path(d) / 'b.jsonl')
                self.assertNotEqual(b.wait(10), 0)             # loudly: it ends, with the reason
                self.assertIn(b'OSError', b.stderr.read())
                b.stderr.close()
                c.sendall(b'x' * 100)
                got = b''
                while len(got) < 100:
                    got += c.recv(100)
                time.sleep(1.5)
                self.assertGreaterEqual(relay.moved(Path(d) / 'a.jsonl'), 200)
                self.assertEqual(relay.moved(Path(d) / 'b.jsonl'), 0)
                c.close()
            finally:
                a.kill()
                a.wait()
                a.stderr.close()
                e.close()

    def test_no_line(self):
        import match
        with tempfile.TemporaryDirectory() as d:
            d = Path(d)
            (d / 'relay1.jsonl').write_text('[1.0, 0, 0, 0, 0]\n[2.0, 0, 0, 0, 0]\n')
            (d / 'relay2.jsonl').write_text('[1.0, 0, 0, 0, 0]\n[2.0, 40, 700, 0, 0]\n[3.0, 4')
            self.assertEqual(match.no_line(d, ['', 'delay=1', 'delay=1', 'delay=1']), [1, 3])
            self.assertEqual(match.no_line(d, ['', '', 'delay=1', '']), [])


class Lines(unittest.TestCase):
    def test_who_has_which(self):
        import match
        bad, awful = match.LINES['bad'], match.LINES['awful']
        self.assertEqual(match.lines('bad', '', 3), [None, None, bad])
        self.assertEqual(match.lines('bad', '0', 3), [bad, None, None])
        self.assertEqual(match.lines('bad', 'clients', 3), [None, bad, bad])
        self.assertEqual(match.lines('lan,bad,awful', '', 3), [None, bad, awful])
        self.assertIn('rate=200 stall', match.lines('bad@200', '', 2)[1])


if __name__ == '__main__':
    unittest.main()
