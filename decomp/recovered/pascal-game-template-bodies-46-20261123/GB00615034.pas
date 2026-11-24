unit GB00615034;
interface
type
TV00615034 = class;
TW00615034_1 = class;
TV00615034 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Byte;
  F29: Byte;
  Pad3: array[0..1] of Byte;
  F2C: Integer;
  procedure dep_004CC5B4(P0: TObject);
  procedure dep_00615270(const P0: AnsiString);
  procedure dep_0061535C;
  procedure sub_00615034(A: TW00615034_1; B: Integer);
end;
TW00615034_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_0042955C: Integer;
  procedure dep_004294D4(var P0; P1: Integer);
end;
implementation
procedure TV00615034.dep_004CC5B4(P0: TObject);
begin end;
procedure TV00615034.dep_00615270(const P0: AnsiString);
begin end;
procedure TV00615034.dep_0061535C;
begin end;
function TW00615034_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW00615034_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
function TW00615034_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TW00615034_1.dep_004294D4(var P0; P1: Integer);
begin end;
procedure TV00615034.sub_00615034(A: TW00615034_1; B: Integer);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  dep_00615270(A.dep_0042AD70);
  F10 := A.dep_0042A020;
  FC := A.dep_0042955C;
  FD := A.dep_0042955C;
  F28 := A.dep_0042955C;
  F29 := A.dep_0042955C;
  A.dep_004294D4(F2C, 12);
  dep_0061535C;
end;
end.
