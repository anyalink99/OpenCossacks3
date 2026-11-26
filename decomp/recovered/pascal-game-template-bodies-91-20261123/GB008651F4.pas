unit GB008651F4;
interface
type
TC = class(TObject)
  function dep_00866D60: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TC;
end;
TX = class(TObject)
  F4: TB;
  Pad0: array[0..$2C-9] of Byte;
  F2C: Pointer;
  function dep_008651E0(I: Integer): Integer;
  function sub_008651F4: Integer;
end;
implementation
function TC.dep_00866D60: Integer; begin Result := 0; end;
function TX.dep_008651E0(I: Integer): Integer; begin Result := 0; end;
function TX.sub_008651F4: Integer;
var I: Integer;
begin
  if (F2C <> nil) and (F4 <> nil) and (F4.F1C <> nil) then begin
    I := F4.F1C.dep_00866D60;
    if I <> -1 then
      Result := dep_008651E0(I)
    else begin
      Result := -1;
      Exit;
    end;
  end else
    Result := -1;
end;
end.
