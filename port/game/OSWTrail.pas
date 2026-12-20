unit OSWTrail;
{$I oc3.inc}

{ Trail effect (native unit OSWTrail, 0x8021F8..0x80555B): the trail mesh TOSWTrail, its effect manager,
  the per-object effect TOSWBTrailFX and the renderer. Every routine was written from the disassembly of the
  game executable (this repository's decomp/ recovery bodies used as hints only). Layouts and published
  properties from the native RTTI: TOSWTrail 0xDC2C (parent TOSWMesh), TOSWTrailFXManager 0x48,
  TOSWBTrailFX 0x18, TOSWTrailFXRenderer 0xA4. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWPersistentClasses, OSWCadencer, OSWTexture, OSWCollection,
  OSWSerializer, OSWMesh;

const
  cTrailMaxVerts = 2000;                         { $7D0 }

type
  TMarkStyle = (msUp, msDirection, msFaceCamera);

  TOSWTrailFXRenderer = class;
  TOSWTrailFXManager = class;
  TOSWBTrailFX = class;

  { the trail strip mesh (VMT 0x8019B4, size 0xDC2C) }
  TOSWTrail = class(TOSWMesh)
  public
    FVertLimit: Integer;                         { C0 }
    FTimeLimit: Single;                          { C4 }
    FMinDistance: Single;                        { C8 }
    FAlpha: Single;                              { CC }
    FAlphaFade: Boolean;                         { D0 }
    FUVScale: Single;                            { D4 }
    FPositions: array[0..cTrailMaxVerts - 1] of TAffineVector;   { D8 }
    FTexCoords: array[0..cTrailMaxVerts - 1] of TTexPoint;       { 5E98 }
    FTimes: array[0..cTrailMaxVerts - 1] of Double;              { 9D18 }
    FVertStart: Integer;                         { DB98 first ring index, 1-based }
    FVertIndex: Integer;                         { DB9C next write index }
    FVertCount: Integer;                         { DBA0 }
    FLastPosition: TAffineVector;                { DBA4 }
    FReservedDBB0: array[0..8] of LongInt;       { DBB0..DBD3 not used by the native code }
    FTexOffset: Single;                          { DBD4 }
    FLastP1: TAffineVector;                      { DBD8 }
    FLastP2: TAffineVector;                      { DBE4 }
    FTrailObject: TOSWBaseSceneObject;           { DBF0 }
    FMarkStyle: TMarkStyle;                      { DBF4 }
    FMarkWidth: Single;                          { DBF8 }
    FEnabled: Boolean;                           { DBFC }
    FZWrite: Boolean;                            { DBFD }
    FZTest: Boolean;                             { DBFE }
    FUVRepeat: Boolean;                          { DBFF }
    FFinish: Boolean;                            { DC00 }
    FUseDiff: Boolean;                           { DC01 }
    FDiffColor: TVector;                         { DC04 }
    FUseTLF: Boolean;                            { DC14 }
    FUseAnim: Boolean;                           { DC15 }
    FAnimIgnoreBlend: Boolean;                   { DC16 }
    FAnimNameOnly: String;                       { DC18 }
    FAnimIndOnly: Integer;                       { DC1C }
    FAnimStartFrame: Integer;                    { DC20 }
    FAnimEndFrame: Integer;                      { DC24 }
    FAlphaFactor: Single;                        { DC28 owner alpha while rendering }
    procedure Sub_00803094(Value: TOSWBaseSceneObject);                       { SetTrailObject }
    procedure Sub_0080309C(Value: TMarkStyle);                                { SetMarkStyle }
    procedure Sub_008030D4(const Value: Single);                              { SetAlpha }
    procedure Sub_008030E4(Value: Boolean);                                   { SetAlphaFade }
    procedure Sub_008030EC(const Value: Single);                              { SetMinDistance }
    procedure Sub_008030FC(const Value: Single);                              { SetTimeLimit }
    procedure Sub_0080310C(const Value: Single);                              { SetUVScale }
    procedure Sub_0080311C(Value: Integer);                                   { SetVertLimit }
    procedure Sub_00803138(const Value: Single);                              { SetMarkWidth }
    procedure Sub_00803148(Value: Boolean);                                   { SetEnabled }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x8030A4 }
  public
    constructor Create(AOwner: TComponent); override;                         { 0x8021F8 }
    destructor Destroy; override;                                             { 0x80237C }
    procedure Assign(Source: TPersistent); override;                          { 0x80251C }
    procedure Sub_008023A4(Source: TPersistent);                              { copy the parameters }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;            { 0x802558 BuildList }
    function Sub_00802774: Boolean;                                           { trail object animation filter }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;     { 0x802884 DoProgress }
    procedure Sub_008028EC(Obj: TOSWBaseSceneObject; Width: Single; const Time: Double); { add a mark }
    function Sub_00802B9C(const P1, P2: TAffineVector; const Time: Double): Boolean;   { push a segment }
  published
    property VertLimit: Integer read FVertLimit write Sub_0080311C;
    property TimeLimit: Single read FTimeLimit write Sub_008030FC;
    property MinDistance: Single read FMinDistance write Sub_008030EC;
    property Alpha: Single read FAlpha write Sub_008030D4;
    property AlphaFade: Boolean read FAlphaFade write Sub_008030E4;
    property UVScale: Single read FUVScale write Sub_0080310C;
    property MarkStyle: TMarkStyle read FMarkStyle write Sub_0080309C;
    property TrailObject: TOSWBaseSceneObject read FTrailObject write Sub_00803094;
    property MarkWidth: Single read FMarkWidth write Sub_00803138;
    property Enabled: Boolean read FEnabled write Sub_00803148;
    property ZWrite: Boolean read FZWrite write FZWrite;
    property ZTest: Boolean read FZTest write FZTest;
    property UVRepeat: Boolean read FUVRepeat write FUVRepeat;
    property Finish: Boolean read FFinish write FFinish;
    property UseDiff: Boolean read FUseDiff write FUseDiff;
    property UseTLF: Boolean read FUseTLF write FUseTLF;
    property UseAnim: Boolean read FUseAnim write FUseAnim;
    property AnimIgnoreBlend: Boolean read FAnimIgnoreBlend write FAnimIgnoreBlend;
    property AnimNameOnly: String read FAnimNameOnly write FAnimNameOnly;
    property AnimIndOnly: Integer read FAnimIndOnly write FAnimIndOnly;
    property AnimStartFrame: Integer read FAnimStartFrame write FAnimStartFrame;
    property AnimEndFrame: Integer read FAnimEndFrame write FAnimEndFrame;
  end;

  { the renderer object (VMT 0x8020C8, size 0xA4) }
  TOSWTrailFXRenderer = class(TOSWBaseSceneObject)
  public
    FManagerList: TPersistentObjectList;         { A0 }
    procedure Sub_00805210(Manager: TOSWTrailFXManager);                      { RegisterManager }
    procedure Sub_00805238(Manager: TOSWTrailFXManager);                      { UnRegisterManager }
    procedure Sub_00805244;                                                   { UnRegisterAll }
  public
    constructor Create(AOwner: TComponent); override;                         { 0x805270 }
    destructor Destroy; override;                                             { 0x8052C8 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;            { 0x805300 BuildList }
  end;

  { the trail effect manager (VMT 0x801E08, size 0x48) }
  TOSWTrailFXManager = class(TOSWCadenceAbleComponent)
  public
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWTrailFXRenderer;              { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FVisibilityCulling: Boolean;                 { 44 }
    procedure Sub_00803210(Value: TOSWCadencer);                              { SetCadencer }
    procedure Sub_00803150(Value: TOSWTrailFXRenderer);                       { SetRenderer }
    procedure Sub_0080323C(Value: TOSWMaterialLibrary);                       { SetMaterialLibrary }
    procedure Sub_0080317C(Client: TOSWBTrailFX);                             { RegisterClient }
    procedure Sub_008031C8(Client: TOSWBTrailFX);                             { UnRegisterClient }
    procedure Sub_008031DC;                                                   { UnRegisterAll }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x80328C }
  public
    constructor Create(AOwner: TComponent); override;                         { 0x8032C8 }
    destructor Destroy; override;                                             { 0x803330 }
    procedure Assign(Source: TPersistent); override;                          { 0x803380 (no inherited call) }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;     { 0x8033D0 (empty) }
    function Sub_008033D4(Node: TOSWParserStruct): Boolean;                   { LoadFromStruct }
    function Sub_00803414(Node: TOSWParserStruct): Boolean;                   { SaveToStruct }
  published
    property Cadencer: TOSWCadencer read FCadencer write Sub_00803210;
    property Renderer: TOSWTrailFXRenderer read FRenderer write Sub_00803150;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write Sub_0080323C;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

  { the trail effect of a scene object (VMT 0x801FA0, size 0x18) }
  TOSWBTrailFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWTrailFXManager;                { 10 }
    FTrail: TOSWTrail;                           { 14 }
    procedure Sub_008038A8(Value: TOSWTrailFXManager);                        { SetManager }
    procedure Sub_00803970(Source: TPersistent);                              { copy the trail parameters }
  public
    constructor Create(AOwner: TOSWCollection); override;                     { 0x8038D0 }
    destructor Destroy; override;                                             { 0x803938 }
    procedure Assign(Source: TPersistent); override;                          { 0x803998 }
    procedure WriteToFiler(Writer: TWriter); override;                        { 0x80344C }
    procedure ReadFromFiler(Reader: TReader); override;                       { 0x803624 }
    class function FriendlyName: AnsiString; override;                        { 0x8039EC }
    class function FriendlyDescription: AnsiString; override;                 { 0x803A10 }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;     { 0x8039D0 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;        { 0x803A38 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;        { 0x803C14 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;         { 0x803CE4 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x803DE0 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;    { 0x803EE8 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;       { 0x803F30 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                { 0x803FE4 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;                { 0x8041BC }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                 { 0x80428C }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;             { 0x804394 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x804460 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override;   { 0x8044C4 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                 { 0x80459C LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                 { 0x804C3C SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x805190 Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x8051EC PostRender }
    property Trail: TOSWTrail read FTrail;
  published
    property Manager: TOSWTrailFXManager read FManager write Sub_008038A8;
  end;

const
  { 0x8FA678 }
  cMarkStyleNames: array[TMarkStyle] of AnsiString = ('msUp', 'msDirection', 'msFaceCamera');

function Sub_008053E0(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBTrailFX;  { GetOrCreateTrailFX }
function Sub_0080546C(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;    { GetOrCreateTrailFX }
function Sub_00805484(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;    { GetTrailFX }

implementation

uses
  SysUtils, OSWOpenGL, OSWXOpenGL, OSWState, OSWGeometry, XParticleFX, XGameObject, XLODProxyActor;

const
  cColorWhite: TVector = (1, 1, 1, 1);           { OSWTexture 0x8F590C }
  cTrailSegmentOffset: Extended = 2.66e-5;       { 0x803088 }

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWTrail }

constructor TOSWTrail.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVertices.Sub_004F2D90;
  Sub_004F31C0(mmTriangleStrip);
  Sub_004F31D8(vmVNCT);
  FVertStart := 1;
  FVertIndex := 0;
  FVertCount := 0;
  FVertLimit := 150;
  FTimeLimit := 0.5;
  FMinDistance := 0.05;                          // $3D4CCCCD
  FAlphaFade := True;
  FAlpha := 1.5;
  FTexOffset := 0;
  FUVScale := 1.0;
  FMarkWidth := 0.5;
  FEnabled := True;
  FZWrite := False;
  FZTest := True;
  FMarkStyle := msFaceCamera;
  Material.BlendingMode := bmAdditive;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FUVRepeat := True;
  FFinish := False;
  FUseDiff := False;
  FDiffColor := cColorWhite;
  FUseTLF := False;
  FUseAnim := False;
  FAnimIgnoreBlend := True;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FAlphaFactor := 1.0;
end;

destructor TOSWTrail.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWTrail.Sub_008023A4(Source: TPersistent);
var
  Src: TOSWTrail;
  M: TMatrix;
begin
  if Source is TOSWTrail then
  begin
    Src := TOSWTrail(Source);
    Sub_0080311C(Src.FVertLimit);
    Sub_008030FC(Src.FTimeLimit);
    Sub_008030EC(Src.FMinDistance);
    Sub_008030D4(Src.FAlpha);
    Sub_008030E4(Src.FAlphaFade);
    Sub_0080310C(Src.FUVScale);
    Sub_0080309C(Src.FMarkStyle);
    Sub_00803138(Src.FMarkWidth);
    Sub_00803148(Src.FEnabled);
    FZWrite := Src.FZWrite;
    FZTest := Src.FZTest;
    Material.LibMaterialName := Src.Material.LibMaterialName;
    M := Src.Sub_004CC268;
    Sub_004CC298(M);
    SetVisible(Src.Visible);
    FUVRepeat := Src.FUVRepeat;
    FFinish := Src.FFinish;
    FUseDiff := Src.FUseDiff;
    FDiffColor := Src.FDiffColor;
    FUseTLF := Src.FUseTLF;
    FUseAnim := Src.FUseAnim;
    FAnimIgnoreBlend := Src.FAnimIgnoreBlend;
    FAnimNameOnly := Src.FAnimNameOnly;
    FAnimIndOnly := Src.FAnimIndOnly;
    FAnimStartFrame := Src.FAnimStartFrame;
    FAnimEndFrame := Src.FAnimEndFrame;
  end;
end;

procedure TOSWTrail.Assign(Source: TPersistent);
begin
  if Source is TOSWTrail then
  begin
    Sub_008023A4(Source);
    Sub_00803094(TOSWTrail(Source).FTrailObject);
  end;
  inherited Assign(Source);
end;

procedure TOSWTrail.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  SavedDepthWrite, SavedDepthTest, CMOn: Boolean;
  CMFace, CMMode: LongWord;
  Color: TVector;
begin
  if FVertices.FCount <= 3 then
    Exit;
  SavedDepthWrite := False;
  SavedDepthTest := False;
  if not FZWrite then
  begin
    SavedDepthWrite := rci.GLStates.DepthWriteMask;
    rci.GLStates.Sub_0088FAF8(False);
  end;
  if not FZTest then
  begin
    SavedDepthTest := stDepthTest in rci.GLStates.States;
    if SavedDepthTest then
      rci.GLStates.Sub_0088EFE8(stDepthTest);
  end;
  Material.Sub_004EF810(rci);
  repeat
    CMOn := stColorMaterial in rci.GLStates.States;
    CMFace := rci.GLStates.ColorMaterialFace;
    CMMode := rci.GLStates.ColorMaterialMode;
    glGetFloatv(GL_CURRENT_COLOR, @Color);
    rci.GLStates.Sub_0088F0F0(stColorMaterial);
    rci.GLStates.Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, SizeOf(TVertexData), FVertices.Sub_004F2C20);
    glEnableClientState(GL_COLOR_ARRAY);
    glColorPointer(4, GL_FLOAT, SizeOf(TVertexData), FVertices.Sub_004F2C0C);
    xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
    xglTexCoordPointer(2, GL_FLOAT, SizeOf(TVertexData), FVertices.Sub_004F2C28);
    if GL_EXT_compiled_vertex_array then
      glLockArraysEXT(0, FVertices.FCount);
    glDrawArrays(GL_TRIANGLE_STRIP, 0, FVertices.FCount);
    if GL_EXT_compiled_vertex_array then
      glUnlockArraysEXT;
    xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
    glDisableClientState(GL_COLOR_ARRAY);
    glDisableClientState(GL_VERTEX_ARRAY);
    glColor4fv(@Color);
    rci.GLStates.Sub_0088FC8C(CMFace, CMMode);
    rci.GLStates.Sub_0088F0E0(stColorMaterial, CMOn);
  until not Material.Sub_004EFAFC(rci);
  glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
  if not FZTest and SavedDepthTest then
    rci.GLStates.Sub_0088EF90(stDepthTest);
  if not FZWrite then
    rci.GLStates.Sub_0088FAF8(SavedDepthWrite);
end;

function TOSWTrail.Sub_00802774: Boolean;
var
  Obj: TXGameObject;
  Actor: TXLODProxyActor;
begin
  Result := False;
  if not (FTrailObject is TXGameObject) then
    Exit;
  Obj := TXGameObject(FTrailObject);
  if Obj.Sub_007C770C <= Obj.Sub_007C76EC then
    Exit;
  Actor := Obj.FActor;
  if FAnimIgnoreBlend and (Actor.FField0959 <> -1) then
    Exit;
  if (FAnimNameOnly <> '') and not SameText(Actor.Sub_0056A5A0, FAnimNameOnly) then
    Exit;
  if (FAnimIndOnly <> -1) and (FAnimIndOnly <> Actor.Member0060) then
    Exit;
  if (FAnimStartFrame <> -1) and (Actor.FCurrentFrame < FAnimStartFrame) then
    Exit;
  if (FAnimEndFrame <> -1) and (Actor.FCurrentFrame > FAnimEndFrame) then
    Exit;
  Result := True;
end;

procedure TOSWTrail.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  inherited Sub_00890850(ProgressTime);
  if FTrailObject <> nil then
  begin
    if FUseAnim then
    begin
      if Sub_00802774 then
      begin
        FEnabled := True;
        FFinish := False;
      end
      else
        FFinish := True;
    end;
    if FEnabled then
      Sub_008028EC(FTrailObject, FMarkWidth, ProgressTime.newTime);
  end;
end;

procedure TOSWTrail.Sub_008028EC(Obj: TOSWBaseSceneObject; Width: Single; const Time: Double);
var
  M: TMatrix;
  Up, Dir, Pos, CamPos, D4: TVector;
  N, P, P1, P2, A, B: TAffineVector;
  Cam: TOSWCamera;
begin
  if FFinish then
  begin
    if FVertices.FCount > 0 then
      Sub_00802B9C(FLastP1, FLastP2, Time)
    else
    begin
      FEnabled := False;
      FFinish := False;
    end;
    Exit;
  end;
  if FUseTLF and (Obj is TXGameObject) then
  begin
    M := TXGameObject(Obj).Sub_007D0210;
    Up := Sub_004A34A0(M[1]);
    Dir := Sub_004A34A0(M[2]);
    Pos := M[3];
  end
  else
  begin
    Up := Obj.Sub_004CA3B8;
    Dir := Obj.Sub_004CA360;
    Pos := Obj.Sub_004CA428;
  end;
  case FMarkStyle of
    msUp: Sub_004A215C(Up, N);
    msDirection: Sub_004A215C(Dir, N);
    msFaceCamera:
      begin
        if Obj.Scene <> nil then
          Cam := Obj.Scene.FCurrentGLCamera
        else
          Cam := nil;
        if Cam <> nil then
        begin
          Sub_004A215C(Pos, A);
          Sub_004A2504(FLastPosition, A, B);
          CamPos := Cam.Sub_004CA428;
          Sub_004A257C(CamPos, Pos, D4);
          Sub_004A215C(D4, A);
          Sub_004A2A60(A, B, N);
          Sub_004A328C(N);
        end;
      end;
  end;
  Sub_004A215C(Pos, P);
  Sub_004A36AC(N, Width, N);
  Sub_004A2504(P, N, P1);
  P2 := Sub_004A2338(P, N);
  Sub_004A2504(P, FLastPosition, A);
  if not Sub_004A5904(PVector(@P1)^, PVector(@FLastPosition)^, PVector(@A)^) then
    P1 := FLastP1;
  Sub_004A2504(P, FLastPosition, A);
  if not Sub_004A5904(PVector(@P2)^, PVector(@FLastPosition)^, PVector(@A)^) then
    P2 := FLastP2;
  if Sub_00802B9C(P1, P2, Time) then
    FLastPosition := P;
end;

function TOSWTrail.Sub_00802B9C(const P1, P2: TAffineVector; const Time: Double): Boolean;
var
  NewP1, NewP2, A, B, V: TAffineVector;
  Dist, UVStep, AlphaStep: Single;
  T1, T2: TTexPoint;
  Color: TVector;
  I, J, N, Diff: Integer;
  LM: TOSWLibMaterial;
begin
  NewP1 := P1;
  NewP2 := P2;
  A := NewP1;
  B := NewP2;
  Dist := (Sub_004A3910(FLastP2, NewP2) + Sub_004A3910(FLastP1, NewP1)) * 0.5;
  if Dist = 0 then
  begin
    A := FLastP1;
    B := FLastP2;
  end;
  UVStep := Dist / FUVScale;
  T1.S := 0 + FTexOffset + UVStep;
  T1.T := 0;
  T2.S := 0 + FTexOffset + UVStep;
  T2.T := 1.0;
  if (FVertIndex >= cTrailMaxVerts - 1) or (FVertIndex < 0) then
    FVertIndex := 0;
  FPositions[FVertIndex] := B;
  FPositions[FVertIndex + 1] := A;
  FTexCoords[FVertIndex] := T1;
  FTexCoords[FVertIndex + 1] := T2;
  FTimes[FVertIndex] := Time;
  FTimes[FVertIndex + 1] := Time;
  Result := False;
  if Dist >= FMinDistance then
  begin
    Inc(FVertCount, 2);
    Inc(FVertIndex, 2);
    FTexOffset := FTexOffset + UVStep;
    FLastP1 := NewP1;
    FLastP2 := NewP2;
    Result := True;
  end;
  if FVertLimit < FVertCount then
  begin
    Diff := FVertCount - FVertLimit;
    Inc(FVertStart, Diff);
    Dec(FVertCount, Diff);
    Result := True;
  end;
  N := FVertCount - 1;
  for I := 0 to N do
  begin
    J := FVertStart + I;
    if J > cTrailMaxVerts then
      J := J - cTrailMaxVerts;
    J := Sub_004A6E54(J, 1, cTrailMaxVerts);
    if FTimeLimit > 0 then
      if Time - FTimes[J - 1] > FTimeLimit then
      begin
        Inc(FVertStart);
        Dec(FVertCount);
        Result := True;
      end;
  end;
  if FVertStart > cTrailMaxVerts then
  begin
    Dec(FVertStart, cTrailMaxVerts);
    Result := True;
  end;
  if (FVertCount > 0) and (FVertCount mod 2 <> 0) then
  begin
    Inc(FVertStart);
    Dec(FVertCount);
    Result := True;
  end;
  if Result then
  begin
    AlphaStep := FAlpha / FVertCount;
    if FUseDiff then
      Color := FDiffColor
    else
    begin
      LM := Material.LibMaterial;
      if LM <> nil then
        Color := LM.Material.FrontProperties.Diffuse.Color
      else
        Color := Material.FrontProperties.Diffuse.Color;
    end;
    FVertices.Sub_004F2D90;
    N := FVertCount - 1;
    for I := 0 to N do
    begin
      J := FVertStart + I;
      if J > cTrailMaxVerts then
        J := J - cTrailMaxVerts;
      J := Sub_004A6E54(J, 1, cTrailMaxVerts);
      if FAlphaFade then
        Color[3] := I * AlphaStep
      else
        Color[3] := FAlpha;
      if (I < 2) or (I > FVertCount - 3) then
        Color[3] := 0;
      Color[3] := Color[3] * FAlphaFactor;
      V[0] := I * cTrailSegmentOffset;
      V[1] := I * cTrailSegmentOffset;
      V[2] := I * cTrailSegmentOffset;
      V := Sub_004A2338(FPositions[J - 1], V);
      if not FUVRepeat then
      begin
        if FVertCount > 2 then
          FTexCoords[J - 1].S := (I div 2) / ((FVertCount - 1) div 2)
        else
          FTexCoords[J - 1].S := 0;
      end;
      FVertices.Sub_004F2D18(V, NullVector, Color, FTexCoords[J - 1]);
    end;
  end;
end;

procedure TOSWTrail.Sub_00803094(Value: TOSWBaseSceneObject);
begin
  FTrailObject := Value;
end;

procedure TOSWTrail.Sub_0080309C(Value: TMarkStyle);
begin
  FMarkStyle := Value;
end;

procedure TOSWTrail.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FTrailObject) then
    Sub_00803094(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWTrail.Sub_008030D4(const Value: Single);
begin
  FAlpha := Value;
end;

procedure TOSWTrail.Sub_008030E4(Value: Boolean);
begin
  FAlphaFade := Value;
end;

procedure TOSWTrail.Sub_008030EC(const Value: Single);
begin
  FMinDistance := Value;
end;

procedure TOSWTrail.Sub_008030FC(const Value: Single);
begin
  FTimeLimit := Value;
end;

procedure TOSWTrail.Sub_0080310C(const Value: Single);
begin
  FUVScale := Value;
end;

procedure TOSWTrail.Sub_0080311C(Value: Integer);
begin
  if Value >= cTrailMaxVerts then
    FVertLimit := cTrailMaxVerts
  else
    FVertLimit := Value;
end;

procedure TOSWTrail.Sub_00803138(const Value: Single);
begin
  FMarkWidth := Value;
end;

procedure TOSWTrail.Sub_00803148(Value: Boolean);
begin
  FEnabled := Value;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWTrailFXManager }

procedure TOSWTrailFXManager.Sub_00803150(Value: TOSWTrailFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if FRenderer <> nil then
      FRenderer.Sub_00805238(Self);
    FRenderer := Value;
    if FRenderer <> nil then
      FRenderer.Sub_00805210(Self);
  end;
end;

procedure TOSWTrailFXManager.Sub_0080317C(Client: TOSWBTrailFX);
begin
  if Client <> nil then
    if FClients.IndexOf(Client) < 0 then
    begin
      FClients.Add(Client);
      Client.FManager := Self;
      Client.FTrail.Material.MaterialLibrary := FMaterialLibrary;
      Client.FTrail.Material.LibMaterialName := Client.FTrail.Material.LibMaterialName;
    end;
end;

procedure TOSWTrailFXManager.Sub_008031C8(Client: TOSWBTrailFX);
begin
  if Client <> nil then
  begin
    Client.FManager := nil;
    FClients.Remove(Client);
  end;
end;

procedure TOSWTrailFXManager.Sub_008031DC;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBTrailFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

procedure TOSWTrailFXManager.Sub_00803210(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then
      FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Sub_0050ABAC(Self);
  end;
end;

procedure TOSWTrailFXManager.Sub_0080323C(Value: TOSWMaterialLibrary);
var
  I: Integer;
  Client: TOSWBTrailFX;
begin
  FMaterialLibrary := Value;
  for I := 0 to FClients.Count - 1 do
  begin
    Client := TOSWBTrailFX(FClients[I]);
    Client.FTrail.Material.MaterialLibrary := FMaterialLibrary;
    Client.FTrail.Material.LibMaterialName := Client.FTrail.Material.LibMaterialName;
  end;
end;

procedure TOSWTrailFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      Sub_00803210(nil)
    else if AComponent = FRenderer then
      Sub_00803150(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

constructor TOSWTrailFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);                            { RegisterManager }
  FCadencer := nil;
  FRenderer := nil;
  FManagerName := '';
  FMaterialLibrary := nil;
  FVisibilityCulling := False;
end;

destructor TOSWTrailFXManager.Destroy;
begin
  Sub_00803210(nil);
  Sub_00803150(nil);
  Sub_008031DC;
  Sub_00890768(Self);                            { DeRegisterManager }
  FClients.Free;
  inherited Destroy;
end;

procedure TOSWTrailFXManager.Assign(Source: TPersistent);
var
  Src: TOSWTrailFXManager;
begin
  if Source is TOSWTrailFXManager then
  begin
    Src := TOSWTrailFXManager(Source);
    Sub_00803210(Src.FCadencer);
    Sub_00803150(Src.FRenderer);
    FManagerName := Src.FManagerName;
    Sub_0080323C(Src.FMaterialLibrary);
    FVisibilityCulling := Src.FVisibilityCulling;
  end;
end;

procedure TOSWTrailFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

function TOSWTrailFXManager.Sub_008033D4(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    FVisibilityCulling := Node.Sub_008967B4('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;

function TOSWTrailFXManager.Sub_00803414(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.Sub_00896E90('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBTrailFX }

procedure AttachToLibManager(FX: TOSWBTrailFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = pfxTrail) then
      FX.Sub_008038A8(TOSWTrailFXManager(Item.Manager));
  end;
end;

procedure TOSWBTrailFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  Writer.WriteInteger(FTrail.FVertLimit);
  Writer.WriteSingle(FTrail.FTimeLimit);
  Writer.WriteSingle(FTrail.FMinDistance);
  Writer.WriteSingle(FTrail.FAlpha);
  Writer.WriteBoolean(FTrail.FAlphaFade);
  Writer.WriteSingle(FTrail.FUVScale);
  Writer.WriteInteger(Ord(FTrail.FMarkStyle));
  Writer.WriteSingle(FTrail.FMarkWidth);
  Writer.WriteBoolean(FTrail.FEnabled);
  Writer.WriteBoolean(FTrail.FZWrite);
  Writer.WriteBoolean(FTrail.FZTest);
  Writer.WriteString(FTrail.Material.LibMaterialName);
  FTrail.Position.Sub_00890980(Writer);
  FTrail.Direction.Sub_00890980(Writer);
  FTrail.Up.Sub_00890980(Writer);
  Writer.WriteBoolean(FTrail.FUVRepeat);
  Writer.WriteBoolean(FTrail.FFinish);
  Writer.WriteBoolean(FTrail.FUseDiff);
  Writer.Write(FTrail.FDiffColor, 16);
  Writer.WriteBoolean(FTrail.FUseTLF);
  Writer.WriteBoolean(FTrail.FUseAnim);
  Writer.WriteBoolean(FTrail.FAnimIgnoreBlend);
  Writer.WriteString(FTrail.FAnimNameOnly);
  Writer.WriteInteger(FTrail.FAnimIndOnly);
  Writer.WriteInteger(FTrail.FAnimStartFrame);
  Writer.WriteInteger(FTrail.FAnimEndFrame);
end;

procedure TOSWBTrailFX.ReadFromFiler(Reader: TReader);
var
  S: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
  FTrail.Sub_0080311C(Reader.ReadInteger);
  FTrail.Sub_008030FC(Reader.ReadSingle);
  FTrail.Sub_008030EC(Reader.ReadSingle);
  FTrail.Sub_008030D4(Reader.ReadSingle);
  FTrail.Sub_008030E4(Reader.ReadBoolean);
  FTrail.Sub_0080310C(Reader.ReadSingle);
  FTrail.Sub_0080309C(TMarkStyle(Byte(Reader.ReadInteger)));
  FTrail.Sub_00803138(Reader.ReadSingle);
  FTrail.Sub_00803148(Reader.ReadBoolean);
  FTrail.FZWrite := Reader.ReadBoolean;
  FTrail.FZTest := Reader.ReadBoolean;
  FTrail.Material.LibMaterialName := Reader.ReadString;
  FTrail.Position.Sub_008909D0(Reader);
  FTrail.Direction.Sub_008909D0(Reader);
  FTrail.Up.Sub_008909D0(Reader);
  FTrail.FUVRepeat := Reader.ReadBoolean;
  FTrail.FFinish := Reader.ReadBoolean;
  FTrail.FUseDiff := Reader.ReadBoolean;
  Reader.Read(FTrail.FDiffColor, 16);
  FTrail.FUseTLF := Reader.ReadBoolean;
  FTrail.FUseAnim := Reader.ReadBoolean;
  FTrail.FAnimIgnoreBlend := Reader.ReadBoolean;
  FTrail.FAnimNameOnly := Reader.ReadString;
  FTrail.FAnimIndOnly := Reader.ReadInteger;
  FTrail.FAnimStartFrame := Reader.ReadInteger;
  FTrail.FAnimEndFrame := Reader.ReadInteger;
end;

procedure TOSWBTrailFX.Sub_008038A8(Value: TOSWTrailFXManager);
begin
  if Value <> FManager then
  begin
    if FManager <> nil then
      FManager.Sub_008031C8(Self);
    if Value <> nil then
      Value.Sub_0080317C(Self);
  end;
end;

constructor TOSWBTrailFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  FTrail := TOSWTrail.Create(nil);
  FTrail.Sub_00803094(Sub_004CC5C8);
end;

destructor TOSWBTrailFX.Destroy;
begin
  Sub_008038A8(nil);
  FTrail.Free;
  inherited Destroy;
end;

procedure TOSWBTrailFX.Sub_00803970(Source: TPersistent);
begin
  if Source is TOSWBTrailFX then
    FTrail.Sub_008023A4(TOSWBTrailFX(Source).FTrail);
end;

procedure TOSWBTrailFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBTrailFX then
  begin
    Sub_008038A8(TOSWBTrailFX(Source).FManager);
    Sub_00803970(Source);
  end;
  inherited Assign(Source);
end;

procedure TOSWBTrailFX.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
  inherited Sub_004CC5F8(ProgressTime);
  FTrail.Sub_00890850(ProgressTime);
end;

class function TOSWBTrailFX.FriendlyName: AnsiString;
begin
  Result := 'TrailFX';
end;

class function TOSWBTrailFX.FriendlyDescription: AnsiString;
begin
  Result := 'Trail FX';
end;

procedure TOSWBTrailFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'AlphaFade') then FTrail.Sub_008030E4(Value)
  else if SameText(AName, 'Enabled') then FTrail.Sub_00803148(Value)
  else if SameText(AName, 'ZWrite') then FTrail.FZWrite := Value
  else if SameText(AName, 'ZTest') then FTrail.FZTest := Value
  else if SameText(AName, 'UVRepeat') then FTrail.FUVRepeat := Value
  else if SameText(AName, 'Finish') then FTrail.FFinish := Value
  else if SameText(AName, 'UseDiff') then FTrail.FUseDiff := Value
  else if SameText(AName, 'UseTLF') then FTrail.FUseTLF := Value
  else if SameText(AName, 'UseAnim') then FTrail.FUseAnim := Value
  else if SameText(AName, 'AnimIgnoreBlend') then FTrail.FAnimIgnoreBlend := Value;
end;

procedure TOSWBTrailFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'VertLimit') then FTrail.Sub_0080311C(Value)
  else if SameText(AName, 'AnimIndOnly') then FTrail.FAnimIndOnly := Value
  else if SameText(AName, 'AnimStartFrame') then FTrail.FAnimStartFrame := Value
  else if SameText(AName, 'AnimEndFrame') then FTrail.FAnimEndFrame := Value;
end;

procedure TOSWBTrailFX.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'TimeLimit') then FTrail.Sub_008030FC(Value)
  else if SameText(AName, 'MinDistance') then FTrail.Sub_008030EC(Value)
  else if SameText(AName, 'Alpha') then FTrail.Sub_008030D4(Value)
  else if SameText(AName, 'UVScale') then FTrail.Sub_0080310C(Value)
  else if SameText(AName, 'MarkWidth') then FTrail.Sub_00803138(Value);
end;

procedure TOSWBTrailFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'MarkStyle') then
    FTrail.Sub_0080309C(TMarkStyle(Byte(Sub_00895358(cMarkStyleNames, Value, Ord(FTrail.FMarkStyle)))))
  else if SameText(AName, 'LibMaterialName') then
    FTrail.Material.LibMaterialName := Value
  else if SameText(AName, 'AnimNameOnly') then
    FTrail.FAnimNameOnly := Value;
end;

procedure TOSWBTrailFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'Diffuse') then
    Sub_004A225C(FTrail.FDiffColor, X, Y, Z, W);
end;

procedure TOSWBTrailFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Position') then FTrail.Position.Sub_00890CA4(X, Y, Z)
  else if SameText(AName, 'Direction') then FTrail.Direction.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'Up') then FTrail.Up.Sub_00890C10(X, Y, Z);
end;

function TOSWBTrailFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'AlphaFade') then Result := FTrail.FAlphaFade
  else if SameText(AName, 'Enabled') then Result := FTrail.FEnabled
  else if SameText(AName, 'ZWrite') then Result := FTrail.FZWrite
  else if SameText(AName, 'ZTest') then Result := FTrail.FZTest
  else if SameText(AName, 'UVRepeat') then Result := FTrail.FUVRepeat
  else if SameText(AName, 'Finish') then Result := FTrail.FFinish
  else if SameText(AName, 'UseDiff') then Result := FTrail.FUseDiff
  else if SameText(AName, 'UseTLF') then Result := FTrail.FUseTLF
  else if SameText(AName, 'UseAnim') then Result := FTrail.FUseAnim
  else if SameText(AName, 'AnimIgnoreBlend') then Result := FTrail.FAnimIgnoreBlend
  else Result := False;
end;

function TOSWBTrailFX.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'VertLimit') then Result := FTrail.FVertLimit
  else if SameText(AName, 'AnimIndOnly') then Result := FTrail.FAnimIndOnly
  else if SameText(AName, 'AnimStartFrame') then Result := FTrail.FAnimStartFrame
  else if SameText(AName, 'AnimEndFrame') then Result := FTrail.FAnimEndFrame
  else Result := 0;
end;

function TOSWBTrailFX.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'TimeLimit') then Result := FTrail.FTimeLimit
  else if SameText(AName, 'MinDistance') then Result := FTrail.FMinDistance
  else if SameText(AName, 'Alpha') then Result := FTrail.FAlpha
  else if SameText(AName, 'UVScale') then Result := FTrail.FUVScale
  else if SameText(AName, 'MarkWidth') then Result := FTrail.FMarkWidth
  else Result := 0;
end;

function TOSWBTrailFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'MarkStyle') then Result := cMarkStyleNames[FTrail.FMarkStyle]
  else if SameText(AName, 'LibMaterialName') then Result := FTrail.Material.LibMaterialName
  else if SameText(AName, 'AnimNameOnly') then Result := FTrail.FAnimNameOnly
  else Result := '';
end;

procedure TOSWBTrailFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'Diffuse') then
  begin
    X := FTrail.FDiffColor[0];
    Y := FTrail.FDiffColor[1];
    Z := FTrail.FDiffColor[2];
    W := FTrail.FDiffColor[3];
  end;
end;

procedure TOSWBTrailFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
var
  C: TOSWCoordinates;
begin
  if SameText(AName, 'Position') then C := FTrail.Position
  else if SameText(AName, 'Direction') then C := FTrail.Direction
  else if SameText(AName, 'Up') then C := FTrail.Up
  else Exit;
  X := C.FCoords[0];
  Y := C.FCoords[1];
  Z := C.FCoords[2];
end;

function TOSWBTrailFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  T: TOSWTrail;
begin
  Result := False;
  if Node = nil then
    Exit;
  Name := Node.Sub_00896BAC('LibSourceName', Name);
  AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
  T := FTrail;
  T.Sub_0080311C(Node.Sub_00896A8C('VertLimit', T.FVertLimit));
  T.Sub_008030FC(Node.Sub_00896B1C('TimeLimit', T.FTimeLimit));
  T.Sub_008030EC(Node.Sub_00896B1C('MinDistance', T.FMinDistance));
  T.Sub_008030D4(Node.Sub_00896B1C('Alpha', T.FAlpha));
  T.Sub_008030E4(Node.Sub_008967B4('AlphaFade', T.FAlphaFade));
  T.Sub_0080310C(Node.Sub_00896B1C('UVScale', T.FUVScale));
  T.Sub_0080309C(TMarkStyle(Byte(Sub_00895358(cMarkStyleNames,
    Node.Sub_00896BAC('MarkStyle', cMarkStyleNames[T.FMarkStyle]), Ord(T.FMarkStyle)))));
  T.Sub_00803138(Node.Sub_00896B1C('MarkWidth', T.FMarkWidth));
  T.Sub_00803148(Node.Sub_008967B4('Enabled', T.FEnabled));
  T.FZWrite := Node.Sub_008967B4('ZWrite', T.FZWrite);
  T.FZTest := Node.Sub_008967B4('ZTest', T.FZTest);
  T.Material.LibMaterialName := Node.Sub_00896BAC('LibMaterialName', T.Material.LibMaterialName);
  T.Position.Sub_00890D00(Node.Sub_008974F4('Position', T.Position.Sub_00890D28, 3));
  T.Direction.Sub_00890D00(Node.Sub_008974F4('Direction', T.Direction.Sub_00890D28, 3));
  T.Up.Sub_00890D00(Node.Sub_008974F4('Up', T.Up.Sub_00890D28, 3));
  T.FUVRepeat := Node.Sub_008967B4('UVRepeat', T.FUVRepeat);
  T.FFinish := Node.Sub_008967B4('Finish', T.FFinish);
  T.FUseDiff := Node.Sub_008967B4('UseDiff', T.FUseDiff);
  T.FDiffColor := Node.Sub_00896CD4('Diffuse', T.FDiffColor, 4);
  T.FUseTLF := Node.Sub_008967B4('UseTLF', T.FUseTLF);
  T.FUseAnim := Node.Sub_008967B4('UseAnim', T.FUseAnim);
  T.FAnimIgnoreBlend := Node.Sub_008967B4('AnimIgnoreBlend', T.FAnimIgnoreBlend);
  T.FAnimNameOnly := Node.Sub_00896BAC('AnimNameOnly', T.FAnimNameOnly);
  T.FAnimIndOnly := Node.Sub_00896A8C('AnimIndOnly', T.FAnimIndOnly);
  T.FAnimStartFrame := Node.Sub_00896A8C('AnimStartFrame', T.FAnimStartFrame);
  T.FAnimEndFrame := Node.Sub_00896A8C('AnimEndFrame', T.FAnimEndFrame);
  Result := True;
end;

function TOSWBTrailFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
var
  T: TOSWTrail;
begin
  Result := False;
  if Node = nil then
    Exit;
  Node.Sub_008971C4('ClassName', ClassName);
  Node.Sub_008971C4('Name', Name);
  Node.Sub_008971C4('LibSourceName', Name);
  if FManager <> nil then
    Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
  T := FTrail;
  Node.Sub_008970B0('VertLimit', T.FVertLimit);
  Node.Sub_0089713C('TimeLimit', T.FTimeLimit);
  Node.Sub_0089713C('MinDistance', T.FMinDistance);
  Node.Sub_0089713C('Alpha', T.FAlpha);
  Node.Sub_00896E90('AlphaFade', T.FAlphaFade);
  Node.Sub_0089713C('UVScale', T.FUVScale);
  Node.Sub_008971C4('MarkStyle', cMarkStyleNames[T.FMarkStyle]);
  Node.Sub_0089713C('MarkWidth', T.FMarkWidth);
  Node.Sub_00896E90('Enabled', T.FEnabled);
  Node.Sub_00896E90('ZWrite', T.FZWrite);
  Node.Sub_00896E90('ZTest', T.FZTest);
  Node.Sub_008971C4('LibMaterialName', T.Material.LibMaterialName);
  Node.Sub_00897600('Position', T.Position.Sub_00890D28, 3);
  Node.Sub_00897600('Direction', T.Direction.Sub_00890D28, 3);
  Node.Sub_00897600('Up', T.Up.Sub_00890D28, 3);
  Node.Sub_00896E90('UVRepeat', T.FUVRepeat);
  Node.Sub_00896E90('Finish', T.FFinish);
  Node.Sub_00896E90('UseDiff', T.FUseDiff);
  Node.Sub_008972DC('Diffuse', T.FDiffColor, 4);
  Node.Sub_00896E90('UseTLF', T.FUseTLF);
  Node.Sub_00896E90('UseAnim', T.FUseAnim);
  Node.Sub_00896E90('AnimIgnoreBlend', T.FAnimIgnoreBlend);
  Node.Sub_008971C4('AnimNameOnly', T.FAnimNameOnly);
  Node.Sub_008970B0('AnimIndOnly', T.FAnimIndOnly);
  Node.Sub_008970B0('AnimStartFrame', T.FAnimStartFrame);
  Node.Sub_008970B0('AnimEndFrame', T.FAnimEndFrame);
  Result := True;
end;

procedure TOSWBTrailFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FTrail.Visible and Sub_004CC5D8 then
  begin
    FTrail.FAlphaFactor := Sub_004A6E64(Sub_004CCB68, 0, 1);
    FTrail.Sub_004C9A0C(rci);
    FTrail.FAlphaFactor := 1.0;
  end;
end;

procedure TOSWBTrailFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWTrailFXRenderer }

procedure TOSWTrailFXRenderer.Sub_00805210(Manager: TOSWTrailFXManager);
begin
  if FManagerList.IndexOf(Manager) = -1 then
    FManagerList.Add(Manager);
end;

procedure TOSWTrailFXRenderer.Sub_00805238(Manager: TOSWTrailFXManager);
begin
  FManagerList.Remove(Manager);
end;

procedure TOSWTrailFXRenderer.Sub_00805244;
begin
  while FManagerList.Count > 0 do
    TOSWTrailFXManager(FManagerList[FManagerList.Count - 1]).Sub_00803150(nil);
end;

constructor TOSWTrailFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

destructor TOSWTrailFXRenderer.Destroy;
begin
  Sub_00805244;
  FManagerList.Free;
  inherited Destroy;
end;

procedure TOSWTrailFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWTrailFXManager;
  FX: TOSWBTrailFX;
  P: TVector;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWTrailFXManager(FManagerList.List^[I]);
    for J := Manager.FClients.Count - 1 downto 0 do
    begin
      FX := TOSWBTrailFX(Manager.FClients[J]);
      if Manager.FVisibilityCulling then
      begin
        P := FX.Sub_004CC5C8.Sub_004CA428;
        if not Sub_004A7E28(PAffineVector(@P)^, rci.rcci, 0) then
          Continue;
      end;
      glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
      glMultMatrixf(PGLfloat(FX.FTrail.Sub_004CC288));
      FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
    end;
  end;
  glPopMatrix;
end;

{ ---------------------------------------------------------------------------------------------------------- }

function Sub_008053E0(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBTrailFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBTrailFX);
    if I >= 0 then
      Result := TOSWBTrailFX(Effects.Items[I])
    else
      Result := TOSWBTrailFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBTrailFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBTrailFX
    else
    begin
      Result := TOSWBTrailFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

function Sub_0080546C(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;
begin
  Result := Sub_008053E0(Obj.Effects, Name);
end;

function Sub_00805484(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBTrailFX);
    if I >= 0 then
      Result := TOSWBTrailFX(Obj.Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBTrailFX);
    if I >= 0 then
      Result := Obj.Effects.Items[I] as TOSWBTrailFX
    else
      Result := nil;
  end;
end;

initialization
  { 0x805548 }
  RegisterOSWCollectionItemClass(TOSWBTrailFX);

finalization
  { 0x8054F8 }
  UnregisterOSWCollectionItemClass(TOSWBTrailFX);

end.
