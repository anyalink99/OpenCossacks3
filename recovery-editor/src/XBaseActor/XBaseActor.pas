unit XBaseActor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWTexture, OSWVectorFileObjects;

type
  TXAnimation = class;
  TXAnimations = class;
  TXBaseActor = class;
  TXActorOption = (aoNone, aoRenderOptimize);
  TXActorOptions = set of TXActorOption;
  TXBaseActorRenderOptimizeOption = (baroCompileFrameOnRequest);
  TXBaseActorRenderOptimizeOptions = set of TXBaseActorRenderOptimizeOption;

  { InstanceSize 28 }
  TXAnimation = class(TCollectionItem)
  public
    FName: string; // +C
    FStartFrame: Integer; // +10
    FEndFrame: Integer; // +14
    FAAGroup: Integer; // +18
    constructor Create(Collection: TCollection); override; // @00565044
    procedure Assign(Source: TPersistent); override; // @00565080
    function GetDisplayName: string; override; // @005650C8
    procedure SetStartFrame(Value: Integer); // @0056514C
    procedure SetEndFrame(Value: Integer); // @00565168
    procedure SetAsString(const Value: string); // @00565184
    function GetAsString: string; // @00565300
    property Name: string read FName write FName;
    property StartFrame: Integer read FStartFrame write SetStartFrame;
    property EndFrame: Integer read FEndFrame write SetEndFrame;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AsString: string read GetAsString write SetAsString;
  end;

  { InstanceSize 28 }
  TXAnimations = class(TCollection)
  public
    FFileName: string; // +18
    constructor Create; // @0056536C
    procedure SetItems(Index: Integer; AAnimation: TXAnimation);
    function GetItems(Index: Integer): TXAnimation; // @005653A8
    function Add: TXAnimation; // @005653BC
    function FindItemID(Index: Integer): TXAnimation;
    function FindName(const AName: string): TXAnimation; // @005653D4
    function FindIndex(const AName: string): Integer; // @00565428
    function FindFrame(Index: Integer): TXAnimation; overload;
    function FindFrame(Index, Index2: Integer): TXAnimation; overload;
    procedure SetToStrings(Value: TStrings);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromStream(Stream: TStream); // @005654E8
    procedure SaveToFile(const FileName: string);
    procedure LoadFromFile(const AFileName: string); // @005655E4
    procedure DeleteFrame(Index: Integer);
    property FileName: string read FFileName write FFileName;
    property Items[Index: Integer]: TXAnimation read GetItems; default;
  end;

  { InstanceSize 340 }
  TXBaseActor = class(TOSWBaseMesh)
  public
    FHandleList: TPersistentObjectList; // +E0
    FStartFrame: Integer; // +E4
    FEndFrame: Integer; // +E8
    FReference: TActorAnimationReference; // +EC
    FCurrentFrame: Integer; // +F0
    FCurrentFrameDelta: Single; // +F4
    FFrameInterpolation: TActorFrameInterpolation; // +F8
    FInterval: Integer; // +FC
    FOrignInterval: Integer; // +100
    FAnimationMode: TActorAnimationMode; // +104
    FOnFrameChanged: TNotifyEvent; // +108
    FOnEndFrameReached: TNotifyEvent; // +110
    FOnStartFrameReached: TNotifyEvent; // +118
    FAnimations: TXAnimations; // +120
    FCurrentFrameBlend: Integer; // +124
    FStartFrameBlend: Integer; // +128
    FEndFrameBlend: Integer; // +12C
    FOptions: TXActorOptions; // +130
    FMaterialIndex: Integer; // +134
    FOnMaterialChanged: TNotifyEvent; // +138
    FRenderOptimizeOptions: TXBaseActorRenderOptimizeOptions; // +140
    FTransformationFrameList: TSkeletonFrame; // +144
    FGotColors: Boolean; // +148
    FScaleFrames: Integer; // +14C
    FIdentityTLFFrame: Integer; // +150
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @0051C2F8
    procedure SetLightmapLibrary(Value: TOSWMaterialLibrary); // @0051C354
    procedure SetNormalsOrientation(Value: TMeshNormalsOrientation); // @0051C39C
    constructor Create(AOwner: TComponent); overload; override; // @00565644
    procedure SetUseMeshMaterials(Value: Boolean); // @0051C6E0
    procedure PrepareProperties;
    destructor Destroy; override; // @005657B0
    procedure Assign(Source: TPersistent); override; // @005657F4
    procedure SetCurrentFrame(Value: Integer); // @0056590C
    procedure SetStartFrame(Value: Integer); // @005659D4
    procedure SetEndFrame(Value: Integer); // @00565A28
    procedure SetReference(Value: TActorAnimationReference);
    procedure SetAnimations(Value: TXAnimations); // @00565A68
    function StoreAnimations: Boolean;
    procedure SetOptions(Value: TXActorOptions); // @00565AA0
    function NextFrameBlendIndex: Integer; // @00565AC8
    function NextFrameIndex: Integer; // @00565B00
    procedure FastNextFrame(Index: Integer);
    procedure NextFrame(Steps: Integer); // @00565B80
    procedure PrevFrame(Index: Integer);
    procedure BuildList(var rci: TRenderContextInfo); override; // @00565CB4
    procedure BuildListMorphTarget(var rci: TRenderContextInfo); // @005662A8
    procedure PrepareMesh; override; // @00566324
    procedure PrepareMaterial; // @00566378
    procedure PrepareBuildList(var rci: TRenderContextInfo); override; // @005663A0
    function FrameCount: Integer; // @005663A4
    procedure DoFastProgressFrameAnimation(const AValue: TProgressTimes);
    procedure DoProgressFrameAnimation(const ProgressTime: TProgressTimes); // @005663E8
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00566490
    procedure LoadFromStream(const AFileName: string; AStream: TStream); override; // @00566498
    procedure SwitchToAnimation(const S: string; Value: Boolean); overload;
    procedure SwitchToAnimation(Index: Integer; Value: Boolean); overload;
    procedure SwitchToAnimation(AAnimation: TXAnimation; Value: Boolean); overload;
    function CurrentAnimation: string;
    procedure Synchronize(ReferenceActor: TXBaseActor); // @005664CC
    procedure SetMaterialName(const Value: string); // @00566584
    function GetMaterialName: string; // @005665B0
    procedure SetMaterialIndex(Value: Integer); // @005665CC
    function MaterialCount: Integer; // @00566654
    procedure BuildHandleList(const AValue: TRenderContextInfo);
    function GetHandle(const AValue: TRenderContextInfo): Cardinal; override; // @00566A7C
    procedure DestroyHandle; override; // @00566D24
    procedure SetRenderOptimizeOptions(Value: TXBaseActorRenderOptimizeOptions); // @00566D84
    function GetTransformationFrameListMatrix(Index, Index2: Integer; Value: Single): TMatrix; overload; // @00566DB4
    function GetTransformationFrameListMatrix(Index: Integer): TMatrix; overload; // @00567004
    function GetTransformationFrameListPosition(Index: Integer): TVector; // @0056702C
    function GetTransformationFrameListRotMat(Index: Integer): TMatrix; // @00567060
    function GetIdentityTLFFrame: Integer; // @005671D4
    procedure LerpTransformationFrameListMatrix; // @0056726C
    procedure TransformationFrameListMatrix; // @005673AC
    procedure DoRenderMesh(var rci: TRenderContextInfo); // @00567538
    procedure DoRenderMeshMaterials(const AValue: TRenderContextInfo);
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @0056777C
    procedure DoBaseRender(var rci: TRenderContextInfo); // @00567784
    function GetHandleList: TPersistentObjectList; virtual; // @00567854
    procedure SetHandleList(Value: TPersistentObjectList); virtual; // @0056785C
    constructor VirtualSlot_Create(AOwner: TComponent); virtual; // @005656B0
    property StartFrame: Integer read FStartFrame write SetStartFrame;
    property EndFrame: Integer read FEndFrame write SetEndFrame;
    property DirectStartFrame: Integer read FStartFrame write FStartFrame;
    property DirectEndFrame: Integer read FEndFrame write FEndFrame;
    property Reference: TActorAnimationReference read FReference write FReference;
    property CurrentFrame: Integer read FCurrentFrame write SetCurrentFrame;
    property DirectCurrentFrame: Integer read FCurrentFrame write FCurrentFrame;
    property CurrentFrameDelta: Single read FCurrentFrameDelta write FCurrentFrameDelta;
    property FrameInterpolation: TActorFrameInterpolation read FFrameInterpolation write FFrameInterpolation;
    property CurrentFrameBlend: Integer read FCurrentFrameBlend write FCurrentFrameBlend;
    property StartFrameBlend: Integer read FStartFrameBlend write FStartFrameBlend;
    property EndFrameBlend: Integer read FEndFrameBlend write FEndFrameBlend;
    property AnimationMode: TActorAnimationMode read FAnimationMode write FAnimationMode;
    property Interval: Integer read FInterval write FInterval;
    property OrignInterval: Integer read FOrignInterval write FOrignInterval;
    property Options: TXActorOptions read FOptions write SetOptions;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Animations: TXAnimations read FAnimations write SetAnimations;
    property MaterialName: string read GetMaterialName write SetMaterialName;
    property MaterialIndex: Integer read FMaterialIndex write SetMaterialIndex;
    property OnMaterialChanged: TNotifyEvent read FOnMaterialChanged write FOnMaterialChanged;
    property RenderOptimizeOptions: TXBaseActorRenderOptimizeOptions read FRenderOptimizeOptions write SetRenderOptimizeOptions;
    property HandleList: TPersistentObjectList read GetHandleList write SetHandleList;
    property TransformationFrameList: TSkeletonFrame read FTransformationFrameList;
    property GotColors: Boolean read FGotColors write FGotColors;
    property ScaleFrames: Integer read FScaleFrames write FScaleFrames;
    property IdentityTLFFrame: Integer read GetIdentityTLFFrame;
    property TransformationFrameListPosition[Index: Integer]: TVector read GetTransformationFrameListPosition; // ?
    property TransformationFrameListRotMat[Index: Integer]: TMatrix read GetTransformationFrameListRotMat; // ?
  end;

var
  ctXActorOption: array[TXActorOption] of string; // @00A2A350
  ctXBaseActorRenderOptimizeOption: string; // @00A2A358


implementation

uses
  OSWApplicationFileIO, OSWUtils;

constructor TXAnimation.Create(Collection: TCollection); {@00565044}
begin
end;

procedure TXAnimation.Assign(Source: TPersistent); {@00565080}
begin
end;

function TXAnimation.GetDisplayName: string; {@005650C8}
begin
end;

procedure TXAnimation.SetStartFrame(Value: Integer); {@0056514C}
begin
end;

procedure TXAnimation.SetEndFrame(Value: Integer); {@00565168}
begin
end;

procedure TXAnimation.SetAsString(const Value: string); {@00565184}
begin
end;

function TXAnimation.GetAsString: string; {@00565300}
begin
end;

constructor TXAnimations.Create; {@0056536C}
begin
end;

procedure TXAnimations.SetItems(Index: Integer; AAnimation: TXAnimation);
begin
end;

function TXAnimations.GetItems(Index: Integer): TXAnimation; {@005653A8}
begin
end;

function TXAnimations.Add: TXAnimation; {@005653BC}
begin
end;

function TXAnimations.FindItemID(Index: Integer): TXAnimation;
begin
end;

function TXAnimations.FindName(const AName: string): TXAnimation; {@005653D4}
begin
end;

function TXAnimations.FindIndex(const AName: string): Integer; {@00565428}
begin
end;

function TXAnimations.FindFrame(Index: Integer): TXAnimation;
begin
end;

function TXAnimations.FindFrame(Index, Index2: Integer): TXAnimation;
begin
end;

procedure TXAnimations.SetToStrings(Value: TStrings);
begin
end;

procedure TXAnimations.SaveToStream(Stream: TStream);
var
  I: Integer;
begin
  WriteCRLFString(Stream, 'AAF');
  WriteCRLFString(Stream, IntToStr(Count));
  for I := 0 to Count - 1 do
    WriteCRLFString(Stream, GetItems(I).GetAsString);
end;

procedure TXAnimations.LoadFromStream(Stream: TStream); {@005654E8}
begin
end;

procedure TXAnimations.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXAnimations.LoadFromFile(const AFileName: string); {@005655E4}
begin
end;

procedure TXAnimations.DeleteFrame(Index: Integer);
begin
end;

procedure TXBaseActor.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@0051C2F8}
begin
end;

procedure TXBaseActor.SetLightmapLibrary(Value: TOSWMaterialLibrary); {@0051C354}
begin
end;

procedure TXBaseActor.SetNormalsOrientation(Value: TMeshNormalsOrientation); {@0051C39C}
begin
end;

constructor TXBaseActor.Create(AOwner: TComponent); {@00565644}
begin
end;

procedure TXBaseActor.SetUseMeshMaterials(Value: Boolean); {@0051C6E0}
begin
end;

procedure TXBaseActor.PrepareProperties;
begin
end;

destructor TXBaseActor.Destroy; {@005657B0}
begin
end;

procedure TXBaseActor.Assign(Source: TPersistent); {@005657F4}
begin
end;

procedure TXBaseActor.SetCurrentFrame(Value: Integer); {@0056590C}
begin
end;

procedure TXBaseActor.SetStartFrame(Value: Integer); {@005659D4}
begin
end;

procedure TXBaseActor.SetEndFrame(Value: Integer); {@00565A28}
begin
end;

procedure TXBaseActor.SetReference(Value: TActorAnimationReference);
begin
end;

procedure TXBaseActor.SetAnimations(Value: TXAnimations); {@00565A68}
begin
end;

function TXBaseActor.StoreAnimations: Boolean;
begin
end;

procedure TXBaseActor.SetOptions(Value: TXActorOptions); {@00565AA0}
begin
end;

function TXBaseActor.NextFrameBlendIndex: Integer; {@00565AC8}
begin
end;

function TXBaseActor.NextFrameIndex: Integer; {@00565B00}
begin
end;

procedure TXBaseActor.FastNextFrame(Index: Integer);
begin
end;

procedure TXBaseActor.NextFrame(Steps: Integer); {@00565B80}
begin
end;

procedure TXBaseActor.PrevFrame(Index: Integer);
begin
end;

procedure TXBaseActor.BuildList(var rci: TRenderContextInfo); {@00565CB4}
begin
end;

procedure TXBaseActor.BuildListMorphTarget(var rci: TRenderContextInfo); {@005662A8}
begin
end;

procedure TXBaseActor.PrepareMesh; {@00566324}
begin
end;

procedure TXBaseActor.PrepareMaterial; {@00566378}
begin
end;

procedure TXBaseActor.PrepareBuildList(var rci: TRenderContextInfo); {@005663A0}
begin
end;

function TXBaseActor.FrameCount: Integer; {@005663A4}
begin
end;

procedure TXBaseActor.DoFastProgressFrameAnimation(const AValue: TProgressTimes);
begin
end;

procedure TXBaseActor.DoProgressFrameAnimation(const ProgressTime: TProgressTimes); {@005663E8}
begin
end;

procedure TXBaseActor.DoProgress(const ProgressTime: TProgressTimes); {@00566490}
begin
end;

procedure TXBaseActor.LoadFromStream(const AFileName: string; AStream: TStream); {@00566498}
begin
end;

procedure TXBaseActor.SwitchToAnimation(const S: string; Value: Boolean);
begin
end;

procedure TXBaseActor.SwitchToAnimation(Index: Integer; Value: Boolean);
begin
end;

procedure TXBaseActor.SwitchToAnimation(AAnimation: TXAnimation; Value: Boolean);
begin
end;

function TXBaseActor.CurrentAnimation: string;
begin
end;

procedure TXBaseActor.Synchronize(ReferenceActor: TXBaseActor); {@005664CC}
begin
end;

procedure TXBaseActor.SetMaterialName(const Value: string); {@00566584}
begin
end;

function TXBaseActor.GetMaterialName: string; {@005665B0}
begin
end;

procedure TXBaseActor.SetMaterialIndex(Value: Integer); {@005665CC}
begin
end;

function TXBaseActor.MaterialCount: Integer; {@00566654}
begin
end;

procedure TXBaseActor.BuildHandleList(const AValue: TRenderContextInfo);
begin
end;

function TXBaseActor.GetHandle(const AValue: TRenderContextInfo): Cardinal; {@00566A7C}
begin
end;

procedure TXBaseActor.DestroyHandle; {@00566D24}
begin
end;

procedure TXBaseActor.SetRenderOptimizeOptions(Value: TXBaseActorRenderOptimizeOptions); {@00566D84}
begin
end;

function TXBaseActor.GetTransformationFrameListMatrix(Index, Index2: Integer; Value: Single): TMatrix; {@00566DB4}
begin
end;

function TXBaseActor.GetTransformationFrameListMatrix(Index: Integer): TMatrix; {@00567004}
begin
end;

function TXBaseActor.GetTransformationFrameListPosition(Index: Integer): TVector; {@0056702C}
begin
end;

function TXBaseActor.GetTransformationFrameListRotMat(Index: Integer): TMatrix; {@00567060}
begin
end;

function TXBaseActor.GetIdentityTLFFrame: Integer; {@005671D4}
begin
end;

procedure TXBaseActor.LerpTransformationFrameListMatrix; {@0056726C}
begin
end;

procedure TXBaseActor.TransformationFrameListMatrix; {@005673AC}
begin
end;

procedure TXBaseActor.DoRenderMesh(var rci: TRenderContextInfo); {@00567538}
begin
end;

procedure TXBaseActor.DoRenderMeshMaterials(const AValue: TRenderContextInfo);
begin
end;

procedure TXBaseActor.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@0056777C}
begin
end;

procedure TXBaseActor.DoBaseRender(var rci: TRenderContextInfo); {@00567784}
begin
end;

function TXBaseActor.GetHandleList: TPersistentObjectList; {@00567854}
begin
end;

procedure TXBaseActor.SetHandleList(Value: TPersistentObjectList); {@0056785C}
begin
end;

constructor TXBaseActor.VirtualSlot_Create(AOwner: TComponent); {@005656B0}
begin
end;

end.
