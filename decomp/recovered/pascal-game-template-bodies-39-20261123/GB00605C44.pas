unit GB00605C44;
interface
type
TV00605C44 = class;
TW00605C44_1 = class;
TW00605C44_2 = class;
TV00605C44 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605C44_2;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function dep_00605D08: TW00605C44_1;
  procedure sub_00605C44(A: Integer);
end;
TW00605C44_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Byte;
end;
TW00605C44_2 = class(TObject)
  function dep_00425DDC: Integer;
end;
implementation
function TV00605C44.dep_00605D08: TW00605C44_1;
begin Result := nil; end;
function TW00605C44_2.dep_00425DDC: Integer;
begin Result := 0; end;
procedure TV00605C44.sub_00605C44(A: Integer);
begin
  if A = F14 then Exit;
  if (Pointer(dep_00605D08) <> nil) and (dep_00605D08.F34 <> 0) then Exit;
  if (A >= 0) and (A < FC.dep_00425DDC) then begin
F14 := A;
end else begin
if A >= 0 then Exit;
F14 := -1;
end;
end;
end.
