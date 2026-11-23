unit GB007D5C00;
interface
type
TV007D5C00 = class;
TW007D5C00_1 = class;
TW007D5C00_2 = class;
TV007D5C00 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Single;
  Pad1: array[0..183] of Byte;
  FEC: TW007D5C00_1;
  Pad2: array[0..11] of Byte;
  FFC: Byte;
  FFD: Byte;
  FFE: Byte;
  Pad3: array[0..8] of Byte;
  F108: Byte;
  Pad4: array[0..11] of Byte;
  F115: Byte;
  Pad5: array[0..21] of Byte;
  F12C: Integer;
  function dep_007D1CF8: Boolean;
  procedure dep_007D2998;
  procedure dep_007D5AF0(P0: Single);
  procedure dep_007D4714;
  procedure sub_007D5C00;
end;
TW007D5C00_1 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Boolean;
end;
TW007D5C00_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
end;
function dep_00872130(P0: TObject; P1: Integer): TW007D5C00_2;
implementation
function TV007D5C00.dep_007D1CF8: Boolean;
begin Result := False; end;
procedure TV007D5C00.dep_007D2998;
begin end;
procedure TV007D5C00.dep_007D5AF0(P0: Single);
begin end;
procedure TV007D5C00.dep_007D4714;
begin end;
function dep_00872130(P0: TObject; P1: Integer): TW007D5C00_2;
begin Result := nil; end;
procedure TV007D5C00.sub_007D5C00;
var L0: TW007D5C00_1; L1: TW007D5C00_1;
begin
  if not dep_007D1CF8 then Exit;
  if FEC = nil then Exit;
  if F12C >= 0 then Exit;
  dep_007D2998;
  F108 := 1;
  if FFC <> 5 then begin
F115 := 0;
L0 := FEC;
if L0.F20 then begin
dep_007D5AF0(dep_00872130(L0, 0).FC);
end else begin
dep_007D5AF0(F30);
end;
FFC := 0;
FFE := 0;
FFD := 0;
dep_007D4714;
end else begin
if FFD = 2 then begin
F115 := 0;
L1 := FEC;
if L1.F20 then begin
dep_007D5AF0(dep_00872130(L1, 0).FC);
end else begin
dep_007D5AF0(F30);
end;
FFC := 0;
FFE := 0;
FFD := 0;
end else begin
dep_007D5AF0(F30);
end;
end;
end;
end.
