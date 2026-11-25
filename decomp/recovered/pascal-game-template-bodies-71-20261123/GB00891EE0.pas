unit GB00891EE0;
{$G+}
interface
uses GC00891EE0;
type
TWN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(const S: AnsiString): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TWN;
end;
TD008986C0C = class of TD008986C0;
var dep_00894E68: TD008986C0C; dep_008FB284: AnsiString;
function dep_0043DDBC(A: Integer; B: PChar; C, D: Integer): Integer; stdcall;
function dep_0040D690(P: PChar): Cardinal;
function dep_004C3188(const S: AnsiString): Boolean;
procedure dep_0040D0A4(const S: AnsiString; var R: AnsiString);
function dep_0089208C: AnsiString;
function dep_0040C138(const S: AnsiString): AnsiString;
procedure sub_00891EE0(var S: AnsiString);
implementation
function TWN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_008990CC(const S: AnsiString): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TWN; begin Result := nil; end;
function dep_0043DDBC(A: Integer; B: PChar; C, D: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040D690(P: PChar): Cardinal; begin Result := 0; end;
function dep_004C3188(const S: AnsiString): Boolean; begin Result := False; end;
procedure dep_0040D0A4(const S: AnsiString; var R: AnsiString); begin end;
function dep_0089208C: AnsiString; begin end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
procedure sub_00891EE0(var S: AnsiString);
var F: TD008986C0;
begin
  SetLength(S, 256);
  dep_0043DDBC(0, PChar(S), 5, 0);
  SetLength(S, dep_0040D690(PChar(S)));
  if not dep_004C3188(S) then begin
    dep_0040D0A4(dep_00900034.dep_0047CF44, S);
    Delete(S, Length(S), 1);
  end;
  if dep_008FB284 = '' then begin
    dep_008FB284 := 'cossacks';
    F := dep_00894E68.dep_008986C0;
    if F.dep_008990CC(dep_0089208C) and (F.dep_0089909C > 0) then
      dep_008FB284 := dep_0040C138(F.dep_008990A4(0).dep_00896BAC('GameSaveDirectoryPath', ''));
    F.Free;
    if dep_008FB284 = '' then dep_008FB284 := 'cossacks';
  end;
  S := S + '\' + dep_008FB284 + '\';
end;
end.
