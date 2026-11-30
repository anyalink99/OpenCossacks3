unit GK006148CCa;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TL;
  function sub_006148CC(I: Integer): TItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TX.sub_006148CC(I: Integer): TItem;
begin
    if (I >= 0) and (I < F10.FC) then Result := TItem(F10.dep_0089DF30(I)) else Result := nil;
end;
end.
