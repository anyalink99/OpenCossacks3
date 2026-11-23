unit GB006159E8;
interface
type
TW006159E8_0 = class;
TW006159E8_1 = ^TW006159E8_1R;
TV006159E8 = class;
TW006159E8_3 = ^TW006159E8_3R;
TW006159E8_4 = ^TW006159E8_4R;
TW006159E8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW006159E8_1R = record
  F0: Integer;
end;
TV006159E8 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  procedure sub_006159E8(A: TW006159E8_0; B: TW006159E8_1; S0: TW006159E8_3; S1: TW006159E8_4);
end;
TW006159E8_3R = record
  F0: Integer;
end;
TW006159E8_4R = record
  F0: Integer;
end;
implementation
function TW006159E8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006159E8.sub_006159E8(A: TW006159E8_0; B: TW006159E8_1; S0: TW006159E8_3; S1: TW006159E8_4);
begin
  if not A.dep_0040BE30('CustomDir') then Exit;
  B.F0 := F2C;
  S0.F0 := F30;
  S1.F0 := F34;
end;
end.
