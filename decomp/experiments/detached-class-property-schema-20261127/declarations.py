"""Cross-link independently located Delphi class declarations from the separate editor build."""
import argparse
import csv
import bisect
import re
from hashlib import sha256
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
from delphi import DelphiImage, require
from model import ROLES, emit

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EDITOR=Path("C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/editor.exe")
EDITOR_SHA="1ff4020ccbd77db59eba20fb349f82083d4f658733ead904c267d09afc7887e1"
NATIVE_SHA="1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"


def dump(name,obj):
    (HERE/name).write_bytes((json.dumps(obj,indent=1,sort_keys=True)+"\n").encode())


def describe(image, cls, prop, role, pos):
    field=pos+ROLES[role][0]
    raw=image.u32(field)
    if field in image.reloc:
        return None
    if role in ("index","default"):
        if raw==0x80000000:
            return ["no_"+role]
        signed=raw if raw<0x80000000 else raw-0x100000000
        return ["default_value" if role=="default" else "property_index",signed]
    if raw>>24==0xff and (raw & 0xffffff)<cls["size"]:
        return ["field",raw & 0xffffff]
    if raw>>16==0xfe00:
        offset=(raw&65535) - (65536 if raw&32768 else 0)
        if offset%4==0 and cls["vmt"]+offset in image.reloc:
            return ["virtual",offset//4]
    if role=="stored" and raw in (0,1):
        return ["always" if raw else "never"]
    if role in ("read","write") and raw==0:
        return ["absent"]
    return None


def fixture():
    d7=ROOT/"decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory(prefix="rtti26-") as temp:
        work=Path(temp)
        shutil.copyfile(HERE/"SchemaWitness.dpr",work/"SchemaWitness.dpr")
        run=subprocess.run([str(d7/"bin/dcc32.exe"),"-B","-Q","-GD","-U"+str(d7/"lib"),"SchemaWitness.dpr"],
                           cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        require(run.returncode==0,run.stdout.decode("latin1"))
        pe=DelphiImage((work/"SchemaWitness.exe").read_bytes())
    base=pe.classes["SchemaWitness","TParentWitness"]
    child=pe.classes["SchemaWitness","TChildWitness"]
    roles={}
    for cls in (base,child):
        for key,(pos,typ) in cls["props"].items():
            require(typ==(1,"Integer"),"Fresh D7 property type")
            for role in ("read","write","stored","index","default"):
                value=describe(pe,cls,key,role,pos)
                if value:
                    data,_=emit(key,role,{role:value},{})
                    field=pos-pe.delta+ROLES[role][0]
                    require(pe.data[field:field+4]==data,"Fresh D7 accessor mismatch")
                    roles[key,role]=value
    require(roles["Value","read"]==roles["Value","write"]==["field",4] and roles["Value","stored"]==["never"]
            and roles["Value","default"]==["default_value",7] and roles["Indexed","index"]==["property_index",3]
            and roles["Indexed","default"]==["no_default"] and roles["ReadOnlyValue","write"]==["absent"]
            and roles["ReadOnlyValue","stored"]==["always"] and roles["VirtualValue","stored"][0]=="virtual"
            and roles["VirtualValue","index"]==["no_index"] and child["total"]==4,"Compiler probe evidence")


def qualified(typ):
    return f"{typ[0]}.{typ[1]}"


def source_reads():
    manifest=json.loads((ROOT/"decomp/recovered/project-manifest/base.json").read_bytes())
    spans=[]
    for row in manifest["chunks"]:
        source=(ROOT/"decomp/recovered"/row["source"]).read_bytes()
        for start,size in re.findall(rb"^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$",source,re.M):
            first=int(start,16)
            spans.append((first,first+int(size,16)))
    spans.sort()
    return [a for a,b in spans],spans


def derive(game,editor,free,reads=None):
    classes={}
    bindings={}
    selection=[]
    for pair,source in sorted(editor.classes.items()):
        target=game.classes.get(pair)
        if not target or not (target["detached"] and source["detached"]) or not source["own"] or target["vmt"]==source["vmt"] or any(
            source[k]!=target[k] for k in ("size","parent","total","own")):
            continue
        if list(target["props"])!=list(source["props"]):
            continue
        unit,cls=pair
        for n,(name,(src,typ)) in enumerate(source["props"].items()):
            dst,target_type=target["props"][name]
            if typ is None or typ!=target_type or len(game.cells[typ])!=1 or len(editor.cells[typ])!=1:
                continue
            key=unit+"."+cls
            schema={}
            for role,(offset,width) in ROLES.items():
                at=dst-game.delta+offset
                w=width if width is not None else 1+len(name)
                if free and not all(free[at:at+w]):
                    continue
                if reads:
                    starts,spans=reads
                    i=bisect.bisect_right(starts,at)-1
                    if i<0 or at+w>spans[i][1]:
                        continue
                if role=="type":
                    if len(game.cells[typ])!=1:
                        continue
                    code=qualified(typ)
                    bindings[code]=game.cells[typ][0]
                    schema[role]=code
                elif role=="name":
                    pass
                elif role=="ordinal":
                    ordinal=source["total"]-source["own"]+n
                    if editor.u16(src+offset)!=ordinal:
                        continue
                    schema[role]=ordinal
                else:
                    value=describe(editor,source,name,role,src)
                    if value is None or describe(game,target,name,role,dst)!=value:
                        continue
                    schema[role]=value
                data,_=emit(name,role,schema,bindings)
                if game.data[at:at+w]!=data:
                    schema.pop(role,None)
                    continue
                selection.append([at,key,name,role])
                decl=classes.setdefault(key,{}).setdefault(name,{"declared_type":qualified(typ)})
                if role!="name":
                    decl[role]=schema[role]
    used={p["type"] for c in classes.values() for p in c.values() if "type" in p}
    return classes,{k:v for k,v in bindings.items() if k in used},sorted(selection)


def main(args):
    game=DelphiImage((ROOT/"decomp/game/cossacks.exe").read_bytes())
    editor=DelphiImage(args.editor.read_bytes())
    require(game.digest==NATIVE_SHA and editor.digest==EDITOR_SHA,"Independent executable input changed")
    fixture()
    free=None
    if args.discover:
        free=bytearray(len(game.data))
        with open(Path(args.discover)/"physical-ranges.csv",encoding="utf-8-sig") as stream:
            for row in csv.DictReader(stream):
                if row["source_availability"]=="no_accepted_pascal":
                    a,b=int(row["file_start"],16),int(row["file_end"],16)
                    free[a:b]=b"\1"*(b-a)
        excluded=HERE/'excluded-reservations.json'
        if excluded.exists():
            for a,b in json.loads(excluded.read_bytes()):
                free[a:b]=bytes(b-a)
    if not args.discover:
        selected=json.loads((HERE/"selection.json").read_bytes())
        free=bytearray(len(game.data))
        for at,key,name,role in selected:
            width=ROLES[role][1] or 1+len(name)
            free[at:at+width]=b"\1"*width
    classes,bindings,rows=derive(game,editor,free,source_reads() if args.discover else None)
    spans=[];sizes={}
    for at,key,name,role in rows:
        width=ROLES[role][1] or len(name)+1
        sizes[role]=sizes.get(role,0)+width
        va=game.delta+at
        if spans and spans[-1][1]==va:spans[-1][1]=va+width
        else:spans.append([va,va+width])
    objects={"classes.json":classes,"bindings.json":bindings,"selection.json":rows,
             "recovery-targets.json":{"targets":[{"va":spans[0][0],"ranges":spans}]}}
    for name,obj in objects.items():
        if args.discover:
            dump(name,obj)
        else:
            require(json.loads((HERE/name).read_bytes())==obj,"Changed independent declaration "+name)
    print(json.dumps(dict(classes=len(classes),fields=len(rows),groups=sizes,bytes=sum(sizes.values()))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover")
    parser.add_argument("--editor",type=Path,default=EDITOR)
    main(parser.parse_args())
