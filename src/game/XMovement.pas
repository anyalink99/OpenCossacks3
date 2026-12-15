unit XMovement;

interface

uses OSWPersistentClasses, OSWGeometry;

procedure SetObjectsTargetPosition(Items: TPersistentObjectList; const Position: TAffineVector); // @addr $5F2A70
function GetObjectsCentralPosition(Items: TPersistentObjectList): TAffineVector; // @addr $5F2C64 @ida "void __usercall $name(void *Items@<eax>, TAffineVector *Result@<edx>);"

implementation

uses XGroup, XGameObject;

{ @routine $5F2A70 SetObjectsTargetPosition }
procedure SetObjectsTargetPosition(Items: TPersistentObjectList; const Position: TAffineVector);
var
  GroupCount, UnitCount, I: Integer;
  UnitCenter, GroupCenter: TAffineVector;
  Item: TObject;
begin
  if (Items <> nil) and (Items.Count > 0) then
  begin
    GroupCount := 0;
    UnitCount := 0;
    SetVector(GroupCenter, NullVector);
    SetVector(UnitCenter, NullVector);
    for I := 0 to Items.Count - 1 do
    begin
      Item := Items.Get(I);
      if Item is TXGroup then
      begin
        Inc(GroupCount);
        TXGroup(Item).CalcCentralPosition;
        GroupCenter := VectorAdd(TXGroup(Item).Position, GroupCenter);
      end
      else if Item is TXGameObject then
      begin
        Inc(UnitCount);
        UnitCenter := VectorAdd(TXGameObject(Item).FPosition.AsAffineVector, UnitCenter);
      end;
    end;
    if GroupCount > 0 then ScaleVector(GroupCenter, 1 / GroupCount);
    if UnitCount > 0 then ScaleVector(UnitCenter, 1 / UnitCount);
    for I := 0 to Items.Count - 1 do
    begin
      Item := Items.Get(I);
      if Item is TXGroup then
      begin
        TXGroup(Item).FStateTargetPosition.AsAffineVector :=
          VectorAdd(Position, VectorSubtract(TXGroup(Item).Position, GroupCenter));
      end
      else if Item is TXGameObject then
      begin
        TXGameObject(Item).SetStateTargetPosition(
          VectorAdd(Position, VectorSubtract(TXGameObject(Item).FPosition.AsAffineVector, UnitCenter)));
      end;
    end;
  end;
end;
{ @end $5F2A70 }

{ @routine $5F2C64 GetObjectsCentralPosition }
function GetObjectsCentralPosition(Items: TPersistentObjectList): TAffineVector;
var
  I: Integer;
  Item: TObject;
begin
  SetVector(Result, NullVector);
  if Items <> nil then
  begin
    for I := 0 to Items.Count - 1 do
    begin
      Item := Items.Get(I);
      if Item is TXGroup then
      begin
        TXGroup(Item).CalcCentralPosition;
        Result := VectorAdd(TXGroup(Item).Position, Result);
      end
      else if Item is TXGameObject then
        Result := VectorAdd(TXGameObject(Item).FPosition.AsAffineVector, Result);
    end;
    if Items.Count > 0 then ScaleVector(Result, 1 / Items.Count);
  end;
end;
{ @end $5F2C64 }

// @unit-initialization $5F2D8C
// @unit-finalization $5F2D5C
initialization
finalization
end.
