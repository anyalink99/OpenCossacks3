unit C3GLNative;
{ Named native boundaries; these owned CPU models are never installed. }
{$C-}{$R-}
interface
uses SysUtils;
type PSingle=^Single;TFloatQuery=procedure(Token:Cardinal;Value:PSingle);stdcall;
 TNameResolver=function(Name:PAnsiChar):Pointer;
 TStringQuery=function(Token:Cardinal):PAnsiChar;stdcall;
var ResolveName:TNameResolver;QueryGLString,QueryGLUString:TStringQuery;
 CurrentOwnedDC:Cardinal;QueryGLFloat:TFloatQuery;
function GLGetProcAddress(Name:PAnsiChar):Pointer;
function glGetString(Token:Cardinal):PAnsiChar;stdcall;
function VersionCharIsDigit(C:AnsiChar):Boolean;
function RendererCharIsDigit(C:AnsiChar):Boolean;
function gluGetString(Token:Cardinal):PAnsiChar;stdcall;
function wglGetCurrentDC:Cardinal;stdcall;
procedure TrimAndSplitVersionString(Buffer:AnsiString;var Major,Minor:Integer);
procedure glGetFloatv(Token:Cardinal;Value:PSingle);stdcall;
implementation
function GLGetProcAddress(Name:PAnsiChar):Pointer;
begin if not Assigned(ResolveName)then raise Exception.Create('No owned GL lookup callback');Result:=ResolveName(Name);end;
function glGetString(Token:Cardinal):PAnsiChar;stdcall;
begin if not Assigned(QueryGLString)then raise Exception.Create('No owned GL string callback');Result:=QueryGLString(Token);end;
function VersionCharIsDigit(C:AnsiChar):Boolean;
begin if C in ['0'..'9']then Result:=True else Result:=False;end;
function RendererCharIsDigit(C:AnsiChar):Boolean;
begin if C in ['0'..'9']then Result:=True else Result:=False;end;
function gluGetString(Token:Cardinal):PAnsiChar;stdcall;
begin if not Assigned(QueryGLUString)then raise Exception.Create('No owned GLU string callback');Result:=QueryGLUString(Token);end;
function wglGetCurrentDC:Cardinal;stdcall;
begin Result:=CurrentOwnedDC;end;
{ CPU parsing model for a retained native helper; zero source credit. }
procedure TrimAndSplitVersionString(Buffer:AnsiString;var Major,Minor:Integer);
var P,I:Integer;A,B:AnsiString;
begin
 Buffer:=Trim(Buffer);P:=Pos('.',Buffer);Major:=0;Minor:=0;
 if P=0 then Major:=StrToIntDef(Buffer,0)
 else begin A:=Copy(Buffer,1,P-1);B:='';I:=P+1;
  while(I<=Length(Buffer))and(Buffer[I]in['0'..'9'])do begin B:=B+Buffer[I];Inc(I);end;
  Major:=StrToIntDef(A,0);Minor:=StrToIntDef(B,0);
 end;
end;
procedure glGetFloatv(Token:Cardinal;Value:PSingle);stdcall;
begin if not Assigned(QueryGLFloat)then raise Exception.Create('No owned GL float callback');QueryGLFloat(Token,Value);end;
end.
