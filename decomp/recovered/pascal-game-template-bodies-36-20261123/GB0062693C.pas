unit GB0062693C;
interface
type
TV0062693C = class;
TW0062693C_1 = class;
TV0062693C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..7] of Byte;
  F18: Integer;
  Pad2: array[0..7] of Byte;
  F24: Single;
  F28: Single;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_0062693C(A: TW0062693C_1);
end;
TW0062693C_1 = class(TObject)
  procedure dep_0042A020;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_00429E48: Single;
end;
implementation
procedure TV0062693C.dep_004CC5B4(P0: TObject);
begin end;
procedure TW0062693C_1.dep_0042A020;
begin end;
procedure TW0062693C_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW0062693C_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TV0062693C.sub_0062693C(A: TW0062693C_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  A.dep_004294D4(FC, 12);
  A.dep_004294D4(F18, 12);
  F24 := A.dep_00429E48;
  F28 := A.dep_00429E48;
end;
end.
