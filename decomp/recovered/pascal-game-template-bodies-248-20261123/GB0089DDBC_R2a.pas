unit GB0089DDBC_R2a;
interface
type
TPointerObjectList = array[0..MaxInt shr 4] of TObject;
PPointerObjectList = ^TPointerObjectList;
TPersistentObjectList = class(TObject)
  FIntf: Pointer;
  FList: PPointerObjectList;
  FCount: Integer;
  FCapacity: Integer;
  procedure dep_0089E0C8(NewCapacity: Integer);
  procedure AddNils(nbVals: Cardinal);
  property Count: Integer read FCount;
  property Capacity: Integer read FCapacity write dep_0089E0C8;
end;
implementation
procedure TPersistentObjectList.dep_0089E0C8(NewCapacity: Integer); begin end;
procedure TPersistentObjectList.AddNils(nbVals: Cardinal);
begin
  if Integer(nbVals) + Count > Capacity then
    Capacity := Integer(nbVals) + Count;
  FillChar(FList[FCount], Integer(nbVals) * SizeOf(TObject), 0);
  FCount := FCount + Integer(nbVals);
end;
end.
