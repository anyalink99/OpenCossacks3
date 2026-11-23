unit GB0050B6D4;
interface
type
TW0050B6D4_0 = ^TW0050B6D4_0R;
TV0050B6D4 = class;
TW0050B6D4_0R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TV0050B6D4 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  function sub_0050B6D4(A: TW0050B6D4_0): Integer;
end;
implementation
function TV0050B6D4.sub_0050B6D4(A: TW0050B6D4_0): Integer;
begin
  A.F0 := FC0;
  A.F4 := FC4;
  A.F8 := FC8;
  A.FC := FCC;
  Result := Integer(Self);
end;
end.
