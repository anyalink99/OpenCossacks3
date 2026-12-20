unit XManager;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWScene, OSWVectorTypes, XCmd, XPicked, XStretchBrush, XGameObject;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXGameManager = class(TObject)
  private
    FProject: TObject; { 04 }
    FField0590: Word; { 08 }
    FField0760: array[0..16] of Integer; { 0C }
    FField0112: array[0..16] of Integer; { 50 }
    FField0826: array[0..16] of Integer; { 94 }
    FField0261: TAffineVector; { D8 }
    FField0258: Single; { E4 }
    FField0259: Single; { E8 }
    FField0260: Single; { EC }
    FPickedObjects: TXPickedGameObjects; { F0 }
    FCommands: TXCmds; { F4 }
    FActiveCommand: TXCmd; { F8 }
    FField0175: TObject; { FC }
    FCommandTarget: TOSWCoordinates; { 100 }
    FCommandMode: Byte; { 104 }
    FPlayer: TObject; { 108 }
    FField0330: array[0..1] of Integer; { 10C }
    FField0487: TShiftState; { 114 }
    FCameraControlMode: Byte; { 115 }
    FField0180: Boolean; { 116 }
    FField0179: Boolean; { 117 }
    FField0830: Boolean; { 118 }
    FField0600: Byte; { 119 }
    FField0101: Boolean; { 11A }
    FRestrictSelection: Boolean; { 11B }
    FField0756: Boolean; { 11C }
    FField0829: TXFormationLogicBase; { 120 }
    FField0759: Integer; { 124 }
    FSelectionChanged: Boolean; { 128 }
    FMouseState: Byte; { 129 }
    FField0758: TPersistentObjectList; { 12C }
    FField0827: TXStretchGroupCollection; { 130 }
    FField0836: Boolean; { 134 }
    FField0599: Boolean; { 135 }
    FField1011: Boolean; { 136 }
    FField0831: Boolean; { 137 }
    FField0835: TAffineVector; { 138 }
    FField0832: TAffineVector; { 144 }
    FStretchGameObject: TXGameObject; { 150 }
    FField0833: TAffineVector; { 154 }
    FStretchBrushLocked: Boolean; { 160 }
    FField0839: TAffineVector; { 164 }
    FField0837: TAffineVector; { 170 }
    FStretchBrushLockedOffset: Single; { 17C }
    FField0838: TAffineVector; { 180 }
    FField0834: TPersistentObjectList; { 18C }
    FField0762: Boolean; { 190 }
  end;


implementation

end.
