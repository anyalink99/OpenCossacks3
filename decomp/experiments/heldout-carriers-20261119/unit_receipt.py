"""A closed-input, one-carrier reuse experiment with Delphi's own --depends output."""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/"decomp/toolchain/c3"))
import fixed_image_cached
from address_link import image_bytes, replay_link
from _c3_validation54.inputs import python_runtime
sys.path.insert(0, str(HERE.parent/"fixed-map-bindings-127"))
from map_binding import MapBindings

BEFORE = "aed3fbb9e649d1c57b694030819b6f438a751be1"
AFTER = "5a3c671303d40200ceb43f644818af2a2706a50e"
PROJECT = "decomp/recovered/"
LAYER = PROJECT+"project-manifest/layers/0011-pascal-coverage-math.json"
SLOTS = {
    "src/Pilot.dpr":"pascal-coverage-math/Pilot.dpr",
    "src/CoverageMath.pas":"pascal-coverage-math/CoverageMath.pas",
    "bin/DCC32.EXE":"tools/Delphi7/bin/DCC32.EXE",
    "bin/RLINK32.DLL":"tools/Delphi7/bin/RLINK32.DLL",
    "lib/SYSTEM.DCU":"tools/Delphi7/lib/SYSTEM.DCU",
    "lib/SYSINIT.DCU":"tools/Delphi7/lib/SYSINIT.DCU",
}
FLAGS = ["-B","-Q","-GD","-Ebuild","-Nbuild","-U../lib","-$O+","-$R-","-$Q-","-$B-","--depends","Pilot.dpr"]


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def encoded(obj):
    return json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()


def blob(ref, path):
    return subprocess.check_output(["git","show",ref+":"+path],cwd=ROOT)


def native_bytes(ref):
    pinned = json.loads(blob(ref,"recovery/accepted.json"))["binary_sha256"]
    raw = (ROOT/"decomp/game/cossacks.exe").read_bytes()
    if digest(raw) != pinned:
        raise ValueError("Different native image")
    return raw


def env():
    windows = os.environ["SystemRoot"]
    return {"SystemRoot":windows, "WINDIR":windows, "PATH":str(Path(windows)/"System32")}


def stage(ref, folder):
    for slot, source in SLOTS.items():
        target = folder/slot
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(blob(ref, PROJECT+source))
    (folder/"src/build").mkdir()


def context(ref):
    # Capture the concrete Python verifier closure loaded by this process and its
    # historical Git blobs. An edited checker cannot borrow its clean Git identity.
    checker = {}
    for module in tuple(sys.modules.values()):
        name = getattr(module,"__file__",None)
        if not name:
            continue
        path = Path(name).resolve()
        if path.suffix == ".py" and path.is_relative_to(ROOT/"decomp") and path.parent != HERE:
            rel = path.relative_to(ROOT).as_posix()
            checked = blob(ref, rel)
            if path.read_bytes().replace(b"\r\n",b"\n") != checked.replace(b"\r\n",b"\n"):
                raise ValueError("Working verifier differs: "+rel)
            checker[rel] = digest(path.read_bytes())
    return dict(checker=checker, driver=digest(Path(__file__).read_bytes()), runtime=python_runtime(),
                interpreter=digest(Path(sys.executable).read_bytes()),
                native=digest(native_bytes(ref)),
                proof_inputs={p:digest(blob(ref,p)) for p in (LAYER,"recovery/accepted.json")})


def request(folder, ctx, flags):
    inputs = {p.relative_to(folder).as_posix():digest(p.read_bytes()) for p in folder.rglob("*") if p.is_file()}
    # This experiment accepts only an empty output directory and the declared closed input tree.
    return dict(inputs=inputs, flags=flags, cwd="src", search=["src","lib"], env=env(), context=ctx)


def compile_trace(folder, flags):
    src = folder/"src"
    result = subprocess.run([str(folder/"bin/DCC32.EXE"), *flags], cwd=src, env=env(),
                            capture_output=True, stdin=subprocess.DEVNULL, timeout=20)
    if result.returncode:
        raise ValueError(result.stdout.decode("latin1")+result.stderr.decode("latin1"))
    text = (src/"Pilot.d").read_text(encoding="latin1")
    targets, deps = text.strip().split(": ", 1)
    if targets != r"Pilot.d build\Pilot.dll Pilot.dcp":
        raise ValueError("Unexpected Delphi dependency targets")
    names = [p.strip() for p in deps.replace("\\\n","\n").splitlines() if p.strip()]
    normalized = [(src/p).resolve().relative_to(folder).as_posix().lower() for p in names]
    if normalized != ["src/pilot.dpr","src/coveragemath.dcu","lib/sysinit.dcu","lib/system.dcu"]:
        raise ValueError("Unrecognized compiler dependency selection: "+str(normalized))
    if not (src/"CoverageMath.dcu").is_file():
        raise ValueError("Missing freshly generated unit")
    return normalized


def verify(folder, ref):
    src = folder/"src/build"
    image = fixed_image_cached.backend.legacy.load_pe((src/"Pilot.dll").read_bytes())
    native = fixed_image_cached.backend.legacy.load_pe(native_bytes(ref))
    names = MapBindings((src/"Pilot.map").read_text(encoding="utf8"), image)
    owners = {r["va"]:r for r in json.loads(blob(ref,"recovery/accepted.json"))["functions"]}
    rows = []
    for row in json.loads(blob(ref,LAYER))["functions"]:
        target = names.resolve(row)
        size, va = row["size"], row["va"]
        code = image_bytes(image,target,size)
        replay = replay_link(code,target,image,va,row["link_proof"])
        if replay != image_bytes(native,va,size) or owners[va]["ranges"] != [[va,va+size]]:
            raise ValueError("Native bytes or owner differs")
        rows.append([row["map_symbol"], va, size, digest(replay)])
    return rows


def consume(trusted, receipt, current, artifacts):
    if digest(encoded(receipt)) != trusted or digest(encoded(current)) != receipt["input_key"]:
        return None
    for name, sha in receipt["outputs"].items():
        if digest((artifacts/name).read_bytes()) != sha:
            return None
    return receipt["proofs"]


def experiment():
    with tempfile.TemporaryDirectory(dir=ROOT/".local",prefix="delphi-dep-") as temp:
        root = Path(temp)
        first, other = root/"before", root/"after"
        stage(BEFORE,first)
        stage(AFTER,other)
        old = request(first,context(BEFORE),FLAGS)
        selected = compile_trace(first,FLAGS)
        rows = verify(first,BEFORE)
        archive = first/"src/build"
        receipt = dict(input_key=digest(encoded(old)), selected=selected, proofs=rows,
            outputs={n:digest((archive/n).read_bytes()) for n in ("Pilot.dll","Pilot.map")})
        trusted = digest(encoded(receipt))
        start = perf_counter()
        new = request(other,context(AFTER),FLAGS)
        inventory_seconds = perf_counter()-start
        start = perf_counter()
        if consume(trusted,receipt,new,archive) != rows:
            raise ValueError("Unrelated commit lost valid proof")
        lookup_seconds = perf_counter()-start
        negatives = []
        def reject(label, current, stored=receipt):
            if consume(trusted,stored,current,archive) is not None:
                raise ValueError("Unexpected reuse: "+label)
            negatives.append(label)
        for slot in ("src/CoverageMath.pas","lib/SYSTEM.DCU","lib/SYSINIT.DCU"):
            path = other/slot
            raw = path.read_bytes()
            path.write_bytes(raw+b" ")
            reject(slot,request(other,new["context"],FLAGS))
            path.write_bytes(raw)
        shadow = other/"src/System.dcu"
        shadow.write_bytes((other/"lib/SYSTEM.DCU").read_bytes())
        reject("higher-priority System.dcu",request(other,new["context"],FLAGS))
        shadow.unlink()
        reject("changed compiler directive",request(other,new["context"],["-$R+" if x=="-$R-" else x for x in FLAGS]))
        reject("changed unit search order",request(other,new["context"],["-U.;../lib" if x=="-U../lib" else x for x in FLAGS]))
        reject("changed proof",new,dict(receipt,proofs=[]))
        reject("changed checker",dict(new,context=dict(new["context"],driver="changed")))
        # Independent fresh check after the reuse decision, with intact selected inputs.
        start = perf_counter()
        if compile_trace(other,FLAGS) != selected or verify(other,AFTER) != rows:
            raise ValueError("Independent fresh oracle disagreed")
        fresh_seconds = perf_counter()-start
        for name in ("Pilot.dll","Pilot.map"):
            path = archive/name
            original = path.read_bytes()
            path.write_bytes(original+b" ")
            reject("changed "+name,new)
            path.write_bytes(original)
        return dict(before=BEFORE,after=AFTER,flags=FLAGS,selection=selected,
                    staged_inputs=old["inputs"],verifier_files=len(old["context"]["checker"]),
                    receipt_sha256=trusted,proofs=rows,refusals=negatives,
                    reuse_compilations=0,oracle_compilations=2,seconds=dict(
                        reconstruct_inputs=inventory_seconds,lookup=lookup_seconds,
                        fresh_compile_and_proof=fresh_seconds))


if __name__ == "__main__":
    (HERE/"unit-results.json").write_bytes((json.dumps(experiment(),indent=2)+"\n").encode())
