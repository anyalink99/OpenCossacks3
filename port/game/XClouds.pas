unit XClouds;

{$I oc3.inc}

{ Port of the native unit XClouds (0x0058FE64..0x005927FF): the cloud descriptions (TXCloudItem, a collection item
  loaded from a parser file), their collection, the cloud billboards (TXCloud) and the clouds block
  (TXCloudsBlock, VMT 0x58FB68, instance size 0x76C), a scene object that spawns, moves and renders the cloud
  billboards with its own projection and fog. The interface follows the published RTTI of the game (field
  offsets of the property getters) and the installed code of decomp/game-g/cossacks.exe; bodies are from this
  repository's decomp/ recovery carriers, checked against the disassembly. Native 32-bit offsets are comments.
  TXCloudsBlock: virtual slots $2C Create 0x590D30, $30 DoProgress 0x5911CC, $98 DoRender 0x590F74.
  TXCloud (VMT 0x58F928, size 0xC4): $2C Create 0x590458, $30 DoProgress 0x5904DC, $98 DoRender 0x590628.
  Binary block (saves, Sub_00591FFC read / Sub_0059216C write): Visible, Active (1 byte each), Horizont, Height,
  FogDensity, SpeedFactor (4 bytes each), the count of active clouds (4 bytes), then per active cloud
  (Sub_00590A1C / Sub_00590BD8): Visible, Active (1 byte each), HDispersion, BillboardFactor, AlphaLerpDistance,
  SpeedFactor, Width, Depth, PitchAngle, Position X, Y, Z, W (4 bytes each), material library material name
  (32-bit length + characters). }

interface

uses
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, OSWTexture, XAir,
  XDateTimeManager, XColorTable, XMaterialLibraryInterface, OSWSerializer;

type
  { 0x58F554, size 0x44: the description of one cloud kind }
  TXCloudItem = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FLibMaterialName: String;                    { 10 }
    FMinHeight: Single;                          { 14 }
    FMaxHeight: Single;                          { 18 }
    FMinWidth: Single;                           { 1C }
    FMaxWidth: Single;                           { 20 }
    FMinWeather: Word;                           { 24 }
    FMaxWeather: Word;                           { 26 }
    FMinUpHeight: Single;                        { 28 }
    FMaxUpHeight: Single;                        { 2C }
    FPriority: Single;                           { 30 }
    FSeason: Byte;                               { 34 }
    FBillboardFactor: Single;                    { 38 }
    FAlphaLerpDistance: Single;                  { 3C }
    FSpeedFactor: Single;                        { 40 }
  public
    constructor Create(ACollection: TCollection); override;                 { 0x58FE64 }
    destructor Destroy; override;                                           { 0x58FE9C }
    procedure Assign(Source: TPersistent); override;                        { 0x58FEC4 }
    procedure Sub_0058FF60;                                                 { defaults }
    function Sub_0058FFD8(Node: TOSWParserStruct): Boolean;                 { load from a parser node }
  published
    property Name: String read FName write FName;
    property LibMaterialName: String read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  { 0x58F83C, size 0x1C: the collection of the cloud items of a clouds block }
  TXCloudsCollection = class(TCollection)
  private
    FFileName: String;                           { 18 }
  public
    constructor Create;                                                     { 0x590310 }
    function Sub_0059034C: TXCloudItem;                                     { add an item with defaults }
    function Sub_00590364(Index: Integer): TXCloudItem;                     { item or nil }
    procedure Sub_0059038C(const AFileName: AnsiString);                    { load a file }
    procedure Sub_005903F8(Stream: TStream);                                { load from a stream }
  published
    property FileName: String read FFileName;
  end;

  { 0x58F928, size 0xC4: one cloud billboard }
  TXCloud = class(TOSWCustomSceneObject)
  private
    FActive: Boolean;                            { A8 }
    FHDispersion: Single;                        { AC }
    FBillboardFactor: Single;                    { B0 }
    FAlphaLerpDistance: Single;                  { B4 }
    FSpeedFactor: Single;                        { B8 }
    FWidth: Single;                              { BC }
    FDepth: Single;                              { C0 }
  public
    constructor Create(AOwner: TComponent); override;                       { 0x590458 }
    destructor Destroy; override;                                           { 0x5904B4 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;   { 0x5904DC DoProgress }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x590628 }
    procedure Sub_0059094C;                                                 { reset }
    procedure Sub_005909D4(Value: Boolean);                                 { SetActive }
    procedure Sub_005909DC(Value: Single);                                  { SetHDispersion }
    procedure Sub_005909EC(Value: Single);                                  { SetBillboardFactor }
    procedure Sub_005909FC(Value: Single);                                  { SetAlphaLerpDistance }
    procedure Sub_00590A0C(Value: Single);                                  { SetSpeedFactor }
    procedure Sub_00590A1C(Stream: TStream);                                { read the binary state }
    procedure Sub_00590BD8(Stream: TStream);                                { write the binary state }
    property Width: Single read FWidth write FWidth;
    property Depth: Single read FDepth write FDepth;
  published
    property Visible;
    property Active: Boolean read FActive write Sub_005909D4;
    property HDispersion: Single read FHDispersion write Sub_005909DC;
    property BillboardFactor: Single read FBillboardFactor write Sub_005909EC;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write Sub_005909FC;
    property SpeedFactor: Single read FSpeedFactor write Sub_00590A0C;
  end;

  { 0x58FB68, size 0x76C: the clouds block of the environment }
  TXCloudsBlock = class(TOSWBaseSceneObject)
  public   { PORT: fields read by other units }
    FActive: Boolean;                            { A0 }
    FHorizont: Single;                           { A4 }
    FHeight: Single;                             { A8 }
    FFogDensity: Single;                         { AC }
    FSpeedFactor: Single;                        { B0 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { B4 }
    FCloudsCollection: TXCloudsCollection;       { B8 }
    FAir: TXAir;                                 { BC }
    FDateTimeManager: TXDateTimeManager;         { C0 }
    FColorTableInterface: TXColorTableInterface; { C4 }
    FFileName: String;                           { C8 }
    FRenderedClouds: Integer;                    { CC }
    FFogColor: TVector;                          { D0 cloud fog colour, set by the environment }
    FLastCreateTime: Double;                     { E0 }
    FMaterialLibraryFileName: AnsiString;        { E8 }
    FCloudLists: array[0..3, 0..99] of array of Word;   { EC  season x weather -> cloud item indices }
    FCloudsCount: array[0..9] of Word;           { 72C clouds created per step, by weather / 10 }
    FDeltaCreateTime: array[0..9] of Single;     { 740 creation interval, by weather / 10 }
    FReserved768: LongInt;                       { 768 }
  public
    constructor Create(AOwner: TComponent); override;                       { 0x590D30 }
    destructor Destroy; override;                                           { 0x590DC4 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;   { 0x5911CC DoProgress }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x590F74 }
    procedure Sub_00590E00;                                                 { reset }
    procedure Sub_00590ED8(var rci: TRenderContextInfo);                    { set up the cloud fog }
    procedure Sub_00590F18(var rci: TRenderContextInfo);                    { restore the scene fog }
    procedure Sub_00591534;                                                 { place all clouds anew }
    function Sub_005918E4: TXCloud;                                         { add a cloud billboard }
    procedure Sub_00591904;                                                 { rebuild the cloud lists }
    procedure Sub_00591BD0(const AFileName: AnsiString);                    { load a description file }
    procedure Sub_00591C3C(Stream: TStream);                                { load a description }
    procedure Sub_00591FFC(Stream: TStream);                                { read the binary block }
    procedure Sub_0059216C(Stream: TStream);                                { write the binary block }
    procedure Sub_00592788(var rci: TRenderContextInfo);                    { cloud projection }
  published
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Horizont: Single read FHorizont write FHorizont;
    property Height: Single read FHeight write FHeight;
    property FogDensity: Single read FFogDensity write FFogDensity;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property CloudsCollection: TXCloudsCollection read FCloudsCollection;
    property Air: TXAir read FAir write FAir;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write FDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write FColorTableInterface;
    property FileName: String read FFileName;
    property RenderedClouds: Integer read FRenderedClouds;
  end;

{ 0x5922D4: the cloud projection (perspective with the clouds horizon as depth), a copy of the camera
  projection that neither stores the viewport radius nor calls the custom perspective event }
procedure Sub_005922D4(var rci: TRenderContextInfo; const Viewport: TRectangle; Width, Height, DPI: Integer;
  FarPlane: Single);

implementation

uses
  D7Math, D7StrFloat, OSWOpenGL, OSWState, OSWApplicationFileIO, ValueReader;

const
  G008F7098: Single = 1e-4;                      { 0x8F7098 infinite perspective epsilon }


function ExtSqr(const X: Extended): Extended;
begin
  Result := X * X;
end;
{ ---------------------------------------------------------------- TXCloudItem }

constructor TXCloudItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
end;

destructor TXCloudItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXCloudItem.Assign(Source: TPersistent);
var
  S: TXCloudItem;
begin
  inherited Assign(Source);
  if Source is TXCloudItem then
  begin
    S := TXCloudItem(Source);
    FName := S.FName;
    FLibMaterialName := S.FLibMaterialName;
    FMinHeight := S.FMinHeight;
    FMaxHeight := S.FMaxHeight;
    FMinWidth := S.FMinWidth;
    FMaxWidth := S.FMaxWeather;               { the game copies MaxWeather into MaxWidth }
    FMinWeather := S.FMinWeather;
    FMaxWeather := S.FMaxWeather;
    FPriority := S.FPriority;
    FSeason := S.FSeason;
    FBillboardFactor := S.FBillboardFactor;
    FAlphaLerpDistance := S.FAlphaLerpDistance;
    FMinUpHeight := S.FMinUpHeight;
    FMaxUpHeight := S.FMaxUpHeight;
    FSpeedFactor := S.FSpeedFactor;
  end;
end;

procedure TXCloudItem.Sub_0058FF60;
begin
  FName := 'DefName';
  FMinHeight := 500;
  FMaxHeight := 500;
  FMinWidth := 500;
  FMaxWidth := 500;
  FMaxWeather := 99;
  FMinWeather := 0;
  FMinUpHeight := 0;
  FMaxUpHeight := 50;
  FPriority := 1;
  FSeason := 2;
  FBillboardFactor := 5000;
  FAlphaLerpDistance := 100;
  FSpeedFactor := 1;
end;

function TXCloudItem.Sub_0058FFD8(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  V: Single;
  W: Word;
  B: Byte;
begin
  Result := False;
  if Node = nil then
    Exit;
  S := '';
  Node.Sub_00895F6C(S, 'name');
  FName := S;
  S := '';
  Node.Sub_00895F6C(S, 'libmaterialname');
  FLibMaterialName := S;
  V := 32;
  Node.Sub_00895F10(V, 'minheight');
  FMinHeight := V;
  V := 1024;
  Node.Sub_00895F10(V, 'maxheight');
  FMaxHeight := V;
  V := 32;
  Node.Sub_00895F10(V, 'minwidth');
  FMinWidth := V;
  V := 1024;
  Node.Sub_00895F10(V, 'maxwidth');
  FMaxWidth := V;
  W := 0;
  Node.Sub_00895EB4(W, 'minweather');
  FMinWeather := W;
  W := 99;
  Node.Sub_00895EB4(W, 'maxweather');
  FMaxWeather := W;
  V := 0;
  Node.Sub_00895F10(V, 'minupheight');
  FMinUpHeight := V;
  V := 50;
  Node.Sub_00895F10(V, 'maxupheight');
  FMaxUpHeight := V;
  { the game reads 'maxupheight' twice }
  V := 50;
  Node.Sub_00895F10(V, 'maxupheight');
  FMaxUpHeight := V;
  B := 3;
  Node.Sub_00895FC8(B, 'season');
  FSeason := B;
  V := 10;
  Node.Sub_00895F10(V, 'priority');
  FPriority := V;
  V := 5000;
  Node.Sub_00895F10(V, 'billboardfactor');
  FBillboardFactor := V;
  V := 100;
  Node.Sub_00895F10(V, 'alphalerpdistance');
  FAlphaLerpDistance := V;
  V := 1;
  Node.Sub_00895F10(V, 'speedfactor');
  FSpeedFactor := V;
  Result := True;
end;

{ ---------------------------------------------------------------- TXCloudsCollection }

constructor TXCloudsCollection.Create;
begin
  inherited Create(TXCloudItem);
end;

function TXCloudsCollection.Sub_0059034C: TXCloudItem;
begin
  Result := TXCloudItem(Add);
  Result.Sub_0058FF60;
end;

function TXCloudsCollection.Sub_00590364(Index: Integer): TXCloudItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXCloudItem(Items[Index])
  else
    Result := nil;
end;

procedure TXCloudsCollection.Sub_0059038C(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_005903F8(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsCollection.Sub_005903F8(Stream: TStream);
var
  Parser: TOSWParserEx;
  I, N: Integer;
  Node: TOSWParserStruct;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Node := Parser.Sub_008990A4(I);
    Sub_0059034C.Sub_0058FFD8(Node);
  end;
  Parser.Free;
end;

{ ---------------------------------------------------------------- TXCloud }

constructor TXCloud.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Material.FRegUserEnabled := False;
  Material.FNotifyTexEnabled := False;
  FObjectStyle := FObjectStyle + [osDirectDraw];
end;

destructor TXCloud.Destroy;
begin
  inherited Destroy;
end;

procedure TXCloud.Sub_00890850(const ProgressTime: TProgressTimes);
var
  Block: TXCloudsBlock;
  P: TOSWCoordinates;
  F: Single;
begin
  if not FActive then
    Exit;
  if not (FParent is TXCloudsBlock) then
    Exit;
  Block := TXCloudsBlock(FParent);
  if (Block.FDateTimeManager <> nil) and (Block.FAir <> nil) then
  begin
    F := Block.FDateTimeManager.GetCurrentIntervalFactor;
    P := FPosition;
    P.FCoords[0] := P.FCoords[0] + F * (Block.FAir.WindVector[0] * ProgressTime.deltaTime) * FSpeedFactor *
      TXCloudsBlock(FParent).FSpeedFactor;
    Block := TXCloudsBlock(FParent);
    F := Block.FDateTimeManager.GetCurrentIntervalFactor;
    P.FCoords[2] := P.FCoords[2] + F * (Block.FAir.WindVector[2] * ProgressTime.deltaTime) * FSpeedFactor *
      TXCloudsBlock(FParent).FSpeedFactor;
  end;
  P := FPosition;
  if ExtSqr(P.FCoords[0]) + ExtSqr(P.FCoords[2]) >
    Sqr(Sqrt(2.0) * TXCloudsBlock(FParent).FHorizont) * 1.1 then
  begin
    SetVisible(False);
    Sub_005909D4(False);
  end
  else
  begin
    P.FCoords[1] := FHDispersion;
    FDirection.Sub_00890C10(P.FCoords[0], FPosition.FCoords[1] + FBillboardFactor, P.FCoords[2]);
  end;
end;

procedure TXCloud.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Right, Up, P1, P2, P3, P4: TAffineVector;
  Color: TVector;
  D: Extended;
begin
  if not FVisible then
    Exit;
  Right := Sub_004A2A60(FDirection.AsAffineVector, XVector);
  Up := Sub_004A2A60(FDirection.AsAffineVector, Right);
  Right := Sub_004A368C(Right, FWidth / 2);
  Up := Sub_004A368C(Up, FDepth / 2);
  P1 := Sub_004A2338(FPosition.AsAffineVector, Right);
  P1 := Sub_004A2338(P1, Up);
  P2 := Sub_004A2338(FPosition.AsAffineVector, Right);
  P2 := Sub_004A2504(P2, Up);
  P3 := Sub_004A2504(FPosition.AsAffineVector, Right);
  P3 := Sub_004A2504(P3, Up);
  P4 := Sub_004A2504(FPosition.AsAffineVector, Right);
  P4 := Sub_004A2338(P4, Up);
  Sub_004A225C(Color, 1, 1, 1, 1);
  if FParent is TXCloudsBlock then
    if TXCloudsBlock(FParent).FColorTableInterface <> nil then
      Color := TXCloudsBlock(FParent).FColorTableInterface.Sub_00588CD8;
  if FParent is TXCloudsBlock then
  begin
    D := Sqrt(ExtSqr(FPosition.FCoords[0]) + ExtSqr(FPosition.FCoords[2]));
    if D > FAlphaLerpDistance then
    begin
      D := Sqrt(ExtSqr(FPosition.FCoords[0]) + ExtSqr(FPosition.FCoords[2]));
      Color[3] := Sub_004A6E64(1 - (D - FAlphaLerpDistance) /
        (TXCloudsBlock(FParent).FHorizont - FAlphaLerpDistance), 0, 1) - 0.1;
    end;
  end;
  if ARenderSelf and not rci.ignoreMaterials then
  begin
    Material.Sub_004EF810(rci);
    glColor4fv(@Color);
    repeat
      glBegin(7);                               { GL_QUADS }
      glTexCoord2f(0, 0);
      glVertex3fv(@P1);
      glTexCoord2f(1, 0);
      glVertex3fv(@P2);
      glTexCoord2f(1, 1);
      glVertex3fv(@P3);
      glTexCoord2f(0, 1);
      glVertex3fv(@P4);
      glEnd;
    until not Material.Sub_004EFAFC(rci);
  end;
end;

procedure TXCloud.Sub_0059094C;
begin
  SetVisible(False);
  Sub_005909D4(False);
  Sub_005909DC(0);
  Sub_005909EC(5);
  Sub_005909FC(100);
  Sub_00590A0C(1);
  FDepth := 4;
  FWidth := 4;
  FPosition.AsAffineVector := NullVector;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moNoLighting];
end;

procedure TXCloud.Sub_005909D4(Value: Boolean);
begin
  FActive := Value;
end;

procedure TXCloud.Sub_005909DC(Value: Single);
begin
  FHDispersion := Value;
end;

procedure TXCloud.Sub_005909EC(Value: Single);
begin
  FBillboardFactor := Value;
end;

procedure TXCloud.Sub_005909FC(Value: Single);
begin
  FAlphaLerpDistance := Value;
end;

procedure TXCloud.Sub_00590A0C(Value: Single);
begin
  FSpeedFactor := Value;
end;

procedure TXCloud.Sub_00590A1C(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
begin
  if Stream = nil then
    Exit;
  Stream.Read(Flag, 1); SetVisible(Flag);
  Stream.Read(Flag, 1); Sub_005909D4(Flag);
  Stream.Read(Value, 4); Sub_005909DC(Value);
  Stream.Read(Value, 4); Sub_005909EC(Value);
  Stream.Read(Value, 4); Sub_005909FC(Value);
  Stream.Read(Value, 4); Sub_00590A0C(Value);
  Stream.Read(Value, 4); FWidth := Value;
  Stream.Read(Value, 4); FDepth := Value;
  Stream.Read(Value, 4); SetPitchAngle(Value);
  Stream.Read(Value, 4); FPosition.Sub_00890D34(0, Value);
  Stream.Read(Value, 4); FPosition.Sub_00890D34(1, Value);
  Stream.Read(Value, 4); FPosition.Sub_00890D34(2, Value);
  Stream.Read(Value, 4); FPosition.Sub_00890D34(3, Value);
  Material.LibMaterialName := ValueReader.Sub_00846A44(Stream);
end;

procedure TXCloud.Sub_00590BD8(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
begin
  if Stream = nil then
    Exit;
  Flag := FVisible; Stream.Write(Flag, 1);
  Flag := FActive; Stream.Write(Flag, 1);
  Value := FHDispersion; Stream.Write(Value, 4);
  Value := FBillboardFactor; Stream.Write(Value, 4);
  Value := FAlphaLerpDistance; Stream.Write(Value, 4);
  Value := FSpeedFactor; Stream.Write(Value, 4);
  Value := FWidth; Stream.Write(Value, 4);
  Value := FDepth; Stream.Write(Value, 4);
  Value := GetPitchAngle; Stream.Write(Value, 4);
  Value := FPosition.FCoords[0]; Stream.Write(Value, 4);
  Value := FPosition.FCoords[1]; Stream.Write(Value, 4);
  Value := FPosition.FCoords[2]; Stream.Write(Value, 4);
  Value := FPosition.FCoords[3]; Stream.Write(Value, 4);
  ValueReader.Sub_00846A88(Stream, Material.LibMaterialName);
end;

{ ---------------------------------------------------------------- TXCloudsBlock }

constructor TXCloudsBlock.Create(AOwner: TComponent);
var
  I: Integer;
  C: TXCloud;
begin
  inherited Create(AOwner);
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FCloudsCollection := TXCloudsCollection.Create;
  for I := 1 to 1000 do
  begin
    C := Sub_005918E4;
    C.Sub_0059094C;
    C.Material.MaterialLibrary := FMaterialLibraryInterface.MaterialLibrary;
  end;
end;

destructor TXCloudsBlock.Destroy;
begin
  FMaterialLibraryInterface.Free;
  FCloudsCollection.Free;
  inherited Destroy;
end;

procedure TXCloudsBlock.Sub_00590E00;
var
  I, N: Integer;
begin
  SetVisible(True);
  FActive := True;
  FHorizont := 700;
  FHeight := 100;
  FFogDensity := 0.004;
  FSpeedFactor := 100;
  FLastCreateTime := 0;
  Sub_004A225C(FFogColor, 1, 1, 1, 1);
  for I := 0 to 9 do
  begin
    FCloudsCount[I] := 10;
    FDeltaCreateTime[I] := 3;
  end;
  N := Sub_004C9D90;
  for I := 0 to N - 1 do
    if Sub_004C9D70(I) is TXCloud then
      TXCloud(Sub_004C9D70(I)).Sub_0059094C;
  SetObjectsSorting(TOSWObjectsSorting(1));
  Sub_00591904;
end;

procedure TXCloudsBlock.Sub_00590ED8(var rci: TRenderContextInfo);
begin
  rci.GLStates.Sub_0088F0F0(stFog);
  glFogi($0B65, $0801);                         { GL_FOG_MODE, GL_EXP2 }
  glFogf($0B62, FFogDensity);                   { GL_FOG_DENSITY }
  glFogfv($0B66, @FFogColor);                   { GL_FOG_COLOR }
end;

procedure TXCloudsBlock.Sub_00590F18(var rci: TRenderContextInfo);
var
  Buffer: TOSWSceneBuffer;
begin
  if (FScene <> nil) and (FScene.FCurrentBuffer <> nil) and FScene.FCurrentBuffer.FFogEnable then
  begin
    Buffer := FScene.FCurrentBuffer;
    { the game sets the scene fog density from the alpha of the scene fog colour }
    glFogf($0B62, Buffer.FFogEnvironment.FogColor.FColor[3]);  { GL_FOG_DENSITY }
    FScene.FCurrentBuffer.FFogEnvironment.Sub_004D0CB4(False);
  end
  else
    rci.GLStates.Sub_0088F148(stFog);
end;

procedure TXCloudsBlock.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Proj, MV, MVP: TMatrix;
  RCCI: TRenderContextClippingInfo;
  OldDepthMask, ColorMaterial: Boolean;
  I, N: Integer;
  R: Single;
begin
  FRenderedClouds := 0;
  if not FVisible then
    Exit;
  glMatrixMode($1700);                          { GL_MODELVIEW }
  glPushMatrix;
  glTranslatef(rci.cameraPosition[2], rci.cameraPosition[1] + FHeight, -rci.cameraPosition[0]);
  glMatrixMode($1701);                          { GL_PROJECTION }
  glPushMatrix;
  glLoadIdentity;
  Sub_00592788(rci);
  glMatrixMode($1700);
  glGetFloatv($0BA7, @Proj);                    { GL_PROJECTION_MATRIX }
  glGetFloatv($0BA6, @MV);                      { GL_MODELVIEW_MATRIX }
  MVP := Sub_004A405C(MV, Proj);
  RCCI := rci.rcci;
  RCCI.frustum := Sub_004A7D00(MVP);
  OldDepthMask := rci.GLStates.DepthWriteMask;
  rci.GLStates.Sub_0088FAF8(False);
  ColorMaterial := stColorMaterial in rci.GLStates.States;
  rci.GLStates.Sub_0088F0F0(stColorMaterial);
  Sub_00590ED8(rci);
  N := Sub_004C9D90;
  for I := 0 to N - 1 do
    if TXCloud(Sub_004C9D70(I)).FActive then
    begin
      R := KeepExt(TXCloud(Sub_004C9D70(I)).FDepth) / 4 + TXCloud(Sub_004C9D70(I)).FWidth / 4;
      if Sub_004A7E28(PAffineVector(@Sub_004C9D70(I).FPosition.FCoords)^, RCCI, R) then
      begin
        Sub_004C9D70(I).Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
        Inc(FRenderedClouds);
      end;
    end;
  Sub_00590F18(rci);
  rci.GLStates.Sub_0088F7BC;
  if ColorMaterial then
    rci.GLStates.Sub_0088F0F0(stColorMaterial)
  else
    rci.GLStates.Sub_0088F148(stColorMaterial);
  rci.GLStates.Sub_0088FAF8(OldDepthMask);
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
end;

procedure TXCloudsBlock.Sub_00890850(const ProgressTime: TProgressTimes);
var
  Season: Byte;
  Weather: Word;
  T: Byte;
  Factor: Single;
  V, D, E: TAffineVector;
  K, I, N, Count: Integer;
  Item: TXCloudItem;
  Cloud: TXCloud;
begin
  if not FActive then
    Exit;
  if FDateTimeManager <> nil then
  begin
    if FDateTimeManager.GetMonth <> 12 then
      Season := FDateTimeManager.GetMonth div 3
    else
      Season := 0;
    Factor := FDateTimeManager.GetCurrentIntervalFactor;
  end
  else
  begin
    Season := 0;
    Factor := 1;
  end;
  if FAir <> nil then
  begin
    Weather := FAir.Weather;
    Sub_004A21A0(V, FAir.WindVector);
    V[1] := 0;
    Sub_004A328C(V);
  end
  else
  begin
    Weather := 40;
    Sub_004A2188(V, 1, 0, 0);
  end;
  Sub_004A35D4(V, -FHorizont);
  T := Weather div 10;
  if ProgressTime.newTime - FLastCreateTime > FDeltaCreateTime[T] * 10 / Factor / FSpeedFactor then
  begin
    FLastCreateTime := ProgressTime.newTime;
    Count := FCloudsCount[T];
    for K := 1 to Count do
    begin
      if Length(FCloudLists[Season, Weather]) <> 0 then
        Item := FCloudsCollection.Sub_00590364(
          FCloudLists[Season, Weather][Random(Length(FCloudLists[Season, Weather]))])
      else
        Item := nil;
      if Item = nil then
        Continue;
      Cloud := nil;
      N := Sub_004C9D90;
      for I := 0 to N - 1 do
        if not TXCloud(Sub_004C9D70(I)).FActive and not Sub_004C9D70(I).FVisible then
        begin
          Cloud := TXCloud(Sub_004C9D70(I));
          Break;
        end;
      if Cloud = nil then
        Continue;
      Randomize;
      Cloud.SetVisible(True);
      Cloud.Sub_005909D4(True);
      Cloud.FDepth := Sub_004A2B6C(Item.FMinWidth, Item.FMaxWidth, Random);
      Cloud.FWidth := Sub_004A2B6C(Item.FMinHeight, Item.FMaxHeight, Random);
      Cloud.Material.LibMaterialName := Item.FLibMaterialName;
      Cloud.Sub_005909DC(Sub_004A2B6C(Item.FMinUpHeight, Item.FMaxUpHeight, Random));
      Cloud.Sub_005909EC(Item.FBillboardFactor);
      Cloud.Sub_00590A0C(Item.FSpeedFactor);
      D := Sub_004A3C30(Sub_004A3308(V), cPIdiv2);
      Sub_004A35D4(D, (Random - 0.5) * FHorizont * 2);
      E := Sub_004A2338(V, D);
      Cloud.FPosition.AsAffineVector := E;
    end;
  end;
  for I := Sub_004C9D90 - 1 downto 0 do
    Sub_004C9D70(I).Sub_00890850(ProgressTime);
end;

procedure TXCloudsBlock.Sub_00591534;
var
  Season: Byte;
  Weather: Word;
  T: Byte;
  V, D, E: TAffineVector;
  I, J, K, N, Count: Integer;
  Item: TXCloudItem;
  Cloud: TXCloud;
  P: TOSWCoordinates;
begin
  if FDateTimeManager <> nil then
  begin
    if FDateTimeManager.GetMonth <> 12 then
      Season := FDateTimeManager.GetMonth div 3
    else
      Season := 0;
    FDateTimeManager.GetCurrentIntervalFactor;
  end
  else
    Season := 0;
  if FAir <> nil then
  begin
    Weather := FAir.Weather;
    Sub_004A21A0(V, FAir.WindVector);
    V[1] := 0;
    Sub_004A328C(V);
  end
  else
  begin
    Weather := 40;
    Sub_004A2188(V, 1, 0, 0);
  end;
  Sub_004A35D4(V, -FHorizont);
  T := Weather div 10;
  N := Sub_004C9D90;
  for I := 0 to N - 1 do
  begin
    Cloud := TXCloud(Sub_004C9D70(I));
    Cloud.Sub_005909D4(False);
    Cloud.SetVisible(False);
  end;
  N := Sub_004C9D90;
  for I := 1 to N do
  begin
    Count := FCloudsCount[T];
    for J := 1 to Count do
    begin
      if Length(FCloudLists[Season, Weather]) <> 0 then
        Item := FCloudsCollection.Sub_00590364(
          FCloudLists[Season, Weather][Random(Length(FCloudLists[Season, Weather]))])
      else
        Item := nil;
      if Item = nil then
        Continue;
      Cloud := nil;
      for K := 0 to Sub_004C9D90 - 1 do
        if not TXCloud(Sub_004C9D70(K)).FActive and not Sub_004C9D70(K).FVisible then
        begin
          Cloud := TXCloud(Sub_004C9D70(K));
          Break;
        end;
      if Cloud = nil then
        Exit;
      Randomize;
      Cloud.SetVisible(True);
      Cloud.Sub_005909D4(True);
      Cloud.FDepth := Sub_004A2B6C(Item.FMinWidth, Item.FMaxWidth, Random);
      Cloud.FWidth := Sub_004A2B6C(Item.FMinHeight, Item.FMaxHeight, Random);
      Cloud.Material.LibMaterialName := Item.FLibMaterialName;
      Cloud.Sub_005909DC(Sub_004A2B6C(Item.FMinUpHeight, Item.FMaxUpHeight, Random));
      Cloud.Sub_005909EC(Item.FBillboardFactor);
      Cloud.Sub_00590A0C(Item.FSpeedFactor);
      D := Sub_004A3C30(Sub_004A3308(V), cPIdiv2);
      Sub_004A35D4(D, (Random - 0.5) * FHorizont * 2);
      E := Sub_004A2338(V, D);
      Cloud.FPosition.AsAffineVector := E;
      P := Cloud.FPosition;
      P.FCoords[0] := P.FCoords[0] + (Random - 0.5) * FAir.WindVector[0] * FHorizont * 2;
      P := Cloud.FPosition;
      P.FCoords[2] := P.FCoords[2] + (Random - 0.5) * FAir.WindVector[2] * FHorizont * 2;
      P := Cloud.FPosition;
      P.FCoords[1] := Cloud.FHDispersion;
      Cloud.FDirection.Sub_00890C10(P.FCoords[0], Cloud.FPosition.FCoords[1] + Cloud.FBillboardFactor,
        P.FCoords[2]);
    end;
  end;
end;

function TXCloudsBlock.Sub_005918E4: TXCloud;
begin
  Result := TXCloud(Sub_004C9EE4(TXCloud));
  Result.Sub_0059094C;
end;

procedure TXCloudsBlock.Sub_00591904;
var
  A, B, C, E, D, N, Lo, Hi, Cnt, Cnt2: Integer;
  W: Word;
  Item: TXCloudItem;
begin
  for A := 0 to 3 do
    for B := 0 to 99 do
      FCloudLists[A, B] := nil;
  N := FCloudsCollection.Count;
  for C := 0 to N - 1 do
  begin
    Item := FCloudsCollection.Sub_00590364(C);
    FCloudsCollection.Sub_00590364(C).FMaxWeather := Word(Sub_004A6A5C(Sub_004A6E54(Item.FMaxWeather, 0, 99)));
    Item := FCloudsCollection.Sub_00590364(C);
    FCloudsCollection.Sub_00590364(C).FMinWeather := Word(Sub_004A6A5C(Sub_004A6E54(Item.FMinWeather, 0, 99)));
    Lo := Sub_004A6A5C(FCloudsCollection.Sub_00590364(C).FMinWeather);
    Hi := Sub_004A6A5C(FCloudsCollection.Sub_00590364(C).FMaxWeather);
    for B := Lo to Hi do
    begin
      A := FCloudsCollection.Sub_00590364(C).FSeason;
      D := Length(FCloudLists[A, B]);
      SetLength(FCloudLists[A, B], D + 1);
      FCloudLists[A, B][D] := Word(C);
    end;
  end;
  for A := 0 to 3 do
    for B := 0 to 99 do
    begin
      Cnt := Length(FCloudLists[A, B]);
      for C := 0 to Cnt - 1 do
      begin
        Cnt2 := Length(FCloudLists[A, B]) - 2 - C;
        for E := 0 to Cnt2 do
          if FCloudsCollection.Sub_00590364(FCloudLists[A, B][E + 1]).FPriority <
            FCloudsCollection.Sub_00590364(FCloudLists[A, B][E]).FPriority then
          begin
            W := FCloudLists[A, B][E];
            FCloudLists[A, B][E] := FCloudLists[A, B][E + 1];
            FCloudLists[A, B][E + 1] := W;
          end;
      end;
    end;
end;

procedure TXCloudsBlock.Sub_00591BD0(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
  try
    Sub_00591C3C(Stream);
    FFileName := AFileName;
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsBlock.Sub_00591C3C(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Sub: TOSWParserStruct;
  B: Boolean;
  F: Single;
  S: AnsiString;
  W: Word;
  I, K, N: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.Sub_0089917C(Stream);
    Root := Parser.Sub_008990A4(0);
    if Root <> nil then
    begin
      B := True;
      Root.Sub_00895DFC(B, 'visible');
      SetVisible(B);
      B := True;
      Root.Sub_00895DFC(B, 'active');
      FActive := B;
      F := 400;
      Root.Sub_00895F10(F, 'horizont');
      FHorizont := F;
      F := 100;
      Root.Sub_00895F10(F, 'height');
      FHeight := F;
      F := 0.01;
      Root.Sub_00895F10(F, 'fogdensity');
      FFogDensity := F;
      F := 100;
      Root.Sub_00895F10(F, 'speedfactor');
      FSpeedFactor := F;
      Sub := Root.Sub_008959F8('materiallibraryinterface');
      if Sub <> nil then
      begin
        S := '';
        Sub.Sub_00895F6C(S, 'loadfromfile');
        if S <> '' then
        begin
          FMaterialLibraryInterface.Sub_00870AF4;
          FMaterialLibraryInterface.Sub_00870B7C(S);
          FMaterialLibraryFileName := S;
        end;
      end;
      Sub := Root.Sub_008959F8('cloudscollection');
      if Sub <> nil then
      begin
        S := '';
        Sub.Sub_00895F6C(S, 'loadfromfile');
        if S <> '' then
        begin
          FCloudsCollection.Sub_0059038C(S);
          Sub_00591904;
        end;
      end;
      Sub := Root.Sub_008959F8('cloudscount');
      if Sub <> nil then
      begin
        N := Sub.Sub_008959B0;
        for I := 0 to N - 1 do
        begin
          K := D7StrToIntDef(Sub.Sub_00895D5C(I).FName, 255);
          if K <= 9 then
          begin
            W := 20;
            Sub.Sub_00895D5C(I).Sub_00895EB4(W, #0);
            FCloudsCount[K] := W;
          end;
        end;
      end;
      Sub := Root.Sub_008959F8('deltacreatetime');
      if Sub <> nil then
      begin
        N := Sub.Sub_008959B0;
        for I := 0 to N - 1 do
        begin
          K := D7StrToIntDef(Sub.Sub_00895D5C(I).FName, 255);
          if K <= 9 then
          begin
            F := 30;
            Sub.Sub_00895D5C(I).Sub_00895F10(F, #0);
            FDeltaCreateTime[K] := F;
          end;
        end;
      end;
    end;
  finally
    Parser.Free;
  end;
end;

procedure TXCloudsBlock.Sub_00591FFC(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  I, N, Count: Integer;
begin
  if Stream = nil then
    Exit;
  Stream.Read(Flag, 1); SetVisible(Flag);
  Stream.Read(Flag, 1); FActive := Flag;
  Stream.Read(Value, 4); FHorizont := Value;
  Stream.Read(Value, 4); FHeight := Value;
  Stream.Read(Value, 4); FFogDensity := Value;
  Stream.Read(Value, 4); FSpeedFactor := Value;
  Stream.Read(N, 4);
  FLastCreateTime := 0;
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    if Sub_004C9D70(I) is TXCloud then
      TXCloud(Sub_004C9D70(I)).Sub_0059094C;
  for I := 0 to N - 1 do
    if Sub_004C9D70(I mod Sub_004C9D90) is TXCloud then
      TXCloud(Sub_004C9D70(I mod Sub_004C9D90)).Sub_00590A1C(Stream);
end;

procedure TXCloudsBlock.Sub_0059216C(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  I, N, Count: Integer;
begin
  if Stream = nil then
    Exit;
  Flag := FVisible; Stream.Write(Flag, 1);
  Flag := FActive; Stream.Write(Flag, 1);
  Value := FHorizont; Stream.Write(Value, 4);
  Value := FHeight; Stream.Write(Value, 4);
  Value := FFogDensity; Stream.Write(Value, 4);
  Value := FSpeedFactor; Stream.Write(Value, 4);
  N := 0;
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    if Sub_004C9D70(I) is TXCloud then
      if TXCloud(Sub_004C9D70(I)).FActive then
        Inc(N);
  Stream.Write(N, 4);
  Count := Sub_004C9D90;
  for I := 0 to Count - 1 do
    if Sub_004C9D70(I) is TXCloud then
      if TXCloud(Sub_004C9D70(I)).FActive then
        TXCloud(Sub_004C9D70(I)).Sub_00590BD8(Stream);
end;

procedure TXCloudsBlock.Sub_00592788(var rci: TRenderContextInfo);
var
  R: TRectangle;
begin
  R.Left := 0;
  R.Top := 0;
  R.Width := rci.viewPortSize.cx;
  R.Height := rci.viewPortSize.cy;
  Sub_005922D4(rci, R, R.Width, R.Height, 96, FHorizont);
end;

{ ---------------------------------------------------------------- projection }

procedure Sub_005922D4(var rci: TRenderContextInfo; const Viewport: TRectangle; Width, Height, DPI: Integer;
  FarPlane: Single);
var
  Cam: TOSWCamera;
  MaxDim, F, XMax, YMax, vLeft, vRight, vBottom, vTop, vFar: Double;
  vNear: Single;
  Mat: TMatrix;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  Cam := TOSWScene(rci.scene).FCurrentGLCamera;
  if Cam.FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
    { the game computes the viewport radius here and drops it }
    Exit;
  end;
  if Cam.FCameraStyle = csCustom then
    Exit;                                       { viewport radius computed and dropped, no event call }
  MaxDim := Width;
  if Height > MaxDim then
    MaxDim := Height;
  if Cam.FCameraStyle in [csPerspective, csInfinitePerspective] then
    F := Cam.FNearPlaneBias / (Width * Cam.FSceneScaleX)
  else
    F := 100 * Cam.FNearPlaneBias / (Width * Cam.FFocalLength * Cam.FSceneScaleX);
  XMax := (Viewport.Width * 2 + Viewport.Left * 2 - Width) * F;
  vRight := Width * XMax / (2 * MaxDim);
  XMax := (Width - Viewport.Left * 2) * F;
  vLeft := -XMax * Width / (2 * MaxDim);
  if Cam.FCameraStyle in [csPerspective, csInfinitePerspective] then
    F := Cam.FNearPlaneBias / (Height * Cam.FSceneScaleY)
  else
    F := 100 * Cam.FNearPlaneBias / (Height * Cam.FFocalLength * Cam.FSceneScaleY);
  YMax := (Viewport.Height * 2 + Viewport.Top * 2 - Height) * F;
  vTop := Height * YMax / (2 * MaxDim);
  YMax := (Height - Viewport.Top * 2) * F;
  vBottom := -YMax * Height / (2 * MaxDim);
  vNear := Cam.FFocalLength * 2 * DPI / (25.4 * MaxDim) * Cam.FNearPlaneBias;
  vFar := vNear + FarPlane;
  case Cam.FCameraStyle of
    csPerspective:
      glFrustum(vLeft, vRight, vBottom, vTop, vNear, vFar);
    csInfinitePerspective:
      begin
        Mat := IdentityHmgMatrix;
        Mat[0][0] := 2 * vNear / (vRight - vLeft);
        Mat[1][1] := 2 * vNear / (vTop - vBottom);
        Mat[2][0] := (vRight + vLeft) / (vRight - vLeft);
        Mat[2][1] := (vTop + vBottom) / (vTop - vBottom);
        Mat[2][2] := G008F7098 - 1;
        Mat[2][3] := -1;
        Mat[3][2] := (G008F7098 - 2) * vNear;
        Mat[3][3] := 0;
        glMultMatrixf(@Mat);
      end;
    csOrthogonal:
      glOrtho(vLeft, vRight, vBottom, vTop, vNear, vFar);
  end;
  { the game computes the viewport radius (VectorLength(vRight, vTop) / vNear) here and drops it }
end;

end.
