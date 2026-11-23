unit GB008C40AC;
{$G+}
interface
uses GC008C40AC;
type
TW008C40AC_0 = class;
TV008C40AC = class;
TW008C40AC_2 = class;
TW008C40AC_3 = class;
TW008C40AC_0 = class(TObject)

end;
TV008C40AC = class(TObject)
  Pad0: array[0..835] of Byte;
  F348: TW008C40AC_3;
  F34C: TW008C40AC_2;
  procedure dep_008C4300;
  procedure dep_008C8A40(P0: TObject);
  procedure sub_008C40AC(A: Integer; B: Integer);
end;
TW008C40AC_2 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: Integer;
  procedure dep_0043F620(const P0: AnsiString);
end;
TW008C40AC_3 = class(TObject)
  procedure dep_0043F620(P0: Integer);
end;
function dep_0047CF44(P0: TObject): AnsiString;
function dep_0040D0A4(const P0: AnsiString): AnsiString;
implementation
var
  dep_00900034: TW008C40AC_0 absolute GC008C40AC.dep_00900034;
procedure TV008C40AC.dep_008C4300;
begin end;
procedure TV008C40AC.dep_008C8A40(P0: TObject);
begin end;
procedure TW008C40AC_2.dep_0043F620(const P0: AnsiString);
begin end;
procedure TW008C40AC_3.dep_0043F620(P0: Integer);
begin end;
function dep_0047CF44(P0: TObject): AnsiString;
begin Result := ''; end;
function dep_0040D0A4(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV008C40AC.sub_008C40AC(A: Integer; B: Integer);
begin
  F34C.dep_0043F620(dep_0040D0A4(dep_0047CF44(dep_00900034)));
  F348.dep_0043F620(F34C.F6C);
  dep_008C4300;
  dep_008C8A40(Self);
end;
end.
