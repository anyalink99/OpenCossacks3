unit GB006CA9B0;
interface
type
TW006CA9B0_0 = class;
TW006CA9B0_1 = ^TW006CA9B0_1R;
TV006CA9B0 = class;
TW006CA9B0_3 = ^TW006CA9B0_3R;
TW006CA9B0_4 = ^TW006CA9B0_4R;
TW006CA9B0_5 = ^TW006CA9B0_5R;
TW006CA9B0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW006CA9B0_1R = record
  F0: Integer;
end;
TV006CA9B0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  procedure sub_006CA9B0(A: TW006CA9B0_0; B: TW006CA9B0_1; S0: TW006CA9B0_3; S1: TW006CA9B0_4; S2: TW006CA9B0_5);
end;
TW006CA9B0_3R = record
  F0: Integer;
end;
TW006CA9B0_4R = record
  F0: Integer;
end;
TW006CA9B0_5R = record
  F0: Integer;
end;
implementation
function TW006CA9B0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006CA9B0.sub_006CA9B0(A: TW006CA9B0_0; B: TW006CA9B0_1; S0: TW006CA9B0_3; S1: TW006CA9B0_4; S2: TW006CA9B0_5);
begin
  if not A.dep_0040BE30('Color') then Exit;
  B.F0 := F68;
  S0.F0 := F6C;
  S1.F0 := F70;
  S2.F0 := F74;
end;
end.
