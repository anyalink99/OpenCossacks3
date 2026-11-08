"""Execute all actual Pascal wrappers with explicit archive/file boundary models."""
import copy,json,re,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-archive-loaders-70'

def declarations():
    return json.loads((EXP/'api.json').read_bytes())

def program():
    rows=declarations()
    return '''program ArchiveChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,ArchiveLoaders70;
type PText=^AnsiString;TSet=procedure(Owner:Pointer;const Name:AnsiString);
var Buffer:array[-16..287]of Byte;Owner:Pointer;Name:AnsiString;Field:PText;
 Setter:TSet;Checks,I,J,N,Offset,BeforeFreed:Integer;Raised:Boolean;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Archive check '+IntToStr(Checks));end;
begin
 Owner:=@Buffer[0];FixtureOwner:=Owner;
 for I:=0 to 18 do begin
 case I of
'''+ '\n'.join(f" {i}:begin Setter:=TSet(@{r['symbol'].split('.',1)[1]});Offset:={r['filename_offset']};end;"for i,r in enumerate(rows))+'''
 end;
 for J:=0 to 4 do begin
 FillChar(Buffer,SizeOf(Buffer),$A5);Field:=PText(Cardinal(Owner)+Cardinal(Offset));Pointer(Field^):=nil;Field^:='old';
 FixtureField:=Pointer(Field);FixtureCase:=J;FixtureOpened:=0;FixtureLoaded:=0;FixtureFreed:=0;Name:='archive.bin';
 if J=4 then Name:=StringOfChar('x',255);FixtureName:=Name;
 Raised:=False;try Setter(Owner,Name);except on E:Exception do begin Check(E.Message='fixture');Raised:=True;end;end;
 Check(Raised=(J in [2,3]));Check(FixtureOpened=Ord(J<>0));Check(FixtureLoaded=Ord(J in [1,2,4]));
 Check(FixtureFreed=Ord(J in [1,2,4]));
 if J in [1,4]then Check(Field^=Name)else Check(Field^='old');
 Field^:='';
 for N:=-16 to 287 do if(N<Offset)or(N>=Offset+4)then Check(Buffer[N]=$A5);
 end;end;
 WriteLn('{"checks":',Checks,',"source_functions":19,"invocations":95}');
end.
'''

MODELS='''
type TTrackedStream=class(TMemoryStream)
 destructor Destroy;override;
 end;
destructor TTrackedStream.Destroy;begin Inc(FixtureFreed);inherited;end;
procedure OnLoad(Owner:Pointer;Stream:TStream);
begin
 if(Owner<>FixtureOwner)or(Stream=nil)or(FixtureField^<>'old')then raise Exception.Create('model contract');
 Inc(FixtureLoaded);if FixtureCase=2 then raise Exception.Create('fixture');
end;
'''

def run(out,cfg,compiler):
    directory=out/UNIT;path=directory/'ArchiveLoaders70.pas';text=path.read_text()
    text=text.replace('implementation\n', 'var FixtureOwner:Pointer;FixtureField:^AnsiString;FixtureName:AnsiString;FixtureCase,FixtureOpened,FixtureLoaded,FixtureFreed:Integer;\nimplementation\n'+MODELS,1)
    text=re.sub(r'procedure (TArchiveView_[0-9A-F]+)\.Load\(Stream:TStream\);begin Boundary;end;',r'procedure \1.Load(Stream:TStream);begin OnLoad(Self,Stream);end;',text)
    text=text.replace('begin Boundary;Result:=False;end;',"begin Result:=FixtureCase<>0;end;")
    text=text.replace('begin Boundary;Result:=nil;end;',"begin Inc(FixtureOpened);if(Name<>FixtureName)or(Mode<>$20)or Compressed then raise Exception.Create('model contract');if FixtureCase=3 then raise Exception.Create('fixture');Result:=TTrackedStream.Create;end;")
    path.write_bytes(text.encode());(directory/'ArchiveChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='ArchiveChecks.dpr',output_image='ArchiveChecks.exe');compiler(out,settings)
    value=subprocess.run([str(directory/'build/ArchiveChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30)
    assert value.returncode==0,(value.stdout,value.stderr)
    return dict(**json.loads(value.stdout),scope='All nineteen actual source wrappers, five cases each: absent file, success, loader exception, open exception, 255-character managed filename. Explicit existence/open/load models; real Delphi AnsiString assignment and tracked stream destructor. Borrowed buffer guards, post-load filename commit and stream cleanup. Native decoding and owning object lifetime excluded.')
