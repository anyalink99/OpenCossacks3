unit XGameObjectsGrid;

{ Batch 5 (XL): declared class layout for TXGameObjectsGrid (PropType of TXGroup.GameObjectsGrid); methods stay native. }

interface

uses Classes, OSWPersistentClasses, XGameObject;

type
  TXGridGameObjectMap = array of array of TXGameObject;

  TXGameObjectsGrid = class(TObject)
  private
    Cells: TXGridGameObjectMap; { 4 }
    Changed: Boolean; { 8 }
    ForceRebuild: Boolean; { 9 }
    Count: Integer; { C }
    Width: Integer; { 10 }
    Columns: Integer; { 14 }
    Height: Integer; { 18 }
    RequestedFormation: Byte; { 1C }
    Formation: Byte; { 1D }
    OwnerGroup: TObject; { 20 }
    OnChanged: TNotifyEvent; { 28 }
    MinimumColumns: Integer; { 30 }
    MaximumColumns: Integer; { 34 }
    FNeedsDefragmentation: Boolean; { 38 }
    SortByPriority: Boolean; { 39 }
    LayoutChanges: Byte; { 3A }
    MinX: Integer; { 3C }
    MaxX: Integer; { 40 }
    MaxY: Integer; { 44 }
    MinY: Integer; { 48 }
    MaxHoleVertical: Integer; { 4C }
    MaxHoleHorizontal: Integer; { 50 }
    MaxUnbalanceVertical: Integer; { 54 }
    MaxUnbalanceHorizontal: Integer; { 58 }
    ScratchObjects: TPersistentObjectList; { 5C }
    FHasLocked: Boolean; { 60 }
  end;

implementation

end.
