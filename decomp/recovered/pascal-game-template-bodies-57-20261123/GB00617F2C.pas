unit GB00617F2C;
interface
type
TV00617F2C = class;
TW00617F2C_1 = class;
TW00617F2C_2 = class;
TV00617F2C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TW00617F2C_2;
  Pad2: array[0..3] of Byte;
  F28: Double;
  procedure dep_004CC5B4(P0: TObject);
  procedure dep_00617FFC(const P0: AnsiString);
  procedure sub_00617F2C(A: TW00617F2C_1; B: Integer);
end;
TW00617F2C_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_00429E48: Single;
  function dep_0042955C: Integer;
end;
TW00617F2C_2 = class(TObject)
  procedure dep_006172E8(P0: TObject);
end;
implementation
procedure TV00617F2C.dep_004CC5B4(P0: TObject);
begin end;
procedure TV00617F2C.dep_00617FFC(const P0: AnsiString);
begin end;
function TW00617F2C_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW00617F2C_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
function TW00617F2C_1.dep_00429E48: Single;
begin Result := 0; end;
function TW00617F2C_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TW00617F2C_2.dep_006172E8(P0: TObject);
begin end;
procedure TV00617F2C.sub_00617F2C(A: TW00617F2C_1; B: Integer);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  F10 := A.dep_0042A020;
  dep_00617FFC(A.dep_0042AD70);
  F14 := A.dep_0042A020;
  F18 := A.dep_00429E48;
  F1C := A.dep_0042955C;
  F28 := A.dep_00429E48;
  F20.dep_006172E8(A);
end;
end.
