unit XPicked;

interface

uses XTypes, OSWGui, OSWPersistentClasses, XSpacePartition, XMath, OSWGeometry;

type
  TXPickedObjects = class(TObject) // @size $14
  public
    FProject: TObject; // @offset $04
    FItems: TPersistentObjectList; // @offset $08
    FQueryItems: TPersistentObjectList; // @offset $0C
    FPickGroups: Boolean; // @offset $10
    FCurrentPlayerOnly: Boolean; // @offset $11
    FPlayableOnly: Boolean; // @offset $12
    FNotifySelection: Boolean; // @offset $13
    function GetPickedObject(Index: Integer): TObject; // @addr $75DF14
    constructor Create(AProject: TObject); virtual; // @addr $75DF3C @slot $00
    destructor Destroy; override; // @addr $75DFA8
    procedure PickObject(Item: TObject); virtual; // @addr $75DFE4 @slot $04
    procedure UnpickObject(Item: TObject); virtual; // @addr $75E054 @slot $08
    function IsObjectPicked(Item: TObject): Boolean; // @addr $75E0B8
    procedure ClearPickedObjects; virtual; // @addr $75E0D0 @slot $0C
    function CountOfPickedObjects: Integer; // @addr $75E0F4
    procedure Reset; // @addr $75E0FC
    procedure ProcessPickedList(Items: TPersistentObjectList; Mode: TXSelectionPickingMode); // @addr $75E104
    procedure PickArea(X1, Z1, X2, Z2: Single; Replace: Boolean); // @addr $75E264
    procedure DestroyPickedObjects; // @addr $75E49C
    function GetSpacePartition: TXSpacePartition; // @addr $75E50C
    procedure PickQuadrangle(Quad: TXQuadrangle; Mode: TXSelectionPickingMode; Owner: TObject); // @addr $75E3C0 @ida "void __userpurge $name(void *Self@<eax>, float *Quad@<edx>, unsigned char Mode@<cl>, void *Owner@<^0>);"
    procedure PickFrustum(X1, Y1, X2, Y2: Integer; Mode: TXSelectionPickingMode; Owner: TObject); // @addr $75E43C
    procedure PickAllGameObjects; // @unbound
    procedure PickSpecialGameObjectsByLast; // @unbound
    procedure PickRay(Start, Finish: TAffineVector; Mode: TXSelectionPickingMode; Owner: TObject); // @unbound
  published
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Objects: TPersistentObjectList read FItems;
    property PickedList: TPersistentObjectList read FQueryItems;
    property PickGroups: Boolean read FPickGroups write FPickGroups;
    property PickGameManagerPlayer: Boolean read FCurrentPlayerOnly write FCurrentPlayerOnly;
    property PickPlayableObject: Boolean read FPlayableOnly write FPlayableOnly;
    property EnableEvent: Boolean read FNotifySelection write FNotifySelection;
  end;

  TXPickedGameObjects = class(TXPickedObjects) // @size $14
  public
    constructor Create(AProject: TObject); override; // @addr $75E52C
    procedure PickObject(Item: TObject); override; // @addr $75E568
    procedure UnpickObject(Item: TObject); override; // @addr $75E67C
    procedure ClearPickedObjects; override; // @addr $75E708
    function GetGuiBaseControl: TOSWBaseGuiControl; // @addr $75E518
    procedure PickGameObject(Item: TObject); // @addr $75E72C
    procedure GetObjectsInPoint(X, Z: Single; List: TPersistentObjectList); // @addr $75E7A4
    procedure UnpickGameObject(Item: TObject); // @addr $75E734
  published
    property GuiBaseControl: TOSWBaseGuiControl read GetGuiBaseControl;
  end;

implementation

uses SysUtils, XMisc, XProject, XGameObject, XDecal, XGroup, XManager;

{ @routine $75DF14 TXPickedObjects_GetPickedObject }
function TXPickedObjects.GetPickedObject(Index: Integer): TObject;
begin
  if (Index >= 0) and (Index < CountOfPickedObjects) then
    Result := FItems.Get(Index)
  else
    Result := nil;
end;
{ @end $75DF14 }

{ @routine $75DF3C TXPickedObjects_Create }
constructor TXPickedObjects.Create(AProject: TObject);
begin
  FProject := AProject;
  FItems := TPersistentObjectList.Create;
  FItems.ReleaseStorageOnClear := False;
  FQueryItems := TPersistentObjectList.Create;
  FQueryItems.ReleaseStorageOnClear := False;
  FPickGroups := False;
  FCurrentPlayerOnly := True;
  FPlayableOnly := True;
  FNotifySelection := False;
end;
{ @end $75DF3C }

{ @routine $75DFA8 TXPickedObjects_Destroy }
destructor TXPickedObjects.Destroy;
begin
  FItems.Destroy;
  FQueryItems.Destroy;
  inherited Destroy;
end;
{ @end $75DFA8 }

{ @routine $75DFE4 TXPickedObjects_PickObject }
procedure TXPickedObjects.PickObject(Item: TObject);
begin
  if not IsObjectPicked(Item) then
  begin
    FItems.Add(Item);
    if Item is TXGameObject then
      TXGameObject(Item).FPicked := True
    else if Item is TXDecal then
      TXDecal(Item).Selected := True
    else if Item is TXGroup then
      TXGroup(Item).SetPicked(True);
  end;
end;
{ @end $75DFE4 }

{ @routine $75E054 TXPickedObjects_UnpickObject }
procedure TXPickedObjects.UnpickObject(Item: TObject);
begin
  if Item <> nil then
  begin
    FItems.Remove(Item);
    if Item is TXGameObject then
      TXGameObject(Item).FPicked := False
    else if Item is TXDecal then
      TXDecal(Item).Selected := False
    else if Item is TXGroup then
      TXGroup(Item).SetPicked(False);
  end;
end;
{ @end $75E054 }

{ @routine $75E0B8 TXPickedObjects_IsObjectPicked }
function TXPickedObjects.IsObjectPicked(Item: TObject): Boolean;
begin
  Result := FItems.IndexOf(Item) >= 0;
end;
{ @end $75E0B8 }

{ @routine $75E0D0 TXPickedObjects_ClearPickedObjects }
procedure TXPickedObjects.ClearPickedObjects;
begin
  while CountOfPickedObjects > 0 do
    UnpickObject(GetPickedObject(0));
end;
{ @end $75E0D0 }

{ @routine $75E0F4 TXPickedObjects_CountOfPickedObjects }
function TXPickedObjects.CountOfPickedObjects: Integer;
begin
  Result := FItems.Count;
end;
{ @end $75E0F4 }

procedure TXPickedObjects.PickAllGameObjects;
var
  Index: Integer;
begin
  if GetSpacePartition <> nil then
  begin
    ClearPickedObjects;
    for Index := GetSpacePartition.GetCount - 1 downto 0 do
      if GetSpacePartition.Get(Index) is TXGameObject then
        PickObject(GetSpacePartition.Get(Index));
  end;
end;

procedure TXPickedObjects.PickSpecialGameObjectsByLast;
var
  Index: Integer;
  BaseName: AnsiString;
begin
  if (CountOfPickedObjects > 0) and (GetSpacePartition <> nil) and
     (GetPickedObject(CountOfPickedObjects - 1) is TXGameObject) then
  begin
    BaseName := TXGameObject(GetPickedObject(CountOfPickedObjects - 1)).GetBaseName;
    ClearPickedObjects;
    for Index := GetSpacePartition.GetCount - 1 downto 0 do
      if (GetSpacePartition.Get(Index) is TXGameObject) and
         (CompareText(TXGameObject(GetSpacePartition.Get(Index)).GetBaseName, BaseName) = 0) then
        PickObject(GetSpacePartition.Get(Index));
  end;
end;

{ @routine $75E0FC TXPickedObjects_Reset }
procedure TXPickedObjects.Reset;
begin
  ClearPickedObjects;
end;
{ @end $75E0FC }

{ @routine $75E104 TXPickedObjects_ProcessPickedList }
procedure TXPickedObjects.ProcessPickedList(Items: TPersistentObjectList; Mode: TXSelectionPickingMode);
var
  Index: Integer;
begin
  case Mode of
    spmClear, spmRunTime:
      begin
        ClearPickedObjects;
        for Index := 0 to Items.Count - 1 do PickObject(Items.Get(Index));
      end;
    spmXor:
      for Index := 0 to Items.Count - 1 do
        if IsObjectPicked(Items.Get(Index)) then
          UnpickObject(Items.Get(Index))
        else
          PickObject(Items.Get(Index));
    spmNot:
      for Index := 0 to Items.Count - 1 do
        if IsObjectPicked(Items.Get(Index)) then UnpickObject(Items.Get(Index));
    spmAdd:
      for Index := 0 to Items.Count - 1 do PickObject(Items.Get(Index));
    spmRemove:
      begin
        if FNotifySelection and (FProject <> nil) then
          TXProject(FProject).FGameManager.ClearSelection;
        for Index := 0 to Items.Count - 1 do UnpickObject(Items.Get(Index));
      end;
  end;
end;
{ @end $75E104 }

{ @routine $75E264 TXPickedObjects_PickArea }
procedure TXPickedObjects.PickArea(X1, Z1, X2, Z2: Single; Replace: Boolean);
var
  Index: Integer;
begin
  if GetSpacePartition <> nil then
  begin
    FQueryItems.Clear;
    if (X1 = X2) and (Z1 = Z2) then
      GetSpacePartition.GetChildrenInPoint(X1, -Z1, FQueryItems)
    else
    begin
      if X1 = X2 then X2 := X1 + 0.1;
      if Z1 = Z2 then Z2 := Z1 + 0.1;
      GetSpacePartition.GetChildrenInArea(X1, -Z1, X2, -Z2, FQueryItems);
    end;
    if Replace then
    begin
      ClearPickedObjects;
      for Index := 0 to FQueryItems.Count - 1 do PickObject(FQueryItems.Get(Index));
    end
    else
      for Index := 0 to FQueryItems.Count - 1 do
        if IsObjectPicked(FQueryItems.Get(Index)) then
          UnpickObject(FQueryItems.Get(Index))
        else
          PickObject(FQueryItems.Get(Index));
  end;
end;
{ @end $75E264 }

{ @routine $75E3C0 TXPickedObjects_PickQuadrangle }
procedure TXPickedObjects.PickQuadrangle(Quad: TXQuadrangle; Mode: TXSelectionPickingMode; Owner: TObject);
begin
  if (GetSpacePartition <> nil) and (Mode <> spmNone) then
  begin
    FQueryItems.Clear;
    if FPickGroups then GetSpacePartition.GetGroupsInQuadrangle(Quad, FQueryItems, Owner)
    else GetSpacePartition.GetChildrenInQuadrangle(Quad, FQueryItems, Owner);
    ProcessPickedList(FQueryItems, Mode);
  end;
end;
{ @end $75E3C0 }

{ @routine $75E43C TXPickedObjects_PickFrustum }
procedure TXPickedObjects.PickFrustum(X1, Y1, X2, Y2: Integer; Mode: TXSelectionPickingMode; Owner: TObject);
begin
  if (GetSpacePartition <> nil) and (Mode <> spmNone) then
  begin
    FQueryItems.Clear;
    GetSpacePartition.GetChildrenInFrustum(X1, Y1, X2, Y2, FQueryItems, Owner);
    ProcessPickedList(FQueryItems, Mode);
  end;
end;
{ @end $75E43C }

procedure TXPickedObjects.PickRay(Start, Finish: TAffineVector; Mode: TXSelectionPickingMode; Owner: TObject);
var
  Index: Integer;
begin
  if (GetSpacePartition <> nil) and (Mode <> spmNone) then
  begin
    FQueryItems.Clear;
    GetSpacePartition.GetPickedObjectsInRay(FQueryItems, Start, Finish);
    if FPickGroups then ExtractGroupsFromGameObjectsList(FQueryItems);
    case Mode of
      spmClear, spmRunTime:
        begin
          ClearPickedObjects;
          for Index := 0 to FQueryItems.Count - 1 do PickObject(FQueryItems.Get(Index));
        end;
      spmXor:
        for Index := 0 to FQueryItems.Count - 1 do
          if not FPickGroups or (FQueryItems.Get(Index) is TXGroup) then
            if IsObjectPicked(FQueryItems.Get(Index)) then UnpickObject(FQueryItems.Get(Index))
            else PickObject(FQueryItems.Get(Index));
      spmNot:
        for Index := 0 to FQueryItems.Count - 1 do
          if (not FPickGroups or (FQueryItems.Get(Index) is TXGroup)) and
             IsObjectPicked(FQueryItems.Get(Index)) then UnpickObject(FQueryItems.Get(Index));
      spmAdd:
        for Index := 0 to FQueryItems.Count - 1 do PickObject(FQueryItems.Get(Index));
      spmRemove:
        for Index := 0 to FQueryItems.Count - 1 do UnpickObject(FQueryItems.Get(Index));
    end;
  end;
end;

{ @routine $75E49C TXPickedObjects_DestroyPickedObjects }
procedure TXPickedObjects.DestroyPickedObjects;
var
  Index: Integer;
begin
  for Index := CountOfPickedObjects - 1 downto 0 do
    if GetPickedObject(Index) is TXGameObject then
      GetPickedObject(Index).Destroy
    else if GetPickedObject(Index) is TXDecal then
      GetPickedObject(Index).Destroy;
end;
{ @end $75E49C }

{ @routine $75E50C TXPickedObjects_GetSpacePartition }
function TXPickedObjects.GetSpacePartition: TXSpacePartition;
begin
  Result := TXProject(FProject).GetSpacePartition;
end;
{ @end $75E50C }

{ @routine $75E518 TXPickedGameObjects_GetGuiBaseControl }
function TXPickedGameObjects.GetGuiBaseControl: TOSWBaseGuiControl;
begin
  if FProject <> nil then Result := TXProject(FProject).GetGuiBaseControl
  else Result := nil;
end;
{ @end $75E518 }

{ @routine $75E52C TXPickedGameObjects_Create }
constructor TXPickedGameObjects.Create(AProject: TObject);
begin
  inherited Create(AProject);
  FPickGroups := True;
end;
{ @end $75E52C }

{ @routine $75E568 TXPickedGameObjects_PickObject }
procedure TXPickedGameObjects.PickObject(Item: TObject);
begin
  if not IsObjectPicked(Item) then
    if Item is TXGameObject then
    begin
      if FCurrentPlayerOnly and
        (TXGameObject(Item).FOwnerPlayer <> TXProject(FProject).FGameManager.Player) then Exit;
      if FPlayableOnly and not TXGameObject(Item).GetPlayableObject then Exit;
      if FPickGroups and (TXGameObject(Item).FGroup <> nil) then
      begin
        if not IsObjectPicked(TXGameObject(Item).FGroup) then
        begin
          TXGroup(TXGameObject(Item).FGroup).SetPicked(True);
          FItems.Add(TXGameObject(Item).FGroup);
        end;
      end
      else
      begin
        FItems.Add(Item);
        TXGameObject(Item).FPicked := True;
      end;
      if FProject <> nil then TXProject(FProject).FGameManager.BuildGUI;
    end
    else if Item is TXGroup then
    begin
      if FCurrentPlayerOnly and
        (TXGroup(Item).Player <> TXProject(FProject).FGameManager.Player) then Exit;
      FItems.Add(Item);
      TXGroup(Item).SetPicked(True);
      if FProject <> nil then TXProject(FProject).FGameManager.BuildGUI;
    end;
end;
{ @end $75E568 }

{ @routine $75E67C TXPickedGameObjects_UnpickObject }
procedure TXPickedGameObjects.UnpickObject(Item: TObject);
begin
  if Item <> nil then
  begin
    FItems.Remove(Item);
    if Item is TXGameObject then
    begin
      if FPickGroups and (TXGameObject(Item).FGroup <> nil) then
        TXGroup(TXGameObject(Item).FGroup).SetPicked(False)
      else
        TXGameObject(Item).FPicked := False;
    end
    else if Item is TXGroup then
      TXGroup(Item).SetPicked(False);
    if not (Item is TXGameObject) and (FProject <> nil) then
      TXProject(FProject).FGameManager.BuildGUI;
  end;
end;
{ @end $75E67C }

{ @routine $75E708 TXPickedGameObjects_ClearPickedObjects }
procedure TXPickedGameObjects.ClearPickedObjects;
begin
  if FNotifySelection and (FProject <> nil) then
    TXProject(FProject).FGameManager.ClearSelection;
  inherited ClearPickedObjects;
end;
{ @end $75E708 }

{ @routine $75E72C TXPickedGameObjects_PickGameObject }
procedure TXPickedGameObjects.PickGameObject(Item: TObject);
begin
  PickObject(Item);
end;
{ @end $75E72C }

{ @routine $75E734 TXPickedGameObjects_UnpickGameObject }
procedure TXPickedGameObjects.UnpickGameObject(Item: TObject);
begin
  if Item <> nil then
  begin
    FItems.Remove(Item);
    if Item is TXGameObject then
      TXGameObject(Item).FPicked := False
    else if Item is TXGroup then
      TXGroup(Item).SetPicked(False);
    if not (Item is TXGameObject) and (FProject <> nil) then
      TXProject(FProject).FGameManager.BuildGUI;
  end;
end;
{ @end $75E734 }

{ @routine $75E7A4 TXPickedGameObjects_GetObjectsInPoint }
procedure TXPickedGameObjects.GetObjectsInPoint(X, Z: Single; List: TPersistentObjectList);
var
  I: Integer;
  Item: TObject;
begin
  if (GetSpacePartition <> nil) and (List <> nil) then
  begin
    GetSpacePartition.GetChildrenInPoint(X, Z, List);
    for I := List.Count - 1 downto 0 do
    begin
      Item := TObject(List.Get(I));
      if not (Item is TXGameObject) then List.Delete(I);
    end;
  end;
end;
{ @end $75E7A4 }

// @unit-initialization $75E83C
// @unit-finalization $75E80C
initialization
finalization
end.
