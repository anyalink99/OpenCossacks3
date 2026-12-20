unit XPicked;
{$I oc3.inc}

{ Port of the native unit XPicked (0x0075DF14..0x0075E844): the picked (selected) objects of the editor and
  game managers. TXPickedObjects (VMT 0x75DCE8, size 0x14) and TXPickedGameObjects (VMT 0x75DE98).
  Layout from port/decl/XPicked.pas; bodies from this repository's decomp/ recovery carriers, checked against
  the disassembly of decomp/game-g/cossacks.exe. Native 32-bit offsets are given as comments.
  Virtual slots (from VMT +0): 0 Create, 1 Add (Sub_0075DFE4), 2 Remove (Sub_0075E054), 3 Clear (Sub_0075E0D0). }

interface

uses Classes, OSWPersistentClasses, XSpacePartition;

type
  TXPickedObjects = class(TObject)
  public   { PORT: fields read by other units (XManager) }
    FProject: TObject;                           { 04 TXProject }
    FObjects: TPersistentObjectList;             { 08 }
    FPickedList: TPersistentObjectList;          { 0C query results }
    FPickGroups: Boolean;                        { 10 }
    FPickGameManagerPlayer: Boolean;             { 11 }
    FPickPlayableObject: Boolean;                { 12 }
    FEnableEvent: Boolean;                       { 13 }
  public
    constructor Create(AProject: TObject); virtual;                                 { 0x75DF3C }
    destructor Destroy; override;                                                   { 0x75DFA8 }
    procedure Sub_0075DFE4(AObject: TObject); virtual;                              { slot 1 Add }
    procedure Sub_0075E054(AObject: TObject); virtual;                              { slot 2 Remove }
    procedure Sub_0075E0D0; virtual;                                                { slot 3 Clear }
    function Sub_0075DF14(Index: Integer): TObject;                                 { Items }
    function Sub_0075E0B8(AObject: TObject): Boolean;                               { IsPicked }
    function Sub_0075E0F4: Integer;                                                 { Count }
    procedure Sub_0075E0FC;                                                         { Clear (virtual call) }
    procedure Sub_0075E104(AList: TPersistentObjectList; Mode: Byte);               { apply a query result }
    procedure Sub_0075E264(Replace: Boolean; X1, Y1, X2, Y2: Single);               { pick decals in a rectangle }
    procedure Sub_0075E3C0(const Quad: TXSpaceQuad; Mode: Byte; Player: TObject);   { pick actors/groups in a quad }
    procedure Sub_0075E43C(X1, Y1, X2, Y2: Integer; Mode: Byte; Player: Integer);   { pick on screen }
    procedure Sub_0075E49C;                                                         { destroy the picked game objects and decals }
    function GetSpacePartition: TXSpacePartition;                                   { 0x75E50C }
    function Sub_0075E50C: TXSpacePartition; inline;
    procedure Sub_0075E7A4(AList: TPersistentObjectList; X, Y: Single);             { game objects at a point }
    property Count: Integer read Sub_0075E0F4;
    property Items[Index: Integer]: TObject read Sub_0075DF14; default;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
  end;

  TXPickedGameObjects = class(TXPickedObjects)
  public
    constructor Create(AProject: TObject); override;                                { 0x75E52C }
    procedure Sub_0075DFE4(AObject: TObject); override;                             { 0x75E568 }
    procedure Sub_0075E054(AObject: TObject); override;                             { 0x75E67C }
    procedure Sub_0075E0D0; override;                                               { 0x75E708 }
    function GetGuiBaseControl: TObject;                                            { 0x75E518 }
    procedure Sub_0075E72C(AObject: TObject);                                       { Add (virtual call) }
    procedure Sub_0075E734(AObject: TObject);                                       { Remove without the group }
  end;

implementation

uses XProject, XManager, XGameObject, XGroup, XDecal;

const
  cPickEpsilon: Extended = 0.1;                { 0x0075E3B4 }

{ TXPickedObjects }

{ 0x75DF3C }
constructor TXPickedObjects.Create(AProject: TObject);
begin
  FProject := AProject;
  FObjects := TPersistentObjectList.Create;
  FObjects.OwnsItems := False;
  FPickedList := TPersistentObjectList.Create;
  FPickedList.OwnsItems := False;
  FPickGroups := False;
  FPickGameManagerPlayer := True;
  FPickPlayableObject := True;
  FEnableEvent := False;
end;

{ 0x75DFA8 }
destructor TXPickedObjects.Destroy;
begin
  FObjects.Destroy;
  FPickedList.Destroy;
  inherited Destroy;
end;

{ 0x75DF14 }
function TXPickedObjects.Sub_0075DF14(Index: Integer): TObject;
begin
  if (Index >= 0) and (Index < Sub_0075E0F4) then
    Result := FObjects.Sub_0089DF30(Index)
  else
    Result := nil;
end;

{ 0x75DFE4 }
procedure TXPickedObjects.Sub_0075DFE4(AObject: TObject);
begin
  if Sub_0075E0B8(AObject) then Exit;
  FObjects.Sub_0089DD90(AObject);
  if AObject is TXGameObject then
    TXGameObject(AObject).Picked := True
  else if AObject is TXDecal then
    TXDecal(AObject).Selected := True
  else if AObject is TXGroup then
    TXGroup(AObject).SetPicked(True);
end;

{ 0x75E054 }
procedure TXPickedObjects.Sub_0075E054(AObject: TObject);
begin
  if AObject = nil then Exit;
  FObjects.Sub_0089E038(AObject);
  if AObject is TXGameObject then
    TXGameObject(AObject).Picked := False
  else if AObject is TXDecal then
    TXDecal(AObject).Selected := False
  else if AObject is TXGroup then
    TXGroup(AObject).SetPicked(False);
end;

{ 0x75E0B8 }
function TXPickedObjects.Sub_0075E0B8(AObject: TObject): Boolean;
begin
  Result := FObjects.Sub_0089DF38(AObject) >= 0;
end;

{ 0x75E0D0 }
procedure TXPickedObjects.Sub_0075E0D0;
begin
  while Sub_0075E0F4 > 0 do
    Sub_0075E054(Sub_0075DF14(0));
end;

{ 0x75E0F4 }
function TXPickedObjects.Sub_0075E0F4: Integer;
begin
  Result := FObjects.Count;
end;

{ 0x75E0FC }
procedure TXPickedObjects.Sub_0075E0FC;
begin
  Sub_0075E0D0;
end;

{ 0x75E104: Mode 1, 4 replace; 2 toggle; 3 remove; 5 add; 6 remove (with the manager event) }
procedure TXPickedObjects.Sub_0075E104(AList: TPersistentObjectList; Mode: Byte);
var
  I: Integer;
begin
  case Mode of
    1, 4:
      begin
        Sub_0075E0D0;
        for I := 0 to AList.Count - 1 do
          Sub_0075DFE4(AList.Sub_0089DF30(I));
      end;
    2:
      for I := 0 to AList.Count - 1 do
        if Sub_0075E0B8(AList.Sub_0089DF30(I)) then
          Sub_0075E054(AList.Sub_0089DF30(I))
        else
          Sub_0075DFE4(AList.Sub_0089DF30(I));
    3:
      for I := 0 to AList.Count - 1 do
        if Sub_0075E0B8(AList.Sub_0089DF30(I)) then
          Sub_0075E054(AList.Sub_0089DF30(I));
    5:
      for I := 0 to AList.Count - 1 do
        Sub_0075DFE4(AList.Sub_0089DF30(I));
    6:
      begin
        if FEnableEvent and (FProject <> nil) then
          TXProject(FProject).GameManager.Sub_00742674;
        for I := 0 to AList.Count - 1 do
          Sub_0075E054(AList.Sub_0089DF30(I));
      end;
  end;
end;

{ 0x75E264 }
procedure TXPickedObjects.Sub_0075E264(Replace: Boolean; X1, Y1, X2, Y2: Single);
var
  I: Integer;
  SameX: Boolean;
begin
  if GetSpacePartition = nil then Exit;
  FPickedList.Clear;
  SameX := X1 = X2;
  if SameX and (Y1 = Y2) then
    GetSpacePartition.QueryDecalsAt(FPickedList, X1, -Y1)
  else
  begin
    if SameX then
      X2 := cPickEpsilon + X1;
    if Y1 = Y2 then
      Y2 := cPickEpsilon + Y1;
    GetSpacePartition.QueryDecalsRect(FPickedList, X1, -Y1, X2, -Y2);
  end;
  if Replace then
  begin
    Sub_0075E0D0;
    for I := 0 to FPickedList.Count - 1 do
      Sub_0075DFE4(FPickedList.Sub_0089DF30(I));
  end
  else
    for I := 0 to FPickedList.Count - 1 do
      if Sub_0075E0B8(FPickedList.Sub_0089DF30(I)) then
        Sub_0075E054(FPickedList.Sub_0089DF30(I))
      else
        Sub_0075DFE4(FPickedList.Sub_0089DF30(I));
end;

{ 0x75E3C0 }
procedure TXPickedObjects.Sub_0075E3C0(const Quad: TXSpaceQuad; Mode: Byte; Player: TObject);
var
  Q: TXSpaceQuad;
begin
  Q := Quad;
  if GetSpacePartition = nil then Exit;
  if Mode = 0 then Exit;
  FPickedList.Clear;
  if FPickGroups then
    GetSpacePartition.QueryGroupsQuad(Q, FPickedList, Player)
  else
    GetSpacePartition.QueryActorsQuad(Q, FPickedList, Player);
  Sub_0075E104(FPickedList, Mode);
end;

{ 0x75E43C }
procedure TXPickedObjects.Sub_0075E43C(X1, Y1, X2, Y2: Integer; Mode: Byte; Player: Integer);
begin
  if GetSpacePartition = nil then Exit;
  if Mode = 0 then Exit;
  FPickedList.Clear;
  GetSpacePartition.QueryScreenRect(X1, Y1, X2, Y2, FPickedList, Player);
  Sub_0075E104(FPickedList, Mode);
end;

{ 0x75E49C }
procedure TXPickedObjects.Sub_0075E49C;
var
  I: Integer;
begin
  for I := Sub_0075E0F4 - 1 downto 0 do
    if Sub_0075DF14(I) is TXGameObject then
      Sub_0075DF14(I).Destroy
    else if Sub_0075DF14(I) is TXDecal then
      Sub_0075DF14(I).Destroy;
end;

{ 0x75E50C }
function TXPickedObjects.GetSpacePartition: TXSpacePartition;
begin
  Result := TXProject(FProject).GetSpacePartition;
end;

function TXPickedObjects.Sub_0075E50C: TXSpacePartition;
begin
  Result := GetSpacePartition;
end;

{ 0x75E7A4 }
procedure TXPickedObjects.Sub_0075E7A4(AList: TPersistentObjectList; X, Y: Single);
var
  I: Integer;
begin
  if GetSpacePartition = nil then Exit;
  if AList = nil then Exit;
  GetSpacePartition.QueryDecalsAt(AList, X, Y);
  for I := AList.Count - 1 downto 0 do
    if not (AList.Sub_0089DF30(I) is TXGameObject) then
      AList.Sub_0089DE54(I);
end;

{ TXPickedGameObjects }

{ 0x75E52C }
constructor TXPickedGameObjects.Create(AProject: TObject);
begin
  inherited Create(AProject);
  FPickGroups := True;
end;

{ 0x75E518 }
function TXPickedGameObjects.GetGuiBaseControl: TObject;
begin
  if FProject <> nil then
    Result := TObject(TXProject(FProject).GetGuiBaseControl)
  else
    Result := nil;
end;

{ 0x75E568 }
procedure TXPickedGameObjects.Sub_0075DFE4(AObject: TObject);
var
  O: TXGameObject;
begin
  if Sub_0075E0B8(AObject) then Exit;
  if AObject is TXGameObject then
  begin
    O := TXGameObject(AObject);
    if FPickGameManagerPlayer and (O.OwnerPlayer <> TXProject(FProject).GameManager.FPlayer) then Exit;
    if FPickPlayableObject and not O.Sub_007C7EAC then Exit;
    if FPickGroups and (O.Group <> nil) then
    begin
      if not Sub_0075E0B8(TObject(O.Group)) then
      begin
        TXGroup(O.Group).SetPicked(True);
        FObjects.Sub_0089DD90(TObject(O.Group));
      end;
    end
    else
    begin
      FObjects.Sub_0089DD90(O);
      O.Picked := True;
    end;
    if FProject <> nil then
      TXProject(FProject).GameManager.Sub_00741C90;
  end
  else if AObject is TXGroup then
  begin
    if FPickGameManagerPlayer and (TXGroup(AObject).GetPlayer <> TXProject(FProject).GameManager.FPlayer) then Exit;
    FObjects.Sub_0089DD90(AObject);
    TXGroup(AObject).SetPicked(True);
    if FProject <> nil then
      TXProject(FProject).GameManager.Sub_00741C90;
  end;
end;

{ 0x75E67C }
procedure TXPickedGameObjects.Sub_0075E054(AObject: TObject);
begin
  if AObject = nil then Exit;
  FObjects.Sub_0089E038(AObject);
  if AObject is TXGameObject then
  begin
    if FPickGroups and (TXGameObject(AObject).Group <> nil) then
      TXGroup(TXGameObject(AObject).Group).SetPicked(False)
    else
      TXGameObject(AObject).Picked := False;
  end
  else if AObject is TXGroup then
    TXGroup(AObject).SetPicked(False);
  if not (AObject is TXGameObject) and (FProject <> nil) then
    TXProject(FProject).GameManager.Sub_00741C90;
end;

{ 0x75E708 }
procedure TXPickedGameObjects.Sub_0075E0D0;
begin
  if FEnableEvent and (FProject <> nil) then
    TXProject(FProject).GameManager.Sub_00742674;
  inherited Sub_0075E0D0;
end;

{ 0x75E72C }
procedure TXPickedGameObjects.Sub_0075E72C(AObject: TObject);
begin
  Sub_0075DFE4(AObject);
end;

{ 0x75E734 }
procedure TXPickedGameObjects.Sub_0075E734(AObject: TObject);
begin
  if AObject = nil then Exit;
  FObjects.Sub_0089E038(AObject);
  if AObject is TXGameObject then
    TXGameObject(AObject).Picked := False
  else if AObject is TXGroup then
    TXGroup(AObject).SetPicked(False);
  if not (AObject is TXGameObject) and (FProject <> nil) then
    TXProject(FProject).GameManager.Sub_00741C90;
end;

end.
