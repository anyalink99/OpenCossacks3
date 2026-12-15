unit XManager;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWScene, OSWVectorTypes, XCmd, XPicked, XStretchBrush, XGameObject;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXGameManager = class(TObject)
  private
    FProject: TObject; { 04 }
    FPendingEvents: Word; { 08 }
    FSelectionEvent: array[0..16] of Integer; { 0C }
    FArrowEvent: array[0..16] of Integer; { 50 }
    FStretchEvent: array[0..16] of Integer; { 94 }
    FEventPoint: TAffineVector; { D8 }
    FEventDistance: Single; { E4 }
    FEventOffsetX: Single; { E8 }
    FEventOffsetY: Single; { EC }
    FPickedObjects: TXPickedGameObjects; { F0 }
    FCommands: TXCmds; { F4 }
    FActiveCommand: TXCmd; { F8 }
    FCommandTargetObject: TObject; { FC }
    FCommandTarget: TOSWCoordinates; { 100 }
    FCommandMode: Byte; { 104 }
    FPlayer: TObject; { 108 }
    FGameVars: array[0..1] of Integer; { 10C }
    FMouseShift: TShiftState; { 114 }
    FCameraControlMode: Byte; { 115 }
    FControlMouseWheelRotate: Boolean; { 116 }
    FControlMouseWheelDistance: Boolean; { 117 }
    FStretchPending: Boolean; { 118 }
    FPickMode: Byte; { 119 }
    FAllowSelectDecals: Boolean; { 11A }
    FRestrictSelection: Boolean; { 11B }
    FSelectInScreenSpace: Boolean; { 11C }
    FStretchLogic: TXFormationLogicBase; { 120 }
    FSelectionDepth: Integer; { 124 }
    FSelectionChanged: Boolean; { 128 }
    FMouseState: Byte; { 129 }
    FSelectionCommands: TPersistentObjectList; { 12C }
    FStretchGroupCollection: TXStretchGroupCollection; { 130 }
    FStretchTargetMode: Boolean; { 134 }
    FPickedTarget: Boolean; { 135 }
    FVisibleStretchBrushRender: Boolean; { 136 }
    FStretchPreview: Boolean; { 137 }
    FStretchRayStart: TAffineVector; { 138 }
    FStretchRayEnd: TAffineVector; { 144 }
    FStretchGameObject: TXGameObject; { 150 }
    FStretchRayHit: TAffineVector; { 154 }
    FStretchBrushLocked: Boolean; { 160 }
    FStretchWallStart: TAffineVector; { 164 }
    FStretchWallEnd: TAffineVector; { 170 }
    FStretchBrushLockedOffset: Single; { 17C }
    FStretchWallNormal: TAffineVector; { 180 }
    FStretchRayObjects: TPersistentObjectList; { 18C }
    FSelectionRebuildGUICommands: Boolean; { 190 }
  end;


implementation

end.
