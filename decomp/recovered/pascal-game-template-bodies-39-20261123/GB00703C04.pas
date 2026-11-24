unit GB00703C04;
{$G+}
interface
uses GC00703C04;
type TD00703D54 = class(TObject) constructor dep_00703D54(P0: Integer); end; TD00703D54C = class of TD00703D54;
type
TW00703C04_0 = class;
TV00703C04 = class;
TW00703C04_2 = class;
TW00703C04_0 = class(TObject)

end;
TV00703C04 = class(TObject)
  function sub_00703C04: Integer;
end;
TW00703C04_2 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: Integer;
end;
var dep_006F41D8: TD00703D54C;
var dep_0090512C: TW00703C04_0;
procedure dep_00703CFC(P0: TObject; P1: Integer);
implementation
var
  dep_008FA508: TW00703C04_2 absolute GC00703C04.dep_008FA508;
constructor TD00703D54.dep_00703D54(P0: Integer);
begin end;
procedure dep_00703CFC(P0: TObject; P1: Integer);
begin end;
function TV00703C04.sub_00703C04: Integer;
begin
  if Pointer(dep_0090512C) = nil then begin
if (Pointer(dep_008FA508) <> nil) or (Pointer(Self) <> nil) then begin
dep_0090512C := TW00703C04_0(dep_006F41D8.dep_00703D54(0));
if Pointer(Self) <> nil then begin
dep_00703CFC(dep_0090512C, Integer(Self));
end else begin
dep_00703CFC(dep_0090512C, dep_008FA508.F70);
end;
end;
end;
  Result := Integer(dep_0090512C);
end;
end.
