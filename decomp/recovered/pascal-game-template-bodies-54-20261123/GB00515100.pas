unit GB00515100;
interface
type
TW00515100_0 = class;
TV00515100 = class;
TW00515100_0 = class(TObject)
  function dep_0042A020: Integer;
  function dep_00429E04: Single;
  function dep_0042AD70: AnsiString;
  function dep_0042955C: Integer;
end;
TV00515100 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..10] of Byte;
  F18: Integer;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: AnsiString;
  F38: Integer;
  F3C: AnsiString;
  F40: Byte;
  Pad2: array[0..2] of Byte;
  F44: Integer;
  procedure sub_00515100(A: TW00515100_0; B: Integer);
end;
const dep_005151E4: Byte = 7;
implementation
function TW00515100_0.dep_0042A020: Integer;
begin Result := 0; end;
function TW00515100_0.dep_00429E04: Single;
begin Result := 0; end;
function TW00515100_0.dep_0042AD70: AnsiString;
begin Result := ''; end;
function TW00515100_0.dep_0042955C: Integer;
begin Result := 0; end;
procedure TV00515100.sub_00515100(A: TW00515100_0; B: Integer);
begin
  A.dep_0042A020;
  F18 := A.dep_0042A020;
  F1C := A.dep_00429E04;
  F20 := A.dep_00429E04;
  F24 := A.dep_00429E04;
  F28 := A.dep_00429E04;
  F2C := A.dep_00429E04;
  F30 := A.dep_00429E04;
  F34 := A.dep_0042AD70;
  F38 := 0;
  F3C := A.dep_0042AD70;
  F40 := dep_005151E4;
  F44 := A.dep_0042A020;
  FC := A.dep_0042955C;
end;
end.
