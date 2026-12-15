unit XAIRegion;

interface

uses
  Classes, Wave4Base, XPlayer;

type
  TXAIRegionManager = class;

  TXAIRegion = class(TCollectionItem)
  public
    FName: AnsiString;
    FEnabled: Boolean;
    FMinX: Single;
    FMinY: Single;
    FMaxX: Single;
    FMaxY: Single;
    FMinColumn: Integer;
    FMinRow: Integer;
    FMaxColumn: Integer;
    FMaxRow: Integer;
    FObjects: TPersistentObjectList;
    FGroups: TPersistentObjectList;
    FGroupIndices: TIntegerList;
    FStateMachine: TXStateMachine;
    FScanObjects: Boolean;
    FInterval: Integer;
    FDeltaTime: Single;
    FScanPlayer: TXPlayer;
    FScanPlayerName: AnsiString;
    FOnInclude: AnsiString;
    FOnDeclude: AnsiString;
    FNotifyStateName: AnsiString;
    FIncludeFunction: Integer;
    FDecludeFunction: Integer;
    FExecuteAsFunc: Boolean;
    FScanMode: TXAIRegionScanMode;
    FUseCollision: Boolean;
    FUseScanPlayer: Boolean;
    FUseInitialized: Boolean;
    FUsePlayableObj: Boolean;
    FUseVisible: Boolean;
  end;

  TXAIRegions = class(TCollection)
  public
    FOwner: TXAIRegionManager;
  end;

  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;
    FRegions: TXAIRegions;
    FCadencer: TOSWCadencer;
    FPlayers: TXPlayers;
    FPartition: TXSpacePartition;
    FCurrentRegion: TXAIRegion;
    FCurrentAIRegionIncludeEvent: Boolean;
  end;

implementation

end.
