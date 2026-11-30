unit GB005BAA84_R2;
interface
type
TListItem = class(TObject) end;
TL = class(TObject) F4: Integer; F8: Pointer; FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TX = class(TObject) Pad: array[0..20-5] of Byte; F14: TL;
  function sub_005BAA84(I: Integer): TListItem;
end;
implementation
function TL.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_005BAA84(I: Integer): TListItem;
begin
  if (I >= 0) and (I < F14.FC) then
    Result := TListItem(F14.dep_0089DF30(I))
  else
    Result := nil;
end;
end.
