unit GB00884BD0;
interface
type
TW00884BD0_0 = class;
TV00884BD0 = class;
TW00884BD0_0 = class(TObject)
  function dep_00883220(P0: TObject): Integer;
end;
TV00884BD0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  function dep_00884BC0: TW00884BD0_0;
  procedure sub_00884BD0(A: TW00884BD0_0);
end;
procedure dep_00881AE4(P0: Integer);
implementation
function TW00884BD0_0.dep_00883220(P0: TObject): Integer;
begin Result := 0; end;
function TV00884BD0.dep_00884BC0: TW00884BD0_0;
begin Result := nil; end;
procedure dep_00881AE4(P0: Integer);
begin end;
procedure TV00884BD0.sub_00884BD0(A: TW00884BD0_0);
var T0: Integer;
begin
  if dep_00884BC0 = A then Exit;
  T0 := F10;
  if Pointer(T0) <> nil then begin
dep_00881AE4(T0);
end;
  if A <> nil then begin
F10 := A.dep_00883220(Self);
end else begin
F10 := 0;
end;
end;
end.
