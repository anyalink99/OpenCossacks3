unit GB0087C144;
interface
type
TEv = procedure(Sender: TObject) of object;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  Pad19: array[0..$C0-$19-1] of Byte;
  FC0: Boolean;
  FC1: Boolean;
  PadC2: array[0..$E4-$C2-1] of Byte;
  FE4: Boolean;
  FE5: Boolean;
  PadE6: array[0..$120-$E6-1] of Byte;
  F120: TEv;
  function sub_0087C144(const Name: AnsiString): Boolean;
end;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0087C144(const Name: AnsiString): Boolean;
begin
  if dep_0040BE30(Name, 'Actived') then Result := F18
  else if dep_0040BE30(Name, 'Bounding') then Result := FC0
  else if dep_0040BE30(Name, 'Relative') then Result := FC1
  else if dep_0040BE30(Name, 'ZWrite') then Result := FE4
  else if dep_0040BE30(Name, 'ZTest') then Result := FE5
  else if dep_0040BE30(Name, 'OnCalcFloor') then Result := Assigned(F120);
end;
end.