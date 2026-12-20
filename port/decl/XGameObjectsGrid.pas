unit XGameObjectsGrid;
{$I oc3.inc}

{ Batch 5 (XL): declared class layout for TXGameObjectsGrid (PropType of TXGroup.GameObjectsGrid); methods stay native. }

interface

uses Classes, OSWPersistentClasses, XGameObject;

type
  TXGridGameObjectMap = array of array of TXGameObject;

  TXGameObjectsGrid = class(TObject)
  private
    Cells: TXGridGameObjectMap; { 4 }
    Changed: Boolean; { 8 }
    Member0564: Boolean; { 9 }
    Count: Integer; { C }
    Width: Integer; { 10 }
    Columns: Integer; { 14 }
    Height: Integer; { 18 }
    Member1135: Byte; { 1C }
    Formation: Byte; { 1D }
    Member1095: TObject; { 20 }
    OnChanged: TNotifyEvent; { 28 }
    Member1072: Integer; { 30 }
    Member1062: Integer; { 34 }
    FField0529: Boolean; { 38 }
    Member1190: Boolean; { 39 }
    Member1049: Byte; { 3A }
    MinX: Integer; { 3C }
    MaxX: Integer; { 40 }
    MaxY: Integer; { 44 }
    MinY: Integer; { 48 }
    Member1061: Integer; { 4C }
    Member1060: Integer; { 50 }
    Member1067: Integer; { 54 }
    Member1066: Integer; { 58 }
    Member1159: TPersistentObjectList; { 5C }
    FHasLocked: Boolean; { 60 }
  end;

implementation

end.
