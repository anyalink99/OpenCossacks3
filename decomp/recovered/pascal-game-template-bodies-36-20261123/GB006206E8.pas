unit GB006206E8;
interface
type
TW006206E8_0 = class;
TV006206E8 = class;
TW006206E8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006206E8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  Pad1: array[0..7] of Byte;
  F24: Integer;
  procedure sub_006206E8(A: TW006206E8_0; B: Integer);
end;
implementation
function TW006206E8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006206E8.sub_006206E8(A: TW006206E8_0; B: Integer);
begin
  if A.dep_0040BE30('VSpeedSign') then begin
F18 := B;
end else begin
if not A.dep_0040BE30('HSign') then Exit;
F24 := B;
end;
end;
end.
