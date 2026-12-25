library Carrier;

uses
  frmAngleCollisionTagCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAngleCollisionTagCollectionForm;
    1: Result := @frmAngleCollisionTagCollection.AngleCollisionTagCollectionForm;
    2: Result := @ReleaseAngleCollisionTagCollectionForm;
    3: Result := @TAngleCollisionTagCollectionForm.UpdateData;
    4: Result := @TAngleCollisionTagCollectionForm.SetAngleCollisionTagCollection;
  end;
end;

exports
  Keep;

begin
end.
