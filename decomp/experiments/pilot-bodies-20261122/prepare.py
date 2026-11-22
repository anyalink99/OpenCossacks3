"""Materialize the pilot Pascal bodies from their frozen October sources.

`selection.json` names, for each accepted-but-uninstalled pilot body, the pilot
source file (pinned by SHA-256) whose text passed the current strict proof. Two
modes are allowed and nothing else is edited:

* ``rename_unit``: the whole pilot unit, with only its ``unit`` header renamed;
* ``extract_routine``: the routine's interface declaration and implementation
  copied verbatim from a multi-routine pilot unit into a unit of its own.

`targets.json` declares every stub that stands for a native call target. Stubs
named ``dep_<VA>`` encode their target; the others come from the pilot's own
submission records. Stub bodies are compiled only to give calls an address and
are never installed or credited.

    python decomp/experiments/pilot-bodies-20261122/prepare.py [--check]
"""
import argparse,hashlib,json,re,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
UNIT='pascal-pilot-bodies-20261122';ENTRY='PilotBodies.dpr'
NL='\n'


def selection():
    return json.loads((EXP/'selection.json').read_bytes())


def origin_text(row):
    raw=(D/row['origin']).read_bytes()
    if hashlib.sha256(raw).hexdigest()!=row['origin_sha256']:raise ValueError('Changed pilot source: '+row['origin'])
    return raw.decode('latin-1').replace('\r\n',NL)


def unit_text(row):
    text=origin_text(row)
    if row['mode']=='rename_unit':
        new,count=re.subn(r'^\s*unit\s+\w+\s*;','unit '+row['unit']+';',text,count=1,flags=re.I)
        if count!=1:raise ValueError('No unit header: '+row['origin'])
        return new
    if row['mode']!='extract_routine':raise ValueError('Unknown mode: '+row['mode'])
    head,body=re.split(r'^implementation\s*$',text,maxsplit=1,flags=re.I|re.M)
    name=re.escape(row['symbol'])
    decl,=[l for l in head.split(NL) if re.match(r'\s*(function|procedure)\s+'+name+r'\b',l,re.I)]
    impl=re.search(r'^(function|procedure)\s+'+name+r'\b.*?^end;$',body,re.I|re.M|re.S).group(0)
    return NL.join(['unit '+row['unit']+';','interface',decl,'implementation',impl,'end.',''])


def program(rows):
    exports=(','+NL).join(r['unit']+'.'+r['symbol'] for r in rows)
    return 'library PilotBodies;'+NL+'uses '+(','+NL+'  ').join(r['unit'] for r in rows)+';'+NL+'exports'+NL+exports+';'+NL+'begin end.'+NL


def expected():
    rows=selection();files={r['unit']+'.pas':unit_text(r) for r in rows}
    files[ENTRY]=program(rows)
    return files


def main():
    parser=argparse.ArgumentParser(description=__doc__,formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--check',action='store_true',help='Only confirm the committed sources equal the pilot texts')
    args=parser.parse_args();home=D/'recovered'/UNIT;files=expected()
    present={p.name for p in home.iterdir() if p.suffix in('.pas','.dpr')} if home.exists() else set()
    if args.check:
        if present!=set(files) or any((home/k).read_bytes()!=v.encode('latin-1') for k,v in files.items()):
            raise SystemExit('Pilot body sources differ from their frozen origins')
    else:
        if present:raise SystemExit('Source layer already exists: '+str(home))
        home.mkdir(parents=True,exist_ok=True)
        for k,v in files.items():(home/k).write_bytes(v.encode('latin-1'))
    print(json.dumps(dict(units=len(files)-1,checked=args.check)))


if __name__=='__main__':
    sys.exit(main())
