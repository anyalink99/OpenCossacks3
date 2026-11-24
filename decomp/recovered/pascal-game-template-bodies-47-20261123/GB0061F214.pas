unit GB0061F214;
interface
type
TV0061F214 = class;
TW0061F214_1 = class;
TV0061F214 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Integer;
  Pad1: array[0..7] of Byte;
  F28: Boolean;
  Pad2: array[0..2] of Byte;
  F2C: Single;
  F30: Single;
  F34: Integer;
  Pad3: array[0..7] of Byte;
  F40: Integer;
  Pad4: array[0..7] of Byte;
  F4C: Boolean;
  Pad5: array[0..2] of Byte;
  F50: Integer;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_0061F214(A: TW0061F214_1);
end;
TW0061F214_1 = class(TObject)
  function dep_0042A020: Integer;
  function dep_00429E48: Single;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_0042955C: Boolean;
end;
implementation
procedure TV0061F214.dep_004CC5B4(P0: TObject);
begin end;
function TW0061F214_1.dep_0042A020: Integer;
begin Result := 0; end;
function TW0061F214_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TW0061F214_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW0061F214_1.dep_0042955C: Boolean;
begin Result := False; end;
procedure TV0061F214.sub_0061F214(A: TW0061F214_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
  F10 := A.dep_00429E48;
  F14 := A.dep_00429E48;
  F18 := A.dep_00429E48;
  A.dep_004294D4(F1C, 12);
  F28 := A.dep_0042955C;
  F2C := A.dep_00429E48;
  F30 := A.dep_00429E48;
  A.dep_004294D4(F34, 12);
  A.dep_004294D4(F40, 12);
  F4C := A.dep_0042955C;
  F50 := A.dep_0042A020;
end;
end.
