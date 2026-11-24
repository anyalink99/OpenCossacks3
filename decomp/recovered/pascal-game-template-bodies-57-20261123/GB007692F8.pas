unit GB007692F8;
interface
type
TV007692F8 = class;
TW007692F8_1 = class;
TW007692F8_2 = class;
TW007692F8_3 = class;
TV007692F8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..2] of Byte;
  F34: TW007692F8_3;
  procedure sub_007692F8(A: TW007692F8_2; B: Integer; S0: Integer; S1: Integer; S2: Integer);
end;
TW007692F8_1 = class(TObject)

end;
TW007692F8_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007692F8_1;
end;
TW007692F8_3 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00768D30(P0: Integer): Integer;
end;
TC007C3160 = class(TW007692F8_1) end;
procedure dep_0076867C(P0: Integer; P1: TObject; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
implementation
function TW007692F8_3.dep_00425DDC: Integer;
begin Result := 0; end;
function TW007692F8_3.dep_00768D30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0076867C(P0: Integer; P1: TObject; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV007692F8.sub_007692F8(A: TW007692F8_2; B: Integer; S0: Integer; S1: Integer; S2: Integer);
var L0: Integer; I1: Integer;
begin
  if not F30 then Exit;
  if not (A.FC is TC007C3160) then Exit;
  L0 := F34.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
dep_0076867C(F34.dep_00768D30(I1), A, B, S0, S1, S2);
end;
end;
end.
