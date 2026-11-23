unit GB005FFC98;
interface
type
TW005FFC98_0 = class;
TW005FFC98_1 = class;
TW005FFC98_2 = class;
TW005FFC98_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FFC98_1;
end;
TW005FFC98_1 = class(TObject)
  function dep_00710280: Integer;
end;
TW005FFC98_2 = class(TObject)

end;
TV005FFC98 = class(TObject) procedure sub_005FFC98(A: Integer; B: Integer; S0: TW005FFC98_2); end;
function dep_00705944: TW005FFC98_0;
function dep_008471A4(P0: TObject): Integer;
procedure dep_007A8C0C(P0: Integer; P1: Integer);
implementation
function TW005FFC98_1.dep_00710280: Integer;
begin Result := 0; end;
function dep_00705944: TW005FFC98_0;
begin Result := nil; end;
function dep_008471A4(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_007A8C0C(P0: Integer; P1: Integer);
begin end;
procedure TV005FFC98.sub_005FFC98(A: Integer; B: Integer; S0: TW005FFC98_2);
begin
  if dep_00705944.F4C = nil then Exit;
  dep_007A8C0C(dep_00705944.F4C.dep_00710280, dep_008471A4(S0));
end;
end.
