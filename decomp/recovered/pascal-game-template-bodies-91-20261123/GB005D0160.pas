unit GB005D0160;
interface
type
TS8 = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  Pad1: array[0..$258-$9C-1] of Byte;
  F258: Byte;
  F259: TS8;
  function sub_005D0160: Integer;
end;
implementation
function TX.sub_005D0160: Integer;
begin
  if F258 = 1 then
  begin
    if (2 in F259) and (3 in F259) then begin
      if (0 in F259) and (1 in F259) then Result := F98
      else if 0 in F259 then Result := F90
      else if 1 in F259 then Result := F94
      else Result := F8C;
    end
    else if 2 in F259 then begin
      if (0 in F259) and (1 in F259) then Result := F78
      else if 0 in F259 then Result := F70
      else if 1 in F259 then Result := F74
      else Result := F6C;
    end
    else if 3 in F259 then begin
      if (0 in F259) and (1 in F259) then Result := F88
      else if 0 in F259 then Result := F80
      else if 1 in F259 then Result := F84
      else Result := F7C;
    end
    else begin
      if (0 in F259) and (1 in F259) then Result := F68
      else if 0 in F259 then Result := F60
      else if 1 in F259 then Result := F64
      else Result := F5C;
    end;
  end
  else begin
    if (0 in F259) and (1 in F259) then Result := F58
    else if 0 in F259 then Result := F50
    else if 1 in F259 then Result := F54
    else Result := F4C;
  end;
end;
end.
