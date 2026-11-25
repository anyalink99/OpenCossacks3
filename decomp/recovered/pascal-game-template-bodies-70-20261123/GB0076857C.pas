unit GB0076857C;
interface
type
TW0076857C_0 = class;
TW0076857C_1 = class;
TW0076857C_2 = class;
TV0076857C = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: TW0076857C_2;
  function dep_007684F8(R: TW0076857C_1): Boolean;
  function dep_0076805C(I: Integer): Boolean;
  procedure dep_007684C4(A: TW0076857C_0);
  function dep_00767FF8(A: TW0076857C_0; P: Boolean): Boolean;
  procedure dep_00768490(A: TW0076857C_0);
  procedure sub_0076857C(A: TW0076857C_0; Flag: Boolean);
end;
TW0076857C_0 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW0076857C_1;
end;
TW0076857C_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TW0076857C_2 = class(TObject)
  function dep_0089DF38(P: TW0076857C_0): Integer;
end;
function dep_00766CC0(P0, P1, P2, P3, P4, P5: Integer): Boolean;
implementation
function dep_00766CC0(P0, P1, P2, P3, P4, P5: Integer): Boolean;
begin Result := False; end;
function TW0076857C_2.dep_0089DF38(P: TW0076857C_0): Integer;
begin Result := 0; end;
function TV0076857C.dep_007684F8(R: TW0076857C_1): Boolean;
begin Result := False; end;
function TV0076857C.dep_0076805C(I: Integer): Boolean;
begin Result := False; end;
procedure TV0076857C.dep_007684C4(A: TW0076857C_0);
begin end;
function TV0076857C.dep_00767FF8(A: TW0076857C_0; P: Boolean): Boolean;
begin Result := False; end;
procedure TV0076857C.dep_00768490(A: TW0076857C_0);
begin end;
procedure TV0076857C.sub_0076857C(A: TW0076857C_0; Flag: Boolean);
var R: TW0076857C_1; Hit, B: Boolean; I: Integer;
begin
  R := A.F98;
  B := dep_007684F8(R);
  Hit := dep_00766CC0(R.F18, R.F1C, F24, F28, F2C, F30) or
         dep_00766CC0(R.F20, R.F1C, F24, F28, F2C, F30) or
         dep_00766CC0(R.F20, R.F24, F24, F28, F2C, F30) or
         dep_00766CC0(R.F18, R.F24, F24, F28, F2C, F30);
  I := F34.dep_0089DF38(A);
  if I >= 0 then begin
    if (not Hit or not B) and dep_0076805C(I) and Flag then
      dep_007684C4(A);
  end else if B and Hit and dep_00767FF8(A, False) and Flag then
    dep_00768490(A);
end;
end.
