unit GB00835F0C;
interface
type
TW00835F0C_0 = class;
TV00835F0C = class;
TW00835F0C_0 = class(TObject)
  F4: Integer;
end;
TV00835F0C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..27] of Byte;
  F28: TW00835F0C_0;
  procedure dep_00835DCC;
  procedure sub_00835F0C(A: TW00835F0C_0);
end;
implementation
procedure TV00835F0C.dep_00835DCC;
begin end;
procedure TV00835F0C.sub_00835F0C(A: TW00835F0C_0);
begin
  if F28 = A then Exit;
  if (A <> nil) and (A.F4 <> F8) then Exit;
  F28 := A;
  dep_00835DCC;
end;
end.
