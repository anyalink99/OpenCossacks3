"""Independent storage, constructor and call witnesses for an authenticated VCL142 carrier."""
from collections import defaultdict
from functools import lru_cache
import re
import runpy

from recovery_prebind import EXP, digest, require, v
from recovery_controls_witnesses import metadata_cell
from recovery_supplemental_idr import maps_for


@lru_cache
def verifier(directory, name):
    # Import only the witness. Historical admission entry points stay dormant.
    path = EXP / directory / "verify.py"
    from recovery_prebind import read
    pins = read(path.parent/"inputs-sha256.json")
    required = [path]
    if name=="window_data":
        required.append(v.D/"reference/delphi7/Source/Rtl/Win/Windows.pas")
    if name=="dialog_data":
        required.append(v.D/"reference/delphi7/Source/Rtl/Win/CommDlg.pas")
    for source in required:
        require(digest(source)==pins[source.relative_to(v.D).as_posix()],"Archived witness input changed")
    return runpy.run_path(str(path))[name]


def lazy_storage(c, row, code_names, class_cell=None, historical_rows=None):
    """Recognize a Pascal lazy constructor, its exact relocated cell and class receiver."""
    symbol = row["symbol"].casefold()
    source = c.sources.get(symbol, [])
    matches = [(cell, cls) for body in source for cell, cls in re.findall(
        r"\bif\s+(\w+)\s*=\s*nil\s+then\s+\1\s*:=\s*(\w+)\.Create\s*;", body, re.I)]
    if len(matches) != 1:
        return []
    slot, cls = matches[0]
    starts = [c.mapped[1,symbol], c.idr[symbol]]
    if any(len(s) != 1 for s in starts) or c.idr[symbol] != {row["va"]}:
        return []
    fields = []
    for pe, addresses in zip(c.images, starts):
        start, = addresses
        ins = v.decode(v.image_bytes(pe,start,row["size"]),start)
        found = []
        for i in range(len(ins)-5):
            test, skip, flag, load, call, store = ins[i:i+6]
            if not (test.bytes[:2] == b"\x83\x3d" and test.bytes[6:] == b"\0"
                    and skip.mnemonic == "jne" and skip.operands[0].imm == store.address+store.size
                    and flag.bytes == b"\xb2\x01" and load.bytes[:1] == b"\xa1"
                    and call.bytes[:1] == b"\xe8" and store.bytes[:1] == b"\xa3"
                    and test.bytes[2:6] == store.bytes[1:]):
                continue
            reloc = v.relocation_types(pe)
            if not all(reloc.get(a)==3 for a in (test.address+2,load.address+1,store.address+1)):
                continue
            cell = int.from_bytes(store.bytes[1:], "little")
            section = pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
            if section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000:
                found.append((cell,int.from_bytes(load.bytes[1:],"little"),call.operands[0].imm))
        if len(found) != 1:
            return []
        fields.append(found[0])
    (ca,va),(cv,nv),(cc,nc) = zip(*fields)
    if c.mapped[2,symbol.partition(".")[0]+"."+slot.casefold()] != {ca}:
        return []
    identity = (class_cell or v.scene.class_cell)(c.images[0],cv,c.images[1],nv)
    if not identity:
        return []
    classes = [identity[k] for k in ("compiled_class","native_class")]
    if any(x["name"].casefold()!=cls.casefold() for x in classes) or classes[0]["instance_size"] != classes[1]["instance_size"]:
        return []
    ctors = []
    for name in code_names.get(cc,()):
        if not name.endswith(".create") or c.mapped[1,name]!={cc}:
            continue
        native = set(c.idr[name])
        rows = historical_rows(name) if historical_rows is not None else constructor_rows(c,name)
        for r in rows:
            v.verify_historical(r["symbol"],r)
            native.add(r["va"])
        if native=={nc}:
            ctors.append(name)
    if not ctors:
        return []
    reason = f"Lazy {cls}.Create in {symbol}, relocated nil check, class, constructor and store"
    return [(ca,va,reason),(cv,nv,reason),(cc,nc,reason)]


def constructor_rows(c,name):
    return tuple(r for r in c.frozen["native_boundaries"]
                 if (r.get("symbol") or "").casefold()==name and r["kind"]=="historical_explicit_ABI")


class FamilyEvidence:
    def __init__(self, carrier):
        self.c = carrier
        self.class_cell = metadata_cell(v.scene.class_cell)
        self.constructor_rows = lru_cache(maxsize=None)(lambda name: constructor_rows(carrier,name))
        self.results = {}
        self.data = defaultdict(set)
        self.code = defaultdict(set)
        for entry in carrier.entries:
            names = self.data if entry["segment"]==2 else self.code if entry["segment"]==1 else None
            if names is not None:
                names[entry["address"]].add(entry["symbol"].casefold())

    def dock(self):
        c = self.c
        pair = verifier("controls-dock-sites-20261119","dock_list")(c.images,c.mapped,c.idr)
        for pe,names in zip(c.images,(c.mapped,c.idr)):
            def routine(name):
                if names is c.idr:
                    choices = set(names[name])
                    choices.update(r["va"] for r in c.frozen["native_boundaries"]
                        if (r.get("symbol") or "").casefold()==name
                        and r["kind"] in ("existing_pinned_RTL_catalog","historical_explicit_ABI"))
                else:
                    choices = names[1,name]
                address, = choices
                return address
            entry = routine("controls.registerdocksite")
            for offset,target in ((0x1b,"system.tobject.create"),(0x2e,"classes.tlist.indexof")):
                call, = v.decode(v.image_bytes(pe,entry+offset,5),entry+offset)
                require(call.mnemonic=="call" and call.operands[0].imm==routine(target),
                        "Dock registry constructor or IndexOf receiver changed")
        return [(*pair,"DockSiteList construction store and IndexOf receiver")]

    def menu_dependencies(self):
        c = self.c
        idr = maps_for(c).lookup(EXP,(
            ("fast-vcl-129/native-identities.map","de140d95209f6c22926d232dea8d8aa9ac95851fb6a73785ce9dcfb02b8a8d19"),
            ("terra-vcl-20261116-c/native-idr-evidence.map","f2daeadfba6f0e14b9c603408a42297545c4c14f147fdeca0e740369a4eb3e06")))
        def entry(name):
            ca, = c.mapped[1,name.casefold()]
            va, = idr[name.casefold()]
            return ca,va
        held = verifier("comctrls-toolbar-message-hook-20261119","evidence_for_held_body")
        result = []
        for name,raw in (("Menus.TMenuItem.GetParentMenu","eb028bc28b506485d275f78b4070c3"),
                         ("Windows.HiWord","c1e810c3")):
            p = held(c.images,c.mapped,idr,name,raw,len(bytes.fromhex(raw)))
            result.append((p["compiled"],p["native"],"Replayed retained dependency "+name))
        find = entry("Menus.TMenu.FindItem")
        it = entry("Menus.IterateMenus")
        blocks = []
        callbacks = []
        for pe, addr in zip(c.images,find):
            block, _ = v.s.managed.bounded(pe,addr,addr+47,0)
            require(len(block)==47 and block[0x12]==0xb9 and v.relocation_types(pe).get(addr+0x13)==3,
                    "FindItem callback operand differs")
            target = int.from_bytes(block[0x13:0x17],"little")
            require(target==addr-0x98,"FindItem callback extent differs")
            blocks.append(block)
            callbacks.append(target)
        require(c.mapped[1,"menus.find"]=={callbacks[0]},"FindItem MAP callback differs")
        v.prove_body(blocks[0],find[0],c.images[0],blocks[1],find[1],c.images[1],
                     {it[0]:it[1],callbacks[0]:callbacks[1]})
        result.append((*find,"Replayed FindItem with independently bound callback"))
        return result

    def discover(self,bodies,wanted,gaps):
        c = self.c
        args = c.images,c.mapped,c.idr
        names = {name for ca,_ in wanted for name in self.data.get(ca,())}
        symbols = {b["symbol"].casefold() for b in bodies}
        providers = {}
        if "controls.docksitelist" in names:
            providers["dock"] = self.dock
        if "controls.rm_getobjectinstance" in names or "controls.twincontrol.cmshowingchanged" in symbols:
            providers["dispatch"] = lambda:[(*pair,why) for pair,why in
                verifier("controls-window-dispatch-20261119","window_data")(*args)]
        if names & {"dialogs."+s for s in ("creationcontrol","helpmsg","findmsg","wndprocptratom")}:
            providers["dialog"] = lambda:verifier("vcl-dialogs-window-lookup-20261119","dialog_data")(*args)
        if names & {"comctrls."+s for s in ("toolmenuhook","lastmenuitem","menutoolbar","menubuttonindex",
                                             "initdone","stillmodal","lastmousepos")}:
            providers["menu"] = lambda:verifier("comctrls-toolbar-menu-20261119","hook_storage")(*args)
        if names & {"forms."+s for s in ("taskactivewindow","taskfirstwindow","taskfirsttopmost","focuscount",
                                         "setlayeredwindowattributes")} or "forms.dofindwindow" in symbols:
            providers["forms"] = lambda:verifier("forms-focus-callbacks-20261119","forms_storage")(*args)
        if "comctrls.toolmenugetmsghook" in symbols:
            providers["retained_menu_calls"] = self.menu_dependencies
        for b in bodies:
            providers["constructor "+b["symbol"]] = lambda b=b:lazy_storage(c,b,self.code,self.class_cell,self.constructor_rows)
        for key, provide in providers.items():
            if key not in self.results:
                try:
                    self.results[key] = list(provide()),None
                except (AssertionError,KeyError,ValueError) as exc:
                    self.results[key] = [],str(exc) or repr(exc)
            rows,error = self.results[key]
            if error:
                gaps.append(dict(provider=key,error=error))
            for ca,va,why in rows:
                if (ca,va) in wanted:
                    yield ca,va,why
