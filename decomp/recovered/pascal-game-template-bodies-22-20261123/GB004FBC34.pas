unit GB004FBC34;
interface
type TD004A9B84 = class(TObject) constructor dep_004A9B84; end; TD004A9B84C = class of TD004A9B84;
type
TV004FBC34 = class;
TV004FBC34 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TD004A9B84;
  F8C: TD004A9B84;
  Pad1: array[0..11] of Byte;
  F9C: TD004A9B84;
  FA0: TD004A9B84;
  procedure dep_004F8DDC;
  procedure sub_004FBC34;
end;
var dep_004A89AC: TD004A9B84C;
implementation
constructor TD004A9B84.dep_004A9B84;
begin end;
procedure TV004FBC34.dep_004F8DDC;
begin end;
procedure TV004FBC34.sub_004FBC34;
begin
  dep_004F8DDC;
  if F88 = nil then begin
F88 := dep_004A89AC.dep_004A9B84;
end;
  if F8C = nil then begin
F8C := dep_004A89AC.dep_004A9B84;
end;
  if F9C = nil then begin
F9C := dep_004A89AC.dep_004A9B84;
end;
  if FA0 <> nil then Exit;
  FA0 := dep_004A89AC.dep_004A9B84;
end;
end.
