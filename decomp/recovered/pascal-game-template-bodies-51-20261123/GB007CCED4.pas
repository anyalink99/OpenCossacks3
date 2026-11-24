unit GB007CCED4;
interface
type TMP007CCED4_118 = procedure(P0: Integer) of object;
type
TV007CCED4 = class;
TW007CCED4_1 = class;
TW007CCED4_2 = class;
TW007CCED4_3 = class;
TW007CCED4_4 = class;
TV007CCED4 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CCED4_4;
  Pad1: array[0..75] of Byte;
  F118: TMP007CCED4_118;
  Pad2: array[0..11] of Byte;
  F12C: TW007CCED4_1;
  Pad3: array[0..7] of Byte;
  F138: Integer;
  procedure dep_007CA4F8(P0: Integer);
  procedure sub_007CCED4(A: Integer);
end;
TW007CCED4_1 = class(TObject)
  function dep_004056C0: Integer;
end;
TW007CCED4_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007CCED4_3;
end;
TW007CCED4_3 = class(TObject)
  function dep_00863C3C(P0: TObject): Integer;
end;
TW007CCED4_4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007CCED4_2;
end;
implementation
procedure TV007CCED4.dep_007CA4F8(P0: Integer);
begin end;
function TW007CCED4_1.dep_004056C0: Integer;
begin Result := 0; end;
function TW007CCED4_3.dep_00863C3C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV007CCED4.sub_007CCED4(A: Integer);
begin
  if F12C.dep_004056C0 > 0 then begin
if F138 < 0 then begin
F138 := FC8.F28.F10.dep_00863C3C(F12C);
end;
dep_007CA4F8(F138);
end;
  if not Assigned(F118) then Exit;
  F118(A);
end;
end.
