unit GB008C78C4;
interface
type
TV008C78C4 = class;
TW008C78C4_1 = class;
TV008C78C4 = class(TObject)
  Pad0: array[0..951] of Byte;
  F3BC: TW008C78C4_1;
  function dep_008C5D3C(P0: Integer): AnsiString;
  procedure sub_008C78C4;
end;
TW008C78C4_1 = class(TObject)
  procedure dep_0048BB64(const P0: AnsiString);
end;
function dep_0089FA2C: Integer;
function dep_008A041C(P0: Integer; const P1: AnsiString): AnsiString;
implementation
function TV008C78C4.dep_008C5D3C(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TW008C78C4_1.dep_0048BB64(const P0: AnsiString);
begin end;
function dep_0089FA2C: Integer;
begin Result := 0; end;
function dep_008A041C(P0: Integer; const P1: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV008C78C4.sub_008C78C4;
var L4: AnsiString;
begin
  L4 := dep_008A041C(dep_0089FA2C, dep_008C5D3C(0));
  if L4 = '' then Exit;
  F3BC.dep_0048BB64(L4);
end;
end.
