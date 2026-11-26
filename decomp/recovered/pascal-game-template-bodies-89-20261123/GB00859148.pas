unit GB00859148;
interface
type
TPArr = array[0..0] of Pointer;
PPArr = ^TPArr;
TL = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function dep_00859118: Integer;
  function sub_00859148: Pointer;
end;
implementation
function TX.dep_00859118: Integer; begin Result := 0; end;
function TX.sub_00859148: Pointer;
var I: Integer;
begin
  I := dep_00859118;
  if (I >= 0) and (I < F4.FC) then Result := F4.F8^[I]
  else Result := nil;
end;
end.
