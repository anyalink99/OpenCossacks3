"""Real production API bodies with explicit owned boundary models, no game/VM."""
import json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent;UNIT='pascal-script-gameplay'

def declaration(h):
 first=1 if h.get('method')else 0;name='T'+h['name']+'.Invoke'if first else h['name']
 return('function 'if h['result']else'procedure ')+name+'('+ ';'.join(('const 'if typ=='AnsiString'else'')+'A%d:%s'%(i,typ)for i,typ in enumerate(h['args'])if i>=first)+')'+(':'+h['result']if h['result']else'')+';'+('stdcall;'if h.get('cc')=='stdcall'else'')

def models(project,spec):
 path=project/UNIT/'NativeABI.pas';source=path.read_text();interface=source.split('\nimplementation\n')[0]+'\nimplementation\n';impl='uses SysUtils,FixtureRuntime;\n'
 for h in spec['helpers']:
  body="raise Exception.Create('Unmodeled retained native boundary');"
  if h['va']==0x705944 and h['result']=='Pointer'and not h['args']:body='Result:=FixtureContext;'
  elif h['va']==0x706090 and h['result']=='Pointer'and h['args']==['Pointer','Integer']:
   body='Require(A0=FixtureContext);Require(A1=ExpectedHandle);Inc(LookupCalls);if MissingObject then Result:=nil else Result:=FixtureObject;'
  elif h['va']==0x710248 and h['result']=='Pointer'and h['args']==['Pointer']:body='Require(A0=FixtureWorld);Result:=FixtureGUI;'
  elif h['va']==0x53b674 and h['result']=='Boolean'and h['args']==['AnsiString','Integer','Pointer','Pointer','Pointer']:
   body="Require(A0='input');Require(A1=7);Require(A2=ExpectedPosition);Require(A3=ExpectedArgument);Require(A4=ExpectedValue);PFixtureInteger(A2)^:=42;PFixtureString(A3)^:='model-argument';PFixtureString(A4)^:='model-value';Result:=True;"
  impl+=declaration(h)+'begin '+body+'end;\n'
 path.write_bytes((interface+impl+'end.\n').encode())
 path=project/UNIT/'ScriptBridge.pas';source=path.read_text();interface=source.split('implementation\n')[0]+'implementation\n';factories=json.loads((EXP/'registration-identities.json').read_bytes())['factories'];impl='uses FixtureRuntime;\n'
 for va in factories:impl+='function NativeFactory%X(Address:Pointer):Pointer;begin Result:=MakeBinding($%08X,Address);end;\n'%(va,va)
 path.write_bytes((interface+impl+'end.\n').encode())

def run(out,cfg,compiler,spec,edited=False):
 original={p.name:p.read_bytes()for p in(out/UNIT).glob('*.pas')if p.name not in['NativeABI.pas','ScriptBridge.pas']}
 models(out,spec)
 assert all((out/UNIT/name).read_bytes()==data for name,data in original.items())
 if edited:
  path=out/UNIT/'ScriptChecks.dpr';source=path.read_text();assert source.count('EditedPickedNilDefault=False;')==1;path.write_bytes(source.replace('EditedPickedNilDefault=False;','EditedPickedNilDefault=True;').encode())
 settings=dict(cfg,entry_point='ScriptChecks.dpr',output_image='ScriptChecks.exe');pe=compiler(out,settings)
 result=subprocess.run([str(out/UNIT/'build/ScriptChecks.exe')],capture_output=True,text=True,timeout=120)
 assert result.returncode==0 and re.fullmatch(r'checks \d+\s*',result.stdout),result.stdout+result.stderr
 count=int(result.stdout.split()[1]);return dict(checks=count,game_executed=False,VM_executed=False,source_API_bodies_unchanged=True,scope='Owned scalar/string fields, virtual-slot dispatch, caller-owned var references and all five exact registration traces including first/last exception propagation. Original native helpers/factories are explicit models, not recovered implementations.'),pe
