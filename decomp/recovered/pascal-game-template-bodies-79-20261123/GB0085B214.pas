unit GB0085B214;
interface
type
TL = class(TObject)
  function dep_0085A864: Integer;
  function dep_0085A834(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: TObject;
  F4C: TObject;
  F50: TObject;
  F54: TObject;
  F58: TObject;
  F5C: TObject;
  F60: TL;
  F64: TObject;
  F68: TObject;
  F6C: TObject;
  F70: TObject;
  F74: TObject;
  F78: TObject;
  F7C: TL;
  function sub_0085B214(I: Integer; K: Byte): TObject;
end;
implementation
function TL.dep_0085A864: Integer; begin Result := 0; end;
function TL.dep_0085A834(I: Integer): TObject; begin Result := nil; end;
function TX.sub_0085B214(I: Integer; K: Byte): TObject;
begin
  if K = 1 then
  begin
    if (I >= 0) and (I < F60.dep_0085A864) then Result := F60.dep_0085A834(I)
    else if I = -1 then Result := F4C
    else if I = -7 then Result := F50
    else if I = -3 then Result := F48
    else if I = -4 then Result := F54
    else if I = -5 then Result := F58
    else if I = -6 then Result := F5C
    else Result := nil;
  end
  else if K = 2 then
  begin
    if (I >= 0) and (I < F7C.dep_0085A864) then Result := F7C.dep_0085A834(I)
    else if I = -1 then Result := F68
    else if I = -7 then Result := F6C
    else if I = -3 then Result := F64
    else if I = -4 then Result := F70
    else if I = -5 then Result := F74
    else if I = -6 then Result := F78
    else Result := nil;
  end
  else Result := nil;
end;
end.
