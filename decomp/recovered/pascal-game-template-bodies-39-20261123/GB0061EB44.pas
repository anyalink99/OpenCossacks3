unit GB0061EB44;
{$G+}
interface
uses GC0061EB44;
type
TV0061EB44 = class;
TW0061EB44_1 = class;
TW0061EB44_2 = class;
TW0061EB44_3 = class;
TW0061EB44_4 = class;
TV0061EB44 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  Pad2: array[0..7] of Byte;
  F28: Single;
  F2C: Single;
  F30: Integer;
  F34: Integer;
  Pad3: array[0..7] of Byte;
  F40: Integer;
  Pad4: array[0..7] of Byte;
  F4C: Integer;
  F50: AnsiString;
  F54: Integer;
  F58: Single;
  procedure dep_004CC5B4(P0: TObject);
  function dep_004CC5C8: TW0061EB44_2;
  procedure sub_0061EB44(A: TW0061EB44_1; B: Integer);
end;
TW0061EB44_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_00429E48: Single;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_0042AD70: AnsiString;
end;
TW0061EB44_2 = class(TObject)

end;
TW0061EB44_3 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: TW0061EB44_4;
end;
TW0061EB44_4 = class(TObject)
  function dep_0078F998(const P0: AnsiString; const P1: AnsiString): Integer;
end;
TC007C3160 = class(TW0061EB44_2) end;
function dep_00710238(P0: TObject): Integer;
function dep_00828528(P0: Integer; P1: Integer): Integer;
implementation
var
  dep_008FA508: TW0061EB44_3 absolute GC0061EB44.dep_008FA508;
procedure TV0061EB44.dep_004CC5B4(P0: TObject);
begin end;
function TV0061EB44.dep_004CC5C8: TW0061EB44_2;
begin Result := nil; end;
function TW0061EB44_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW0061EB44_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TW0061EB44_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW0061EB44_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
function TW0061EB44_4.dep_0078F998(const P0: AnsiString; const P1: AnsiString): Integer;
begin Result := 0; end;
function dep_00710238(P0: TObject): Integer;
begin Result := 0; end;
function dep_00828528(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0061EB44.sub_0061EB44(A: TW0061EB44_1; B: Integer);
var L0: Integer; L4: AnsiString; L8: AnsiString; L1: Integer;
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
  A.dep_004294D4(F10, 12);
  A.dep_004294D4(F1C, 12);
  F28 := A.dep_00429E48;
  F2C := A.dep_00429E48;
  A.dep_004294D4(F34, 12);
  A.dep_004294D4(F40, 12);
  A.dep_004294D4(F30, 1);
  L0 := A.dep_0042A020;
  L4 := A.dep_0042AD70;
  L8 := A.dep_0042AD70;
  if (Pointer(dep_004CC5C8) <> nil) and ((dep_004CC5C8 is TC007C3160)) then begin
if L0 > 0 then begin
F4C := dep_00828528(dep_00710238(dep_008FA508), L0);
end else begin
if L8 <> '' then begin
F4C := dep_008FA508.F60.dep_0078F998(L4, L8);
end else begin
F4C := 0;
end;
end;
end else begin
F4C := 0;
end;
  F50 := A.dep_0042AD70;
  L1 := A.dep_0042A020;
  L4 := A.dep_0042AD70;
  L8 := A.dep_0042AD70;
  if (Pointer(dep_004CC5C8) <> nil) and ((dep_004CC5C8 is TC007C3160)) then begin
if L1 > 0 then begin
F54 := dep_00828528(dep_00710238(dep_008FA508), L1);
end else begin
if L8 <> '' then begin
F54 := dep_008FA508.F60.dep_0078F998(L4, L8);
end else begin
F54 := 0;
end;
end;
end else begin
F54 := 0;
end;
  F58 := A.dep_00429E48;
end;
end.
