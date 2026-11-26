unit GB0085AF74;
//SYM TX.sub_0085AF74
interface
type
TL = class(TObject)
  function dep_0085A864: Integer;
  function dep_0085A834(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad: array[4..$47] of Byte;
  F48, F4C, F50, F54, F58, F5C: Pointer; F60: TL;
  F64, F68, F6C, F70, F74, F78: Pointer; F7C: TL; F80: Byte;
  function sub_0085AF74(I: Integer): Pointer;
end;
implementation
function TL.dep_0085A864: Integer; begin Result := 0; end;
function TL.dep_0085A834(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_0085AF74(I: Integer): Pointer;
begin
  if F80 = 1 then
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
  else if F80 = 2 then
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
