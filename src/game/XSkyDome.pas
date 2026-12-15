unit XSkyDome;

interface

uses OSWXOpenGL, Classes, SysUtils, OSWScene, OSWTexture, OSWMisc, OSWGeometry, OSWSerializer, OSWState, XStars, XDateTimeManager, XColorTable;

type
  TXSkyDomeBand = class(TObject) // @size $24
  public
    FStartAngle: Single; // @offset $04
    FStopAngle: Single; // @offset $08
    FStartColor: TOSWColor; // @offset $0C
    FStopColor: TOSWColor; // @offset $10
    FSlices: Integer; // @offset $14
    FStacks: Integer; // @offset $18
    FStartAngleUV: Single; // @offset $1C
    FStopAngleUV: Single; // @offset $20
    constructor Create; // @addr $58C1E0
    destructor Destroy; override; // @addr $58C25C
    function GetDisplayName: AnsiString; // @unbound
    procedure Assign(Source: TXSkyDomeBand); // @addr $58C294
    procedure SetStartAngle(Value: Single); // @addr $58CBB8
    procedure SetStartColor(Value: TOSWColor); // @addr $58CBEC
    procedure SetStopAngle(Value: Single); // @addr $58CBF8
    procedure SetStopColor(Value: TOSWColor); // @addr $58CC2C
    procedure SetSlices(Value: Integer); // @addr $58CC38
    procedure SetStacks(Value: Integer); // @addr $58CC4C
    procedure BuildList(var RCI: TRenderContextInfo); // @addr $58C530
    procedure BuildListBlend(var RCI: TRenderContextInfo; Alpha: Single); // @addr $58C864
    procedure BuildListNoVerCol(var RCI: TRenderContextInfo); // @addr $58CAC8
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $58CC60
  published
    property StartAngleUV: Single read FStartAngleUV write FStartAngleUV;
    property StopAngleUV: Single read FStopAngleUV write FStopAngleUV;
    property StartAngle: Single read FStartAngle write SetStartAngle;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StopAngle: Single read FStopAngle write SetStopAngle;
    property StopColor: TOSWColor read FStopColor write SetStopColor;
    property Slices: Integer read FSlices write SetSlices;
    property Stacks: Integer read FStacks write SetStacks;
  end;

  TXSkyDome = class(TOSWCameraInvariantObject) // @size $EC
  public
    SkyVisible: Boolean; // @offset $B0
    SkyActive: Boolean; // @offset $B1
    UpperBand: TXSkyDomeBand; // @offset $B4
    LowerBand: TXSkyDomeBand; // @offset $B8
    FDateTimeManager: TXDateTimeManager; // @offset $BC
    FColorTableInterface: TXColorTableInterface; // @offset $C0
    FStars: TXStars; // @offset $C4
    FFileName: AnsiString; // @offset $C8
    FMaterialLibraryFileName: AnsiString; // @offset $CC
    FScaleFactor: TOSWCoordinates; // @offset $D0
    FBlendLibMaterial: TOSWLibMaterial; // @offset $D4
    FBlendAlpha: Single; // @offset $D8
    FBlendMode: Boolean; // @offset $DC
    FFocalLength: Single; // @offset $E0
    FSceneScaleX: Single; // @offset $E4
    FSceneScaleY: Single; // @offset $E8
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $58D10C @slot $90
    procedure ApplyProjectionMatrix(var RCI: TRenderContextInfo); // @addr $58D048
    procedure SetUpSkyDomeBand(Value: TXSkyDomeBand); // @addr $58DE24
    procedure SetDownSkyDomeBand(Value: TXSkyDomeBand); // @addr $58DE30
    destructor Destroy; override; // @addr $58CF38
    procedure PrepareData; // @addr $58DB94
    procedure PrepareSkyDomeBand; // @addr $58DD30
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $58DE3C
    procedure SetColorTableInterface(Value: TXColorTableInterface); // @addr $58DE50
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @addr $58DE58
    procedure LoadFromStream(Stream: TStream); // @addr $58DEC4
    procedure LoadFromBinStream(Stream: TStream); // @addr $58E1FC
    procedure SaveToBinStream(Stream: TStream); // @addr $58E460
    procedure Assign(Source: TPersistent); override; // @addr $58DA7C @slot $08
    constructor Create(AOwner: TComponent); override; // @addr $58CE08 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $58CF98 @slot $30
  published
    property Visible: Boolean read SkyVisible write SkyVisible;
    property Active: Boolean read SkyActive write SkyActive;
    property UpSkyDomeBand: TXSkyDomeBand read UpperBand write SetUpSkyDomeBand;
    property DownSkyDomeBand: TXSkyDomeBand read LowerBand write SetDownSkyDomeBand;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property Stars: TXStars read FStars;
    property FileName: AnsiString read FFileName;
    property MaterialLibraryFileName: AnsiString read FMaterialLibraryFileName;
    property ScaleFactor: TOSWCoordinates read FScaleFactor;
    property BlendLibMaterial: TOSWLibMaterial read FBlendLibMaterial write FBlendLibMaterial;
    property BlendAlpha: Single read FBlendAlpha write FBlendAlpha;
    property BlendMode: Boolean read FBlendMode write FBlendMode;
    property FocalLength: Single read FFocalLength write FFocalLength;
    property SceneScaleX: Single read FSceneScaleX write FSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write FSceneScaleY;
  end;

const
  cTOSWCameraInvarianceMode: array[TOSWCameraInvarianceMode] of AnsiString = ('cimNone', 'cimPosition', 'cimOrientation'); // @addr $8F708C

implementation

uses OSWApplicationFileIO, OSWOpenGL, XMisc;

{ @routine $58C1E0 TXSkyDomeBand_Create }
constructor TXSkyDomeBand.Create;
begin
  FStartColor := TOSWColor.Create(nil);
  StartColor.Initialize(clrBlue);
  FStopColor := TOSWColor.Create(nil);
  StopColor.Initialize(clrBlue);
  FSlices := 16;
  FStacks := 4;
end;
{ @end $58C1E0 }

{ @routine $58C25C TXSkyDomeBand_Destroy }
destructor TXSkyDomeBand.Destroy;
begin
  StartColor.Free;
  StopColor.Free;
  inherited Destroy;
end;
{ @end $58C25C }

{ @routine $58C294 TXSkyDomeBand_Assign }
procedure TXSkyDomeBand.Assign(Source: TXSkyDomeBand);
begin
  if Assigned(Source) then
  begin
    StartAngleUV := Source.StartAngleUV;
    StopAngleUV := Source.StopAngleUV;
    FStartAngle := Source.StartAngle;
    FStopAngle := Source.StopAngle;
    StartColor.Assign(Source.StartColor);
    StopColor.Assign(Source.StopColor);
    FSlices := Source.Slices;
    FStacks := Source.Stacks;
  end;
end;
{ @end $58C294 }

{ @routine $58C530 TXSkyDomeBand_BuildList }
procedure TXSkyDomeBand.BuildList(var RCI: TRenderContextInfo);
  // @nested $58C2DC RenderBand
  procedure RenderBand(Low, High: Single; const LowColor, HighColor: TVector); // @addr $58C2DC
  var
    I: Integer;
    Step, Radius1, Radius2: Single;
    Vertex1, Vertex2: TVector;
  begin
    Vertex1[3] := 1;
    if Low = -90 then
    begin
      glBegin(6);
      glColor4fv(@LowColor);
      glVertex3f(0, -1, 0);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(High), Vertex1[1], Radius1);
      glColor4fv(@HighColor);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glVertex4fv(@Vertex1);
      end;
      glEnd;
    end
    else if High = 90 then
    begin
      glBegin(6);
      glColor4fv(@HighColor);
      glVertex3f(0, 1, 0);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(Low), Vertex1[1], Radius1);
      glColor4fv(@LowColor);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glVertex4fv(@Vertex1);
      end;
      glEnd;
    end
    else
    begin
      Vertex2[3] := 1;
      glBegin(5);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(Low), Vertex1[1], Radius1);
      OSWGeometry.SinCos(DegToRad(High), Vertex2[1], Radius2);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glColor4fv(@LowColor);
        glVertex4fv(@Vertex1);
        OSWGeometry.SinCos(I * Step, Radius2, Vertex2[2], Vertex2[0]);
        glColor4fv(@HighColor);
        glVertex4fv(@Vertex2);
      end;
      glEnd;
    end;
  end;
var
  N: Integer;
  T, T2: Single;
begin
  if StartAngle = StopAngle then Exit;
  for N := 0 to Stacks - 1 do
  begin
    T := N / Stacks;
    T2 := (N + 1) / Stacks;
    RenderBand(OSWGeometry.Lerp(StartAngle, StopAngle, T), OSWGeometry.Lerp(StartAngle, StopAngle, T2),
      VectorLerp(StartColor.Channels, StopColor.Channels, T), VectorLerp(StartColor.Channels, StopColor.Channels, T2));
  end;
end;
{ @end $58C530 }

{ @routine $58C864 TXSkyDomeBand_BuildListBlend }
procedure TXSkyDomeBand.BuildListBlend(var RCI: TRenderContextInfo; Alpha: Single);
  // @nested $58C610 RenderBand
  procedure RenderBand(Low, High: Single; const LowColor, HighColor: TVector); // @addr $58C610
  var
    I: Integer;
    Step, Radius1, Radius2: Single;
    Vertex1, Vertex2: TVector;
  begin
    Vertex1[3] := 1;
    if Low = -90 then
    begin
      glBegin(6);
      glColor4fv(@LowColor);
      glVertex3f(0, -1, 0);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(High), Vertex1[1], Radius1);
      glColor4fv(@HighColor);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glVertex4fv(@Vertex1);
      end;
      glEnd;
    end
    else if High = 90 then
    begin
      glBegin(6);
      glColor4fv(@HighColor);
      glVertex3f(0, 1, 0);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(Low), Vertex1[1], Radius1);
      glColor4fv(@LowColor);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glVertex4fv(@Vertex1);
      end;
      glEnd;
    end
    else
    begin
      Vertex2[3] := 1;
      glBegin(5);
      Step := 2 * Pi / Slices;
      OSWGeometry.SinCos(DegToRad(Low), Vertex1[1], Radius1);
      OSWGeometry.SinCos(DegToRad(High), Vertex2[1], Radius2);
      for I := 0 to Slices do
      begin
        OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
        glColor4fv(@LowColor);
        glVertex4fv(@Vertex1);
        OSWGeometry.SinCos(I * Step, Radius2, Vertex2[2], Vertex2[0]);
        glColor4fv(@HighColor);
        glVertex4fv(@Vertex2);
      end;
      glEnd;
    end;
  end;
var
  N: Integer;
  T, T2: Single;
  FirstColor, LastColor: TVector;
begin
  if StartAngle = StopAngle then Exit;
  for N := 0 to Stacks - 1 do
  begin
    T := N / Stacks;
    T2 := (N + 1) / Stacks;
    FirstColor := StartColor.Channels;
    LastColor := StopColor.Channels;
    FirstColor[3] := Alpha;
    LastColor[3] := Alpha;
    RenderBand(OSWGeometry.Lerp(StartAngle, StopAngle, T), OSWGeometry.Lerp(StartAngle, StopAngle, T2),
      VectorLerp(FirstColor, LastColor, T), VectorLerp(FirstColor, LastColor, T2));
  end;
end;
{ @end $58C864 }

{ @routine $58CAC8 TXSkyDomeBand_BuildListNoVerCol }
procedure TXSkyDomeBand.BuildListNoVerCol(var RCI: TRenderContextInfo);
var
  T, T2, LowV, HighV: Single;
  // @nested $58C964 RenderBand
  procedure RenderBand(Low, High: Single); // @addr $58C964
  var
    I: Integer;
    Step, Radius1, Radius2: Single;
    Vertex1, Vertex2: TVector;
  begin
    Vertex1[3] := 1;
    Vertex2[3] := 1;
    glBegin(5);
    Step := 2 * Pi / Slices;
    OSWGeometry.SinCos(DegToRad(Low), Vertex1[1], Radius1);
    OSWGeometry.SinCos(DegToRad(High), Vertex2[1], Radius2);
    for I := 0 to Slices do
    begin
      OSWGeometry.SinCos(I * Step, Radius1, Vertex1[2], Vertex1[0]);
      xglTexCoord2f(I * Step / (2 * Pi), LowV / 2 + 0.5);
      glVertex4fv(@Vertex1);
      OSWGeometry.SinCos(I * Step, Radius2, Vertex2[2], Vertex2[0]);
      xglTexCoord2f(I * Step / (2 * Pi), HighV / 2 + 0.5);
      glVertex4fv(@Vertex2);
    end;
    glEnd;
  end;
var
  N: Integer;
begin
  if StartAngle = StopAngle then Exit;
  for N := 0 to Stacks - 1 do
  begin
    T := N / Stacks;
    T2 := (N + 1) / Stacks;
    LowV := Sin(DegToRad(OSWGeometry.Lerp(StartAngleUV, StopAngleUV, T)));
    HighV := Sin(DegToRad(OSWGeometry.Lerp(StartAngleUV, StopAngleUV, T2)));
    RenderBand(OSWGeometry.Lerp(StartAngle, StopAngle, T), OSWGeometry.Lerp(StartAngle, StopAngle, T2));
  end;
end;
{ @end $58CAC8 }

function TXSkyDomeBand.GetDisplayName: AnsiString;
begin
  Result := Format('%.1f- - %.1f-', [StartAngle, StopAngle]);
end;

{ @routine $58CBB8 TXSkyDomeBand_SetStartAngle }
procedure TXSkyDomeBand.SetStartAngle(Value: Single);
begin
  FStartAngle := ClampValue(Value, -90, 90);
  if StartAngle > StopAngle then FStopAngle := StartAngle;
end;
{ @end $58CBB8 }

{ @routine $58CBEC TXSkyDomeBand_SetStartColor }
procedure TXSkyDomeBand.SetStartColor(Value: TOSWColor);
begin
  FStartColor.Assign(Value);
end;
{ @end $58CBEC }

{ @routine $58CBF8 TXSkyDomeBand_SetStopAngle }
procedure TXSkyDomeBand.SetStopAngle(Value: Single);
begin
  FStopAngle := ClampValue(Value, -90, 90);
  if StopAngle < StartAngle then FStartAngle := StopAngle;
end;
{ @end $58CBF8 }

{ @routine $58CC2C TXSkyDomeBand_SetStopColor }
procedure TXSkyDomeBand.SetStopColor(Value: TOSWColor);
begin
  FStopColor.Assign(Value);
end;
{ @end $58CC2C }

{ @routine $58CC38 TXSkyDomeBand_SetSlices }
procedure TXSkyDomeBand.SetSlices(Value: Integer);
begin
  if Value < 3 then FSlices := 3
  else FSlices := Value;
end;
{ @end $58CC38 }

{ @routine $58CC4C TXSkyDomeBand_SetStacks }
procedure TXSkyDomeBand.SetStacks(Value: Integer);
begin
  if Value < 1 then FStacks := 1
  else FStacks := Value;
end;
{ @end $58CC4C }

{ @routine $58CC60 TXSkyDomeBand_LoadFromStruct }
function TXSkyDomeBand.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Number: Integer;
  Color: TVector;
  Value: Single;
begin
  Result := False;
  if Assigned(Node) then
  begin
    if Node.DoAsSingle(Value, 'startangle') then SetStartAngle(Value);
    if Node.DoAsSingle(Value, 'stopangle') then SetStopAngle(Value);
    if Node.DoAsColor(Color, 'startcolor', 4) then StartColor.SetColorVector(Color);
    if Node.DoAsColor(Color, 'stopcolor', 4) then StopColor.SetColorVector(Color);
    if Node.DoAsInteger(Number, 'slices') then SetSlices(Number);
    if Node.DoAsInteger(Number, 'stacks') then SetStacks(Number);
    if Node.DoAsSingle(Value, 'startangleuv') then StartAngleUV := Value;
    if Node.DoAsSingle(Value, 'stopangleuv') then StopAngleUV := Value;
    Result := True;
  end;
end;
{ @end $58CC60 }

function TXSkyDomeBand.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Number: Integer;
  Value: Single;
  Color: TVector;
begin
  Result := False;
  if Node = nil then Exit;
  Value := StartAngle;
  Node.DoAsSingle(Value, 'startangle');
  Value := StopAngle;
  Node.DoAsSingle(Value, 'stopangle');
  Color := StartColor.Color;
  Node.DoAsColor(Color, 'startcolor', 4);
  Color := StopColor.Color;
  Node.DoAsColor(Color, 'stopcolor', 4);
  Number := Slices;
  Node.DoAsInteger(Number, 'slices');
  Number := Stacks;
  Node.DoAsInteger(Number, 'stacks');
  Value := StartAngleUV;
  Node.DoAsSingle(Value, 'startangleuv');
  Value := StopAngleUV;
  Node.DoAsSingle(Value, 'stopangleuv');
  Result := True;
end;

{ @routine $58CE08 TXSkyDome_Create }
constructor TXSkyDome.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  CamInvarianceMode := cimPosition;
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  SkyVisible := False;
  SkyActive := False;
  FDateTimeManager := nil;
  FColorTableInterface := nil;
  UpperBand := TXSkyDomeBand.Create;
  LowerBand := TXSkyDomeBand.Create;
  FStars := TXStars.Create;
  FFileName := '';
  FMaterialLibraryFileName := '';
  Material.SetMaterialLibrary(TOSWMaterialLibrary.Create(nil));
  FScaleFactor := TOSWCoordinates.Create(nil);
  ScaleFactor.SetAsAffineVector(XYZVector);
  BlendLibMaterial := nil;
  BlendAlpha := 0;
  BlendMode := False;
  FocalLength := 0;
  SceneScaleX := 0;
  SceneScaleY := 0;
end;
{ @end $58CE08 }

{ @routine $58CF38 TXSkyDome_Destroy }
destructor TXSkyDome.Destroy;
begin
  UpperBand.Free;
  LowerBand.Free;
  Stars.Free;
  Material.MaterialLibrary.Free;
  ScaleFactor.Free;
  inherited Destroy;
end;
{ @end $58CF38 }

{ @routine $58CF98 TXSkyDome_DoProgress }
procedure TXSkyDome.DoProgress(const Times: TProgressTimes);
begin
  if SkyActive then
  begin
    if Assigned(ColorTableInterface) then
    begin
      UpperBand.StartColor.SetColorVector(TXColorTableInterface(ColorTableInterface).GetSkyDomeTop);
      UpperBand.StopColor.SetColorVector(TXColorTableInterface(ColorTableInterface).GetSkyDomeHorizon);
      LowerBand.StartColor.SetColorVector(TXColorTableInterface(ColorTableInterface).GetSkyDomeTop);
      LowerBand.StopColor.SetColorVector(TXColorTableInterface(ColorTableInterface).GetSkyDomeTop);
    end;
    Stars.DoProgress(Times);
    inherited DoProgress(Times);
  end;
end;
{ @end $58CF98 }

{ @routine $58D048 TXSkyDome_ApplyProjectionMatrix }
procedure TXSkyDome.ApplyProjectionMatrix(var RCI: TRenderContextInfo);
var
  View: TRectangle;
  LensFocalLength, ScaleX, ScaleY: Single;
begin
  if FocalLength <> 0 then LensFocalLength := FocalLength
  else LensFocalLength := TOSWScene(RCI.Scene).CurrentCamera.FocalLength;
  if (SceneScaleX <> 0) and (SceneScaleY <> 0) then
  begin
    ScaleX := SceneScaleX;
    ScaleY := SceneScaleY;
  end
  else
  begin
    ScaleX := TOSWScene(RCI.Scene).CurrentCamera.SceneScaleX;
    ScaleY := TOSWScene(RCI.Scene).CurrentCamera.SceneScaleY;
  end;
  View.Left := 0;
  View.Top := 0;
  View.Right := RCI.ViewportSize.cx;
  View.Bottom := RCI.ViewportSize.cy;
  TOSWScene(RCI.Scene).CurrentCamera.ApplyProjectionFocalLength(
    View, View.Right, View.Bottom, 96, LensFocalLength, ScaleX, ScaleY);
end;
{ @end $58D048 }

{ @routine $58D10C TXSkyDome_BuildList }
procedure TXSkyDome.BuildList(var RCI: TRenderContextInfo);
var
  Scale: Single;
  ColorFace, ColorMode: Cardinal;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  DepthTest, ClipPlane, DepthWrite, Lighting, Fog, CullFace, Blending: Boolean;
  Color, SavedColor: TVector;
begin
  if not SkyVisible then Exit;
  if Material.LibMaterial <> nil then
  begin
    if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
    begin
      glMatrixMode($1701);
      glPushMatrix;
      glLoadIdentity;
      ApplyProjectionMatrix(RCI);
      glMatrixMode($1700);
    end;
    glPushMatrix;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    ClipPlane := stClipPlane0 in RCI.States.EnabledStates;
    DepthWrite := RCI.States.DepthWriteMask;
    RCI.States.Disable(stDepthTest);
    RCI.States.Disable(stClipPlane0);
    RCI.States.SetDepthWriteMask(False);
    Scale := (Scene.CurrentCamera.NearPlane + Scene.CurrentCamera.DepthOfView) * 0.9;
    glScalef(Scale * ScaleFactor.FCoords[0], Scale * ScaleFactor.FCoords[1], Scale * ScaleFactor.FCoords[2]);
    Material.Apply(RCI);
    UpperBand.BuildListNoVerCol(RCI);
    LowerBand.BuildListNoVerCol(RCI);
    Material.UnApply(RCI);
    Stars.BuildList(RCI);
    RCI.States.SetDepthWriteMask(DepthWrite);
    RCI.States.SetGLState(stClipPlane0, ClipPlane);
    RCI.States.SetGLState(stDepthTest, DepthTest);
    glPopMatrix;
    if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
    begin
      glMatrixMode($1701);
      glPopMatrix;
      glMatrixMode($1700);
    end;
  end
  else
  begin
    if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
    begin
      glMatrixMode($1701);
      glPushMatrix;
      glLoadIdentity;
      ApplyProjectionMatrix(RCI);
      glMatrixMode($1700);
    end;
    glPushMatrix;
    Lighting := stLighting in RCI.States.EnabledStates;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    Fog := stFog in RCI.States.EnabledStates;
    CullFace := stCullFace in RCI.States.EnabledStates;
    ClipPlane := stClipPlane0 in RCI.States.EnabledStates;
    DepthWrite := RCI.States.DepthWriteMask;
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stDepthTest);
    RCI.States.Disable(stFog);
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stClipPlane0);
    RCI.States.SetDepthWriteMask(False);
    Scale := (Scene.CurrentCamera.NearPlane + Scene.CurrentCamera.DepthOfView) * 0.9;
    glScalef(Scale * ScaleFactor.FCoords[0], Scale * ScaleFactor.FCoords[1], Scale * ScaleFactor.FCoords[2]);
    UpperBand.BuildList(RCI);
    LowerBand.BuildList(RCI);
    Stars.BuildList(RCI);
    RCI.States.SetDepthWriteMask(DepthWrite);
    RCI.States.SetGLState(stClipPlane0, ClipPlane);
    RCI.States.SetGLState(stCullFace, CullFace);
    RCI.States.SetGLState(stFog, Fog);
    RCI.States.SetGLState(stDepthTest, DepthTest);
    RCI.States.SetGLState(stLighting, Lighting);
    glPopMatrix;
    if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
    begin
      glMatrixMode($1701);
      glPopMatrix;
      glMatrixMode($1700);
    end;
  end;
  if BlendMode then
    if BlendLibMaterial <> nil then
    begin
      if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
      begin
        glMatrixMode($1701);
        glPushMatrix;
        glLoadIdentity;
        ApplyProjectionMatrix(RCI);
        glMatrixMode($1700);
      end;
      glPushMatrix;
      DepthTest := stDepthTest in RCI.States.EnabledStates;
      ClipPlane := stClipPlane0 in RCI.States.EnabledStates;
      DepthWrite := RCI.States.DepthWriteMask;
      Blending := stBlend in RCI.States.EnabledStates;
      BlendSource := RCI.States.BlendSourceAlpha;
      BlendDestination := RCI.States.BlendDestinationAlpha;
      ColorFace := RCI.States.ColorMaterialFace;
      ColorMode := RCI.States.ColorMaterialMode;
      glGetFloatv($0B00, @SavedColor);
      RCI.States.Disable(stDepthTest);
      RCI.States.Disable(stClipPlane0);
      RCI.States.SetDepthWriteMask(False);
      Scale := (Scene.CurrentCamera.NearPlane + Scene.CurrentCamera.DepthOfView) * 0.9;
      glScalef(Scale * ScaleFactor.FCoords[0], Scale * ScaleFactor.FCoords[1], Scale * ScaleFactor.FCoords[2]);
      BlendLibMaterial.Apply(RCI);
      RCI.States.Enable(stBlend);
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      RCI.States.SetGLColorMaterial($0408, $1602);
      Color := BlendLibMaterial.Material.FrontProperties.Diffuse.Channels;
      Color[3] := BlendAlpha;
      glColor4fv(@Color);
      UpperBand.BuildListNoVerCol(RCI);
      LowerBand.BuildListNoVerCol(RCI);
      RCI.States.SetGLState(stBlend, Blending);
      BlendLibMaterial.UnApply(RCI);
      Stars.BuildList(RCI);
      glColor4fv(@SavedColor);
      RCI.States.SetGLColorMaterial(ColorFace, ColorMode);
      RCI.States.SetGLState(stBlend, Blending);
      RCI.States.SetBlendFunc(BlendSource, BlendDestination);
      RCI.States.SetDepthWriteMask(DepthWrite);
      RCI.States.SetGLState(stClipPlane0, ClipPlane);
      RCI.States.SetGLState(stDepthTest, DepthTest);
      glPopMatrix;
      if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
      begin
        glMatrixMode($1701);
        glPopMatrix;
        glMatrixMode($1700);
      end;
    end
    else if Material.LibMaterial <> nil then
    begin
      if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
      begin
        glMatrixMode($1701);
        glPushMatrix;
        glLoadIdentity;
        ApplyProjectionMatrix(RCI);
        glMatrixMode($1700);
      end;
      glPushMatrix;
      Lighting := stLighting in RCI.States.EnabledStates;
      DepthTest := stDepthTest in RCI.States.EnabledStates;
      Fog := stFog in RCI.States.EnabledStates;
      CullFace := stCullFace in RCI.States.EnabledStates;
      ClipPlane := stClipPlane0 in RCI.States.EnabledStates;
      DepthWrite := RCI.States.DepthWriteMask;
      Blending := stBlend in RCI.States.EnabledStates;
      BlendSource := RCI.States.BlendSourceAlpha;
      BlendDestination := RCI.States.BlendDestinationAlpha;
      ColorFace := RCI.States.ColorMaterialFace;
      ColorMode := RCI.States.ColorMaterialMode;
      RCI.States.Disable(stLighting);
      RCI.States.Disable(stDepthTest);
      RCI.States.Disable(stFog);
      RCI.States.Disable(stCullFace);
      RCI.States.Disable(stClipPlane0);
      RCI.States.SetDepthWriteMask(False);
      Scale := (Scene.CurrentCamera.NearPlane + Scene.CurrentCamera.DepthOfView) * 0.9;
      glScalef(Scale * ScaleFactor.FCoords[0], Scale * ScaleFactor.FCoords[1], Scale * ScaleFactor.FCoords[2]);
      RCI.States.Enable(stBlend);
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      RCI.States.SetGLColorMaterial($0408, $1602);
      UpperBand.BuildListBlend(RCI, BlendAlpha);
      LowerBand.BuildListBlend(RCI, BlendAlpha);
      Stars.BuildList(RCI);
      RCI.States.SetGLColorMaterial(ColorFace, ColorMode);
      RCI.States.SetGLState(stBlend, Blending);
      RCI.States.SetBlendFunc(BlendSource, BlendDestination);
      RCI.States.SetDepthWriteMask(DepthWrite);
      RCI.States.SetGLState(stClipPlane0, ClipPlane);
      RCI.States.SetGLState(stCullFace, CullFace);
      RCI.States.SetGLState(stFog, Fog);
      RCI.States.SetGLState(stDepthTest, DepthTest);
      RCI.States.SetGLState(stLighting, Lighting);
      glPopMatrix;
      if (FocalLength <> 0) or ((SceneScaleX <> 0) and (SceneScaleY <> 0)) then
      begin
        glMatrixMode($1701);
        glPopMatrix;
        glMatrixMode($1700);
      end;
    end;
end;
{ @end $58D10C }

{ @routine $58DA7C TXSkyDome_Assign }
procedure TXSkyDome.Assign(Source: TPersistent);
begin
  if Source is TXSkyDome then
  begin
    SkyVisible := TXSkyDome(Source).SkyVisible;
    SkyActive := TXSkyDome(Source).SkyActive;
    SetDateTimeManager(TXSkyDome(Source).DateTimeManager);
    SetColorTableInterface(TXSkyDome(Source).ColorTableInterface);
    UpperBand.Assign(TXSkyDome(Source).UpperBand);
    LowerBand.Assign(TXSkyDome(Source).LowerBand);
    Stars.PrepareData;
    FFileName := TXSkyDome(Source).FileName;
    FMaterialLibraryFileName := TXSkyDome(Source).MaterialLibraryFileName;
    ScaleFactor.AsAffineVector := TXSkyDome(Source).ScaleFactor.AsAffineVector;
    BlendLibMaterial := TXSkyDome(Source).BlendLibMaterial;
    BlendAlpha := TXSkyDome(Source).BlendAlpha;
    BlendMode := TXSkyDome(Source).BlendMode;
    FocalLength := TXSkyDome(Source).FocalLength;
    SceneScaleX := TXSkyDome(Source).SceneScaleX;
    SceneScaleY := TXSkyDome(Source).SceneScaleY;
    CamInvarianceMode := TXSkyDome(Source).CamInvarianceMode;
  end;
end;
{ @end $58DA7C }

{ @routine $58DB94 TXSkyDome_PrepareData }
procedure TXSkyDome.PrepareData;
begin
  SkyVisible := True;
  SkyActive := True;
  UpperBand.SetStartAngle(0);
  UpperBand.StartColor.Initialize(clrWhite);
  UpperBand.SetStopAngle(90);
  UpperBand.StopColor.Initialize(clrBlue);
  UpperBand.SetSlices(16);
  UpperBand.SetStacks(4);
  UpperBand.StartAngleUV := 256;
  UpperBand.StopAngleUV := 90;
  LowerBand.SetStartAngle(-35);
  LowerBand.StartColor.Initialize(clrBlue);
  LowerBand.SetStopAngle(0);
  LowerBand.StopColor.Initialize(clrWhite);
  LowerBand.SetSlices(16);
  LowerBand.SetStacks(4);
  LowerBand.StartAngleUV := 270;
  LowerBand.StopAngleUV := 256;
  Stars.PrepareData;
  FFileName := '';
  FMaterialLibraryFileName := '';
  Material.MaterialLibrary.Materials.Clear;
  ScaleFactor.SetAsAffineVector(AffineVectorMake(1, 0.8, 1));
  FocalLength := 0;
  SceneScaleX := 0;
  SceneScaleY := 0;
  CamInvarianceMode := cimPosition;
  BlendLibMaterial := nil;
  BlendAlpha := 0;
  BlendMode := False;
end;
{ @end $58DB94 }

{ @routine $58DD30 TXSkyDome_PrepareSkyDomeBand }
procedure TXSkyDome.PrepareSkyDomeBand;
begin
  UpperBand.SetStartAngle(0);
  UpperBand.SetStopAngle(90);
  UpperBand.SetSlices(16);
  UpperBand.SetStacks(4);
  UpperBand.StartAngleUV := 256;
  UpperBand.StopAngleUV := 90;
  LowerBand.SetStartAngle(-35);
  LowerBand.SetStopAngle(0);
  LowerBand.SetSlices(16);
  LowerBand.SetStacks(4);
  LowerBand.StartAngleUV := 270;
  LowerBand.StopAngleUV := 256;
  ScaleFactor.SetAsAffineVector(AffineVectorMake(1, 0.8, 1));
  FocalLength := 0;
  SceneScaleX := 0;
  SceneScaleY := 0;
  CamInvarianceMode := cimPosition;
end;
{ @end $58DD30 }

{ @routine $58DE24 TXSkyDome_SetUpSkyDomeBand }
procedure TXSkyDome.SetUpSkyDomeBand(Value: TXSkyDomeBand);
begin
  UpperBand.Assign(Value);
end;
{ @end $58DE24 }

{ @routine $58DE30 TXSkyDome_SetDownSkyDomeBand }
procedure TXSkyDome.SetDownSkyDomeBand(Value: TXSkyDomeBand);
begin
  LowerBand.Assign(Value);
end;
{ @end $58DE30 }

{ @routine $58DE3C TXSkyDome_SetDateTimeManager }
procedure TXSkyDome.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
  Stars.SetDateTimeManager(Value);
end;
{ @end $58DE3C }

{ @routine $58DE50 TXSkyDome_SetColorTableInterface }
procedure TXSkyDome.SetColorTableInterface(Value: TXColorTableInterface);
begin
  FColorTableInterface := Value;
end;
{ @end $58DE50 }

{ @routine $58DE58 TXSkyDome_LoadFromFile }
procedure TXSkyDome.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $58DE58 }

{ @routine $58DEC4 TXSkyDome_LoadFromStream }
procedure TXSkyDome.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Flag: Boolean;
  Path: AnsiString;
  Value: Single;
  Scale: TAffineVector;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    if Node.DoAsString(Path, 'materiallibrary.loadfromfile') and FileStreamExists(Path) then
    begin
      FMaterialLibraryFileName := Path;
      Material.MaterialLibrary.LoadFromTextFile(MaterialLibraryFileName);
    end;
    if Node.DoAsString(Path, 'libmaterialname') then Material.SetLibMaterialName(Path);
    if Node.DoAsBoolean(Flag, 'visible') then SkyVisible := Flag;
    if Node.DoAsBoolean(Flag, 'active') then SkyActive := Flag;
    if Node.DoAsString(Path, 'stars.loadfromfile') and FileStreamExists(Path) then Stars.LoadFromFile(Path);
    UpperBand.LoadFromStruct(Node.GetChild('upskydomeband'));
    LowerBand.LoadFromStruct(Node.GetChild('downskydomeband'));
    if Node.DoAsAffineVector(Scale, 'ScaleFactor', 3) then ScaleFactor.SetAsAffineVector(Scale);
    if Node.DoAsSingle(Value, 'FocalLength') then FocalLength := Value;
    if Node.DoAsSingle(Value, 'SceneScaleX') then SceneScaleX := Value;
    if Node.DoAsSingle(Value, 'SceneScaleY') then SceneScaleY := Value;
    CamInvarianceMode := TOSWCameraInvarianceMode(GetEnumByName(cTOSWCameraInvarianceMode, Node.ReadAsString('CamInvarianceMode', ''), Ord(cimPosition)));
  end;
  Parser.Free;
end;
{ @end $58DEC4 }

procedure TXSkyDome.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXSkyDome.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Flag: Boolean;
  Path: AnsiString;
  Value: Single;
  Scale: TAffineVector;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Path := MaterialLibraryFileName;
  Node.DoAsString(Path, 'materiallibrary.loadfromfile');
  Path := Material.LibMaterialName;
  Node.DoAsString(Path, 'libmaterialname');
  Flag := SkyVisible;
  Node.DoAsBoolean(Flag, 'visible');
  Flag := SkyActive;
  Node.DoAsBoolean(Flag, 'active');
  Path := Stars.FileName;
  Node.DoAsString(Path, 'stars.loadfromfile');
  UpperBand.SaveToStruct(Node.AddChild('upskydomeband'));
  LowerBand.SaveToStruct(Node.AddChild('downskydomeband'));
  Scale := ScaleFactor.AsAffineVector;
  Node.DoAsAffineVector(Scale, 'ScaleFactor', 3);
  Value := FocalLength;
  Node.DoAsSingle(Value, 'FocalLength');
  Value := SceneScaleX;
  Node.DoAsSingle(Value, 'SceneScaleX');
  Value := SceneScaleY;
  Node.DoAsSingle(Value, 'SceneScaleY');
  Node.WriteAsString('CamInvarianceMode', cTOSWCameraInvarianceMode[CamInvarianceMode]);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXSkyDome.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $58E1FC TXSkyDome_LoadFromBinStream }
procedure TXSkyDome.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number: Integer;
  MaterialName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Flag, SizeOf(Flag));
    SkyVisible := Flag;
    Stream.Read(Flag, SizeOf(Flag));
    SkyActive := Flag;
    Stream.Read(Value, SizeOf(Value));
    UpperBand.SetStartAngle(Value);
    Stream.Read(Value, SizeOf(Value));
    UpperBand.SetStopAngle(Value);
    Stream.Read(Value, SizeOf(Value));
    UpperBand.StartColor.SetColorComponent(0, Value);
    Stream.Read(Value, SizeOf(Value));
    UpperBand.StartColor.SetColorComponent(1, Value);
    Stream.Read(Value, SizeOf(Value));
    UpperBand.StartColor.SetColorComponent(2, Value);
    Stream.Read(Number, SizeOf(Number));
    UpperBand.SetSlices(Number);
    Stream.Read(Number, SizeOf(Number));
    UpperBand.SetStacks(Number);
    Stream.Read(Value, SizeOf(Value));
    LowerBand.SetStartAngle(Value);
    Stream.Read(Value, SizeOf(Value));
    LowerBand.SetStopAngle(Value);
    Stream.Read(Value, SizeOf(Value));
    LowerBand.StartColor.SetColorComponent(0, Value);
    Stream.Read(Value, SizeOf(Value));
    LowerBand.StartColor.SetColorComponent(1, Value);
    Stream.Read(Value, SizeOf(Value));
    LowerBand.StartColor.SetColorComponent(2, Value);
    Stream.Read(Number, SizeOf(Number));
    LowerBand.SetSlices(Number);
    Stream.Read(Number, SizeOf(Number));
    LowerBand.SetStacks(Number);
    Stars.LoadFromBinStream(Stream);
    MaterialName := LoadStrStream(Stream);
    Material.SetLibMaterialName(MaterialName);
  end;
end;
{ @end $58E1FC }

procedure TXSkyDome.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $58E460 TXSkyDome_SaveToBinStream }
procedure TXSkyDome.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Number: Integer;
  Text: AnsiString;
begin
  if Assigned(Stream) then
  begin
    Flag := SkyVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := SkyActive;
    Stream.Write(Flag, SizeOf(Flag));
    Value := UpperBand.StartAngle;
    Stream.Write(Value, SizeOf(Value));
    Value := UpperBand.StopAngle;
    Stream.Write(Value, SizeOf(Value));
    Value := UpperBand.StartColor.Channels[0];
    Stream.Write(Value, SizeOf(Value));
    Value := UpperBand.StartColor.Channels[1];
    Stream.Write(Value, SizeOf(Value));
    Value := UpperBand.StartColor.Channels[2];
    Stream.Write(Value, SizeOf(Value));
    Number := UpperBand.Slices;
    Stream.Write(Number, SizeOf(Number));
    Number := UpperBand.Stacks;
    Stream.Write(Number, SizeOf(Number));
    Value := LowerBand.StartAngle;
    Stream.Write(Value, SizeOf(Value));
    Value := LowerBand.StopAngle;
    Stream.Write(Value, SizeOf(Value));
    Value := LowerBand.StartColor.Channels[0];
    Stream.Write(Value, SizeOf(Value));
    Value := LowerBand.StartColor.Channels[1];
    Stream.Write(Value, SizeOf(Value));
    Value := LowerBand.StartColor.Channels[2];
    Stream.Write(Value, SizeOf(Value));
    Number := LowerBand.Slices;
    Stream.Write(Number, SizeOf(Number));
    Number := LowerBand.Stacks;
    Stream.Write(Number, SizeOf(Number));
    Stars.SaveToBinStream(Stream);
    Text := Material.LibMaterialName;
    SaveStrStream(Stream, Text);
  end;
end;
{ @end $58E460 }

// @unit-initialization $58E6D8
// @unit-finalization $58E690
initialization
end.
