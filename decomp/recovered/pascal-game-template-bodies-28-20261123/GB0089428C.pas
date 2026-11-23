unit GB0089428C;
interface
type
TV0089428C = class;
TW0089428C_1 = class;
TV0089428C = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TW0089428C_1;
  function dep_008941A4(P0: Integer): Boolean;
  function sub_0089428C(A: Integer; B: Integer; S0: Byte): Integer;
end;
TW0089428C_1 = class(TObject)
  function dep_00892B70(P0: Integer; P1: Integer; P2: Byte): Integer;
end;
implementation
function TV0089428C.dep_008941A4(P0: Integer): Boolean;
begin Result := False; end;
function TW0089428C_1.dep_00892B70(P0: Integer; P1: Integer; P2: Byte): Integer;
begin Result := 0; end;
function TV0089428C.sub_0089428C(A: Integer; B: Integer; S0: Byte): Integer;
begin
  if dep_008941A4(A) then begin
Result := FC.dep_00892B70(F4, B, S0);
end else begin
Result := 0;
end;
end;
end.
