"""Owned source checks for direct Boolean project option callbacks."""
import copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-project-options-66'

def program():
    return '''program OptionChecks;
{$APPTYPE CONSOLE}
uses SysUtils,OptionsNative66,ProjectOptions66;
var R:array[-16..95]of Byte;W:array[-16..499]of Byte;P:array[-16..399]of Byte;
 Checks,I,J,N:Integer;Name,Text,Got:AnsiString;Value,Expected:Boolean;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Option check '+IntToStr(Checks));end;
begin
 FillChar(R,SizeOf(R),$A5);FillChar(W,SizeOf(W),$A5);FillChar(P,SizeOf(P),$A5);
 FixtureRuntime:=TRuntime(@R[0]);FixtureRuntime.World:=TWorld(@W[0]);FixtureProject:=TProject(@P[0]);
 for I:=0 to 2 do begin
 case I of 0:Name:='DOFEnable';1:Name:='SSAOEnable';2:Name:='FXAAEnable';end;
 for J:=0 to 5 do begin
 case J of 0:Text:='true';1:Text:='false';2:Text:='1';3:Text:='0';4:Text:='invalid';5:Text:='';end;
 Expected:=StrToBoolDef(Text,True);Check(not SetProjectOptionAsString(Name,Text));
 Check(P[$160+I]=Ord(Expected));Got:=GetProjectOptionAsString(Name);Check(Got=BoolToStr(Expected,False));
 for N:=-16 to 399 do if(N<$160)or(N>$162)then Check(P[N]=$A5);
 end;end;
 for I:=0 to 255 do begin Name:=Chr(I)+'unknown';Check(not SetProjectOptionAsString(Name,'unchanged'));Check(GetProjectOptionAsString(Name)='');end;
 Check(GetProjectOptionAsInteger('unknown')=-1);Check(not GetProjectOptionAsBoolean('unknown'));Check(GetProjectOptionAsFloat('unknown')=-1);
 Check(not SetProjectOptionAsFloat('DOFEnable',0));Check(not GetProjectOptionAsBoolean('DOFEnable'));Check(GetProjectOptionAsInteger('DOFEnable')=0);Check(GetProjectOptionAsFloat('DOFEnable')=0);
 Check(not SetProjectOptionAsFloat('DOFEnable',1));Check(GetProjectOptionAsBoolean('DOFEnable'));Check(GetProjectOptionAsInteger('DOFEnable')=-1);Check(GetProjectOptionAsFloat('DOFEnable')=-1);
 for N:=-16 to 95 do if(N<76)or(N>79)then Check(R[N]=$A5);
 for N:=-16 to 499 do Check(W[N]=$A5);
 WriteLn('{"checks":',Checks,',"source_functions":6}');
end.
'''

def run(out,cfg,compiler):
    directory=out/UNIT;path=directory/'OptionsNative66.pas';text=path.read_text()
    text=text.replace('implementation\nuses SysUtils;','implementation').replace("raise Exception.Create('Retained native boundary; facade must not execute'); ", '')
    text=text.replace('implementation','var FixtureRuntime: TRuntime; FixtureProject: TProject;\nimplementation\nuses SysUtils;')
    text=text.replace('function Runtime: TRuntime; begin Result := nil; end;','function Runtime: TRuntime; begin Result := FixtureRuntime; end;')
    text=text.replace('function TWorld.Project: TProject;\nbegin Result := nil; end;','function TWorld.Project: TProject;\nbegin Result := FixtureProject; end;')
    text=text.replace('function SameText(const A,B: AnsiString): Boolean; begin Result := False; end;','function SameText(const A,B: AnsiString): Boolean; begin Result := SysUtils.SameText(A,B); end;')
    text=text.replace('function ParseBool(const Text: AnsiString; Default: Boolean): Boolean; begin Result := Default; end;','function ParseBool(const Text: AnsiString; Default: Boolean): Boolean; begin Result := StrToBoolDef(Text,Default); end;')
    text=text.replace("function BoolText(Value, UseNames: Boolean): AnsiString; begin Result := ''; end;",'function BoolText(Value, UseNames: Boolean): AnsiString; begin Result := BoolToStr(Value,UseNames); end;')
    text=text.replace('function ParseInteger(const Text: AnsiString; Default: Integer): Integer; begin Result := Default; end;','function ParseInteger(const Text: AnsiString; Default: Integer): Integer; begin Result := StrToIntDef(Text,Default); end;')
    text=text.replace('function ParseVolume(const Text: AnsiString; Default: Extended): Single; begin Result := Default; end;','function ParseVolume(const Text: AnsiString; Default: Extended): Single; begin Result := StrToFloatDef(Text,Default); end;')
    text=text.replace("function VolumeText(Value: Extended): AnsiString; begin Result := '';  end;",'function VolumeText(Value: Extended): AnsiString; begin Result := FloatToStr(Value); end;')
    path.write_text(text);(directory/'OptionChecks.dpr').write_text(program())
    settings=copy.deepcopy(cfg);settings.update(entry_point='OptionChecks.dpr',output_image='OptionChecks.exe');compiler(out,settings)
    result=subprocess.run([str(directory/'build/OptionChecks.exe')],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr)
    return dict(**json.loads(result.stdout),scope='Actual six source callbacks; DOF/SSAO/FXAA true/false/numeric/invalid/empty values, all ANSI initial bytes for unknown keys, four conversion wrappers including -1/False defaults, owned field/guard checks. Explicit Runtime/Project/RTL/conversion entry models. Other 28 option branches have strict whole-body proof but no source behavior claim here.')
