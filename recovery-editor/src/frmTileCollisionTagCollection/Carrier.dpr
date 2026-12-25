library Carrier;

uses
  frmTileCollisionTagCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TTileCollisionTagCollectionForm;
    1: Result := @frmTileCollisionTagCollection.TileCollisionTagCollectionForm;
    2: Result := @ReleaseTileCollisionTagCollectionForm;
    3: Result := @TTileCollisionTagCollectionForm.UpdateData;
    4: Result := @TTileCollisionTagCollectionForm.SetTileCollisionTagCollection;
    5: Result := @TTileCollisionTagCollectionForm.SetTileBlockLibrary;
  end;
end;

exports
  Keep;

begin
end.
