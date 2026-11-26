"""Match types by semantic identities across separately linked images and check their compiler ABI."""
import argparse
import bisect
from collections import defaultdict
import csv
import json
from pathlib import Path
import re
import sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
COMMON=HERE.parent/"editor-published-schema-20261126"
sys.path.insert(0,str(COMMON))
import declarations as witness
from delphi import DelphiImage, require
import importlib.util
spec=importlib.util.spec_from_file_location("_type_fields",HERE/"model.py")
encoder=importlib.util.module_from_spec(spec)
spec.loader.exec_module(encoder)


def dump(name,obj):
    (HERE/name).write_bytes((json.dumps(obj,indent=1,sort_keys=True)+"\n").encode())


def vmt_names(image):
    names=defaultdict(set)
    for cell in image.reloc:
        v=cell+76
        if image.lo<=cell and v<image.hi and image.u32(cell)==v and v-44 in image.reloc:
            name=image.ident(image.u32(v-44))
            if name:names[name].add(v)
    return names


def descriptions(game,editor,kinds):
    types={};places={};positions={}
    gmts=vmt_names(game);emts=vmt_names(editor)
    for (k,name),cells in game.cells.items():
        others=editor.cells.get((k,name),[])
        if len(cells)!=1 or len(others)!=1 or k>=len(kinds) or k==0:
            continue
        g=cells[0];e=others[0]
        key=f"{kinds[k]}.{name}"
        decl={"kind":kinds[k],"name":name}
        place={"cell":g}
        pos={"self":g,"kind":g+4,"name":g+5}
        if kinds[k]=="tkClass":
            game_at=g+6+len(name);editor_at=e+6+len(name)
            unit=editor.ident(editor_at+10)
            gv_candidates={v for v in gmts[name] if v-60 in game.reloc and game.u32(v-60)==g+4}
            ev_candidates={v for v in emts[name] if v-60 in editor.reloc and editor.u32(v-60)==e+4}
            if not unit or game.ident(game_at+10)!=unit or len(gv_candidates)!=1 or len(ev_candidates)!=1:
                continue
            gc=game.classes.get((unit,name));ec=editor.classes.get((unit,name))
            if not gc or not ec or list(gc["props"])!=list(ec["props"]) or gc["size"]!=ec["size"] or gc["parent"]!=ec["parent"]:
                continue
            gv,=gv_candidates;ev,=ev_candidates
            require(game.u32(gv-60)==g+4 and editor.u32(ev-60)==e+4,"Class VMT back pointer")
            parent_cell=editor.u32(editor_at+4)
            parent=None
            if parent_cell:
                parent_type=editor.types.get(parent_cell)
                if not parent_type or parent_type[0]!=7 or editor_at+4 not in editor.reloc:
                    continue
                parent=f"tkClass.{parent_type[1]}"
            decl.update(unit=unit,ancestor=parent,published=list(ec["props"]))
            place["vmt"]=gv
            pos.update(vmt=game_at,parent=game_at+4,total_count=game_at+8,
                       unit=game_at+10,own_count=game_at+11+len(unit))
        types[key]=decl;places[key]=place
        if g!=e:positions[key]=pos
    return types,places,positions


def main(args):
    game=DelphiImage((ROOT/"decomp/game/cossacks.exe").read_bytes());editor=DelphiImage(args.editor.read_bytes())
    require(game.digest==witness.NATIVE_SHA and editor.digest==witness.EDITOR_SHA,"Different linked inputs")
    witness.fixture()
    pas=(ROOT/"decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas").read_text(encoding="latin1")
    kinds=re.search(r"TTypeKind\s*=\s*\(([^)]*)\);",pas,re.S)[1].replace(" ","").replace("\n","").split(",")
    types,places,positions=descriptions(game,editor,kinds)
    if args.discover:
        free=bytearray(len(game.data))
        with open(Path(args.discover)/"physical-ranges.csv",encoding="utf-8-sig") as f:
            for r in csv.DictReader(f):
                if r["source_availability"]=="no_accepted_pascal":
                    a,b=int(r["file_start"],16),int(r["file_end"],16)
                    free[a:b]=b"\1"*(b-a)
        starts,spans=witness.source_reads()
        candidates=sorted((va-game.delta,key,role) for key,fields in positions.items() for role,va in fields.items())
    else:
        candidates=json.loads((HERE/"selection.json").read_bytes())
    rows=[];totals={}
    for at,key,role in candidates:
        require(positions[key][role]-game.delta==at,"Changed type placement")
        try:
            _,_,_,data,asm=encoder.fields(types,places,kinds,[(at,key,role)])[0]
        except KeyError:
            if args.discover:continue
            raise
        width=len(data)
        va=at+game.delta
        if role in ("self","vmt","parent"):
            value=int.from_bytes(data,"little")
            if bool(value)!=(va in game.reloc):
                if args.discover:continue
                raise ValueError("Wrong relocation status of pointer")
        if args.discover:
            i=bisect.bisect_right(starts,at)-1
            if i<0 or at+width>spans[i][1] or not all(free[at:at+width]) or game.data[at:at+width]!=data:
                continue
        require(game.data[at:at+width]==data,"Different class schema emission")
        totals[role]=totals.get(role,0)+width
        rows.append([at,key,role])
    needed={key for _,key,_ in rows}
    count_keys=[key for _,key,role in rows if role=="total_count"]
    for key in count_keys:
        while types[key].get("ancestor"):
            key=types[key]["ancestor"]
            needed.add(key)
    needed.update(types[key]["ancestor"] for _,key,role in rows if role=="parent" and types[key]["ancestor"])
    types={k:v for k,v in types.items() if k in needed}
    places={k:v for k,v in places.items() if k in needed}
    records=encoder.fields(types,places,kinds,rows)
    ranges=[]
    for at,_,_,data,_ in records:
        v=at+game.delta
        require(not ranges or ranges[-1][1]<=v,"Overlapping type field")
        if ranges and ranges[-1][1]==v:ranges[-1][1]+=len(data)
        else:ranges.append([v,v+len(data)])
    objs={"types.json":types,"placements.json":places,"kinds.json":kinds,"selection.json":rows,
          "recovery-targets.json":{"targets":[{"va":ranges[0][0],"ranges":ranges}]}}
    for name,obj in objs.items():
        if args.discover:dump(name,obj)
        else:require(json.loads((HERE/name).read_bytes())==obj,"Changed source "+name)
    print(json.dumps(dict(types=len(types),fields=len(rows),bytes=sum(totals.values()),groups=totals)))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover")
    parser.add_argument("--editor",type=Path,default=witness.EDITOR)
    main(parser.parse_args())
