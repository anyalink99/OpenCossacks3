unit GB00883220;
interface
type TD00881A10 = class(TObject) constructor dep_00881A10(P0: TObject); end; TD00881A10C = class of TD00881A10;
type
TW00883220_0 = class;
TV00883220 = class;
TW00883220_2 = class;
TW00883220_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00883220 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW00883220_2;
  procedure dep_00883DE4(P0: TObject);
  function sub_00883220(A: Integer): Integer;
end;
TW00883220_2 = class(TObject)
  procedure dep_0089E558(P0: TObject);
end;
var dep_008815E0: TD00881A10C;
implementation
constructor TD00881A10.dep_00881A10(P0: TObject);
begin end;
procedure TV00883220.dep_00883DE4(P0: TObject);
begin end;
procedure TW00883220_2.dep_0089E558(P0: TObject);
begin end;
function TV00883220.sub_00883220(A: Integer): Integer;
var L0: TW00883220_0;
begin
  if A <> 0 then begin
L0 := TW00883220_0(dep_008815E0.dep_00881A10(Self));
L0.F8 := A;
F48.dep_0089E558(L0);
dep_00883DE4(L0);
end else begin
L0 := nil;
end;
  Result := Integer(L0);
end;
end.
