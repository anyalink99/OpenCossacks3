"""Actual recovered algorithms with one explicitly substituted IndexOf boundary."""
import json,shutil,subprocess,sys,tempfile
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def run(destination):
 destination.mkdir(parents=True,exist_ok=True)
 original=(ROOT/'recovered/pascal-coverage-data/StorageList.pas').read_text()
 old='function TStorageList.IndexOf(Item:Pointer):Integer;begin Result:=-1;end;'
 new='function TStorageList.IndexOf(Item:Pointer):Integer;var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if Items^[I]=Item then begin Result:=I;Break;end;end;'
 assert original.count(old)==1
 (destination/'StorageList.pas').write_text(original.replace(old,new))
 shutil.copyfile(OUT/'ListTests.dpr',destination/'ListTests.dpr')
 _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,'.');settings.update(entry_point='ListTests.dpr',output_image='ListTests.exe')
 compile_pascal(destination,settings)
 process=subprocess.run([str(destination/'build/ListTests.exe')],capture_output=True,text=True,timeout=20,check=True)
 result=json.loads(process.stdout);assert result['status']=='passed'
 return {'result':result,'production_source_sha256':p.sha((ROOT/'recovered/pascal-coverage-data/StorageList.pas').read_bytes()),'fixture_source_sha256':p.sha((destination/'StorageList.pas').read_bytes()),'driver_sha256':p.sha((destination/'ListTests.dpr').read_bytes()),'executable_sha256':p.sha((destination/'build/ListTests.exe').read_bytes()),'substituted_boundaries':['TStorageList.IndexOf: explicit linear scan instead of unrecovered native REPNE SCASD'],'scope':'100 deterministic randomized model rounds; real allocation/move/fill/free/virtual dispatch and reentrant destruction. No game process.'}
def main():
 if(OUT/'behavior-fixture').exists():raise ValueError('Frozen fixture already exists; use verify.py for fresh replay')
 result=run(OUT/'behavior-fixture');p.write_json(OUT/'fixture-report.json',result);print(json.dumps(result))
if __name__=='__main__':main()
