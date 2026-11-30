unit M100592AE0a;
interface
type
TItem = class(TObject) end;
TL = class(TObject) Pad: array[4..$B] of Byte; FC: Integer;
  function dep_0089DF30(I: Integer): TObject; end;
TOb = class(TObject) Pad: array[4..$43] of Byte; F44: TL; end;
TX = class(TObject)
  F4: TOb;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  function dep_00592A6C: TObject;
  function sub_00592AE0: TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TX.dep_00592A6C: TObject; begin Result := nil; end;
function TX.sub_00592AE0: TItem;
var I: Integer;
begin
  if F4 <> nil then begin
    I := F14;
    if (I >= 0) and (I < F4.F44.FC) then
      Result := TItem(F4.F44.dep_0089DF30(I))
    else
      Result := nil;
  end else
    Result := nil;
end;
end.
