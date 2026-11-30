unit GB006BB510_R2s;
interface
uses Classes;
type
TXSoundItem = class(TCollectionItem) end;
TXSoundCollection = class(TCollection)
  function dep_00834F70(Name: string): TCollectionItem;
end;
TY = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TXSoundCollection;
end;
function sub_006BB510(A, B, C: Integer; X: TY; const Name: string): TXSoundItem;
implementation
function TXSoundCollection.dep_00834F70(Name: string): TCollectionItem; begin Result := nil; end;
function sub_006BB510(A, B, C: Integer; X: TY; const Name: string): TXSoundItem;
begin
  if X <> nil then Result := TXSoundItem(X.F8.dep_00834F70(Name))
  else Result := nil;
end;
end.
