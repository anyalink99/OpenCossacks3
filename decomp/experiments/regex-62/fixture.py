"""Owned Win32 source integration checks; uninstalled helpers are explicit."""
import copy, json, subprocess
PROGRAM = r'''program RegexChecks;
{$APPTYPE CONSOLE}
uses SysUtils,RegExpr;
var Checks,I,J:Integer;R:TRegExpr;Pattern,InputText:AnsiString;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Regex source fixture '+IntToStr(Checks));end;
procedure Match(const P,S,Expected:AnsiString;Offset:Integer);
begin R.Expression:=P;R.Compile;Check(R.Exec(S));Check(R.Match[0]=Expected);Check(R.MatchPos[0]=Offset);Check(R.MatchLen[0]=Length(Expected));end;
begin try
 Check(TRegExpr.InstanceSize=336);Check(ERegExpr.InstanceSize=20);
 R:=TRegExpr.Create;
 try
  Pattern:='ab(c|d)+[0-9]{2,4}';UniqueString(Pattern);
  InputText:='xxabccd123yy';UniqueString(InputText);
  for J:=0 to 7 do begin
   Match(Pattern,InputText,'abccd123',3);Check(R.SubExprMatchCount=1);Check(R.Match[1]='d');
   Check(R.MatchPos[-1]=-1);Check(R.MatchLen[-1]=-1);Check(R.Match[-1]='');
   Check(R.MatchPos[15]=-1);Check(R.MatchLen[15]=-1);
   Match('a+','baaac','aaa',2);Match('a+?','baaac','a',2);
   Match('^[A-C]+$','ABC','ABC',1);Match('a\x42c','aBc','aBc',1);
   Match('a{2,3}','baaaac','aaa',2);Match('[^x]+','xxabcx','abc',3);
   R.Expression:='(a)(b)';Check(R.Exec('xabxab'));Check(R.Match[1]='a');Check(R.Match[2]='b');
   Check(R.ExecNext);Check(R.MatchPos[0]=5);Check(not R.ExecNext);
   R.ModifierI:=True;Match('abc','xAbCy','AbC',2);R.ModifierI:=False;
   R.Expression:='[0-9]+';R.InputString:='a12b34';Check(R.ExecPos(2));Check(R.Match[0]='12');Check(R.ExecNext);Check(R.Match[0]='34');
   for I:=0 to 15 do begin R.Expression:='\x'+IntToHex(I+48,2);Check(R.Exec(Chr(I+48)));Check(R.MatchLen[0]=1);end;
  end;
 finally R.Free;end;
 WriteLn('{"checks":',Checks,',"iterations":8}');
except on CaughtError:SysUtils.Exception do begin WriteLn('Owned regex fixture error: '+CaughtError.Message);Halt(1);end;end;end.
'''


def run(out, cfg, compiler):
    directory = out/'pascal-regex'
    (directory/'RegexChecks.dpr').write_bytes(PROGRAM.encode())
    settings = copy.deepcopy(cfg)
    settings.update(entry_point='RegexChecks.dpr', output_image='RegexChecks.exe')
    compiler(out, settings)
    result = subprocess.run([str(directory/'build/RegexChecks.exe')], cwd=directory,
                            capture_output=True, text=True, timeout=30)
    assert result.returncode == 0, (result.stdout, result.stderr)
    return dict(**json.loads(result.stdout), scope='Owned source integration fixture. Actual accepted parser/property methods run with the unit\'s uninstalled upstream constructor, matcher, error and escape helpers. Those helper bodies are not accepted native source by this fixture. No game entry, native engine lifetime, VM, renderer or assets.')
