unit XSkyDome;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWSerializer, OSWTexture, OSWScene, XDateTimeManager, XColorTable, XStars, OSWVectorTypes;

type
  TXSkyDomeBand = class;
  TXSkyDome = class;

  { InstanceSize 36 }
  TXSkyDomeBand = class(TObject)
  public
    FStartAngle: Single; // +4
    FStopAngle: Single; // +8
    FStartColor: TOSWColor; // +C
    FStopColor: TOSWColor; // +10
    FSlices: Integer; // +14
    FStacks: Integer; // +18
    FStartAngleUV: Single; // +1C
    FStopAngleUV: Single; // +20
    destructor Destroy; override; // @005A1B74
    constructor Create; // @005A1AF8
    procedure Assign(Source: TXSkyDomeBand); // @005A1BAC
    procedure BuildList(var rci: TRenderContextInfo); // @005A1E48
    procedure BuildListBlend(var rci: TRenderContextInfo; Alpha: Single); // @005A217C
    procedure BuildListNoVERCol(var rci: TRenderContextInfo); // @005A23E0
    procedure SetStartAngle(Value: Single); // @005A24D0
    procedure SetStartColor(AColor: TOSWColor); // @005A2504
    procedure SetStopAngle(Value: Single); // @005A2510
    procedure SetStopColor(AColor: TOSWColor); // @005A2544
    procedure SetSlices(Value: Integer); // @005A2550
    procedure SetStacks(Value: Integer); // @005A2564
    function LoadFromStruct(Parser: TOSWParserStruct): Boolean; // @005A2578
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @005A2720
    property Slices: Integer read FSlices write SetSlices;
    property Stacks: Integer read FStacks write SetStacks;
    property StartAngle: Single read FStartAngle write SetStartAngle;
    property StartAngleUV: Single read FStartAngleUV write FStartAngleUV;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StopAngle: Single read FStopAngle write SetStopAngle;
    property StopAngleUV: Single read FStopAngleUV write FStopAngleUV;
    property StopColor: TOSWColor read FStopColor write SetStopColor;
  end;

  { InstanceSize 236 }
  TXSkyDome = class(TOSWCameraInvariantObject)
  public
    FVisible: Boolean; // +B0
    FActive: Boolean; // +B1
    FUpSkyDomeBand: TXSkyDomeBand; // +B4
    FDownSkyDomeBand: TXSkyDomeBand; // +B8
    FDateTimeManager: TXDateTimeManager; // +BC
    FColorTableInterface: TXColorTableInterface; // +C0
    FStars: TXStars; // +C4
    FFileName: string; // +C8
    FMaterialLibraryFileName: string; // +CC
    FScaleFactor: TOSWCoordinates; // +D0
    FBlendLibMaterial: TOSWLibMaterial; // +D4
    FBlendAlpha: Single; // +D8
    FBlendMode: Boolean; // +DC
    FFocalLength: Single; // +E0
    FSceneScaleX: Single; // +E4
    FSceneScaleY: Single; // +E8
    procedure Assign(Source: TPersistent); override; // @005A3518
    constructor Create(AOwner: TComponent); override; // @005A28A4
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005A2A34
    procedure BuildList(var rci: TRenderContextInfo); override; // @005A2BA8
    destructor Destroy; override; // @005A29D4
    procedure ApplyProjectionMatrix(var rci: TRenderContextInfo); // @005A2AE4
    procedure PrepareData; // @005A3630
    procedure PrepareSkyDomeBand; // @005A37CC
    procedure SetUpSkyDomeBand(Value: TXSkyDomeBand); // @005A38C0
    procedure SetDownSkyDomeBand(Value: TXSkyDomeBand); // @005A38CC
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @005A38D8
    procedure SetColorTableInterface(Value: TXColorTableInterface); // @005A38EC
    procedure LoadFromFile(const AFileName: string); // @005A38F4
    procedure LoadFromStream(Stream: TStream); // @005A3960
    procedure SaveToFile(const S: string); // @005A3C98
    procedure SaveToStream(Stream: TStream); // @005A3CE8
    procedure LoadFromBinStream(Stream: TStream); // @005A3FB8
    procedure SaveToBinStream(Stream: TStream); // @005A421C
    property Visible: Boolean read FVisible write FVisible;
    property Active: Boolean read FActive write FActive;
    property UpSkyDomeBand: TXSkyDomeBand read FUpSkyDomeBand write SetUpSkyDomeBand;
    property DownSkyDomeBand: TXSkyDomeBand read FDownSkyDomeBand write SetDownSkyDomeBand;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property Stars: TXStars read FStars;
    property FileName: string read FFileName;
    property MaterialLibraryFileName: string read FMaterialLibraryFileName;
    property ScaleFactor: TOSWCoordinates read FScaleFactor;
    property BlendLibMaterial: TOSWLibMaterial read FBlendLibMaterial write FBlendLibMaterial;
    property BlendAlpha: Single read FBlendAlpha write FBlendAlpha;
    property BlendMode: Boolean read FBlendMode write FBlendMode;
    property FocalLength: Single read FFocalLength write FFocalLength;
    property SceneScaleX: Single read FSceneScaleX write FSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write FSceneScaleY;
  end;

const
  ctOSWCameraInvarianceMode: array[TOSWCameraInvarianceMode] of string = (
    'cimNone', 'cimPosition', 'cimOrientation');


implementation

uses
  OSWGeometry, OSWApplicationFileIO;


constructor TXSkyDomeBand.Create; {@005A1AF8}
begin
end;

destructor TXSkyDomeBand.Destroy; {@005A1B74}
begin
end;

procedure TXSkyDomeBand.Assign(Source: TXSkyDomeBand); {@005A1BAC}
begin
end;

procedure TXSkyDomeBand.BuildList(var rci: TRenderContextInfo); {@005A1E48}
begin
end;

procedure TXSkyDomeBand.BuildListBlend(var rci: TRenderContextInfo; Alpha: Single); {@005A217C}
begin
end;

procedure TXSkyDomeBand.BuildListNoVERCol(var rci: TRenderContextInfo); {@005A23E0}
begin
end;

procedure TXSkyDomeBand.SetStartAngle(Value: Single); {@005A24D0}
begin
end;

procedure TXSkyDomeBand.SetStartColor(AColor: TOSWColor); {@005A2504}
begin
end;

procedure TXSkyDomeBand.SetStopAngle(Value: Single); {@005A2510}
begin
end;

procedure TXSkyDomeBand.SetStopColor(AColor: TOSWColor); {@005A2544}
begin
end;

procedure TXSkyDomeBand.SetSlices(Value: Integer); {@005A2550}
begin
end;

procedure TXSkyDomeBand.SetStacks(Value: Integer); {@005A2564}
begin
end;

function TXSkyDomeBand.LoadFromStruct(Parser: TOSWParserStruct): Boolean; {@005A2578}
begin
end;

function TXSkyDomeBand.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  F: Single;
  C: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    F := FStartAngle;
    AParserStruct.DoAsSingle(F, 'startangle');
    F := FStopAngle;
    AParserStruct.DoAsSingle(F, 'stopangle');
    C := FStartColor.FColor;
    AParserStruct.DoAsColor(C, 'startcolor', 4);
    C := FStopColor.FColor;
    AParserStruct.DoAsColor(C, 'stopcolor', 4);
    I := FSlices;
    AParserStruct.DoAsInteger(I, 'slices');
    I := FStacks;
    AParserStruct.DoAsInteger(I, 'stacks');
    F := FStartAngleUV;
    AParserStruct.DoAsSingle(F, 'startangleuv');
    F := FStopAngleUV;
    AParserStruct.DoAsSingle(F, 'stopangleuv');
    Result := True;
  end;
end;

constructor TXSkyDome.Create(AOwner: TComponent); {@005A28A4}
begin
end;

destructor TXSkyDome.Destroy; {@005A29D4}
begin
end;

procedure TXSkyDome.DoProgress(const ProgressTime: TProgressTimes); {@005A2A34}
begin
end;

procedure TXSkyDome.ApplyProjectionMatrix(var rci: TRenderContextInfo); {@005A2AE4}
begin
end;

procedure TXSkyDome.BuildList(var rci: TRenderContextInfo); {@005A2BA8}
begin
end;

procedure TXSkyDome.Assign(Source: TPersistent); {@005A3518}
begin
end;

procedure TXSkyDome.PrepareData; {@005A3630}
begin
end;

procedure TXSkyDome.PrepareSkyDomeBand; {@005A37CC}
begin
end;

procedure TXSkyDome.SetUpSkyDomeBand(Value: TXSkyDomeBand); {@005A38C0}
begin
end;

procedure TXSkyDome.SetDownSkyDomeBand(Value: TXSkyDomeBand); {@005A38CC}
begin
end;

procedure TXSkyDome.SetDateTimeManager(Value: TXDateTimeManager); {@005A38D8}
begin
end;

procedure TXSkyDome.SetColorTableInterface(Value: TXColorTableInterface); {@005A38EC}
begin
end;

procedure TXSkyDome.LoadFromFile(const AFileName: string); {@005A38F4}
begin
end;

procedure TXSkyDome.LoadFromStream(Stream: TStream); {@005A3960}
begin
end;

procedure TXSkyDome.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXSkyDome.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  B: Boolean;
  S: string;
  F: Single;
  V: TAffineVector;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  S := FMaterialLibraryFileName;
  Section.DoAsString(S, 'materiallibrary.loadfromfile');
  S := Material.LibMaterialName;
  Section.DoAsString(S, 'libmaterialname');
  B := FVisible;
  Section.DoAsBoolean(B, 'visible');
  B := FActive;
  Section.DoAsBoolean(B, 'active');
  S := FStars.FileName;
  Section.DoAsString(S, 'stars.loadfromfile');
  FUpSkyDomeBand.SaveToStruct(Section.AddChild('upskydomeband'));
  FDownSkyDomeBand.SaveToStruct(Section.AddChild('downskydomeband'));
  V := FScaleFactor.AsAffineVector;
  Section.DoAsAffineVector(V, 'ScaleFactor', 3);
  F := FFocalLength;
  Section.DoAsSingle(F, 'FocalLength');
  F := FSceneScaleX;
  Section.DoAsSingle(F, 'SceneScaleX');
  F := FSceneScaleY;
  Section.DoAsSingle(F, 'SceneScaleY');
  Section.WriteAsString('CamInvarianceMode', ctOSWCameraInvarianceMode[CamInvarianceMode]);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXSkyDome.LoadFromBinStream(Stream: TStream); {@005A3FB8}
begin
end;

procedure TXSkyDome.SaveToBinStream(Stream: TStream); {@005A421C}
begin
end;

end.
