unit GB005FFD9C;
interface
type
TW005FFD9C_0 = class;
TW005FFD9C_1 = class;
TW005FFD9C_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FFD9C_1;
end;
TW005FFD9C_1 = class(TObject)
  function dep_00710280: Integer;
end;
TV005FFD9C = class(TObject) procedure sub_005FFD9C(A: Integer; B: Integer; S0: Integer); end;
function dep_00705944: TW005FFD9C_0;
function dep_00706090(P0: TObject; P1: Integer): Integer;
procedure dep_007A8DE8(P0: Integer; P1: Integer);
implementation
function TW005FFD9C_1.dep_00710280: Integer;
begin Result := 0; end;
function dep_00705944: TW005FFD9C_0;
begin Result := nil; end;
function dep_00706090(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_007A8DE8(P0: Integer; P1: Integer);
begin end;
procedure TV005FFD9C.sub_005FFD9C(A: Integer; B: Integer; S0: Integer);
begin
  if dep_00705944.F4C = nil then Exit;
  dep_007A8DE8(dep_00705944.F4C.dep_00710280, dep_00706090(dep_00705944, S0));
end;
end.
