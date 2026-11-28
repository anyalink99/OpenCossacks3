"""Bind unique resource texts to Delphi resource descriptors in two independently linked images."""
import argparse
from collections import Counter, defaultdict
import csv
import json
import os
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

import physical as p

sys.path[:0] = [str(p.ROOT / "tools"), str(p.ROOT / "decomp/toolchain/c3")]
from address_link import string_resources
from recovery_pe_index import load_indexed_pe

delphi = p.load(p.HERE.parent / "detached-class-property-schema-20261127/delphi.py")
EDITOR = Path(os.environ.get("COSSACKS_EDITOR_EXE", "C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/editor.exe"))
GAME_MODULE = 0x8FD668


def raw(image, va):
    for sec in image.sections.values():
        offset = va - image.base - sec.VirtualAddress
        if 0 <= offset < sec.SizeOfRawData:
            return sec.PointerToRawData + offset
    raise ValueError("Address has no storage")


def descriptors(image, required):
    pe = load_indexed_pe(image.data)
    cache = {}
    groups = defaultdict(dict)
    for site in image.reloc:
        if not image.lo <= site <= image.hi - 8 or site % 4:
            continue
        ident = image.u32(site + 4)
        if not 0 < ident <= 65535 or any(site+i in image.reloc for i in range(1, 8)):
            continue
        module = image.u32(site)
        if module % 4 or not any(s.Characteristics & 0x80000000 and 0 <= module-image.base-s.VirtualAddress < s.Misc_VirtualSize
                                for s in image.sections.values()):
            continue
        if ident not in cache:
            texts = string_resources(pe, ident) or {}
            cache[ident] = next(iter(texts.values())) if len(set(texts.values())) == 1 and texts else None
        text = cache[ident]
        if text in required:
            groups[module][site] = (ident, text)
    ranked = sorted(groups, key=lambda m:len(groups[m]), reverse=True)
    p.require(ranked and (len(ranked)==1 or len(groups[ranked[0]])>len(groups[ranked[1]])), "Ambiguous Delphi module")
    module = ranked[0]
    rows = groups[module]
    counts = Counter(t for _,t in rows.values())
    return module, {t:(i,s) for s,(i,t) in rows.items() if counts[t] == 1}


def indirect(image, wanted):
    data = image.sections["DATA"]
    lo = image.base + data.VirtualAddress
    cells = defaultdict(list)
    for site in image.reloc:
        if lo <= site <= lo + data.SizeOfRawData - 4 and site % 4 == 0:
            value = struct.unpack_from("<I", image.data, raw(image,site))[0]
            if value in wanted:
                cells[value].append(site)
    potential = {v[0] for v in cells.values() if len(v) == 1}
    reads = set()
    for site in image.reloc:
        if not image.lo + 2 <= site <= image.hi - 4:
            continue
        address = image.u32(site)
        if address not in potential:
            continue
        off = raw(image,site)
        # MOV EAX,[disp32] or MOV r32,[disp32]. The absolute address field carries a HIGHLOW relocation.
        if image.data[off-1] == 0xa1 or (image.data[off-2] == 0x8b and image.data[off-1] & 0xc7 == 5):
            reads.add(address)
    return {s:v[0] for s,v in cells.items() if len(v) == 1 and v[0] in reads}


def compile_declarations(rows):
    # Keep every descriptor live by passing its address to a visibly effectful sink.
    compiler = p.ROOT/"decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory(prefix="resources28-") as temp:
        work = Path(temp)
        lines = ["program ResourceWitness;", "{$APPTYPE CONSOLE}", "resourcestring"]
        for ident, text in rows.items():
            # Short tokens keep the source within Delphi's physical line limit.
            tokens = ["#"+str(b) for b in text.encode("cp1252")]
            pieces = ["".join(tokens[i:i+40]) for i in range(0,len(tokens),40)]
            lines.append("  R"+str(ident)+" = "+" +\n    ".join(pieces)+";")
        lines += ["var Retained: Pointer;", "procedure Keep(P: Pointer);", "begin Retained := P end;", "begin"]
        lines += ["  Keep(@R"+str(i)+");" for i in rows]
        lines += ["  if Retained = nil then Halt(1)", "end."]
        (work/"ResourceWitness.dpr").write_bytes(("\r\n".join(lines)+"\r\n").encode("ascii"))
        args=[str(compiler/"bin/DCC32.EXE"), "-B", "-Q", "-GD", "-U"+str(compiler/"lib"), "ResourceWitness.dpr"]
        build=subprocess.run(args,cwd=work,capture_output=True)
        p.require(build.returncode==0,build.stdout.decode("latin1"))
        image=delphi.DelphiImage((work/"ResourceWitness.exe").read_bytes())
        _, found=descriptors(image,set(rows.values()))
        p.require(set(rows.values())==found.keys(), "Compiler did not produce every named resource string")


def main(directory):
    texts = p.declarations(p.read)
    eligible = {t for t,n in Counter(texts.values()).items() if n==1 and t and t.encode("cp1252","replace").decode("cp1252")==t}
    game=delphi.DelphiImage(p.read("decomp/game/cossacks.exe"))
    editor=delphi.DelphiImage(EDITOR.read_bytes())
    p.require(game.digest=="1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040" and
              editor.digest=="1ff4020ccbd77db59eba20fb349f82083d4f658733ead904c267d09afc7887e1", "Changed linked image")
    gm, gr = descriptors(game, eligible)
    em, er = descriptors(editor, eligible)
    p.require(gm==GAME_MODULE and gm!=em, "Changed module binding")
    gc=indirect(game, {s for _,s in gr.values()})
    ec=indirect(editor, {s for _,s in er.values()})
    rows={}
    for t in gr.keys() & er.keys():
        i,s=gr[t]
        _, e=er[t]
        if s==e or texts.get(i)!=t:
            continue
        locations={"module":raw(game,s),"identifier":raw(game,s+4),"module_fixup":game.reloc[s]}
        cell=0
        if s in gc and e in ec and gc[s]!=ec[e]:
            cell=gc[s]
            locations.update(import_cell=raw(game,cell),import_fixup=game.reloc[cell])
        rows[i]=[i,s,cell,locations]
    selection=p.HERE/"selection.json"
    if directory:
        free=bytearray(len(game.data))
        for row in csv.DictReader((directory/"physical-ranges.csv").open(encoding="utf8")):
            if row["source_availability"]=="no_accepted_pascal":
                a,b=(int(row[key],16) for key in ("file_start","file_end"))
                free[a:b]=b"\1"*(b-a)
        spans=[]
        for i,s,cell,loc in rows.values():
            for kind, off in list(loc.items()):
                width=2 if kind.endswith("fixup") else 4
                if not all(free[off:off+width]):
                    del loc[kind]
                    continue
                section=next(x for x in game.sections.values() if x.PointerToRawData<=off<x.PointerToRawData+x.SizeOfRawData)
                va=game.base+section.VirtualAddress+off-section.PointerToRawData
                spans.append([va,va+width])
        spans.sort()
        p.require(all(b<=c for (a,b),(c,d) in zip(spans,spans[1:])), "Overlapping resource owners")
        batch={"targets":[{"va":spans[0][0],"ranges":spans}]}
        (p.HERE/"recovery-targets.json").write_bytes((json.dumps(batch)+"\n").encode())
        selected=sorted(row for row in rows.values() if row[3])
        selection.write_bytes((json.dumps({"module":gm,"records":selected},separators=(",",":"))+"\n").encode())
    else:
        data=json.loads(selection.read_bytes())
        p.require(data["module"]==gm,"Changed module name binding")
        selected=data["records"]
        for i,s,cell,loc in selected:
            current=rows[i]
            p.require(current[:3]==[i,s,cell] and loc and all(current[3].get(k)==v for k,v in loc.items()), "Resource binding changed")
    compile_declarations({i:texts[i] for i,*_ in selected})
    print("Independently linked Delphi resource descriptors", len(selected), flush=True)


if __name__=="__main__":
    cli=argparse.ArgumentParser()
    cli.add_argument("--discover",type=Path)
    main(cli.parse_args().discover)

