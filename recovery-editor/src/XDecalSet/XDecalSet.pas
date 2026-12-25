unit XDecalSet;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XDecal, OSWVectorTypes;

type
  TXDecalInfo = class;
  TXDecalInfoList = class;
  TXDecalSet = class;
  TXDecalSetList = class;
  TXRiverDecalInfo = class;
  TXRiverDecalInfoList = class;
  TXRiverDecalSubset = class;
  TXRiverDecalSet = class;
  TXRiverDecalSetList = class;
  TXTransitionDecalInfo = class;
  TXTransitionDecalSet = class;
  TXDecalSetManager = class;

  TXDecalInfo = class(TObject)
  public
    FName: string;
    FTag: TXDecal;
    FStartShift: Single;
    FEndShift: Single;
    FStartDepth: Single;
    FEndDepth: Single;
    FStartTurnShift: Single;
    FEndTurnShift: Single;
    FStartTurnDepth: Single;
    FEndTurnDepth: Single;
    FStartAngle: Single;
    FEndAngle: Single;
    FMaxRandomAngle: Single;
    FSwitch: Boolean;
    FFrequency: Single;
    constructor Create; virtual; // @0097BBA0
    destructor Destroy; virtual; // @0097BC20
    procedure LoadFromStruct(Node: TOSWParserStruct); virtual; // @0097BC4C
    procedure SaveToStruct(Node: TOSWParserStruct); virtual; // @0097BEC8
    function GetSwitchedStartShift(Flip: Boolean): Single; // @0097C0D0
    function GetSwitchedEndShift(Flip: Boolean): Single; // @0097C0EC
    function GetSwitchedStartDepth(Flip: Boolean): Single; // @0097C108
    function GetSwitchedEndDepth(Flip: Boolean): Single; // @0097C120
    function GetSwitchedStartTurnShift(Flip: Boolean): Single; // @0097C138
    function GetSwitchedEndTurnShift(Flip: Boolean): Single; // @0097C154
    function GetSwitchedStartTurnDepth(Flip: Boolean): Single; // @0097C170
    function GetSwitchedEndTurnDepth(Flip: Boolean): Single; // @0097C188
    function GetSwitchedStartAngle(Flip: Boolean): Single; // @0097C1A0
    function GetSwitchedEndAngle(Flip: Boolean): Single; // @0097C1B8
    property SwitchedStartShift[Flip: Boolean]: Single read GetSwitchedStartShift;
    property SwitchedEndShift[Flip: Boolean]: Single read GetSwitchedEndShift;
    property SwitchedStartDepth[Flip: Boolean]: Single read GetSwitchedStartDepth;
    property SwitchedEndDepth[Flip: Boolean]: Single read GetSwitchedEndDepth;
    property SwitchedStartTurnShift[Flip: Boolean]: Single read GetSwitchedStartTurnShift;
    property SwitchedEndTurnShift[Flip: Boolean]: Single read GetSwitchedEndTurnShift;
    property SwitchedStartTurnDepth[Flip: Boolean]: Single read GetSwitchedStartTurnDepth;
    property SwitchedEndTurnDepth[Flip: Boolean]: Single read GetSwitchedEndTurnDepth;
    property SwitchedStartAngle[Flip: Boolean]: Single read GetSwitchedStartAngle;
    property SwitchedEndAngle[Flip: Boolean]: Single read GetSwitchedEndAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property EndDepth: Single read FEndDepth write FEndDepth;
    property EndShift: Single read FEndShift write FEndShift;
    property EndTurnDepth: Single read FEndTurnDepth write FEndTurnDepth;
    property EndTurnShift: Single read FEndTurnShift write FEndTurnShift;
    property Frequency: Single read FFrequency write FFrequency;
    property MaxRandomAngle: Single read FMaxRandomAngle write FMaxRandomAngle;
    property Name: string read FName write FName;
    property StartAngle: Single read FStartAngle write FStartAngle;
    property StartDepth: Single read FStartDepth write FStartDepth;
    property StartShift: Single read FStartShift write FStartShift;
    property StartTurnDepth: Single read FStartTurnDepth write FStartTurnDepth;
    property StartTurnShift: Single read FStartTurnShift write FStartTurnShift;
    property Switch: Boolean read FSwitch write FSwitch;
    property Tag: TXDecal read FTag write FTag;
  end;

  TXDecalInfoList = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @0097C1D0
    function GetDecalInfo(Index: Integer): TXDecalInfo; // @0097C204
    function AddDecalInfo: TXDecalInfo; // @0097C228
    function GetDecalInfoByDecalName(const S: string): TXDecalInfo;
    function GetRandomDecalInfo: TXDecalInfo;
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0097C248
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property DecalInfo[Index: Integer]: TXDecalInfo read GetDecalInfo;
  end;

  TXDecalSet = class(TObject)
  public
    FName: string;
    FCriticalDist: Single;
    FTurnStep: Single;
    FMaxTurnStep: Single;
    FScale: Single;
    FCircularAngle: Single;
    FBreakLineDist: Single;
    FBreakLineShift: Single;
    FStraightDist: Single;
    FMaxConnectAngle: Single;
    FDecalInfos: TXDecalInfoList;
    FEndDecalInfo: TXDecalInfo;
    constructor Create; // @0097C298
    destructor Destroy;
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0097C328
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property BreakLineDist: Single read FBreakLineDist write FBreakLineDist;
    property BreakLineShift: Single read FBreakLineShift write FBreakLineShift;
    property CircularAngle: Single read FCircularAngle write FCircularAngle;
    property CriticalDist: Single read FCriticalDist write FCriticalDist;
    property DecalInfos: TXDecalInfoList read FDecalInfos write FDecalInfos;
    property EndDecalInfo: TXDecalInfo read FEndDecalInfo write FEndDecalInfo;
    property FField04: string read FName write FName;
    property MaxConnectAngle: Single read FMaxConnectAngle write FMaxConnectAngle;
    property MaxTurnStep: Single read FMaxTurnStep write FMaxTurnStep;
    property Name: string read FName write FName;
    property Scale: Single read FScale write FScale;
    property StraightDist: Single read FStraightDist write FStraightDist;
    property TurnStep: Single read FTurnStep write FTurnStep;
  end;

  TXDecalSetList = class(TPersistentObjectList)
  public
    FProject: TObject;
    FPrevDecalInfo: TXDecalInfo;
    FNeedRotate: Boolean;
    FRandKey: Int64;
    constructor Create; override; // @0097C564
    destructor Destroy; override; // @0097C5B8
    function GetDecalSet(Index: Integer): TXDecalSet; // @0097C5EC
    function AddDecalSet: TXDecalSet; // @0097C610
    function GetDecalSetByName(AName: string): TXDecalSet; // @0097C630
    procedure LoadFromFile(const FileName: string); // @0097C6B0
    procedure LoadFromStream(Stream: TStream); // @0097C710
    procedure FindDecalsByNames; // @0097C7D4
    procedure BuildBreakLinePoints(ADecalSet: TXDecalSet; AValue: TAffineVectorList);
    procedure AfterLoad; // @0097C950
    function Random: Single; overload;
    function Random(Index: Integer): Integer; overload;
    property PrevDecalInfo: TXDecalInfo read FPrevDecalInfo write FPrevDecalInfo;
    property NeedRotate: Boolean read FNeedRotate write FNeedRotate;
    property RandKey: Int64 read FRandKey write FRandKey;
    property DecalSet[Index: Integer]: TXDecalSet read GetDecalSet;
    property DecalSetByName[AName: string]: TXDecalSet read GetDecalSetByName;
    property Project: TObject read FProject write FProject;
  end;

  TXRiverDecalInfo = class(TXDecalInfo)
  public
    constructor Create; override; // @0097C958
    destructor Destroy; override; // @0097C990
    procedure LoadFromStruct(Node: TOSWParserStruct); override; // @0097C9B8
    procedure SaveToStruct(Node: TOSWParserStruct); override; // @0097C9C0
  end;

  TXRiverDecalInfoList = class(TXDecalInfoList)
  public
    constructor Create; override; // @0097C9C8
    destructor Destroy; override; // @0097CA00
    function GetRiverDecalInfo(Index: Integer): TXRiverDecalInfo; // @0097CA2C
    function AddRiverDecalInfo: TXRiverDecalInfo; // @0097CA50
    function GetRandomRiverDecalInfo: TXRiverDecalInfo;
    function GetMostFrequentDecalInfo: TXRiverDecalInfo; // @0097CA70
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0097CAC8
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property RiverDecalInfo[Index: Integer]: TXRiverDecalInfo read GetRiverDecalInfo;
    property MostFrequentDecalInfo: TXRiverDecalInfo read GetMostFrequentDecalInfo;
  end;

  TXRiverDecalSubset = class(TObject)
  public
    FName: string;
    FCriticalDist: Single;
    FTurnStep: Single;
    FMaxTurnStep: Single;
    FScale: Single;
    FCircularAngle: Single;
    FMergePointsDistance: Single;
    FRiverColor: Integer;
    FDecalInfos: TXRiverDecalInfoList;
    FStartRiverColor: Integer;
    FStartDecalList: TXRiverDecalInfoList;
    FDeltaRiverColor: Integer;
    FDeltaDecalList: TXRiverDecalInfoList;
    FBridges: TPersistentObjectList;
    constructor Create; // @0097CB18
    destructor Destroy;
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0097CBC8
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property Bridges: TPersistentObjectList read FBridges write FBridges;
    property CircularAngle: Single read FCircularAngle write FCircularAngle;
    property CriticalDist: Single read FCriticalDist write FCriticalDist;
    property DecalInfos: TXRiverDecalInfoList read FDecalInfos write FDecalInfos;
    property DeltaDecalList: TXRiverDecalInfoList read FDeltaDecalList write FDeltaDecalList;
    property DeltaRiverColor: Integer read FDeltaRiverColor write FDeltaRiverColor;
    property MaxTurnStep: Single read FMaxTurnStep write FMaxTurnStep;
    property MergePointsDistance: Single read FMergePointsDistance write FMergePointsDistance;
    property Name: string read FName write FName;
    property RiverColor: Integer read FRiverColor write FRiverColor;
    property Scale: Single read FScale write FScale;
    property StartDecalList: TXRiverDecalInfoList read FStartDecalList write FStartDecalList;
    property StartRiverColor: Integer read FStartRiverColor write FStartRiverColor;
    property TurnStep: Single read FTurnStep write FTurnStep;
  end;

  TXRiverDecalSet = class(TPersistentObjectList)
  public
    FName: string;
    FTransitionDecals: TXTransitionDecalSet;
    constructor Create; override; // @0097CFF8
    destructor Destroy; override; // @0097D044
    function GetRiverDecalSubSet(Index: Integer): TXRiverDecalSubset; // @0097D078
    function AddRiverDecalSubSet: TXRiverDecalSubset; // @0097D09C
    function GetRiverDecalSubSetByRiverColor(Index: Integer): TXRiverDecalSubset; // @0097D0BC
    function GetSubSetIndexByRiverColor(Index: Integer): Integer; // @0097D0F4
    procedure LoadFromStruct(Node: TOSWParserStruct); // @0097D128
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property Name: string read FName write FName;
    property TransitionDecals: TXTransitionDecalSet read FTransitionDecals write FTransitionDecals;
    property RiverDecalSubSet[Index: Integer]: TXRiverDecalSubset read GetRiverDecalSubSet;
    property RiverDecalSubSetByRiverColor[Index: Integer]: TXRiverDecalSubset read GetRiverDecalSubSetByRiverColor;
    property SubSetIndexByRiverColor[Index: Integer]: Integer read GetSubSetIndexByRiverColor;
  end;

  TXRiverDecalSetList = class(TPersistentObjectList)
  public
    FProject: TObject;
    constructor Create; override; // @0097D288
    destructor Destroy; override; // @0097D2C4
    function GetRiverDecalSet(Index: Integer): TXRiverDecalSet; // @0097D2F0
    function AddRiverDecalSet: TXRiverDecalSet; // @0097D314
    function GetRiverDecalInfoByName(S: string): TXRiverDecalInfo; // @0097D334
    function IsStartRiverDecalInfo(ARiverDecalInfo: TXRiverDecalInfo): Boolean; // @0097D494
    procedure LoadFromFile(const FileName: string); // @0097D534
    procedure LoadFromStream(Stream: TStream); // @0097D594
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    procedure AfterLoad; // @0097D65C
    function GetRiverDecalSetByName(S: string): TXRiverDecalSet; // @0097D928
    property RiverDecalSet[Index: Integer]: TXRiverDecalSet read GetRiverDecalSet;
    property RiverDecalInfoByName[S: string]: TXRiverDecalInfo read GetRiverDecalInfoByName;
    property RiverDecalSetByName[S: string]: TXRiverDecalSet read GetRiverDecalSetByName;
    property Project: TObject read FProject write FProject;
  end;

  TXTransitionDecalInfo = class(TXRiverDecalInfo)
  public
    FScale: Single;
    FStartRiverColor: Integer;
    FEndRiverColor: Integer;
    constructor Create; override; // @0097D9A4
    destructor Destroy; override; // @0097D9EC
    procedure SaveToStruct(Node: TOSWParserStruct); // @0097DA14
    property EndRiverColor: Integer read FEndRiverColor write FEndRiverColor;
    property Scale: Single read FScale write FScale;
    property StartRiverColor: Integer read FStartRiverColor write FStartRiverColor;
  end;

  TXTransitionDecalSet = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @0097DD18
    function GetTransitionDecalInfo(Index: Integer): TXTransitionDecalInfo; // @0097DD44
    function AddTransitionDecalInfo: TXTransitionDecalInfo; // @0097DD68
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property TransitionDecalInfo[Index: Integer]: TXTransitionDecalInfo read GetTransitionDecalInfo;
  end;

  TXDecalSetManager = class(TObject)
  public
    FProject: TObject;
    FPrevDecalInfo: TXDecalInfo;
    FNeedRotate: Boolean;
    FDecalList: TPersistentObjectList;
    FDecalInfoList: TXDecalInfoList;
    FRiverDecalInfoList: TXRiverDecalInfoList;
    FSwitchedList: TIntegerList;
    FDecalSetList: TXDecalSetList;
    FRiverDecalSetList: TXRiverDecalSetList;
    FGlobalMapGen: TObject;
    FBridgeAdded: Boolean;
    FBridgeInfo: TObject;
    FRandKey: Int64;
    constructor Create; // @0097DD88
    destructor Destroy; override; // @0097DE3C
    procedure SetProject(Value: TObject); // @0097DE94
    function GetRandomDecalInfo(DecalSet: TXDecalSet): TXDecalInfo; overload; // @0097DEAC
    function GetRandomDecalInfo(ADecalSet: TXDecalSet; Value: Single): TXDecalInfo; overload; // @0097DFA0
    function GetRandomRiverDecalInfo(ARiverDecalInfoList: TXRiverDecalInfoList): TXRiverDecalInfo; // @0097E0A8
    procedure BuildBreakLinePoints(DecalSet: TXDecalSet; var List: TAffineVectorList); // @0097E1AC
    procedure BuildConnections(AName: string; List: TAffineVectorList; ADecal: TObject; AInfo: TXDecalInfo; Switched, ModifyPattern: Boolean); // @0097E3BC
    function BuildConnectionsAndBridges(AName: string; APoints: TAffineVectorList; AStartDecal: TXDecal; AStartDecalInfo: TXDecalInfo;
      ADirection: TAffineVector; ASwitched, ACheckWater: Boolean; AFrequencyDistance: Single; AUseDecalDirection: Boolean): Boolean; // @0097F500
    procedure BuildRiverConnections(AName: string; APoints: TAffineVectorList; AStartDecal: TXDecal; AStartDecalInfo: TXRiverDecalInfo;
      AStart, ADelta, AEndStart, AEndDelta, ASwitched, AMarkRiverMap: Boolean); // @00981C04
    function Random: Single; overload; // @009846A4
    function Random(Index: Integer): Integer; overload; // @0098474C
    property RandomRiverDecalInfo[ARiverDecalInfoList: TXRiverDecalInfoList]: TXRiverDecalInfo read GetRandomRiverDecalInfo;
    property BridgeAdded: Boolean read FBridgeAdded write FBridgeAdded;
    property BridgeInfo: TObject read FBridgeInfo write FBridgeInfo;
    property DecalInfoList: TXDecalInfoList read FDecalInfoList write FDecalInfoList;
    property DecalList: TPersistentObjectList read FDecalList write FDecalList;
    property DecalSetList: TXDecalSetList read FDecalSetList write FDecalSetList;
    property GlobalMapGen: TObject read FGlobalMapGen write FGlobalMapGen;
    property NeedRotate: Boolean read FNeedRotate write FNeedRotate;
    property PrevDecalInfo: TXDecalInfo read FPrevDecalInfo write FPrevDecalInfo;
    property Project: TObject read FProject write SetProject;
    property RandKey: Int64 read FRandKey write FRandKey;
    property RiverDecalInfoList: TXRiverDecalInfoList read FRiverDecalInfoList write FRiverDecalInfoList;
    property RiverDecalSetList: TXRiverDecalSetList read FRiverDecalSetList write FRiverDecalSetList;
    property SwitchedList: TIntegerList read FSwitchedList write FSwitchedList;
  end;

implementation

uses
  OSWGeometry, OSWMisc, XMath, XProject, XGlobalMap, XMap, XPatternFreqs, OSWApplicationFileIO, XResource, debug;

constructor TXDecalInfo.Create; {@0097BBA0}
begin
end;

destructor TXDecalInfo.Destroy; {@0097BC20}
begin
end;

procedure TXDecalInfo.LoadFromStruct(Node: TOSWParserStruct); {@0097BC4C}
begin
end;

procedure TXDecalInfo.SaveToStruct(Node: TOSWParserStruct); {@0097BEC8}
begin
end;

function TXDecalInfo.GetSwitchedStartShift(Flip: Boolean): Single; {@0097C0D0}
begin
end;

function TXDecalInfo.GetSwitchedEndShift(Flip: Boolean): Single; {@0097C0EC}
begin
end;

function TXDecalInfo.GetSwitchedStartDepth(Flip: Boolean): Single; {@0097C108}
begin
end;

function TXDecalInfo.GetSwitchedEndDepth(Flip: Boolean): Single; {@0097C120}
begin
end;

function TXDecalInfo.GetSwitchedStartTurnShift(Flip: Boolean): Single; {@0097C138}
begin
end;

function TXDecalInfo.GetSwitchedEndTurnShift(Flip: Boolean): Single; {@0097C154}
begin
end;

function TXDecalInfo.GetSwitchedStartTurnDepth(Flip: Boolean): Single; {@0097C170}
begin
end;

function TXDecalInfo.GetSwitchedEndTurnDepth(Flip: Boolean): Single; {@0097C188}
begin
end;

function TXDecalInfo.GetSwitchedStartAngle(Flip: Boolean): Single; {@0097C1A0}
begin
end;

function TXDecalInfo.GetSwitchedEndAngle(Flip: Boolean): Single; {@0097C1B8}
begin
end;

destructor TXDecalInfoList.Destroy; {@0097C1D0}
begin
end;

function TXDecalInfoList.GetDecalInfo(Index: Integer): TXDecalInfo; {@0097C204}
begin
end;

function TXDecalInfoList.AddDecalInfo: TXDecalInfo; {@0097C228}
begin
end;

procedure TXDecalInfoList.LoadFromStruct(Node: TOSWParserStruct); {@0097C248}
begin
end;

constructor TXDecalSet.Create; {@0097C298}
begin
end;

procedure TXDecalSet.LoadFromStruct(Node: TOSWParserStruct); {@0097C328}
begin
end;

constructor TXDecalSetList.Create; {@0097C564}
begin
end;

destructor TXDecalSetList.Destroy; {@0097C5B8}
begin
end;

function TXDecalSetList.GetDecalSet(Index: Integer): TXDecalSet; {@0097C5EC}
begin
end;

function TXDecalSetList.AddDecalSet: TXDecalSet; {@0097C610}
begin
end;

function TXDecalSetList.GetDecalSetByName(AName: string): TXDecalSet; {@0097C630}
begin
end;

procedure TXDecalSetList.LoadFromFile(const FileName: string); {@0097C6B0}
begin
end;

procedure TXDecalSetList.LoadFromStream(Stream: TStream); {@0097C710}
begin
end;

procedure TXDecalSetList.FindDecalsByNames; {@0097C7D4}
begin
end;

procedure TXDecalSetList.AfterLoad; {@0097C950}
begin
end;

constructor TXRiverDecalInfo.Create; {@0097C958}
begin
end;

destructor TXRiverDecalInfo.Destroy; {@0097C990}
begin
end;

procedure TXRiverDecalInfo.LoadFromStruct(Node: TOSWParserStruct); {@0097C9B8}
begin
end;

procedure TXRiverDecalInfo.SaveToStruct(Node: TOSWParserStruct); {@0097C9C0}
begin
end;

constructor TXRiverDecalInfoList.Create; {@0097C9C8}
begin
end;

destructor TXRiverDecalInfoList.Destroy; {@0097CA00}
begin
end;

function TXRiverDecalInfoList.GetRiverDecalInfo(Index: Integer): TXRiverDecalInfo; {@0097CA2C}
begin
end;

function TXRiverDecalInfoList.AddRiverDecalInfo: TXRiverDecalInfo; {@0097CA50}
begin
end;

function TXRiverDecalInfoList.GetMostFrequentDecalInfo: TXRiverDecalInfo;
var
  I: Integer;
  MaxFrequency: Single;
begin
  MaxFrequency := -3.4E38;
  Result := nil;
  for I := 0 to Count - 1 do
    if RiverDecalInfo[I].FFrequency > MaxFrequency then
    begin
      MaxFrequency := RiverDecalInfo[I].FFrequency;
      Result := RiverDecalInfo[I];
    end;
end;

procedure TXRiverDecalInfoList.LoadFromStruct(Node: TOSWParserStruct); {@0097CAC8}
begin
end;

constructor TXRiverDecalSubset.Create; {@0097CB18}
begin
end;

procedure TXRiverDecalSubset.LoadFromStruct(Node: TOSWParserStruct); {@0097CBC8}
begin
end;

constructor TXRiverDecalSet.Create; {@0097CFF8}
begin
end;

destructor TXRiverDecalSet.Destroy; {@0097D044}
begin
end;

function TXRiverDecalSet.GetRiverDecalSubSet(Index: Integer): TXRiverDecalSubset; {@0097D078}
begin
end;

function TXRiverDecalSet.AddRiverDecalSubSet: TXRiverDecalSubset; {@0097D09C}
begin
end;

function TXRiverDecalSet.GetRiverDecalSubSetByRiverColor(Index: Integer): TXRiverDecalSubset;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Index = RiverDecalSubSet[I].FRiverColor then
    begin
      Result := RiverDecalSubSet[I];
      Exit;
    end;
  Result := nil;
end;

function TXRiverDecalSet.GetSubSetIndexByRiverColor(Index: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Index = RiverDecalSubSet[I].FRiverColor then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

procedure TXRiverDecalSet.LoadFromStruct(Node: TOSWParserStruct); {@0097D128}
begin
end;

constructor TXRiverDecalSetList.Create; {@0097D288}
begin
end;

destructor TXRiverDecalSetList.Destroy; {@0097D2C4}
begin
end;

function TXRiverDecalSetList.GetRiverDecalSet(Index: Integer): TXRiverDecalSet; {@0097D2F0}
begin
end;

function TXRiverDecalSetList.AddRiverDecalSet: TXRiverDecalSet; {@0097D314}
begin
end;

function TXRiverDecalSetList.GetRiverDecalInfoByName(S: string): TXRiverDecalInfo;
var
  I, J, K: Integer;
  Subset: TXRiverDecalSubset;
begin
  for I := 0 to Count - 1 do
    for J := 0 to RiverDecalSet[I].Count - 1 do
    begin
      Subset := RiverDecalSet[I].RiverDecalSubSet[J];
      for K := 0 to Subset.FDecalInfos.Count - 1 do
        if Subset.FDecalInfos.RiverDecalInfo[K].FName = S then
        begin
          Result := Subset.FDecalInfos.RiverDecalInfo[K];
          Exit;
        end;
      for K := 0 to Subset.FStartDecalList.Count - 1 do
        if Subset.FStartDecalList.RiverDecalInfo[K].FName = S then
        begin
          Result := Subset.FStartDecalList.RiverDecalInfo[K];
          Exit;
        end;
      for K := 0 to Subset.FDeltaDecalList.Count - 1 do
        if Subset.FDeltaDecalList.RiverDecalInfo[K].FName = S then
        begin
          Result := Subset.FDeltaDecalList.RiverDecalInfo[K];
          Exit;
        end;
    end;
  Result := nil;
end;

function TXRiverDecalSetList.IsStartRiverDecalInfo(ARiverDecalInfo: TXRiverDecalInfo): Boolean;
var
  I, J, K: Integer;
  Subset: TXRiverDecalSubset;
begin
  for I := 0 to Count - 1 do
    for J := 0 to RiverDecalSet[I].Count - 1 do
    begin
      Subset := RiverDecalSet[I].RiverDecalSubSet[J];
      for K := 0 to Subset.FStartDecalList.Count - 1 do
        if ARiverDecalInfo = Subset.FStartDecalList.RiverDecalInfo[K] then
        begin
          Result := True;
          Exit;
        end;
    end;
  Result := False;
end;

procedure TXRiverDecalSetList.LoadFromFile(const FileName: string); {@0097D534}
begin
end;

procedure TXRiverDecalSetList.LoadFromStream(Stream: TStream); {@0097D594}
begin
end;

procedure TXRiverDecalSetList.AfterLoad; {@0097D65C}
begin
end;

function TXRiverDecalSetList.GetRiverDecalSetByName(S: string): TXRiverDecalSet;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if RiverDecalSet[I].FName = S then
    begin
      Result := RiverDecalSet[I];
      Exit;
    end;
  Result := nil;
end;

constructor TXTransitionDecalInfo.Create; {@0097D9A4}
begin
end;

destructor TXTransitionDecalInfo.Destroy; {@0097D9EC}
begin
end;

procedure TXTransitionDecalInfo.SaveToStruct(Node: TOSWParserStruct); {@0097DA14}
begin
end;

destructor TXTransitionDecalSet.Destroy; {@0097DD18}
begin
end;

function TXTransitionDecalSet.GetTransitionDecalInfo(Index: Integer): TXTransitionDecalInfo; {@0097DD44}
begin
end;

function TXTransitionDecalSet.AddTransitionDecalInfo: TXTransitionDecalInfo; {@0097DD68}
begin
end;

constructor TXDecalSetManager.Create; {@0097DD88}
begin
end;

destructor TXDecalSetManager.Destroy; {@0097DE3C}
begin
end;

procedure TXDecalSetManager.SetProject(Value: TObject); {@0097DE94}
begin
end;

function TXDecalSetManager.GetRandomDecalInfo(DecalSet: TXDecalSet): TXDecalInfo; {@0097DEAC}
begin
end;

function TXDecalSetManager.GetRandomDecalInfo(ADecalSet: TXDecalSet; Value: Single): TXDecalInfo;
var
  I: Integer;
  RandomValue, Sum: Single;
  List: TXDecalInfoList;
begin
  List := ADecalSet.FDecalInfos;
  Sum := 0;
  for I := 0 to List.Count - 1 do
    Sum := Sum + Power(List.DecalInfo[I].FFrequency, Value);
  if Sum = 0 then
    Result := List.DecalInfo[Random(List.Count)]
  else
  begin
    RandomValue := Random * Sum;
    Sum := 0;
    for I := 0 to List.Count - 1 do
    begin
      Sum := Sum + Power(List.DecalInfo[I].FFrequency, Value);
      if Sum >= RandomValue then
      begin
        Result := List.DecalInfo[I];
        Break;
      end;
    end;
  end;
  if Result.FTag = nil then
  begin
    Result := nil;
    for I := 0 to List.Count - 1 do
      if List.DecalInfo[I].FTag <> nil then
      begin
        Result := List.DecalInfo[I];
        Break;
      end;
  end;
end;

function TXDecalSetManager.GetRandomRiverDecalInfo(ARiverDecalInfoList: TXRiverDecalInfoList): TXRiverDecalInfo;
var
  I: Integer;
  RandomValue, Sum: Single;
begin
  if ARiverDecalInfoList.Count > 0 then
  begin
    Sum := 0;
    for I := 0 to ARiverDecalInfoList.Count - 1 do
      Sum := Sum + ARiverDecalInfoList.RiverDecalInfo[I].FFrequency;
    if Sum = 0 then
      Result := ARiverDecalInfoList.RiverDecalInfo[Random(ARiverDecalInfoList.Count)]
    else
    begin
      RandomValue := Random * Sum;
      Sum := 0;
      for I := 0 to ARiverDecalInfoList.Count - 1 do
      begin
        Sum := Sum + ARiverDecalInfoList.RiverDecalInfo[I].FFrequency;
        if Sum >= RandomValue then
        begin
          Result := ARiverDecalInfoList.RiverDecalInfo[I];
          Break;
        end;
      end;
    end;
    if Result.FTag = nil then
    begin
      Result := nil;
      for I := 0 to ARiverDecalInfoList.Count - 1 do
        if ARiverDecalInfoList.RiverDecalInfo[I].FTag <> nil then
        begin
          Result := ARiverDecalInfoList.RiverDecalInfo[I];
          Break;
        end;
    end;
  end
  else
    Result := nil;
end;

procedure TXDecalSetManager.BuildBreakLinePoints(DecalSet: TXDecalSet; var List: TAffineVectorList); {@0097E1AC}
begin
end;

procedure TXDecalSetManager.BuildConnections(AName: string; List: TAffineVectorList; ADecal: TObject; AInfo: TXDecalInfo; Switched, ModifyPattern: Boolean); {@0097E3BC}
begin
end;

function TXDecalSetManager.BuildConnectionsAndBridges(AName: string; APoints: TAffineVectorList; AStartDecal: TXDecal; AStartDecalInfo: TXDecalInfo; ADirection: TAffineVector; ASwitched, ACheckWater: Boolean; AFrequencyDistance: Single; AUseDecalDirection: Boolean): Boolean;
var
  Decal, LastDecal: TXDecal;
  DecalSet: TXDecalSet;
  DecalInfo: TXDecalInfo;
  I, K, SubsetIndex, L, LastIndex, J, N, Count, HeightOfRiver: Integer;
  NearRiver: Boolean;
  RiverDecalInfo: TXRiverDecalInfo;
  X1, X2, Z1, Z2: Single;
  Angle, Angle2, Distance, TurnAngle, X, Z, MinAngle, MaxAngle, Angle3, Angle4, TestAngle, LastAngle, LastDistance, MinDistance: Single;
  LastRiverDecalInfo, LastBridgeDecalInfo: TXRiverDecalInfo;
  BridgeInfo: TXBridgeInfo;
  Switched, PrevSwitched, BridgeFound, IsNew, HasRivers, IsEnd, Intersected: Boolean;
  Subset: TXRiverDecalSubset;
  Turn, Point, V1, V2, V3, V4, Position, Direction, PrevPosition, Side, LastDirection, RiverSide, ToPoint,
    P1, P2, P3, P4: TAffineVector;

  function GetRandomBridge(ASubset: TXRiverDecalSubset): Integer;
  var
    I: Integer;
    RandomValue, Frequency, Sum: Single;
  begin
    Sum := 0;
    for I := 0 to ASubset.FBridges.Count - 1 do
      Sum := Sum + TXBridgePatternFreqs(ASubset.FBridges).BridgePatternFreq[I].FFrequency;
    RandomValue := Random;
    Frequency := 0;
    for I := 0 to ASubset.FBridges.Count - 1 do
    begin
      Frequency := Frequency + TXBridgePatternFreqs(ASubset.FBridges).BridgePatternFreq[I].FFrequency / Sum;
      if Frequency >= RandomValue then
      begin
        Result := I;
        Break;
      end;
    end;
  end;

begin
  Result := True;
  for I := APoints.Count - 1 downto 1 do
    if VectorDistance2D(APoints.Get(I), APoints.Get(I - 1)) < cXMathEpsilon then
      APoints.Delete(I);
  if APoints.Count < 2 then
    Exit;
  DecalSet := FDecalSetList.DecalSetByName[AName];
  if DecalSet = nil then
    Exit;
  if DecalSet.FDecalInfos.Count = 0 then
    Exit;
  FBridgeAdded := False;
  BuildBreakLinePoints(DecalSet, APoints);
  if (AStartDecal = nil) or (AStartDecalInfo = nil) then
  begin
    if VectorLength(ADirection) > cXMathEpsilon then
      Direction := ADirection
    else
      Direction := VectorSubtract(APoints.Get(1), APoints.Get(0));
    Direction[1] := 0;
    NormalizeVector(Direction);
    Side := VectorRotateAroundY(Direction, Pi / 2);
    if DecalSet.FEndDecalInfo.FTag <> nil then
      DecalInfo := DecalSet.FEndDecalInfo
    else
      DecalInfo := GetRandomDecalInfo(DecalSet);
    Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
    DecalInfo.FTag := Decal;
    Position := VectorAdd(APoints.Get(0), VectorScale(Direction, DecalSet.FScale * DecalInfo.FTag.FHeight / 2));
    Position[1] := 0;
    PrevPosition := Position;
    Decal.SetScaleFactor(AffineVectorMake(DecalSet.FScale, DecalSet.FScale, 0));
    Decal.Position.AsAffineVector := PrevPosition;
    Decal.TexRollAngle := GetAngleBetweenVectors(Direction, Decal.Direction.AsAffineVector);
  end
  else
  begin
    DecalInfo := AStartDecalInfo;
    Decal := AStartDecal;
    DecalInfo.FTag := Decal;
    PrevPosition := Decal.Position.AsAffineVector;
    Position := PrevPosition;
    Direction := VectorRotateAroundY(Decal.Direction.AsAffineVector, DegToRad(AStartDecal.TexRollAngle));
    if ASwitched then
      NegateVector(Direction);
    NormalizeVector(Direction);
    Side := VectorRotateAroundY(Direction, Pi / 2);
  end;
  FDecalList.Clear;
  FDecalInfoList.Clear;
  FSwitchedList.Clear;
  FDecalList.Add(Decal);
  FDecalInfoList.Add(DecalInfo);
  FSwitchedList.Add(Integer(ASwitched));
  FPrevDecalInfo := DecalInfo;
  Switched := False;
  PrevSwitched := False;
  if ACheckWater then
    with TXProject(FProject).GlobalMapGen do
    begin
      X1 := VectorSubtract(PrevPosition, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[0];
      X2 := VectorAdd(PrevPosition, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[0];
      Z1 := VectorSubtract(PrevPosition, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[2];
      Z2 := VectorAdd(PrevPosition, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[2];
      X := MinFloat(X1, X2);
      Z := MaxFloat(X1, X2);
      X1 := X;
      X2 := X;
      X := MinFloat(Z1, Z2);
      Z := MaxFloat(Z1, Z2);
      Z1 := X;
      Z2 := Z;
      for I := Floor(X1) to Floor(X2) do
        for J := Floor(Z1) to Floor(Z2) do
          if IsInRange(I + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(J + FMapHeight div 2, 0, FMapHeight - 1) then
            if GetWaterMapValue(I + FMapWidth div 2, J + FMapHeight div 2) = True then
              Result := False;
    end;
  for I := 0 to APoints.Count - 2 do
  begin
    IsEnd := False;
    Count := 0;
    Point := APoints.Get(I + 1);
    Point[1] := 0;
    if (FRiverDecalSetList.Count > 0) and (FRiverDecalSetList.RiverDecalSet[0].Count > 0) then
    begin
      HasRivers := True;
      HeightOfRiver := Round(FRiverDecalSetList.RiverDecalSet[0].RiverDecalSubSet[0].FRiverColor);
    end
    else
      HasRivers := False;
    LastAngle := 3.4E38;
    if I > 0 then
    begin
      V1 := VectorCombine(PrevPosition, Point, 0.5, 0.5);
      V4 := VectorSubtract(PrevPosition, Point);
      RotateVectorAroundY(V4, Pi / 2);
      V2 := VectorSubtract(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * DecalSet.FScale));
      if InfiniteLineIntersection(X, Z, V1[0], V1[2], V1[0] + V4[0], V1[2] + V4[2], V2[0], V2[2], V2[0] + Direction[2], V2[2] - Direction[0]) then
      begin
        Distance := Sqrt(Sqr(PrevPosition[0] - X) + Sqr(PrevPosition[2] - Z));
        TurnAngle := RadToDeg(ArcSin((FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * DecalSet.FScale / Distance) * 2);
        if not (TurnAngle > DecalSet.FTurnStep) then
          TurnAngle := DecalSet.FTurnStep;
      end
      else
        TurnAngle := DecalSet.FTurnStep;
    end
    else
      TurnAngle := 0;
    if (I = APoints.Count - 2) or ((TurnAngle <= DecalSet.FMaxTurnStep) and (VectorDistance2D(PrevPosition, APoints.Get(I + 1)) < VectorDistance2D(PrevPosition, APoints.Get(I + 2)))) then
    begin
      if (I = 0) and (AStartDecal = nil) then
        FNeedRotate := False
      else
        FNeedRotate := True;
      repeat
        LastDirection := Direction;
        if IsEnd then
          DecalInfo := DecalSet.FEndDecalInfo
        else
        begin
          Distance := MinFloat(VectorDistance2D(APoints.Get(0), PrevPosition), VectorDistance2D(Point, PrevPosition));
          if Distance >= AFrequencyDistance then
            DecalInfo := GetRandomDecalInfo(DecalSet)
          else
            DecalInfo := GetRandomDecalInfo(DecalSet, AFrequencyDistance / Distance);
        end;
        Switched := False;
        if DecalInfo.FTag <> nil then
        begin
          if not FNeedRotate then
          begin
            ToPoint := VectorSubtract(Point, PrevPosition);
            if (I = APoints.Count - 2) and IsEnd then
              Switched := True
            else if DecalInfo.FSwitch then
            begin
              if VectorCrossProduct(Direction, ToPoint)[1] > 0 then
                Switched := DecalInfo.FStartAngle >= DecalInfo.FEndAngle
              else
                Switched := DecalInfo.FStartAngle < DecalInfo.FEndAngle;
            end
            else
              Switched := False;
            Side := VectorRotateAroundY(Direction, Pi / 2);
            Position := VectorAdd(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.GetSwitchedEndDepth(PrevSwitched)) * DecalSet.FScale));
            Position := VectorAdd(Position, VectorScale(Side, FPrevDecalInfo.GetSwitchedEndShift(PrevSwitched) * -DecalSet.FScale));
            Angle := FPrevDecalInfo.GetSwitchedEndAngle(PrevSwitched) - DecalInfo.GetSwitchedStartAngle(Switched);
            Angle2 := GetAngleBetweenVectors(Direction, ToPoint) + Angle;
            MinAngle := -DecalInfo.FMaxRandomAngle;
            MaxAngle := DecalInfo.FMaxRandomAngle;
            Angle3 := Angle2 - RadToDeg(ArcSin(DecalSet.FCriticalDist / VectorDistance2D(Point, Direction)));
            Angle4 := Angle2 + RadToDeg(ArcSin(DecalSet.FCriticalDist / VectorDistance2D(Point, Direction)));
            TestAngle := Angle2;
            if IsInRange(TestAngle, MinAngle, MaxAngle) then
              Angle := Random * 2 * DecalInfo.FMaxRandomAngle + (Angle - DecalInfo.FMaxRandomAngle)
            else if TestAngle < MinAngle then
              Angle := Angle + DecalInfo.FMaxRandomAngle
            else
              Angle := Angle - DecalInfo.FMaxRandomAngle;
            Angle := DegToRad(Angle);
            V4 := Direction;
            RotateVectorAroundY(V4, Angle);
            Direction := V4;
            Side := VectorRotateAroundY(Direction, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Direction, (DecalInfo.FTag.FHeight / 2 - DecalInfo.GetSwitchedStartDepth(Switched)) * DecalSet.FScale));
            Position := VectorAdd(Position, VectorScale(Side, DecalInfo.GetSwitchedStartShift(Switched) * DecalSet.FScale));
          end
          else
          begin
            if (I = APoints.Count - 2) and IsEnd then
              Switched := True
            else if DecalInfo.FSwitch then
            begin
              if VectorCrossProduct(Direction, ToPoint)[1] > 0 then
                Switched := DecalInfo.FStartAngle >= DecalInfo.FEndAngle
              else
                Switched := DecalInfo.FStartAngle < DecalInfo.FEndAngle;
            end
            else
              Switched := False;
            V1 := VectorCombine(PrevPosition, Point, 0.5, 0.5);
            V4 := VectorSubtract(PrevPosition, Point);
            RotateVectorAroundY(V4, Pi / 2);
            V2 := VectorSubtract(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * DecalSet.FScale));
            if InfiniteLineIntersection(X, Z, V1[0], V1[2], V1[0] + V4[0], V1[2] + V4[2], V2[0], V2[2], V2[0] + Direction[2], V2[2] - Direction[0]) then
            begin
              Distance := Sqrt(Sqr(PrevPosition[0] - X) + Sqr(PrevPosition[2] - Z));
              TurnAngle := RadToDeg(ArcSin((FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * DecalSet.FScale / Distance) * 2);
              if not (TurnAngle > DecalSet.FTurnStep) then
                TurnAngle := DecalSet.FTurnStep;
            end
            else
              TurnAngle := DecalSet.FTurnStep;
            V3 := VectorAdd(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.GetSwitchedEndTurnDepth(PrevSwitched)) * DecalSet.FScale));
            V3 := VectorAdd(V3, VectorScale(Side, FPrevDecalInfo.GetSwitchedEndTurnShift(PrevSwitched) * -DecalSet.FScale));
            ToPoint := VectorSubtract(Point, V3);
            NormalizeVector(ToPoint);
            Angle := GetAngleBetweenVectors(Direction, ToPoint);
            Angle := Abs(Angle);
            LastAngle := Angle;
            if Angle > cXMathEpsilon then
            begin
              if Angle > TurnAngle then
                Angle2 := TurnAngle
              else
              begin
                Angle2 := Angle;
                FNeedRotate := False;
              end;
              if VectorCrossProduct(ToPoint, Direction)[1] > 0 then
                Angle2 := -Angle2;
              Angle2 := FPrevDecalInfo.GetSwitchedEndAngle(PrevSwitched) + Angle2 - DecalInfo.GetSwitchedStartAngle(Switched);
              Turn := VectorScale(Direction, (DecalInfo.FTag.FHeight / 2 - DecalInfo.GetSwitchedStartTurnDepth(Switched)) * DecalSet.FScale);
              RotateVectorAroundY(Turn, DegToRad(Angle2));
              Position := VectorAdd(V3, Turn);
              Direction := Turn;
              NormalizeVector(Direction);
              Side := VectorRotateAroundY(Direction, Pi / 2);
              Position := VectorAdd(Position, VectorScale(Side, DecalInfo.GetSwitchedStartTurnShift(Switched) * DecalSet.FScale));
            end
            else
              FNeedRotate := False;
          end;
          Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
          Decal.SetScaleFactor(AffineVectorMake(DecalSet.FScale, DecalSet.FScale, 0));
          Decal.Position.AsAffineVector := Position;
          with TXProject(FProject).GlobalMapGen do
            if GetAngleMapValue(Floor(FMapWidth div 2 + Position[0]), Floor(FMapHeight div 2 + Position[2])) > FRoadTerrainMaxAngle then
            begin
              Result := False;
              if ACheckWater then
                Exit;
            end;
          Inc(Count);
          V4 := Direction;
          if Switched then
            RotateVectorAroundY(V4, Pi);
          Decal.TexRollAngle := GetAngleBetweenVectors(V4, Decal.Direction.AsAffineVector);
          if HasRivers then
          begin
            BridgeFound := False;
            V3 := Decal.Position.AsAffineVector;
            V4 := VectorRotateAroundY(Decal.Direction.AsAffineVector, DegToRad(Decal.TexRollAngle));
            RiverSide := VectorRotateAroundY(V4, Pi / 2);
            V1 := VectorAdd(V3, VectorScale(V4, (Decal.FHeight / 2 - DecalInfo.GetSwitchedEndDepth(False)) * DecalSet.FScale));
            V1 := VectorAdd(V1, VectorScale(RiverSide, DecalInfo.GetSwitchedEndShift(False) * -DecalSet.FScale));
            V2 := VectorSubtract(V3, VectorScale(V4, (Decal.FHeight / 2 - DecalInfo.GetSwitchedStartDepth(False)) * DecalSet.FScale));
            V2 := VectorAdd(V2, VectorScale(RiverSide, DecalInfo.GetSwitchedStartShift(False) * -DecalSet.FScale));
            NearRiver := False;
            for L := -2 to 2 do
              for N := -2 to 2 do
                if TXProject(FProject).GlobalMapGen.GetRiverMapValue(Floor(TXProject(FProject).Map.FWidth div 2 + V1[0] + L), Floor(TXProject(FProject).Map.FHeight div 2 + V1[2] + N)) > -1 then
                begin
                  NearRiver := True;
                  SubsetIndex := TXProject(FProject).GlobalMapGen.GetRiverMapValue(Floor(TXProject(FProject).Map.FWidth div 2 + V1[0] + L), Floor(TXProject(FProject).Map.FHeight div 2 + V1[2] + N));
                end;
            if NearRiver then
              with TXProject(FProject).Map.DecalManager do
                if TXProject(FProject).GlobalMapGen.FRiverDecalFirstInd > -1 then
                  for J := TXProject(FProject).GlobalMapGen.FRiverDecalFirstInd to TXProject(FProject).GlobalMapGen.FRiverDecalLastInd do
                  begin
                    V3 := GetDecal(J).Position.AsAffineVector;
                    V4 := VectorRotateAroundY(GetDecal(J).Direction.AsAffineVector, DegToRad(GetDecal(J).TexRollAngle));
                    RiverSide := VectorRotateAroundY(V4, -Pi / 2);
                    RiverDecalInfo := FRiverDecalSetList.RiverDecalInfoByName[GetDecal(J).FSummerLibMaterialName];
                    if RiverDecalInfo <> nil then
                    begin
                      P1 := VectorAdd(V3, VectorScale(V4, (RiverDecalInfo.FTag.FHeight / 2 - RiverDecalInfo.FStartDepth) * RiverDecalInfo.FTag.Scale[0]));
                      P1 := VectorAdd(P1, VectorScale(RiverSide, RiverDecalInfo.FTag.Scale[0] * RiverDecalInfo.FStartShift));
                      P2 := VectorSubtract(V3, VectorScale(V4, (RiverDecalInfo.FTag.FHeight / 2 - RiverDecalInfo.FEndDepth) * RiverDecalInfo.FTag.Scale[0]));
                      P2 := VectorAdd(P2, VectorScale(RiverSide, RiverDecalInfo.FTag.Scale[0] * RiverDecalInfo.FEndShift));
                      P3 := VectorAdd(V3, VectorScale(V4, (RiverDecalInfo.FTag.FHeight / 2 - RiverDecalInfo.FEndDepth) * RiverDecalInfo.FTag.Scale[0]));
                      P3 := VectorAdd(P3, VectorScale(RiverSide, RiverDecalInfo.FTag.Scale[0] * RiverDecalInfo.FEndShift));
                      P4 := VectorSubtract(V3, VectorScale(V4, (RiverDecalInfo.FTag.FHeight / 2 - RiverDecalInfo.FStartDepth) * RiverDecalInfo.FTag.Scale[0]));
                      P4 := VectorAdd(P4, VectorScale(RiverSide, RiverDecalInfo.FTag.Scale[0] * RiverDecalInfo.FStartShift));
                      Intersected := LineIntersection(X, Z, V1[0], V1[2], V2[0], V2[2], P1[0], P1[2], P2[0], P2[2]);
                      if not Intersected then
                        Intersected := LineIntersection(X, Z, V1[0], V1[2], V2[0], V2[2], P3[0], P3[2], P4[0], P4[2]);
                    end
                    else
                      Intersected := False;
                    if Intersected then
                    begin
                      if FRiverDecalSetList.IsStartRiverDecalInfo(RiverDecalInfo) then
                        Result := False;
                      if Abs(RiverDecalInfo.FStartShift - RiverDecalInfo.FEndShift) > TXGlobalMapGenerator(FGlobalMapGen).FRiverDecalCurve then
                        Result := False;
                      if Abs(VectorAngleCosine(VectorSubtract(P2, P1), VectorSubtract(V1, V2))) > Abs(Cos(DegToRad(TXProject(FProject).GlobalMapGen.FMinBridgeAngle))) then
                        Result := False;
                      Subset := FRiverDecalSetList.RiverDecalSet[0].RiverDecalSubSet[SubsetIndex];
                      IsNew := True;
                      MinDistance := 3.4E38;
                      for K := 0 to TXGlobalMapGenerator(FGlobalMapGen).FBridgeInfoList.Count - 1 do
                        if TXGlobalMapGenerator(FGlobalMapGen).FBridgeInfoList.BridgeInfo[K].RiverDecal = GetDecal(J) then
                        begin
                          IsNew := False;
                          Break;
                        end;
                      if IsNew and not TXGlobalMapGenerator(FGlobalMapGen).FBridgeInfoList.IsDecalInList(GetDecal(J)) then
                      begin
                        BridgeFound := True;
                        V3 := AffineVectorMake(X, HeightOfRiver, Z);
                        with TXGlobalMapGenerator(FGlobalMapGen) do
                        begin
                          if FBridgeInfoList.Count - 1 > FLastBridgeIndex then
                            if VectorDistance2D(V3, FBridgeInfoList.BridgeInfo[FBridgeInfoList.Count - 1].Position) < FMinBridgeDistance then
                              Result := False;
                          for L := 0 to FBridgeInfoList.Count - 1 do
                            if VectorDistance2D(V3, FBridgeInfoList.BridgeInfo[L].Position) < MinDistance then
                              MinDistance := VectorDistance2D(V3, FBridgeInfoList.BridgeInfo[L].Position);
                          if MinDistance < FBridgeCollapseDist then
                            Break;
                          BridgeInfo := FBridgeInfoList.AddBridgeInfo;
                          if not FBridgeAdded then
                          begin
                            FBridgeAdded := True;
                            FBridgeInfo := BridgeInfo;
                            if AUseDecalDirection then
                            begin
                              V4 := VectorRotateAroundY(XVector, DegToRad(GetDecal(J).TexRollAngle));
                              BridgeInfo.Direction := V4;
                            end
                            else
                              BridgeInfo.Direction := Direction;
                          end
                          else
                            BridgeInfo.Direction := Direction;
                          V4 := VectorRotateAroundY(XVector, DegToRad(GetDecal(J).TexRollAngle));
                          BridgeInfo.Direction := V4;
                          BridgeInfo.Position := V3;
                          BridgeInfo.RiverDecal := GetDecal(J);
                          BridgeInfo.NeedDecal := False;
                          BridgeInfo.RiverSubsetIndex := FRiverDecalSetList.RiverDecalSet[0].IndexOf(Subset);
                          BridgeInfo.BridgeIndex := GetRandomBridge(Subset);
                          if VectorDotProduct(Direction, V4) > 0 then
                            Direction := V4
                          else
                            Direction := VectorNegate(V4);
                          Position := V3;
                          Position[1] := 0;
                          Position := VectorAdd(Position, VectorScale(Direction, TXBridgePatternFreqs(Subset.FBridges).BridgePatternFreq[BridgeInfo.BridgeIndex].FSize / 2));
                          DecalInfo := DecalSet.FEndDecalInfo;
                          Angle2 := GetAngleBetweenVectors(Direction, Decal.Direction.AsAffineVector);
                          Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
                          Decal.SetScaleFactor(AffineVectorMake(DecalSet.FScale, DecalSet.FScale, 0));
                          Decal.Position.AsAffineVector := VectorSubtract(Position, VectorScale(Direction, TXBridgePatternFreqs(Subset.FBridges).BridgePatternFreq[BridgeInfo.BridgeIndex].FSize));
                          Decal.TexRollAngle := Angle2;
                          Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
                          Decal.SetScaleFactor(AffineVectorMake(DecalSet.FScale, DecalSet.FScale, 0));
                          Decal.Position.AsAffineVector := Position;
                          Decal.TexRollAngle := Angle2 + 180;
                        end;
                        Break;
                      end;
                    end;
                  end;
          end;
          if ACheckWater then
            with TXProject(FProject).GlobalMapGen do
            begin
              X1 := VectorSubtract(Position, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[0];
              X2 := VectorAdd(Position, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[0];
              Z1 := VectorSubtract(Position, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[2];
              Z2 := VectorAdd(Position, VectorScale(Direction, Decal.Scale[0] * Decal.FHeight / 2))[2];
              X := MinFloat(X1, X2);
              Z := MaxFloat(X1, X2);
              X1 := X;
              X2 := Z;
              X := MinFloat(Z1, Z2);
              Z := MaxFloat(Z1, Z2);
              Z1 := X;
              Z2 := Z;
              for J := Floor(X1) to Floor(X2) do
                for K := Floor(Z1) to Floor(Z2) do
                  if IsInRange(J + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(K + FMapHeight div 2, 0, FMapHeight - 1) then
                    if GetWaterMapValue(J + FMapWidth div 2, K + FMapHeight div 2) = True then
                      Result := False;
            end;
          DecalInfo.FTag := Decal;
          FPrevDecalInfo := DecalInfo;
          PrevSwitched := Switched;
          PrevPosition := Position;
          if IsEnd and (DecalSet.FEndDecalInfo = DecalInfo) then
            Break;
          with DecalSet.FEndDecalInfo do
            if (I = APoints.Count - 2) and (FTag <> nil) then
            begin
              IsEnd := DecalSet.FScale * DecalSet.FCriticalDist + DecalSet.FScale * FTag.FHeight > VectorDistance2D(Position, Point);
              IsEnd := IsEnd or (DecalSet.FScale * FPrevDecalInfo.FTag.FHeight > VectorDistance2D(Position, Point));
            end
            else if DecalSet.FScale * FPrevDecalInfo.FTag.FHeight > VectorDistance2D(PrevPosition, Point) then
              Break;
        end;
      until False;
    end;
    FDecalList.Add(Decal);
    FDecalInfoList.Add(DecalInfo);
    FSwitchedList.Add(Integer(Switched));
  end;
end;

procedure TXDecalSetManager.BuildRiverConnections(AName: string; APoints: TAffineVectorList; AStartDecal: TXDecal; AStartDecalInfo: TXRiverDecalInfo; AStart, ADelta, AEndStart, AEndDelta, ASwitched, AMarkRiverMap: Boolean);
var
  Decal: TXDecal;
  DecalSet: TXRiverDecalSet;
  Subset, PrevSubset: TXRiverDecalSubset;
  DecalInfo: TXRiverDecalInfo;
  TransitionInfo: TXTransitionDecalInfo;
  I, K, LastIndex, StartColor, EndColor, Radius, MapX, MapZ, Passes, J, OffsetX, OffsetZ: Integer;
  X1, X2, Z1, Z2: Single;
  Angle, Angle2, Distance, TurnAngle, X, Z, MinAngle, MaxAngle, TestAngle, LastAngle, Height, StartHeight, Depth, LowestHeight: Single;
  Switched, PrevSwitched, IsEnd, IsTurned, IsRegular: Boolean;
  Turn, Point, V1, V2, V3, V4, Position, Direction, PrevPosition, Side, ToPoint: TAffineVector;
begin
  for I := APoints.Count - 1 downto 1 do
    if VectorDistance2D(APoints.Get(I), APoints.Get(I - 1)) < cXMathEpsilon then
      APoints.Delete(I);
  if APoints.Count < 2 then
    Exit;
  DecalSet := FRiverDecalSetList.RiverDecalSetByName[AName];
  if DecalSet = nil then
    Exit;
  StartColor := Round(APoints.Get(1)[1]);
  Subset := DecalSet.RiverDecalSubSetByRiverColor[StartColor];
  if Subset = nil then
    Exit;
  if Subset.FDecalInfos.Count = 0 then
    Exit;
  if (AStartDecal = nil) or (AStartDecalInfo = nil) then
  begin
    Direction := VectorSubtract(APoints.Get(1), APoints.Get(0));
    Direction[1] := 0;
    NormalizeVector(Direction);
    Side := VectorRotateAroundY(Direction, Pi / 2);
    if AStart then
      DecalInfo := GetRandomRiverDecalInfo(Subset.FStartDecalList)
    else if ADelta then
      DecalInfo := GetRandomRiverDecalInfo(Subset.FDeltaDecalList)
    else
      DecalInfo := GetRandomRiverDecalInfo(Subset.FDecalInfos);
    Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
    Position := VectorAdd(APoints.Get(0), VectorScale(Direction, Subset.FScale * DecalInfo.FTag.FHeight / 2));
    Position[1] := 0;
    PrevPosition := Position;
    Decal.SetScaleFactor(AffineVectorMake(Subset.FScale, Subset.FScale, 0));
    Decal.Position.AsAffineVector := PrevPosition;
    X := PrevPosition[0];
    Z := PrevPosition[2];
    with TXGlobalMapGenerator(FGlobalMapGen) do
    begin
      Depth := Subset.FScale * Decal.FHeight * FRiverDepthFactor;
      StartHeight := GetHeightData(Round(X) + FMapWidth div 2, Round(Z) + FMapHeight div 2) - Depth;
    end;
    Decal.TexRollAngle := GetAngleBetweenVectors(Direction, Decal.Direction.AsAffineVector);
    if ADelta then
      Decal.TexRollAngle := Decal.TexRollAngle + 180;
    PrevSwitched := False;
  end
  else
  begin
    DecalInfo := AStartDecalInfo;
    Decal := AStartDecal;
    PrevSwitched := ASwitched;
    X := AStartDecal.Position.AsAffineVector[0];
    Z := AStartDecal.Position.AsAffineVector[2];
    with TXGlobalMapGenerator(FGlobalMapGen) do
    begin
      Depth := Subset.FScale * Decal.FHeight * FRiverDepthFactor;
      StartHeight := GetHeightData(Round(X) + FMapWidth div 2, Round(Z) + FMapHeight div 2) - Depth;
    end;
    PrevPosition := Decal.Position.AsAffineVector;
    Position := PrevPosition;
    Direction := VectorRotateAroundY(Decal.Direction.AsAffineVector, DegToRad(AStartDecal.TexRollAngle));
    Direction[1] := 0;
    V1 := VectorSubtract(APoints.Get(1), PrevPosition);
    if APoints.Count > 2 then
    begin
      V2 := VectorSubtract(APoints.Get(2), APoints.Get(1));
      V1 := VectorAdd(V1, V2);
    end;
    V1[1] := 0;
    if VectorDotProduct(Direction, V1) < 0 then
    begin
      RotateVectorAroundY(Direction, Pi);
      PrevSwitched := not PrevSwitched;
    end;
    NormalizeVector(Direction);
    Side := VectorRotateAroundY(Direction, Pi / 2);
  end;
  FDecalList.Clear;
  FRiverDecalInfoList.Clear;
  FSwitchedList.Clear;
  FDecalList.Add(Decal);
  FRiverDecalInfoList.Add(DecalInfo);
  FSwitchedList.Add(Integer(ASwitched));
  FPrevDecalInfo := DecalInfo;
  Switched := False;
  IsEnd := False;
  if AMarkRiverMap then
    with TXProject(FProject).GlobalMapGen do
    begin
      X1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
      X2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
      Z1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
      Z2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
      X := MinFloat(X1, X2);
      Z := MaxFloat(X1, X2);
      X1 := X;
      X2 := Z;
      X := MinFloat(Z1, Z2);
      Z := MaxFloat(Z1, Z2);
      Z1 := X;
      Z2 := Z;
      for J := Floor(X1) to Floor(X2) do
        for K := Floor(Z1) to Floor(Z2) do
          if IsInRange(J + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(K + FMapHeight div 2, 0, FMapHeight - 1) then
            SetRiverMapValue(J + FMapWidth div 2, K + FMapHeight div 2, DecalSet.IndexOf(Subset));
    end;
  IsRegular := True;
  for I := 0 to APoints.Count - 2 do
  begin
    PrevSubset := Subset;
    Subset := DecalSet.RiverDecalSubSetByRiverColor[Round(APoints.Get(I + 1)[1])];
    if Subset = nil then
      Continue;
    Point := APoints.Get(I + 1);
    Point[1] := 0;
    LastAngle := 3.4E38;
    IsEnd := False;
    if I > 0 then
    begin
      V1 := VectorCombine(PrevPosition, Point, 0.5, 0.5);
      V4 := VectorSubtract(PrevPosition, Point);
      RotateVectorAroundY(V4, Pi / 2);
      V2 := VectorSubtract(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * Decal.Scale[0]));
      if InfiniteLineIntersection(X, Z, V1[0], V1[2], V1[0] + V4[0], V1[2] + V4[2], V2[0], V2[2], V2[0] + Direction[2], V2[2] - Direction[0]) then
      begin
        Distance := Sqrt(Sqr(PrevPosition[0] - X) + Sqr(PrevPosition[2] - Z));
        TurnAngle := RadToDeg(ArcSin((FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * Decal.Scale[0] / Distance) * 2);
        if not (TurnAngle > Subset.FTurnStep) then
          TurnAngle := Subset.FTurnStep;
      end
      else
        TurnAngle := Subset.FTurnStep;
    end
    else
      TurnAngle := 0;
    if (I = APoints.Count - 2) or ((TurnAngle <= Subset.FMaxTurnStep) and (VectorDistance2D(PrevPosition, APoints.Get(I + 1)) < VectorDistance2D(PrevPosition, APoints.Get(I + 2)))) then
    begin
      if (I = 0) and (AStartDecal = nil) then
        FNeedRotate := False
      else
        FNeedRotate := True;
      while True do
      begin
        if (AStartDecal <> nil) and (Subset.FScale * Subset.FMergePointsDistance > VectorDistance2D(PrevPosition, APoints.Get(0))) then
        begin
          DecalInfo := Subset.FDecalInfos.GetMostFrequentDecalInfo;
          IsRegular := False;
        end
        else if not IsEnd then
          DecalInfo := GetRandomRiverDecalInfo(Subset.FDecalInfos)
        else
        begin
          if AEndStart then
            DecalInfo := GetRandomRiverDecalInfo(Subset.FStartDecalList);
          if AEndDelta then
            DecalInfo := GetRandomRiverDecalInfo(Subset.FDeltaDecalList);
        end;
        Switched := False;
        if IsEnd then
          FNeedRotate := False;
        if (DecalInfo <> nil) and (DecalInfo.FTag <> nil) then
        begin
          if not FNeedRotate then
          begin
            ToPoint := VectorSubtract(Point, PrevPosition);
            if (I = APoints.Count - 2) and IsEnd then
            begin
              if AEndStart then
                Switched := True
              else if AEndDelta then
                Switched := False;
            end
            else if DecalInfo.FSwitch then
            begin
              if VectorCrossProduct(Direction, ToPoint)[1] > 0 then
                Switched := DecalInfo.FStartAngle >= DecalInfo.FEndAngle
              else
                Switched := DecalInfo.FStartAngle < DecalInfo.FEndAngle;
            end
            else
              Switched := False;
            Position := VectorAdd(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.GetSwitchedEndDepth(PrevSwitched)) * Decal.Scale[0]));
            Side := VectorRotateAroundY(Direction, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Side, FPrevDecalInfo.GetSwitchedEndShift(PrevSwitched) * -Decal.Scale[0]));
            Angle := FPrevDecalInfo.GetSwitchedEndAngle(PrevSwitched) - DecalInfo.GetSwitchedStartAngle(Switched);
            Angle2 := GetAngleBetweenVectors(Direction, ToPoint) + Angle;
            MinAngle := -DecalInfo.FMaxRandomAngle;
            MaxAngle := DecalInfo.FMaxRandomAngle;
            TestAngle := Angle2;
            if IsInRange(TestAngle, MinAngle, MaxAngle) then
              Angle := Random * 2 * DecalInfo.FMaxRandomAngle + (Angle - DecalInfo.FMaxRandomAngle)
            else if TestAngle < MinAngle then
              Angle := Angle + DecalInfo.FMaxRandomAngle
            else
              Angle := Angle - DecalInfo.FMaxRandomAngle;
            Angle := DegToRad(Angle);
            V4 := Direction;
            RotateVectorAroundY(V4, Angle);
            Direction := V4;
            Side := VectorRotateAroundY(Direction, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Direction, (DecalInfo.FTag.FHeight / 2 - DecalInfo.GetSwitchedStartDepth(Switched)) * Subset.FScale));
            Position := VectorAdd(Position, VectorScale(Side, DecalInfo.GetSwitchedStartShift(Switched) * Subset.FScale));
          end
          else
          begin
            if (I = APoints.Count - 2) and IsEnd then
            begin
              if AEndStart then
                Switched := True
              else if AEndDelta then
                Switched := False;
            end
            else if DecalInfo.FSwitch then
            begin
              if VectorCrossProduct(Direction, ToPoint)[1] > 0 then
                Switched := DecalInfo.FStartAngle >= DecalInfo.FEndAngle
              else
                Switched := DecalInfo.FStartAngle < DecalInfo.FEndAngle;
            end
            else
              Switched := False;
            V1 := VectorCombine(PrevPosition, Point, 0.5, 0.5);
            V4 := VectorSubtract(PrevPosition, Point);
            RotateVectorAroundY(V4, Pi / 2);
            V2 := VectorSubtract(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * Decal.Scale[0]));
            if InfiniteLineIntersection(X, Z, V1[0], V1[2], V1[0] + V4[0], V1[2] + V4[2], V2[0], V2[2], V2[0] + Direction[2], V2[2] - Direction[0]) then
            begin
              Distance := Sqrt(Sqr(PrevPosition[0] - X) + Sqr(PrevPosition[2] - Z));
              TurnAngle := RadToDeg(ArcSin((FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.FStartTurnDepth) * Decal.Scale[0] / Distance) * 2);
              if not (TurnAngle > Subset.FTurnStep) then
                TurnAngle := Subset.FTurnStep;
            end
            else
              TurnAngle := Subset.FTurnStep;
            V3 := VectorAdd(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.GetSwitchedEndTurnDepth(PrevSwitched)) * Decal.Scale[0]));
            V3 := VectorAdd(V3, VectorScale(Side, FPrevDecalInfo.GetSwitchedEndTurnShift(PrevSwitched) * -Decal.Scale[0]));
            ToPoint := VectorSubtract(Point, V3);
            NormalizeVector(ToPoint);
            Angle := GetAngleBetweenVectors(Direction, ToPoint);
            Angle := Abs(Angle);
            if Abs(LastAngle - Angle) < TurnAngle / 8 then
            begin
            end;
            LastAngle := Angle;
            if Angle < cXMathEpsilon then
              FNeedRotate := False;
            if Angle > TurnAngle then
              Angle2 := TurnAngle
            else
            begin
              Angle2 := Angle;
              FNeedRotate := False;
            end;
            if VectorCrossProduct(ToPoint, Direction)[1] > 0 then
              Angle2 := -Angle2;
            Angle2 := FPrevDecalInfo.GetSwitchedEndAngle(PrevSwitched) + Angle2 - DecalInfo.GetSwitchedStartAngle(Switched);
            Turn := VectorScale(Direction, (DecalInfo.FTag.FHeight / 2 - DecalInfo.GetSwitchedStartTurnDepth(Switched)) * Subset.FScale);
            RotateVectorAroundY(Turn, DegToRad(Angle2));
            Position := VectorAdd(V3, Turn);
            Direction := Turn;
            NormalizeVector(Direction);
            Side := VectorRotateAroundY(Direction, Pi / 2);
            Position := VectorAdd(Position, VectorScale(Side, DecalInfo.GetSwitchedStartTurnShift(Switched) * Subset.FScale));
          end;
          Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(DecalInfo.FName);
          Decal.SetScaleFactor(AffineVectorMake(Subset.FScale, Subset.FScale, 0));
          Decal.Position.AsAffineVector := Position;
          PrevSubset := Subset;
          X := Position[0];
          Z := Position[2];
          with TXGlobalMapGenerator(FGlobalMapGen) do
          begin
            MapX := Round(X) + FMapWidth div 2;
            MapZ := Round(Z) + FMapHeight div 2;
            GetHeightData(MapX, MapZ);
            Depth := Subset.FScale * Decal.FHeight * FRiverDepthFactor;
            Radius := Round(Subset.FScale * Decal.FHeight * FRiverPlateauFactor + FRiverMinPlateauRadius);
            LowestHeight := 3.4E38;
            for OffsetX := -Radius to Radius do
              for OffsetZ := -Radius to Radius do
                if GetHeightData(MapX + OffsetX, MapZ + OffsetZ) < LowestHeight then
                  LowestHeight := GetHeightData(MapX + OffsetX, MapZ + OffsetZ);
            LowestHeight := LowestHeight - Depth;
            for OffsetX := -Radius to Radius do
              for OffsetZ := -Radius to Radius do
              begin
                Height := GetHeightData(MapX + OffsetX, MapZ + OffsetZ);
                if (MapX + OffsetX >= 0) and (MapX + OffsetX < FMapWidth) and (MapZ + OffsetZ >= 0) and (MapZ + OffsetZ < FMapHeight) then
                  if LowestHeight - Height < FSurfaceMap[MapX + OffsetX, MapZ + OffsetZ] then
                    FSurfaceMap[MapX + OffsetX, MapZ + OffsetZ] := LowestHeight - Height;
              end;
            Radius := Round(Subset.FScale * Decal.FHeight * FRiverSmRadiusFactor);
            Passes := Round(Subset.FScale * Decal.FHeight * FRiverSmPassesFactor);
            for J := 1 to Passes do
              SmoothFinalHeightMap(MapX, MapZ, Radius);
          end;
          V4 := Direction;
          if Switched then
            RotateVectorAroundY(V4, Pi);
          Decal.TexRollAngle := GetAngleBetweenVectors(V4, Decal.Direction.AsAffineVector);
          if AMarkRiverMap then
            with TXProject(FProject).GlobalMapGen do
            begin
              V3 := VectorScale(Direction, Subset.FScale * Decal.FHeight / 2);
              X1 := VectorSubtract(Position, V3)[0];
              X2 := VectorAdd(Position, V3)[0];
              Z1 := VectorSubtract(Position, V3)[2];
              Z2 := VectorAdd(Position, V3)[2];
              X := MinFloat(X1, X2);
              Z := MaxFloat(X1, X2);
              X1 := X;
              X2 := Z;
              X := MinFloat(Z1, Z2);
              Z := MaxFloat(Z1, Z2);
              Z1 := X;
              Z2 := Z;
              for J := Floor(X1) to Floor(X2) do
                for K := Floor(Z1) to Floor(Z2) do
                  if IsInRange(J + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(K + FMapHeight div 2, 0, FMapHeight - 1) then
                    SetRiverMapValue(J + FMapWidth div 2, K + FMapHeight div 2, DecalSet.IndexOf(Subset));
            end;
          IsTurned := False;
          V1 := VectorSubtract(Point, PrevPosition);
          V2 := VectorSubtract(Position, PrevPosition);
          if Cos(DegToRad(Subset.FCircularAngle)) > VectorAngleCosine(V1, V2) then
            IsTurned := True;
          PrevPosition := Position;
          FPrevDecalInfo := DecalInfo;
          PrevSwitched := Switched;
          if IsTurned then
            Break;
          if IsEnd then
            Break;
          if (Subset.FScale * Subset.FCriticalDist > VectorDistance2D(PrevPosition, Point)) or (Subset.FScale * FPrevDecalInfo.FTag.FHeight >= VectorDistance2D(PrevPosition, Point)) then
            if (I = APoints.Count - 2) and (AEndStart or AEndDelta) then
              IsEnd := True
            else
              Break;
        end;
      end;
    end;
    if (I < APoints.Count - 2) and (Round(APoints.Get(I)[1]) <> Round(APoints.Get(I + 1)[1])) then
    begin
      X1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
      X2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
      Z1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
      Z2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
      X := MinFloat(X1, X2);
      Z := MaxFloat(X1, X2);
      X1 := X;
      X2 := Z;
      X := MinFloat(Z1, Z2);
      Z := MaxFloat(Z1, Z2);
      Z1 := X;
      Z2 := Z;
      with TXProject(FProject).GlobalMapGen do
        for J := Floor(X1) to Floor(X2) do
          for K := Floor(Z1) to Floor(Z2) do
            if IsInRange(J + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(K + FMapHeight div 2, 0, FMapHeight - 1) then
              SetRiverMapValue(J + FMapWidth div 2, K + FMapHeight div 2, DecalSet.IndexOf(Subset));
      StartColor := Round(APoints.Get(I)[1]);
      EndColor := Round(APoints.Get(I + 1)[1]);
      TransitionInfo := nil;
      for J := 0 to DecalSet.FTransitionDecals.Count - 1 do
        if ((DecalSet.FTransitionDecals.TransitionDecalInfo[J].FStartRiverColor = StartColor) and (DecalSet.FTransitionDecals.TransitionDecalInfo[J].FEndRiverColor = EndColor)) or
          ((DecalSet.FTransitionDecals.TransitionDecalInfo[J].FStartRiverColor = EndColor) and (DecalSet.FTransitionDecals.TransitionDecalInfo[J].FEndRiverColor = StartColor)) then
        begin
          TransitionInfo := DecalSet.FTransitionDecals.TransitionDecalInfo[J];
          Break;
        end;
      if TransitionInfo = nil then
        FRiverDecalInfoList.Add(DecalInfo)
      else
      begin
        Switched := DecalSet.FTransitionDecals.TransitionDecalInfo[J].FStartRiverColor = EndColor;
        ToPoint := VectorSubtract(Point, PrevPosition);
        Position := VectorAdd(PrevPosition, VectorScale(Direction, (FPrevDecalInfo.FTag.FHeight / 2 - FPrevDecalInfo.GetSwitchedEndDepth(PrevSwitched)) * Decal.Scale[0]));
        Angle := FPrevDecalInfo.GetSwitchedEndAngle(PrevSwitched) - TransitionInfo.GetSwitchedStartAngle(Switched);
        Angle := DegToRad(Angle);
        V4 := Direction;
        RotateVectorAroundY(V4, Angle);
        Direction := V4;
        Side := VectorRotateAroundY(Direction, Pi / 2);
        Position := VectorAdd(Position, VectorScale(Direction, (DecalInfo.FTag.FHeight / 2 - DecalInfo.GetSwitchedStartDepth(Switched)) * Subset.FScale));
        Position := VectorAdd(Position, VectorScale(Side, DecalInfo.GetSwitchedStartShift(Switched) * Subset.FScale));
        Position := VectorAdd(Position, VectorScale(Side, FPrevDecalInfo.GetSwitchedEndShift(PrevSwitched) * -Decal.Scale[0]));
        Decal := TXProject(FProject).Map.DecalManager.AddNewDecal(TransitionInfo.FName);
        Decal.SetScaleFactor(AffineVectorMake(TransitionInfo.FScale, TransitionInfo.FScale, 0));
        Decal.Position.AsAffineVector := Position;
        if VectorDistance2D(Decal.Position.AsAffineVector, APoints.Get(I)) < VectorDistance2D(TXDecal(FDecalList.Get(FDecalList.Count - 1)).Position.AsAffineVector, APoints.Get(I)) then
        begin
          FDecalList.Delete(FDecalList.Count - 1);
          FSwitchedList.Delete(FSwitchedList.Count - 1);
          FDecalList.Add(Decal);
          FSwitchedList.Add(Integer(Switched));
        end;
        X := Position[0];
        Z := Position[2];
        with TXGlobalMapGenerator(FGlobalMapGen) do
        begin
          MapX := Round(X) + FMapWidth div 2;
          MapZ := Round(Z) + FMapHeight div 2;
          GetHeightData(MapX, MapZ);
          Depth := Subset.FScale * Decal.FHeight * TXGlobalMapGenerator(FGlobalMapGen).FRiverDepthFactor;
          Radius := Round(Subset.FScale * Decal.FHeight * FRiverPlateauFactor + FRiverMinPlateauRadius);
          LowestHeight := 3.4E38;
          for OffsetX := -Radius to Radius do
            for OffsetZ := -Radius to Radius do
              if GetHeightData(MapX + OffsetX, MapZ + OffsetZ) < LowestHeight then
                LowestHeight := GetHeightData(MapX + OffsetX, MapZ + OffsetZ);
          LowestHeight := LowestHeight - Depth;
          for OffsetX := -Radius to Radius do
            for OffsetZ := -Radius to Radius do
            begin
              Height := GetHeightData(MapX + OffsetX, MapZ + OffsetZ);
              if (MapX + OffsetX >= 0) and (MapX + OffsetX < FMapWidth) and (MapZ + OffsetZ >= 0) and (MapZ + OffsetZ < FMapHeight) then
                if LowestHeight - Height < FSurfaceMap[MapX + OffsetX, MapZ + OffsetZ] then
                  FSurfaceMap[MapX + OffsetX, MapZ + OffsetZ] := LowestHeight - Height;
            end;
          Radius := Round(Subset.FScale * Decal.FHeight * FRiverSmRadiusFactor);
          Passes := Round(Subset.FScale * Decal.FHeight * FRiverSmPassesFactor);
          for J := 1 to Passes do
            SmoothFinalHeightMap(MapX, MapZ, Radius);
        end;
        V4 := Direction;
        if Switched then
          RotateVectorAroundY(V4, Pi);
        Decal.TexRollAngle := GetAngleBetweenVectors(V4, Decal.Direction.AsAffineVector);
        PrevPosition := Position;
        FPrevDecalInfo := TransitionInfo;
        PrevSwitched := Switched;
        FRiverDecalInfoList.Add(TransitionInfo);
        X1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
        X2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[0];
        Z1 := VectorSubtract(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
        Z2 := VectorAdd(PrevPosition, VectorScale(Direction, Subset.FScale * Decal.FHeight / 2))[2];
        X := MinFloat(X1, X2);
        Z := MaxFloat(X1, X2);
        X1 := X;
        X2 := Z;
        X := MinFloat(Z1, Z2);
        Z := MaxFloat(Z1, Z2);
        Z1 := X;
        Z2 := Z;
        with TXProject(FProject).GlobalMapGen do
          for J := Floor(X1) to Floor(X2) do
            for K := Floor(Z1) to Floor(Z2) do
              if IsInRange(J + FMapWidth div 2, 0, FMapWidth - 1) and IsInRange(K + FMapHeight div 2, 0, FMapHeight - 1) then
                SetRiverMapValue(J + FMapWidth div 2, K + FMapHeight div 2, DecalSet.IndexOf(Subset));
      end;
    end
    else
      FRiverDecalInfoList.Add(DecalInfo);
    FDecalList.Add(Decal);
    FSwitchedList.Add(Integer(Switched));
  end;
end;

function TXDecalSetManager.Random: Single; {@009846A4}
begin
end;

function TXDecalSetManager.Random(Index: Integer): Integer; {@0098474C}
begin
end;

function TXDecalInfoList.GetDecalInfoByDecalName(const S: string): TXDecalInfo;
begin
end;

function TXDecalInfoList.GetRandomDecalInfo: TXDecalInfo;
begin
end;

procedure TXDecalInfoList.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

destructor TXDecalSet.Destroy;
begin
end;

procedure TXDecalSet.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXDecalSetList.BuildBreakLinePoints(ADecalSet: TXDecalSet; AValue: TAffineVectorList);
begin
end;

function TXDecalSetList.Random: Single;
begin
end;

function TXDecalSetList.Random(Index: Integer): Integer;
begin
end;

function TXRiverDecalInfoList.GetRandomRiverDecalInfo: TXRiverDecalInfo;
begin
end;

procedure TXRiverDecalInfoList.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

destructor TXRiverDecalSubset.Destroy;
begin
end;

procedure TXRiverDecalSubset.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXRiverDecalSet.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXRiverDecalSetList.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXRiverDecalSetList.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXTransitionDecalSet.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
end;

procedure TXTransitionDecalSet.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
end;

end.
