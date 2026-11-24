"""Compile and inspect fresh D7 metadata for initialized, dynamic and published fields."""
import hashlib
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile
import pefile

def smoke(experiment,root):
    delphi=root/"decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory() as temp:
        work=Path(temp);name="AncillaryProbe";shutil.copyfile(experiment/(name+".dpr"),work/(name+".dpr"))
        args=[str(delphi/"bin/DCC32.EXE"),"-B","-GD","-Q","-U"+str(delphi/"lib"),name+".dpr"]
        run=subprocess.run(args,cwd=work,capture_output=True)
        if run.returncode:raise RuntimeError((run.stdout+run.stderr).decode("cp1252",errors="replace"))
        blob=(work/(name+".exe")).read_bytes();pe=pefile.PE(data=blob);base=pe.OPTIONAL_HEADER.ImageBase
        def off(va):return pe.get_offset_from_rva(va-base)
        def u32(va):return struct.unpack_from("<I",blob,off(va))[0]
        sites={base+e.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.type==3}
        clsname=b"TProbeComponent";poss=[]
        for site in sites:
            if site+32 not in sites or u32(site)!=site+76:continue
            dest=u32(site+32)
            try:pos=off(dest)
            except pefile.PEFormatError:continue
            if blob[pos:pos+1+len(clsname)]==bytes([len(clsname)])+clsname:poss.append(site+76)
        if len(poss)!=1:raise ValueError("Fresh compiler class not unique")
        v=poss[0];p=off(u32(v-64));header=struct.unpack_from("<HII",blob,p)
        if header!=(14,0,2):raise ValueError(("Compiler managed header",header))
        offsets=[];types=[]
        for i in range(2):
            ref,delta=struct.unpack_from("<II",blob,p+10+8*i)
            q=off(u32(ref));length=blob[q+1];types.append(blob[q+2:q+2+length].decode("ascii"));offsets.append(delta)
        if offsets!=[4,8] or types!=["String","WideString"]:raise ValueError(("Compiler managed members",offsets,types))
        dyn=off(u32(v-48));dc,di,dt=struct.unpack_from("<HhI",blob,dyn)
        if (dc,di)!=(1,-1) or base+pe.get_rva_from_offset(dyn+4) not in sites:raise ValueError("Dynamic method layout")
        published=off(u32(v-52));count,span,entry=struct.unpack_from("<HHI",blob,published)
        if count!=1 or span!=14 or blob[published+8:published+16]!=b"\x07Execute":raise ValueError("Published method layout")
        owners=[]
        for site in sites:
            if site+32 not in sites or u32(site)!=site+76:continue
            try:at=off(u32(site+32))
            except pefile.PEFormatError:continue
            if blob[at:at+12]==b"\x0bTProbeOwner":owners.append(site+76)
        if len(owners)!=1:raise ValueError("Missing fresh component owner")
        ft=u32(owners[0]-56);record=off(ft)
        if struct.unpack_from("<H",blob,record)[0]!=1 or blob[record+12:record+23]!=b"\x0aProbeChild":
            raise ValueError("Published field/name encoding")
        ct=u32(ft+2);idx=struct.unpack_from("<H",blob,record+10)[0]
        if idx!=0 or struct.unpack_from("<H",blob,off(ct))[0]!=1:raise ValueError("Published class-table layout")
        child=u32(u32(ct+2))
        if blob[off(u32(child-44)):off(u32(child-44))+11]!=b"\x0aTComponent":raise ValueError("Component class identity")
        maptext=(work/(name+".map")).read_bytes()
        if b"TProbeComponent.Execute" not in maptext or b"TProbeComponent.Update" not in maptext:
            raise ValueError("Compiler detailed MAP lacks probe methods")
        return {"managed_kind":header[0],"unused_size":header[1],"managed_offsets":offsets,"types":types,
                "dynamic_dispatch_id":di,"published_record_bytes":span,"compiler_sha256":hashlib.sha256((delphi/"bin/DCC32.EXE").read_bytes()).hexdigest()}
