unit XGroupGUI;

{ Classes of native unit XGroupGUI declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses Classes, OSWGui, OSWScene, OSWVectorLists, XGameObject, XGroup;

type
  TXGroupHUDItem = class;
  TXGroupHUDCollection = class;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXGroupHUDItem = class(TOSWDummyGuiControl)
  private
    FGroup: TXGroup; { 188 }
    FGameObject: TXGameObject; { 18C }
    FPositionType: Byte; { 190 }
    FGroupHUDAlwaysShow: Boolean; { 191 }
    FGroupHUDMidDistance: Single; { 194 }
    FGroupHUDMinDistance: Single; { 198 }
    FGroupHUDTerrainOffset: Single; { 19C }
    FGroupHUDMaxDistance: Single; { 1A0 }
    FGroupHUDMinScaleDistance: Single; { 1A4 }
    FGroupHUDMaxScaleDistance: Single; { 1A8 }
    FGroupHUDAutoDestroy: Boolean; { 1AC }
    FGroupHUDMaxScale: Single; { 1B0 }
    FGroupHUDMinScale: Single; { 1B4 }
    FGroupHUDEnabled: Boolean; { 1B8 }
    FRenderDepth: Single; { 1BC }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXGroupHUDCollection = class(TOSWDummyGuiControl)
  private
    FGroupHUDAlwaysShow: Boolean; { 188 }
    FGroupHUDMidDistance: Single; { 18C }
    FGroupHUDMinDistance: Single; { 190 }
    FGroupHUDTerrainOffset: Single; { 194 }
    FGroupHUDMaxDistance: Single; { 198 }
    FGroupHUDMinScaleDistance: Single; { 19C }
    FGroupHUDMaxScaleDistance: Single; { 1A0 }
    FGroupHUDAutoDestroy: Boolean; { 1A4 }
    FGroupHUDMaxScale: Single; { 1A8 }
    FGroupHUDMinScale: Single; { 1AC }
    FRestrictLines: TBaseVectorList; { 1B0 }
  end;

implementation

end.
