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


if __name__ == '__main__':
    unittest.main()
