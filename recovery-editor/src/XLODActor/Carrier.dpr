library Carrier;

uses
  XLODActor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXLODActorItem;
    1: Result := TXLODActorCollection;
    2: Result := TXLODActor;
    3: Result := @TXLODActorCollection.LoadFromStruct;
    4: Result := @TXLODActorCollection.RemoveLOD;
    5: Result := @TXLODActorCollection.RebuildLODListIndex;
    6: Result := @TXLODActorCollection.SetImpostored;
    7: Result := @TXLODActor.RemoveActor;
    8: Result := @TXLODActor.RebuildActorListIndex;
    9: Result := @TXLODActor.RemoveLOD;
  end;
end;

exports
  Keep;

begin
end.
