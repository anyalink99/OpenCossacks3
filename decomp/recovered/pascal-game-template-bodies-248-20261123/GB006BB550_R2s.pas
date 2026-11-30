unit GB006BB550_R2s;
interface
uses Classes;
type
TXSoundItem = class(TCollectionItem) end;
TY = class(TObject)
  F4: Integer;
  F8: TCollection;
end;
function dep_00834E0C(Collection: TCollection; Index: Integer): TCollectionItem;
function sub_006BB550(Index: Integer; B: TY): TXSoundItem; stdcall;
implementation
function dep_00834E0C(Collection: TCollection; Index: Integer): TCollectionItem; begin Result := nil; end;
function sub_006BB550(Index: Integer; B: TY): TXSoundItem; stdcall;
begin
  if B <> nil then Result := TXSoundItem(dep_00834E0C(B.F8, Index)) else Result := nil;
end;
end.
