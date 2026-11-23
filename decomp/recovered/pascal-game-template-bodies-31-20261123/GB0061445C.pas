unit GB0061445C;
interface
type
TV0061445C = class;
TW0061445C_1 = class;
TV0061445C = class(TObject)
  F4: Integer;
  Pad0: array[0..19] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  procedure sub_0061445C(A: TW0061445C_1);
end;
TW0061445C_1 = class(TObject)
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_00429E48: Single;
end;
implementation
procedure TW0061445C_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW0061445C_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TV0061445C.sub_0061445C(A: TW0061445C_1);
begin
  A.dep_004294D4(F4, 12);
  F1C := A.dep_00429E48;
  F20 := A.dep_00429E48;
  F24 := A.dep_00429E48;
end;
end.
