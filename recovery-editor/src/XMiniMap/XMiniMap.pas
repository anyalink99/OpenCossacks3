unit XMiniMap;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWTexture,
  OSWScene, OSWGui, OSWObjects, XCamera, XMMPrimitives;

type
  TXPrimitive = class;
  TXMiniMap = class;

  { InstanceSize 72 }
  TXPrimitive = class(TObject)
  public
    Visible: Boolean; // +4
    Member1097: TOSWBaseSceneObject; // +8
    Color: TVector; // +C
    X: Single; // +1C
    Y: Single; // +20
    Member0073: Single; // +24
    Member0074: Single; // +28
    Scale: Single; // +2C
    Member0033: Single; // +30
    Member0032: Single; // +34
    PrimitiveIndex: Integer; // +38
    Tag: Integer; // +3C
    Member0031: Integer; // +40
    ListIndex: Integer; // +44
    constructor Create; // @008E8004
    procedure SetPosition(AX, AY: Single); // @008E8070
    procedure SetDirection(ACos, ASin: Single); // @008E8084
    procedure BeginBlink(ACount: Single; AInterval: Integer); // @008E8098
    procedure StopBlink; // @008E80C4
    procedure DoProgress(DeltaTime: Single); // @008E80D4
    function IsBlinkMode: Boolean; // @008E8108
  end;

  { InstanceSize 592 }
  TXMiniMap = class(TOSWSprite)
  public
    FRenderTree: TObject; // +180
    FPBuffer: TOSWMemoryViewer; // +184
    FCamera: TXCamera; // +188
    FTargetObject: TOSWBaseSceneObject; // +18C
    FChanged: Boolean; // +190
    FTextureWidth: Integer; // +194
    FTextureHeight: Integer; // +198
    FPad19C: array[0..95] of Byte; // +19C
    FFrustumVisible: Boolean; // +1FC
    FFrustumLineStyle: TOSWLineBase; // +200
    FMapWidth: Integer; // +204
    FMapHeight: Integer; // +208
    FVAlign: TOSWVAlign; // +20C
    FHAlign: TOSWHAlign; // +20D
    FZoom: Single; // +210
    FCentralX: Single; // +214
    FCentralY: Single; // +218
    FMMPrimitives: TXMMPrimitiveCollection; // +21C
    FPrimitiveList: TPersistentObjectList; // +220
    FFreeIndices: TIntegerList; // +224
    FFBOHandle: TOSWFBOHandle; // +228
    FFBOEnable: Boolean; // +22C
    FCustomMaterial: TOSWMaterial; // +230
    FUseCustomMaterial: Boolean; // +234
    FHiddenObjects: TPersistentObjectList; // +238
    FExcludePlayers: TStrings; // +23C
    FIncludePlayers: TStrings; // +240
    FFOWLines: TTexPointList; // +244
    FDeltaTime: Double; // +248
    procedure FBOPrepareImage(var Sender: TObject; Target: Cardinal); // @008E34F4
    procedure PrepareTextureFBO; // @008E35C0
    procedure PrepareTexturePBO; // @008E35EC
    function GetFBOEnable: Boolean; // @008E3618
    procedure SetFBOEnable(Value: Boolean); // @008E3634
    procedure DoChangeTextureSize; // @008E3664
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @008E36BC
    function GetTargetObject: TOSWBaseSceneObject; // @008E36C4
    procedure SetCamera(Value: TOSWCamera); // @008E36CC
    procedure ApplyOrthoMatrix(const Viewport: TRectangle; Width, Height, DPI: Integer; var ViewPortRadius: Single); // @008E36DC
    procedure RenderToMiniMap; // @008E5228
    procedure SetCameraToBuffer(ACamera: TOSWCamera); // @008E5990
    procedure SaveToBitmap(const FileName: string); // @008E59B0
    procedure SetTextureWidth(Value: Integer); // @008E5A00
    procedure SetTextureHeight(Value: Integer); // @008E5A0C
    constructor Create(AOwner: TComponent); override; // @008E5A18
    destructor Destroy; override;
    function PopNullPrimIndex: Integer; // @008E5E18
    procedure PushNullPrimIndex(Index: Integer); // @008E5E60
    function AddPrimitive(AName: string): TXPrimitive; // @008E5E6C
    procedure PrimitivesClear; // @008E5F34
    function GetPrimitive(Index: Integer): TXPrimitive; // @008E5F50
    function GetPrimitivesCount: Integer; // @008E5F70
    procedure RemovePrimitive(APrimitive: TXPrimitive); // @008E5F7C
    procedure DeletePrimitive(Index: Integer); // @008E5FE4
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @008E6018
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @008E6138
    procedure DoAdvRender(var rci: TRenderContextInfo); // @008E668C
    procedure DoFOWRender(var rci: TRenderContextInfo); // @008E6788
    procedure DoprmRender(var rci: TRenderContextInfo); // @008E6DC8
    procedure DoFrmRender(var rci: TRenderContextInfo); // @008E71A0
    procedure SetFrustumLineStyle(Value: TOSWLineBase); // @008E7308
    procedure LoadFromFile(const FileName: string); // @008E7314
    procedure LoadFromStream(Stream: TStream); // @008E7374
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure SaveToBinStram(Stream: TStream);
    procedure LoadFromBinStream(Stream: TStream);
    procedure LoadCustomMaterialFromTextFile(const FileName: string); // @008E78BC
    procedure LoadCustomTextureFromImageFile(const S: string); // @008E7934
    function GetAlignX: Single; // @008E7B0C
    function GetAlignY: Single; // @008E7BAC
    function MousexToTerrainx(AX: Integer): Single; // @008E7C4C
    function MouseyToTerrainy(AY: Integer): Single; // @008E7D24
    procedure SetRenderTree(Value: TObject); // @008E7DFC
    procedure PrepareUnVisibleObjects; // @008E7E28
    procedure RestoreUnVisibleObjects; // @008E7FC0
    function PbufferSupport: Boolean; // @008E7FFC
    property TargetObject: TOSWBaseSceneObject read GetTargetObject write SetTargetObject;
    property Camera: TOSWCamera write SetCamera;
    property PBuffer: TOSWMemoryViewer read FPBuffer;
    property Changed: Boolean read FChanged write FChanged;
    property TextureWidth: Integer read FTextureWidth write SetTextureWidth;
    property TextureHeight: Integer read FTextureHeight write SetTextureHeight;
    property FrustumVisible: Boolean read FFrustumVisible write FFrustumVisible;
    property FrustumLineStyle: TOSWLineBase read FFrustumLineStyle write SetFrustumLineStyle;
    property MapWidth: Integer read FMapWidth write FMapWidth;
    property MapHeight: Integer read FMapHeight write FMapHeight;
    property VAlign: TOSWVAlign read FVAlign write FVAlign;
    property HAlign: TOSWHAlign read FHAlign write FHAlign;
    property AlignX: Single read GetAlignX;
    property AlignY: Single read GetAlignY;
    property Zoom: Single read FZoom write FZoom;
    property CentralX: Single read FCentralX write FCentralX;
    property CentralY: Single read FCentralY write FCentralY;
    property MMPrimitives: TXMMPrimitiveCollection read FMMPrimitives;
    property RenderTree: TObject write SetRenderTree;
    property FBOEnable: Boolean read GetFBOEnable write SetFBOEnable;
    property PBOEnable: Boolean read PbufferSupport;
    property CustomMaterial: TOSWMaterial read FCustomMaterial;
    property UseCustomMaterial: Boolean read FUseCustomMaterial write FUseCustomMaterial;
    property ExcludePlayers: TStrings read FExcludePlayers;
    property IncludePlayers: TStrings read FIncludePlayers;
    property Primitive[Index: Integer]: TXPrimitive read GetPrimitive; // ?
    property PrimitivesCount: Integer read GetPrimitivesCount; // ?
    property DeltaTime: Double read FDeltaTime write FDeltaTime; // ?
    property FBOHandle: TOSWFBOHandle read FFBOHandle write FFBOHandle; // ?
    property FOWLines: TTexPointList read FFOWLines write FFOWLines; // ?
    property FreeIndices: TIntegerList read FFreeIndices write FFreeIndices; // ?
    property HiddenObjects: TPersistentObjectList read FHiddenObjects write FHiddenObjects; // ?
    property PrimitiveList: TPersistentObjectList read FPrimitiveList write FPrimitiveList; // ?
    property CameraToBuffer: TOSWCamera write SetCameraToBuffer; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer, XMisc;

constructor TXPrimitive.Create; {@008E8004}
begin
end;

procedure TXPrimitive.SetPosition(AX, AY: Single); {@008E8070}
begin
end;

procedure TXPrimitive.SetDirection(ACos, ASin: Single); {@008E8084}
begin
end;

procedure TXPrimitive.BeginBlink(ACount: Single; AInterval: Integer); {@008E8098}
begin
end;

procedure TXPrimitive.StopBlink; {@008E80C4}
begin
end;

procedure TXPrimitive.DoProgress(DeltaTime: Single); {@008E80D4}
begin
end;

function TXPrimitive.IsBlinkMode: Boolean; {@008E8108}
begin
end;

procedure TXMiniMap.FBOPrepareImage(var Sender: TObject; Target: Cardinal); {@008E34F4}
begin
end;

procedure TXMiniMap.PrepareTextureFBO; {@008E35C0}
begin
end;

procedure TXMiniMap.PrepareTexturePBO; {@008E35EC}
begin
end;

function TXMiniMap.GetFBOEnable: Boolean; {@008E3618}
begin
end;

procedure TXMiniMap.SetFBOEnable(Value: Boolean); {@008E3634}
begin
end;

procedure TXMiniMap.DoChangeTextureSize; {@008E3664}
begin
end;

procedure TXMiniMap.SetTargetObject(Value: TOSWBaseSceneObject); {@008E36BC}
begin
end;

function TXMiniMap.GetTargetObject: TOSWBaseSceneObject; {@008E36C4}
begin
end;

procedure TXMiniMap.SetCamera(Value: TOSWCamera); {@008E36CC}
begin
end;

procedure TXMiniMap.ApplyOrthoMatrix(const Viewport: TRectangle; Width, Height, DPI: Integer; var ViewPortRadius: Single); {@008E36DC}
begin
end;

procedure TXMiniMap.RenderToMiniMap; {@008E5228}
begin
end;

procedure TXMiniMap.SetCameraToBuffer(ACamera: TOSWCamera); {@008E5990}
begin
end;

procedure TXMiniMap.SaveToBitmap(const FileName: string); {@008E59B0}
begin
end;

procedure TXMiniMap.SetTextureWidth(Value: Integer); {@008E5A00}
begin
end;

procedure TXMiniMap.SetTextureHeight(Value: Integer); {@008E5A0C}
begin
end;

constructor TXMiniMap.Create(AOwner: TComponent); {@008E5A18}
begin
end;

destructor TXMiniMap.Destroy;
begin
  FFrustumLineStyle.Free;
  Material.Texture.DestroyHandles;
  FFBOHandle.Free;
  FPBuffer.Free;
  FMMPrimitives.Free;
  FPrimitiveList.CleanFree;
  FFreeIndices.Free;
  FCustomMaterial.Destroy;
  FHiddenObjects.Free;
  FExcludePlayers.Free;
  FIncludePlayers.Free;
  FFOWLines.Free;
  inherited Destroy;
end;

function TXMiniMap.PopNullPrimIndex: Integer; {@008E5E18}
begin
end;

procedure TXMiniMap.PushNullPrimIndex(Index: Integer); {@008E5E60}
begin
end;

function TXMiniMap.AddPrimitive(AName: string): TXPrimitive; {@008E5E6C}
begin
end;

procedure TXMiniMap.PrimitivesClear; {@008E5F34}
begin
end;

function TXMiniMap.GetPrimitive(Index: Integer): TXPrimitive; {@008E5F50}
begin
end;

function TXMiniMap.GetPrimitivesCount: Integer; {@008E5F70}
begin
end;

procedure TXMiniMap.RemovePrimitive(APrimitive: TXPrimitive); {@008E5F7C}
begin
end;

procedure TXMiniMap.DeletePrimitive(Index: Integer); {@008E5FE4}
begin
end;

procedure TXMiniMap.DoProgress(const ProgressTime: TProgressTimes); {@008E6018}
begin
end;

procedure TXMiniMap.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@008E6138}
begin
end;

procedure TXMiniMap.DoAdvRender(var rci: TRenderContextInfo); {@008E668C}
begin
end;

procedure TXMiniMap.DoFOWRender(var rci: TRenderContextInfo); {@008E6788}
begin
end;

procedure TXMiniMap.DoprmRender(var rci: TRenderContextInfo); {@008E6DC8}
begin
end;

procedure TXMiniMap.DoFrmRender(var rci: TRenderContextInfo); {@008E71A0}
begin
end;

procedure TXMiniMap.SetFrustumLineStyle(Value: TOSWLineBase); {@008E7308}
begin
end;

procedure TXMiniMap.LoadFromFile(const FileName: string); {@008E7314}
begin
end;

procedure TXMiniMap.LoadFromStream(Stream: TStream); {@008E7374}
begin
end;

procedure TXMiniMap.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMiniMap.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.WriteAsInteger('ImageWidth', FTextureWidth);
    Section.WriteAsInteger('ImageHeight', FTextureHeight);
    Section.WriteAsBoolean('FrustumVisible', FFrustumVisible);
    Section.WriteAsSingle('Width', Width);
    Section.WriteAsSingle('Height', Height);
    Section.WriteAsString('VAlign', ctOSWVAlign[FVAlign]);
    Section.WriteAsString('HAlign', ctOSWHAlign[FHAlign]);
    Section.WriteAsVector('Position', Position.AsVector);
    Section.WriteAsBoolean('Visible', Visible);
    FFrustumLineStyle.SaveToStruct(Section.AddChild('FrustumLineStyle'));
    FMMPrimitives.SaveToStruct(Section.AddChild('PrimitiveCollection'));
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXMiniMap.SaveToBinStram(Stream: TStream);
begin
end;

procedure TXMiniMap.LoadFromBinStream(Stream: TStream);
begin
end;

procedure TXMiniMap.LoadCustomMaterialFromTextFile(const FileName: string); {@008E78BC}
begin
end;

procedure TXMiniMap.LoadCustomTextureFromImageFile(const S: string); {@008E7934}
begin
end;

function TXMiniMap.GetAlignX: Single; {@008E7B0C}
begin
end;

function TXMiniMap.GetAlignY: Single; {@008E7BAC}
begin
end;

function TXMiniMap.MousexToTerrainx(AX: Integer): Single; {@008E7C4C}
begin
end;

function TXMiniMap.MouseyToTerrainy(AY: Integer): Single; {@008E7D24}
begin
end;

procedure TXMiniMap.SetRenderTree(Value: TObject); {@008E7DFC}
begin
end;

procedure TXMiniMap.PrepareUnVisibleObjects; {@008E7E28}
begin
end;

procedure TXMiniMap.RestoreUnVisibleObjects; {@008E7FC0}
begin
end;

function TXMiniMap.PbufferSupport: Boolean; {@008E7FFC}
begin
end;

end.
