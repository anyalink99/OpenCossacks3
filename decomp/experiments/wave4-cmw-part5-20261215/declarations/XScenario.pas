unit XScenario;

interface

uses
  Classes, Wave4Base;

type
  TXScenario = class;
  TXScenarioList = class;

  TXAction = class(TObject)
  public
    FCanPlayImmediately: Boolean;
    FDeltaTime: Double;
    FOwner: TXScenario;
    FScenarioStateName: AnsiString;
  end;

  TXActionGroup = class(TXAction)
  public
    FGroupName: AnsiString;
    FPlayerName: AnsiString;
    FSMStateName: AnsiString;
    FSMVariables: TStringList;
    FGREnabled: Boolean;
    FGRStateTargetObjectPlayerName: AnsiString;
    FGRStateTargetObjectGroupName: AnsiString;
    FGRStateTargetObjectCustomName: AnsiString;
    FGRStateTargetPosition: TOSWCoordinates;
    FGRStateTargetAngle: Single;
    FGRMinX: Single;
    FGRMinY: Single;
    FGROffsetX: Single;
    FGROffsetY: Single;
    FGRRandomOffset: Boolean;
    FGRAngle: Single;
    FGRPermitWidthReflection: Boolean;
    FGRPermitHeightReflection: Boolean;
    FGRMakeCollectingPoints: Boolean;
    FGRSmoothPointsEnd: Boolean;
    FGRSmoothPointsStart: Boolean;
    FGRUseArrowAngle: Boolean;
    FGRStretchFactor: Single;
    FGOGGridCols: Integer;
    FGOGNeedDefragmentation: Boolean;
    FGOGGridFormat: TXGridFormat;
    FGOGMinCols: Integer;
    FGOGMaxCols: Integer;
    FGRStretchBrushCols: Integer;
    FGRStretchBrushTrgPos: TAffineVector;
    FGRStretchBrushTrgAngle: Single;
    FGRStretchBrushHDir: TAffineVector;
    FGRStretchBrushTag: Integer;
  end;

  TXScenario = class(TObject)
  public
    FActions: TPersistentObjectList;
    FOwner: TXScenarioList;
    FName: AnsiString;
    FRecording: Boolean;
    FElapsed: Double;
    FMode: TXScenarioProgressMode;
    FCurrentAction: Integer;
  end;

  TXScenarioList = class(TObject)
  public
    FItems: TPersistentObjectList;
    FOwner: TObject;
    FStateMachine: TXStateMachine;
    FCurrentIndex: Integer;
    FOnAction: TNotifyEvent;
    FOnRecord: TNotifyEvent;
  end;

implementation

end.
