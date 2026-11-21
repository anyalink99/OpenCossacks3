"""Read-only lookup by native VA or Delphi class name (JSON on stdout)."""
import argparse
import json
from pathlib import Path
import sqlite3

DEFAULT = Path(__file__).resolve().parents[3]/'.local/native-abi/graph.sqlite'

def lookup(db,mode,key):
    def rows(sql,args):
        return [dict(r) for r in db.execute(sql,args)]
    if mode=='class':
        classes=rows('select * from class where name=? collate nocase order by vmt',(key,))
        for cls in classes:
            cls['slots']=rows('select offset,target from vslot where vmt=? order by offset',(cls['vmt'],))
            cls['fields']=rows('select offset,name,type from field where vmt=? order by offset,name',(cls['vmt'],))
        return classes
    va=int(key,0)
    if mode=='references':
        return rows("""select o.owner,o.site,o.kind,o.width,o.base,o.idx,o.disp,f.extent_kind
                       from operand o join function f on f.va=o.owner
                       where o.target=? order by o.owner,o.site,o.kind""",(va,))
    return dict(function=rows('select * from function where va=?',(va,)),
                names=rows('select distinct name from label where owner=? order by name',(va,)),
                spans=rows('select start,end from span where owner=? order by start',(va,)),
                abi=rows('select site,kind,value from abi where owner=? order by site,kind,value',(va,)),
                dispatch=rows("""select c.name as class_name,c.vmt,v.offset from vslot v
                                 join class c on c.vmt=v.vmt where v.target=? order by c.vmt,v.offset""",(va,)),
                outgoing=rows("""select site,kind,target,base,idx,disp,width,access from operand
                                 where owner=? order by site,kind""",(va,)))

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('mode',choices=('function','references','class'))
    ap.add_argument('key',help='Native VA such as 0x47a0fc, or a Delphi class name')
    ap.add_argument('--graph',type=Path,default=DEFAULT)
    args=ap.parse_args()
    with sqlite3.connect(args.graph.resolve().as_uri()+'?mode=ro',uri=True) as db:
        db.row_factory=sqlite3.Row
        print(json.dumps(lookup(db,args.mode,args.key),indent=2))
