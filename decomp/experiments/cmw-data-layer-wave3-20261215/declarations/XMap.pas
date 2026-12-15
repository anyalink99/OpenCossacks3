unit XMap;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWMisc, XCameraTrack, XCover, XPHDR, XSeason, XSound, XStateMachine, XTrigger, XWater, XDecal, XWorld;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXMap = class(TObject)
  private
    FWorld: TXWorld; { 04 }
    FWidth: Integer; { 08 }
    FHeight: Integer; { 0C }
    FProjectOwner: TObject; { 10 }
    CellsPerTile: Byte; { 14 }
    FSeasonSet: TXSeasonSet; { 18 }
    FCellSize: Single; { 1C }
    FDecalManager: TXDecalManager; { 20 }
    FWaterFields: TObject; { 24 }
    FWaterManager: TXWaterManager; { 28 }
    FCoverManager: TXCoverManager; { 2C }
    FPHDRCollection: TXPHDRCollection; { 30 }
    FTriggerManager: TXTriggerManager; { 34 }
    FScenario: TOSWUpdateAbleComponent; { 38 }
    FCameraTracks: TXCameraTrackList; { 3C }
    FAmbientThreads: TXAmbientThreadCollection; { 40 }
    FInitState: String; { 44 }
    FSaveState: String; { 48 }
    FLoadState: String; { 4C }
    FLoadFullState: String; { 50 }
    FStackStore: Boolean; { 54 }
    FStateMachineReset: Boolean; { 55 }
    FStateMachineStore: Boolean; { 56 }
    FStateMachine: TXStateMachine; { 58 }
    FLoadProgressBarActiveIndex: Integer; { 5C }
    FSaveProgressBarActiveIndex: Integer; { 60 }
    FMapId: array[0..8] of Integer; { 64 }
    FParserSelectMap: TObject; { 88 }
    FInfoStructStore: Boolean; { 8C }
    FInfoStructReset: Boolean; { 8D }
  end;


implementation

end.
