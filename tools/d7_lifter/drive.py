"""Lift a pool with one lifter over several variants, probe each result and keep the winners.

    python tools/d7_lifter/drive.py GEN POOL.json WORKDIR VARIANTS [ENV=VAL ...]
    e.g.  drive.py gen_br.py pool.json .local/lift 0,3,6 TEMPS=1 ORC=0

GEN is gen_br.py, gen_try.py, gen_meth.py or gen_ctor2.py. Run it with the Python that has
pefile and capstone; probing uses PROBE_PY (default .local/recovery-venv). Winners accumulate in
WORKDIR/winners.json keyed by routine; already accepted or selected VAs are skipped.
"""
import json, os, subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[1]
from accepted import accepted_vas, taken_ranges
PROBE_PY = os.environ.get('PROBE_PY', str(ROOT / '.local/recovery-venv/Scripts/python.exe'))
PREFIX = {'gen_init.py': 'init', 'gen_fin.py': 'fin', 'gen_dtor.py': 'dtor', 'gen_frame.py': 'frame', 'gen_br.py': 'br', 'gen_try.py': 'try', 'gen_meth.py': 'meth', 'gen_ctor2.py': 'ctor'}


def main():
    gen, pool, work, variants, *envs = sys.argv[1:]
    work = Path(work).resolve(); work.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, LIFT_OUT=str(work), **dict(e.split('=', 1) for e in envs))
    W = work / 'winners.json'; win = json.loads(W.read_text()) if W.exists() else {}
    done = accepted_vas(); pre = PREFIX[gen]
    # ranges under other contributors' active claims are not ours to lift (needs network for sync)
    taken = taken_ranges(sync=os.environ.get('NOSYNC') != '1')
    free = lambda g: not any(a < g['va'] + g['size'] and g['va'] < b for a, b in taken)
    for r in variants.split(','):
        p = subprocess.run([sys.executable, str(HERE / gen), r, str(Path(pool).resolve())], cwd=str(HERE), capture_output=True, text=True, env=env)
        (work / f'why-{pre}{r}.txt').write_text(p.stdout)
        if p.returncode:
            raise SystemExit(p.stderr[-2000:])
        items = [g for g in json.loads((work / f'{pre}{r}.json').read_bytes()) if g and g['key'] not in win and g['va'] not in done and free(g)]
        if not items:
            print(r, 'none'); continue
        tmp = work / f'try-{pre}.json'; tmp.write_text(json.dumps(items))
        subprocess.run([PROBE_PY, '-X', 'utf8', str(HERE / 'probe.py'), str(tmp)], cwd=str(ROOT), capture_output=True, env=dict(env, OUTTAG=''))
        res = json.loads((work / f'proved-{tmp.name}').read_bytes())['results']; by = {g['key']: g for g in items}; n = 0
        if os.environ.get('KEEP_DIAG'):
            for k in ('proved', 'errs'):
                (work / f'{k}-{pre}{r}.json').write_bytes((work / f'{k}-{tmp.name}').read_bytes())
        for x in res:
            if x['ok'] and x['key'] not in win:
                win[x['key']] = dict(by[x['key']], **({'profile': x['profile']} if x.get('profile') else {})); n += 1
        W.write_text(json.dumps(win))
        print(r, 'tried', len(items), 'new', n, 'total', len(win), sum(g['size'] for g in win.values()), flush=True)


if __name__ == '__main__':
    main()
