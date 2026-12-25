unit XPicked;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWGeometry, OSWPersistentClasses, OSWGui, XTypes, XSpacePartition, OSWVectorTypes;

type
  TXPickedObjects = class;
  TXPickedGameObjects = class;

  { InstanceSize 20 }
  TXPickedObjects = class(TObject)
  public
    FProject: TComponent; // +4
    FObjects: TPersistentObjectList; // +8
    FPickedList: TPersistentObjectList; // +C
    FPickGroups: Boolean; // +10
    FPickGameManagerPlayer: Boolean; // +11
    FPickPlayableObject: Boolean; // +12
    FEnableEvent: Boolean; // +13
    procedure VirtualSlot0; virtual; // @008CE484 ?
    procedure PickObject(AObject: TObject); virtual; // @008CE52C
    procedure UnPickObject(AObject: TObject); virtual; // @008CE59C
    procedure ClearPickedObjects; virtual; // @008CE618
    destructor Destroy; override; // @008CE4F0
    function GetPickedObject(Index: Integer): TObject; // @008CE45C
    function IsObjectPicked(AObject: TObject): Boolean; // @008CE600
    function CountOfPickedObjects: Integer; // @008CE63C
    procedure PickAllGameObjects; // @008CE644
    procedure PickSpecialGameObjectsByLast; // @008CE6AC
    procedure ProcessPickedList(AList: TPersistentObjectList; Mode: TXSelectionPickingMode); // @008CE7CC
    procedure PickArea(P0, X1, Y1, X2: Single; P4: Boolean); // @008CE92C
    procedure PickQuadrangle(const Quad: TXQuadrangle; Mode: TXSelectionPickingMode; Player: TObject); // @008CEA88
    procedure PickFrustum(X1, Y1, X2, Y2: Integer; Mode: TXSelectionPickingMode; Player: TObject); // @008CEB04
    procedure DestroyPickedObjects; // @008CEB64
    function GetSpacePartition: TXSpacePartition; // @008CEBD4
    property PickedObject[Index: Integer]: TObject read GetPickedObject; // ?
    property SpacePartition: TXSpacePartition read GetSpacePartition; // ?
    property Count: Integer read CountOfPickedObjects;
    property EnableEvent: Boolean read FEnableEvent write FEnableEvent; // ?
    property Objects: TPersistentObjectList read FObjects write FObjects; // ?
    property PickedList: TPersistentObjectList read FPickedList write FPickedList; // ?
    property PickGameManagerPlayer: Boolean read FPickGameManagerPlayer write FPickGameManagerPlayer; // ?
    property PickGroups: Boolean read FPickGroups write FPickGroups; // ?
    property PickPlayableObject: Boolean read FPickPlayableObject write FPickPlayableObject; // ?
    property Project: TComponent read FProject write FProject; // ?
  end;

  { InstanceSize 20 }
  TXPickedGameObjects = class(TXPickedObjects)
  public
    procedure VirtualSlot0; override; // @008CEBF4 ?
    procedure PickObject(AObject: TObject); override; // @008CEC30
    procedure UnPickObject(AObject: TObject); override; // @008CED44
    procedure ClearPickedObjects; override; // @008CEDD0
    function GetGuiBaseControl: TOSWBaseGuiControl; // @008CEBE0
    procedure UnPickGameObject(AObject: TObject); // @008CEDFC
    procedure GetObjectSinPoint(AList, Value: Single; AValue: TPersistentObjectList); // @008CEE6C
    property GuiBaseControl: TOSWBaseGuiControl read GetGuiBaseControl; // ?
  end;


implementation

uses
  XGameObject;


function TXPickedObjects.GetPickedObject(Index: Integer): TObject; {@008CE45C}
begin
end;

procedure TXPickedObjects.VirtualSlot0; {@008CE484}
begin
end;

destructor TXPickedObjects.Destroy; {@008CE4F0}
begin
end;

procedure TXPickedObjects.PickObject(AObject: TObject); {@008CE52C}
begin
end;

procedure TXPickedObjects.UnPickObject(AObject: TObject); {@008CE59C}
begin
end;

function TXPickedObjects.IsObjectPicked(AObject: TObject): Boolean; {@008CE600}
begin
end;

procedure TXPickedObjects.ClearPickedObjects; {@008CE618}
begin
end;

function TXPickedObjects.CountOfPickedObjects: Integer; {@008CE63C}
begin
end;

procedure TXPickedObjects.PickAllGameObjects;
var
  I: Integer;
begin
  if GetSpacePartition <> nil then
  begin
    ClearPickedObjects;
    for I := GetSpacePartition.Count - 1 downto 0 do
      if GetSpacePartition.Get(I) is TXGameObject then
        PickObject(GetSpacePartition.Get(I));
  end;
end;

procedure TXPickedObjects.PickSpecialGameObjectsByLast;
var
  I: Integer;
  BaseName: string;
begin
  if (CountOfPickedObjects > 0) and (GetSpacePartition <> nil) and
    (GetPickedObject(CountOfPickedObjects - 1) is TXGameObject) then
  begin
    BaseName := TXGameObject(GetPickedObject(CountOfPickedObjects - 1)).GetBaseName;
    ClearPickedObjects;
    for I := GetSpacePartition.Count - 1 downto 0 do
      if GetSpacePartition.Get(I) is TXGameObject then
        if CompareText(TXGameObject(GetSpacePartition.Get(I)).GetBaseName, BaseName) = 0 then
          PickObject(GetSpacePartition.Get(I));
  end;
end;

procedure TXPickedObjects.ProcessPickedList(AList: TPersistentObjectList; Mode: TXSelectionPickingMode); {@008CE7CC}
begin
end;

procedure TXPickedObjects.PickArea(P0, X1, Y1, X2: Single; P4: Boolean); {@008CE92C}
begin
end;

procedure TXPickedObjects.PickQuadrangle(const Quad: TXQuadrangle; Mode: TXSelectionPickingMode; Player: TObject); {@008CEA88}
begin
end;

procedure TXPickedObjects.PickFrustum(X1, Y1, X2, Y2: Integer; Mode: TXSelectionPickingMode; Player: TObject); {@008CEB04}
begin
end;

procedure TXPickedObjects.DestroyPickedObjects; {@008CEB64}
begin
end;

function TXPickedObjects.GetSpacePartition: TXSpacePartition; {@008CEBD4}
begin
end;

function TXPickedGameObjects.GetGuiBaseControl: TOSWBaseGuiControl; {@008CEBE0}
begin
end;

procedure TXPickedGameObjects.VirtualSlot0; {@008CEBF4}
begin
end;

procedure TXPickedGameObjects.PickObject(AObject: TObject); {@008CEC30}
begin
end;

procedure TXPickedGameObjects.UnPickObject(AObject: TObject); {@008CED44}
begin
end;

procedure TXPickedGameObjects.ClearPickedObjects; {@008CEDD0}
begin
end;

procedure TXPickedGameObjects.UnPickGameObject(AObject: TObject); {@008CEDFC}
begin
end;

procedure TXPickedGameObjects.GetObjectSinPoint(AList, Value: Single; AValue: TPersistentObjectList); {@008CEE6C}
begin
end;

end.
