"""Pinned VCL142 witness providers for the ordinary last-dependency queue."""
import json
import runpy

from recovery_prebind import EXP, digest, require, v
from recovery_supplemental_idr import maps_for

JOBS = {
    "flags": ("vcl-dialog-flags-main-instance","definitions","bindings"),
    "drag": ("controls-begin-drag","verify","drag_bindings"),
    "palette": ("graphics-format-storage","verify","graphics_storage"),
    "managed": ("vcl-managed-storage","definitions","bindings"),
    "tables": ("vcl-window-control-tables","verify","window_tables"),
    "version": ("vcl-common-controls-version","definitions","bindings"),
}
MAPS = ("fast-vcl-129/native-identities.map","terra-vcl-20261116-c/native-idr-evidence.map",
        "fast-script-98aa/native-idr-evidence.map","ui-synedit-20261116c/native-identities.map",
        "ui-unicode-20261116c/native-identities.map","fast-rtl-123/native-identities.map")

RTL = "reference/delphi7/Source/"
DEPENDENCIES = {
    "flags":[RTL+"Rtl/Sys/System.pas",RTL+"Rtl/Win/CommDlg.pas"],
    "drag":[RTL+"Vcl/Consts.pas","experiments/win32-value-helpers-20261118/proof.json"],
    "tables":[RTL+"Rtl/Win/Windows.pas","recovered/pascal-vcl-142/MultiMon.pas"],
    "version":[RTL+"Rtl/Sys/SysUtils.pas","experiments/fast-sysutils-138/native-identities.map",
               "experiments/save-replay-10/scalar_result_bounds.py"],
}


class Witnesses:
    def __init__(self,c):
        self.c = c
        self.idr = None
        self.read_git = None

    def get(self, job):
        directory,script,name = JOBS[job]
        home = EXP/(directory+"-20261119")
        path = home/(script+".py")
        pins = json.loads((home/"inputs-sha256.json").read_bytes())
        inputs = [path.relative_to(v.D).as_posix(),*DEPENDENCIES.get(job,[])]
        expanded = job in ("flags","managed","version")
        for rel in inputs:
            require(digest(v.D/rel)==pins[rel],"Changed witness input "+rel)
        if expanded:
            self.idr = maps_for(self.c).lookup(EXP,((p,pins["experiments/"+p]) for p in MAPS),
                                               git_fallback=True,read_git=self.read_git)
        arguments = [self.c.images,self.c.mapped,self.idr if expanded else self.c.idr]
        if job=="flags":
            arguments.append(self.c.index)
        if job in ("managed","version"):
            arguments.append(self.c.map_text)
        yield from runpy.run_path(str(path))[name](*arguments)
        if expanded:
            # Supplemental IDR can prove direct calls as well as the designated storage witness.
            for entry in self.c.entries:
                s = entry["symbol"].casefold()
                ca = entry["address"]
                if entry["segment"]==1 and self.c.mapped[1,s]=={ca} and len(self.idr[s])==1:
                    yield ca,next(iter(self.idr[s])),"Unique supplemental IDR and MAP "+s
