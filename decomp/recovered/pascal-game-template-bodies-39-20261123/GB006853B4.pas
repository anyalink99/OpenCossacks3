unit GB006853B4;
interface
type
TW006853B4_0 = class;
TW006853B4_1 = class;
TW006853B4_2 = class;
TW006853B4_3 = class;
TW006853B4_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  function dep_00736B08: TW006853B4_3;
end;
TW006853B4_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006853B4_0;
end;
TW006853B4_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006853B4_1;
end;
TW006853B4_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
end;
TV006853B4 = class(TObject) function sub_006853B4: Boolean; end;
function dep_00705944: TW006853B4_2;
implementation
function TW006853B4_0.dep_00736B08: TW006853B4_3;
begin Result := nil; end;
function dep_00705944: TW006853B4_2;
begin Result := nil; end;
function TV006853B4.sub_006853B4: Boolean;
begin
  if (dep_00705944.F4C.F6C.F1C = 0) or (dep_00705944.F4C.F6C.dep_00736B08.FC = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
