unit GB008C98F8;
interface
type
TV008C98F8 = class;
TW008C98F8_1 = class;
TV008C98F8 = class(TObject)
  Pad0: array[0..763] of Byte;
  F300: TW008C98F8_1;
  function dep_008C99A4(P0: Integer): AnsiString;
  procedure sub_008C98F8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
end;
TW008C98F8_1 = class(TObject)
  procedure dep_0048BB64(const P0: AnsiString);
end;
function dep_0089FA2C: Integer;
function dep_008A041C(P0: Integer; const P1: AnsiString): AnsiString;
implementation
function TV008C98F8.dep_008C99A4(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TW008C98F8_1.dep_0048BB64(const P0: AnsiString);
begin end;
function dep_0089FA2C: Integer;
begin Result := 0; end;
function dep_008A041C(P0: Integer; const P1: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV008C98F8.sub_008C98F8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
var L4: AnsiString;
begin
  L4 := dep_008A041C(dep_0089FA2C, dep_008C99A4(0));
  if L4 = '' then Exit;
  F300.dep_0048BB64(L4);
end;
end.
