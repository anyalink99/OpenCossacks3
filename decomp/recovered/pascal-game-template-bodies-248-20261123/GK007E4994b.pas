unit GK007E4994b;
interface
type
TItem = class(TObject) end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TL;
  function sub_007E4994(I: Integer): TItem;
end;
implementation
function TL.dep_00424D50(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_007E4994(I: Integer): TItem;
begin
    if (I > -1) and (I < F28.F8) then Result := TItem(F28.dep_00424D50(I)) else Result := nil;
end;
end.
