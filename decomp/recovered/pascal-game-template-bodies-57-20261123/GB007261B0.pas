unit GB007261B0;
interface
type
TW007261B0_0 = class;
TW007261B0_1 = class;
TW007261B0_2 = class;
TV007261B0 = class;
TW007261B0_4 = class;
TW007261B0_5 = class;
TW007261B0_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007261B0_4;
end;
TW007261B0_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW007261B0_0;
end;
TW007261B0_2 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: TW007261B0_1;
end;
TV007261B0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007261B0_2;
  procedure dep_00726F04(P0: Single; P1: Single; P2: Single);
  procedure sub_007261B0;
end;
TW007261B0_4 = class(TObject)
  function dep_00425DDC: Integer;
end;
TW007261B0_5 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..34] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
end;
function dep_0074A008(P0: TObject; P1: Integer): TW007261B0_5;
implementation
procedure TV007261B0.dep_00726F04(P0: Single; P1: Single; P2: Single);
begin end;
function TW007261B0_4.dep_00425DDC: Integer;
begin Result := 0; end;
function dep_0074A008(P0: TObject; P1: Integer): TW007261B0_5;
begin Result := nil; end;
procedure TV007261B0.sub_007261B0;
var L0: TW007261B0_0; L1: Integer; I2: Integer;
begin
  L0 := F10.F168.F34;
  L1 := L0.F1C.dep_00425DDC;
  for I2 := 0 to (L1 - 1) do begin
if dep_0074A008(L0, I2).F30 then begin
dep_00726F04(dep_0074A008(L0, I2).F54, dep_0074A008(L0, I2).F5C, dep_0074A008(L0, I2).F58);
end;
end;
end;
end.
