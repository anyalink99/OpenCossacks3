unit GB0055B6C4;
interface
type
TQ = class(TObject)
  procedure dep_0089E1B4;
end;
TR = class(TObject)
  procedure dep_0089E038(O: TObject);
end;
TH = class(TObject)
  F4: TR;
end;
TXMeshObjectsData = class(TObject)
  F4: TQ;
  F8: TQ;
  FC: Integer;
  F10: TH;
  F14: Integer;
  F18: TObject;
  F1C: TObject;
  F20: TObject;
  F24: TObject;
  destructor Destroy; override;
end;
implementation
procedure TQ.dep_0089E1B4; begin end;
procedure TR.dep_0089E038(O: TObject); begin end;
destructor TXMeshObjectsData.Destroy;
var L: TH;
begin
  L := F10;
  F10 := nil;
  if L <> nil then L.F4.dep_0089E038(Self);
  F4.dep_0089E1B4;
  F8.dep_0089E1B4;
  F18.Free;
  F1C.Free;
  F20.Free;
  F24.Free;
  inherited Destroy;
end;
end.